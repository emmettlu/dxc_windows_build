import { execFileSync } from "node:child_process";
const { PROJECT_VERSION, PlatformToolset, CONFIGURATION, SPIRV, ImageOS, ImageVersion } = process.env;
const lines = [
  "repository=microsoft/DirectXShaderCompiler",
  `ref=${PROJECT_VERSION}`,
  `commit=${execFileSync("git", ["-C", process.env.PROJECT_PATH, "rev-parse", "HEAD"], { encoding: "utf8" }).trim()}`,
  `toolset=${PlatformToolset}`,
  `configuration=${CONFIGURATION}`,
  `spirv=${SPIRV}`,
  `runner=${ImageOS} ${ImageVersion}`,
];
await Bun.write("artifact/dxc/build-info.txt", lines.join("\n") + "\n");
