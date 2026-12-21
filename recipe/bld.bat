mkdir build
if errorlevel 1 exit 1
cd build
if errorlevel 1 exit 1
cmake %CMAKE_ARGS% ^
  -GNinja ^
  -DALLOW_EXTERNAL_SPIRV_TOOLS=ON ^
  -DCMAKE_BUILD_TYPE=Release ^
  -DCMAKE_INSTALL_PREFIX=%LIBRARY_PREFIX% ^
  -DBUILD_SHARED_LIBS=ON ^
  ..
if errorlevel 1 exit 1

ninja -j%CPU_COUNT%
if errorlevel 1 exit 1
ninja install
if errorlevel 1 exit 1
