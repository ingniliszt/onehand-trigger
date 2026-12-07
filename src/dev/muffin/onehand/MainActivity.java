package dev.muffin.onehand;

import android.app.Activity;
import android.os.Bundle;
import android.provider.Settings;
import android.widget.Toast;

public class MainActivity extends Activity {
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        try {
            Settings.Secure.putInt(getContentResolver(), "one_handed_mode_activated", 1);
        } catch (SecurityException e) {
            Toast.makeText(this, "WRITE_SECURE_SETTINGS 未付与", Toast.LENGTH_LONG).show();
        }
        finish();
    }
}
