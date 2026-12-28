help([[
Load environment to compile UFS_UTILS on Nimbus using Intelllvm
]])

load("tbb/2023.1")
load("compiler-rt/2026.1.1")
load("umf/1.1.0")
load("tcm/1.5")
load("compiler/2026.1.1")
load("mpi/2021.18")

prepend_path("MODULEPATH", "/lfs-c1a/work/alexander_richert/stack/spack-stack/envs/nco-core-gcc-11.5.0/modules_flat/Core")
prepend_path("MODULEPATH", "/lfs-c1a/work/alexander_richert/stack/spack-stack/envs/nco-sci-oneapi-2026.1.0/modules_flat/Core")

cmake_ver=os.getenv("cmake_ver") or "3.31.11"
load(pathJoin("cmake", cmake_ver))


nccmp_ver=os.getenv("nccmp_ver") or "1.9.0.1"
--load(pathJoin("nccmp", nccmp_ver))


local ufs_modules = {
  {["bacio"]           = "2.4.1"},
  {["openblas"]        = "0.3.33"},
  {["g2"]              = "3.5.1"},
  {["ip"]              = "5.4.0"},
  {["nemsio"]          = "2.5.5"},
  {["sp"]              = "2.5.0"},
  {["w3emc"]           = "2.13.0"},
  {["sfcio"]           = "1.4.2"},
  {["sigio"]           = "2.3.3"},
  {["zlib"]            = "1.3.2"},
  {["libpng"]          = "1.6.55"},
  {["netcdf-c"]        = "4.9.2"},
  {["netcdf-fortran"]  = "4.6.1"},
  {["python"]          = "3.11.15"},
  {["python-venv"]     = "1.0"},
  {["py-pyyaml"]       = "6.0.3"},
  {["esmf"]            = "8.8.0"},
  {["nco"]             = "5.3.9"}, 
}

for i = 1, #ufs_modules do
  for name, default_version in pairs(ufs_modules[i]) do
    local env_version_name = string.gsub(name, "-", "_") .. "_ver"
    load(pathJoin(name, os.getenv(env_version_name) or default_version))
  end
end

setenv("CC", "mpiicx")
setenv("CXX", "mpiicpx")
setenv("FC", "mpiifx")
setenv("I_MPI_CC", "icx")
setenv("I_MPI_CXX", "icpx")
setenv("I_MPI_F90", "ifx")

setenv("CMAKE_Platform", "nimbus.intelllvm")

whatis("Description: UFS_UTILS build environment")
whatis("Description: UFS_UTILS build environment common libraries")
