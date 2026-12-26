package net.oneplus.h2launcher;

public class LauncherAppState {
    public static LauncherAppState getInstance() { return null; }
    public static LauncherProvider getLauncherProvider() { return null; }
    public static String getSharedPreferencesKey() { return null; }
    public Launcher getLauncher() { return null; }
    public LauncherModel getModel() { return null; }
    public InvariantDeviceProfile getInvariantDeviceProfile() { return null; }
    public void setInvariantDeviceProfile(InvariantDeviceProfile profile) {}
    public AssetCache getAssetCache() { return null; }
}
