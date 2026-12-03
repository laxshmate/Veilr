using Veilr.Helpers;

namespace Veilr.Tests;

/// <summary>
/// Outside MSIX (tests, portable exe) the app writes next to the exe, as before.
/// </summary>
public class PackageInfoTests
{
    [Fact]
    public void NotPackaged_DataDirectoryIsExeFolder()
    {
        Assert.False(PackageInfo.IsPackaged);
        Assert.Equal(AppDomain.CurrentDomain.BaseDirectory, PackageInfo.DataDirectory);
    }
}
