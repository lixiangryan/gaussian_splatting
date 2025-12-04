# Windows 上的 Gaussian Splatting

本指南詳細說明如何在 Windows 上設定並執行 Gaussian Splatting，特別針對 C++ 擴充功能的編譯問題進行了解決。

## 先決條件 (Prerequisites)

*   **作業系統:** Windows 10/11
*   **GPU:** 支援 CUDA 的 NVIDIA GPU
*   **CUDA Toolkit:** v11.8 (安裝於 `C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA\v11.8`)
*   **Visual Studio:** Visual Studio 2022 Build Tools (需包含 C++ 桌面開發工作負載)
*   **Anaconda/Miniconda:** 用於管理 Python 環境

## 安裝步驟 (Installation Steps)

1.  **複製儲存庫 (Clone the Repository):**
    ```bash
    git clone https://github.com/graphdeco-inria/gaussian-splatting --recursive
    cd gaussian-splatting
    ```

2.  **建立 Conda 環境:**
    ```bash
    conda env create --file environment.yml
    conda activate gaussian_splatting
    ```

3.  **安裝依賴項:**
    確保已安裝 `opencv-python`：
    ```bash
    pip install opencv-python
    ```

4.  **修復 C++ 擴充功能編譯問題:**
    `submodules/diff-gaussian-rasterization` 和 `submodules/simple-knn` 的 `setup.py` 檔案需要修改，以處理 CUDA 11.8 和 VS 2022 之間的編譯器版本不匹配問題。

    **修改內容:**
    在 `extra_compile_args['nvcc']` 中加入 `-allow-unsupported-compiler` 和 `-D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH`。

    *   `submodules/diff-gaussian-rasterization/setup.py`:
        ```python
        extra_compile_args={"nvcc": ["-I" + os.path.join(os.path.dirname(os.path.abspath(__file__)), "third_party/glm/"), "-allow-unsupported-compiler", "-D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH"]}
        ```

    *   `submodules/simple-knn/setup.py`:
        ```python
        extra_compile_args={"nvcc": ["-allow-unsupported-compiler", "-D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH"], "cxx": cxx_compiler_flags}
        ```

5.  **安裝子模組 (Submodules):**
    使用提供的 `install_final.bat` 腳本或執行以下指令：
    ```batch
    @echo off
    call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat"
    set DISTUTILS_USE_SDK=1
    set CUDA_PATH=C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA\v11.8
    set CUDA_HOME=%CUDA_PATH%
    set PATH=%CUDA_PATH%\bin;%PATH%
    
    set PYTHON_HOME=C:\Users\user\anaconda3\envs\gaussian_splatting
    set PATH=%PYTHON_HOME%;%PYTHON_HOME%\Scripts;%PYTHON_HOME%\Library\bin;%PATH%
    
    python -m pip install submodules/diff-gaussian-rasterization --verbose --no-build-isolation
    python -m pip install submodules/simple-knn --verbose --no-build-isolation
    ```

## 執行程式碼 (Running the Code)

1.  **下載資料集:**
    執行 `download_data.bat` 將 Tanks & Temples 資料集下載到 `data/tandt`。

2.  **執行訓練:**
    使用 `run_train.bat` 或執行：
    ```batch
    @echo off
    call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat"
    set DISTUTILS_USE_SDK=1
    set CUDA_PATH=C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA\v11.8
    set CUDA_HOME=%CUDA_PATH%
    set PATH=%CUDA_PATH%\bin;%PATH%
    
    set PYTHON_HOME=C:\Users\user\anaconda3\envs\gaussian_splatting
    set PATH=%PYTHON_HOME%;%PYTHON_HOME%\Scripts;%PYTHON_HOME%\Library\bin;%PATH%
    
    python train.py -s data/tandt/truck
    ```

## 疑難排解 (Troubleshooting)

*   **Visual Studio 版本錯誤:** 如果看到 `fatal error C1189: #error: -- unsupported Microsoft Visual Studio version!`，請確保已依照步驟 4 加入標籤 (flags)。
*   **STL 版本不匹配:** 如果看到 `error STL1002: Unexpected compiler version`，請確保已加入 `-D_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH`。
*   **ModuleNotFoundError: No module named 'cv2':** 請執行 `pip install opencv-python`。