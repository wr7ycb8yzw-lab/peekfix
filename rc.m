name: build
on: workflow_dispatch
jobs:
  b:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v4
      - name: info
        run: |
          uname -a
          xcodebuild -version
          xcrun --sdk iphoneos --show-sdk-path
      - name: clean quotes
        run: |
          sed -i '' 's/[“”]/"/g' rc.m
          sed -i '' "s/[‘’]/'/g" rc.m
      - name: compile
        run: |
          SDK=$(xcrun --sdk iphoneos --show-sdk-path)
          xcrun --sdk iphoneos clang -target arm64-apple-ios15.0 -dynamiclib -isysroot "$SDK" -framework Foundation -o libRCFake.dylib rc.m
          codesign -s - --force libRCFake.dylib || true
      - uses: actions/upload-artifact@v4
        with:
          name: dylib
          path: libRCFake.dylib
