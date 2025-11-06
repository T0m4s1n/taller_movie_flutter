# Morn Bold Font Download Instructions

## Current Setup:
- ✅ Morn-Thin.otf is installed and configured
- ⏳ Morn-Bold.otf is needed for bold text

## To Get Morn Bold Font:

### Option 1: Purchase from MyFonts (Commercial License)
1. Visit: https://www.myfonts.com/products/bold-morn-13338/
2. Purchase the Morn Bold font
3. Download the file (usually `Morn-Bold.otf` or `Morn-Bold.ttf`)
4. Place it in: `assets/fonts/Morn-Bold.otf`

### Option 2: Check if included in font package
1. If you downloaded a font package/zip file, check if it contains:
   - Morn-Bold.otf
   - Morn-Bold.ttf
   - Or any file with "Bold" in the name
2. Copy the Bold variant to: `assets/fonts/Morn-Bold.otf`

### Option 3: Use alternative Bold weight
If you have other Morn font weights, you can use:
- Morn-Medium.otf (weight: 500)
- Morn-SemiBold.otf (weight: 600)
- Any other weight file you have

Just update `pubspec.yaml` line 98-99 to match your file name.

## After Adding the Font File:
1. Run `flutter pub get`
2. The app will automatically use Bold weight (700) when you set `fontWeight: FontWeight.w700` or `FontWeight.bold`

## Current Configuration:
```yaml
fonts:
  - family: Morn
    fonts:
      - asset: assets/fonts/Morn-Thin.otf
        weight: 400
      - asset: assets/fonts/Morn-Bold.otf
        weight: 700
```

Note: The app will work with just Morn-Thin.otf, but bold text will appear as regular weight until you add the Bold font file.

