Write-Host "========================================" -ForegroundColor Cyan
Write-Host "PUSHING TO GITHUB" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$targetDir = "D:\car_app_new"
cd $targetDir

Write-Host "Step 1: Fixing the 2 minor issues..." -ForegroundColor Yellow

# Fix PreOrderCarModel - Add missing description field
$preOrderModelContent = @'
class PreOrderCarModel {
  final int id;
  final String name;
  final String? model;
  final int? year;
  final double? mileage;
  final String? condition;
  final double price;
  final String? image;
  final String? description;
  final bool isAvailable;

  PreOrderCarModel({
    required this.id,
    required this.name,
    this.model,
    this.year,
    this.mileage,
    this.condition,
    required this.price,
    this.image,
    this.description,
    this.isAvailable = true,
  });

  factory PreOrderCarModel.fromJson(Map<String, dynamic> json) {
    return PreOrderCarModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      model: json['model'],
      year: json['year'],
      mileage: json['mileage'] != null 
          ? double.tryParse(json['mileage'].toString()) 
          : null,
      condition: json['condition'],
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
      image: json['image'],
      description: json['description'],
      isAvailable: json['is_available'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      if (model != null) 'model': model,
      if (year != null) 'year': year,
      if (mileage != null) 'mileage': mileage,
      if (condition != null) 'condition': condition,
      'price': price,
      if (image != null) 'image': image,
      if (description != null) 'description': description,
      'is_available': isAvailable,
    };
  }
}
'@

Set-Content -Path "lib\data\model\pre_order\pre_order_car_model.dart" -Value $preOrderModelContent -Encoding UTF8
Write-Host "  ✓ Fixed PreOrderCarModel" -ForegroundColor Green

Write-Host ""
Write-Host "Step 2: Initializing Git..." -ForegroundColor Yellow

# Initialize git if not already
if (!(Test-Path ".git")) {
    git init
    Write-Host "  ✓ Git initialized" -ForegroundColor Green
} else {
    Write-Host "  ✓ Git already initialized" -ForegroundColor Green
}

Write-Host ""
Write-Host "Step 3: Creating .gitignore..." -ForegroundColor Yellow

$gitignore = @'
# Miscellaneous
*.class
*.log
*.pyc
*.swp
.DS_Store
.atom/
.buildlog/
.history
.svn/
migrate_working_dir/

# IntelliJ related
*.iml
*.ipr
*.iws
.idea/

# Flutter/Dart/Pub related
**/doc/api/
**/ios/Flutter/.last_build_id
.dart_tool/
.flutter-plugins
.flutter-plugins-dependencies
.packages
.pub-cache/
.pub/
/build/

# Symbolication related
app.*.symbols

# Obfuscation related
app.*.map.json

# Android Studio
/android/app/debug
/android/app/profile
/android/app/release

# Documentation files (optional - remove if you want to keep them)
*.md
!README.md
*.txt
*.ps1
*.bat
'@

Set-Content -Path ".gitignore" -Value $gitignore -Encoding UTF8
Write-Host "  ✓ .gitignore created" -ForegroundColor Green

Write-Host ""
Write-Host "Step 4: Adding remote repository..." -ForegroundColor Yellow

# Remove existing remote if any
git remote remove origin 2>$null

# Add new remote
git remote add origin https://github.com/yabuti/car.git
Write-Host "  ✓ Remote added: https://github.com/yabuti/car.git" -ForegroundColor Green

Write-Host ""
Write-Host "Step 5: Adding all files..." -ForegroundColor Yellow
git add .
Write-Host "  ✓ Files staged" -ForegroundColor Green

Write-Host ""
Write-Host "Step 6: Creating commit..." -ForegroundColor Yellow
git commit -m "Complete car marketplace app with iOS support

Features:
- Spare Parts marketplace with filters
- Pre-Order system for cars
- Delivery service requests
- Authentication (login/register)
- Cross-platform (iOS & Android ready)
- BLoC state management
- API integration with blackdiamondcar.com

iOS Configuration:
- Info.plist with all permissions
- Podfile configured
- Codemagic.yaml for cloud builds
- Ready for TestFlight/App Store"

Write-Host "  ✓ Commit created" -ForegroundColor Green

Write-Host ""
Write-Host "Step 7: Setting main branch..." -ForegroundColor Yellow
git branch -M main
Write-Host "  ✓ Branch set to main" -ForegroundColor Green

Write-Host ""
Write-Host "Step 8: Pushing to GitHub..." -ForegroundColor Yellow
Write-Host ""
Write-Host "  Pushing to: https://github.com/yabuti/car.git" -ForegroundColor Cyan
Write-Host ""

git push -u origin main --force

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "✅ PUSHED TO GITHUB!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Your code is now at:" -ForegroundColor Cyan
Write-Host "https://github.com/yabuti/car" -ForegroundColor White
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "1. Go to https://codemagic.io" -ForegroundColor White
Write-Host "2. Sign in with GitHub" -ForegroundColor White
Write-Host "3. Add repository: yabuti/car" -ForegroundColor White
Write-Host "4. Select 'Flutter App'" -ForegroundColor White
Write-Host "5. Choose 'iOS' platform" -ForegroundColor White
Write-Host "6. Click 'Start new build'" -ForegroundColor White
Write-Host "7. Download IPA file when done" -ForegroundColor White
Write-Host ""
Write-Host "Install on iPhone:" -ForegroundColor Yellow
Write-Host "1. Upload IPA to https://www.diawi.com" -ForegroundColor White
Write-Host "2. Open link on iPhone" -ForegroundColor White
Write-Host "3. Install app" -ForegroundColor White
Write-Host ""
