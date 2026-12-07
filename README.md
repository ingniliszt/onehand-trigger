# OneHandTrigger（片手モードトリガー）

起動すると `Settings.Secure` の `one_handed_mode_activated` に `1` を書き込んで即終了するだけの最小アプリです。

Xiaomi のサイドバー（クイックボール／サイドバー）はアプリしか起動できないため、片手モードをサイドバーから起動するための受け皿として作りました。

## 使い方

1. [Releases](../../releases) から `OneHandTrigger.apk` をダウンロードしてインストール
2. 初回のみ、ADB（または Shizuku の rish / root）で権限を付与

   ```sh
   adb shell pm grant dev.muffin.onehand android.permission.WRITE_SECURE_SETTINGS
   ```

   `WRITE_SECURE_SETTINGS` は通常アプリが自分では取得できない権限のため、この手順が必須です。未付与のまま起動するとトーストで知らせます。

3. Xiaomi サイドバーに「片手モード」を追加
4. サイドバーからタップすると片手モードが起動します。解除は縮小画面の外側タップなど通常の操作です

## 動作確認

- Xiaomi 18 Pro Max / HyperOS 4（Android 17）
- 片手モード自体が有効（`one_handed_mode_enabled=1`）であることが前提です

## ビルド

Gradle は使わず、SDK の `aapt2` / `javac` / `d8` / `apksigner` で直接ビルドします。

```sh
sh build.sh
```

`ANDROID_HOME`（未設定時は `~/Android/Sdk`）と JDK が必要です。署名はデバッグキー（`debug.keystore`、無ければ生成）を使います。

---
<sub>Published with the help of Muse — このリポジトリの整備と公開作業には Muse を利用しました。</sub>
