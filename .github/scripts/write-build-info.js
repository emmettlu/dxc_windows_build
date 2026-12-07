const { DXC_REF, PlatformToolset, CONFIGURATION, SPIRV, ImageOS, ImageVersion } = process.env;
const lines = [
  "repository=microsoft/DirectXShaderCompiler",
  `ref=${DXC_REF}`,
  `toolset=${PlatformToolset}`,
  `configuration=${CONFIGURATION}`,
  `spirv=${SPIRV}`,
  `runner=${ImageOS} ${ImageVersion}`,
];
await Bun.write("artifact/dxc/build-info.txt", lines.join("\n") + "\n");
