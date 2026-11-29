using System.Runtime.InteropServices;
namespace ShowCommandTui400.Terminal;

public sealed class LinuxTerminalLease : NativeTerminalLease
{
    public LinuxTerminalLease() : base(new LinuxTerminal()) { }
    [DllImport("libc", EntryPoint = "gnu_get_libc_version")] private static extern nint GlibcVersion();
    internal static bool IsSupportedPlatform()
    {
        if (!OperatingSystem.IsLinux() || !BitConverter.IsLittleEndian ||
            RuntimeInformation.ProcessArchitecture is not (Architecture.X64 or Architecture.Arm64)) return false;
        try { return GlibcVersion() != 0 && LinuxTerminal.LayoutMatches; }
        catch (DllNotFoundException) { return false; }
        catch (EntryPointNotFoundException) { return false; }
    }
    internal LinuxTerminalLease(INativeTerminal native) : base(native) { }
    internal sealed class LinuxTerminal : INativeTerminal
    {
        // DE: Der C-Test vergleicht dieses Layout mit den glibc-Headern des Hosts.
        // EN: The C probe compares this layout with the host's glibc headers.
        private const int ControlCharacters = 32;
        [StructLayout(LayoutKind.Sequential)]
        internal struct Termios
        {
            public uint Input, Output, Control, Local;
            public byte Line;
            [MarshalAs(UnmanagedType.ByValArray, SizeConst = ControlCharacters)] public byte[] Characters;
            public uint InputSpeed, OutputSpeed;
        }
        internal static readonly bool LayoutMatches = GetTermiosLayout().SequenceEqual([60, 0, 4, 8, 12, 16, 17, 52, 56, 32]);

        internal static int[] GetTermiosLayout() =>
        [
            Marshal.SizeOf<Termios>(),
            Offset(nameof(Termios.Input)), Offset(nameof(Termios.Output)),
            Offset(nameof(Termios.Control)), Offset(nameof(Termios.Local)),
            Offset(nameof(Termios.Line)), Offset(nameof(Termios.Characters)),
            Offset(nameof(Termios.InputSpeed)), Offset(nameof(Termios.OutputSpeed)),
            ControlCharacters
        ];

        private static int Offset(string field) => Marshal.OffsetOf<Termios>(field).ToInt32();
        [DllImport("libc", SetLastError = true)] static extern int isatty(int fd);
        [DllImport("libc", SetLastError = true)] static extern int tcgetattr(int fd, out Termios value);
        [DllImport("libc", SetLastError = true)] static extern int tcsetattr(int fd, int action, ref Termios value);
        public string Platform => RuntimeInformation.ProcessArchitecture == Architecture.Arm64
            ? "Linux-glibc-arm64" : "Linux-glibc-x64";
        public string Boundary => "Linux glibc termios; full snapshot comparison";
        public byte[] Read()
        {
            if (!IsSupportedPlatform() || isatty(0) != 1 || tcgetattr(0, out var value) != 0) throw new IOException(ShowCommandTui400.Resources.Messages.Both("LinuxUnsupported"));
            return NativeBytes.Serialize(value);
        }
        public void Write(byte[] bytes) { var value = NativeBytes.Deserialize<Termios>(bytes); if (tcsetattr(0, 0, ref value) != 0) throw new IOException(ShowCommandTui400.Resources.Messages.Both("LinuxWriteFailed")); }
        public bool ConfiguredEquals(byte[] a, byte[] b) => a.SequenceEqual(b);
    }
}
