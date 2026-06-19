@echo off
echo ===================================================
echo   Mengunggah Personal Page ke GitHub
echo ===================================================
echo.

:: Inisialisasi git jika belum ada
if not exist .git (
    echo Menginisialisasi Git lokal...
    git init
) else (
    echo Git sudah terinisialisasi.
)

:: Menambahkan semua file
echo Menambahkan file ke staging area...
git add .

:: Commit
echo Melakukan commit...
git commit -m "Initial commit - Personal Page Mohammad Dzakwan Darrell Rifqi"

:: Mengatur branch utama ke main
echo Mengatur branch utama ke main...
git branch -M main

:: Menambahkan remote repository
echo Menghubungkan ke GitHub...
git remote remove origin >nul 2>&1
git remote add origin https://github.com/Darrellrifqi/Personal-Page-Darrell.git

:: Push ke GitHub
echo Mengunggah ke branch main...
git push -u origin main

echo.
echo ===================================================
echo   Selesai! Silakan periksa repositori GitHub Anda.
echo ===================================================
pause
