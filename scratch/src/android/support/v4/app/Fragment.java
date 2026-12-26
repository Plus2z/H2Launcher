package android.support.v4.app;

import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;

public class Fragment {
    public FragmentActivity getActivity() { return null; }
    public Context getContext() { return null; }
    public Resources getResources() { return null; }
    public String getString(int resId) { return null; }
    public String getString(int resId, Object... formatArgs) { return null; }
    public boolean isAdded() { return false; }
    public void onCreate(Bundle savedInstanceState) {}
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) { return null; }
    public void onResume() {}
    public void onActivityResult(int requestCode, int resultCode, Intent data) {}
    public void startActivityForResult(Intent intent, int requestCode) {}
}
