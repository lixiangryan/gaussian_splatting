@echo off
echo Setting up environment...
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat"
if %errorlevel% neq 0 (
    echo Failed to setup VC vars
    exit /b %errorlevel%
)

set CUDA_PATH=C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA\v11.8
set CUDA_HOME=%CUDA_PATH%
set PATH=%CUDA_PATH%\bin;%PATH%
echo CUDA configured.

echo Activating conda environment...
call conda activate gaussian_splatting
if %errorlevel% neq 0 (
    echo Failed to activate conda env. Attempting to create it...
    rem Try to create if missing, but this might fail if environment.yml is bad.
    rem For now, just exit if activate fails.
    echo Please ensure the environment 'gaussian_splatting' exists.
    exit /b %errorlevel%
)

echo Installing dependencies...
pip install ninja
echo Installing diff-gaussian-rasterization...
pip install submodules/diff-gaussian-rasterization
echo Installing simple-knn...
pip install submodules/simple-knn

echo Setup complete.
