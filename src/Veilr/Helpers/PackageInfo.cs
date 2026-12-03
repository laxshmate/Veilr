using System.IO;
using System.Runtime.InteropServices;

namespace Veilr.Helpers;

/// <summary>
/// Store (MSIX) build or portable exe.
/// The MSIX install folder (WindowsApps) is read-only, so files the app writes go to %LOCALAPPDATA%\Veilr there.
/// The portable exe keeps writing next to the exe (delete the folder to remove everything).
/// </summary>
public static class PackageInfo
{
    [DllImport("kernel32.dll", CharSet = CharSet.Unicode)]
    private static extern int GetCurrentPackageFullName(ref int packageFullNameLength, char[]? packageFullName);

    private const int APPMODEL_ERROR_NO_PACKAGE = 15700;

    public static bool IsPackaged { get; } = DetectPackaged();

    /// <summary>Folder for settings and logs.</summary>
    public static string DataDirectory { get; } = IsPackaged
        ? Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "Veilr")
        : AppDomain.CurrentDomain.BaseDirectory;

    private static bool DetectPackaged()
    {
        try
        {
            int length = 0;
            return GetCurrentPackageFullName(ref length, null) != APPMODEL_ERROR_NO_PACKAGE;
        }
        catch
        {
            // Windows 7 and older have no package API (not supported, but do not crash)
            return false;
        }
    }
}
