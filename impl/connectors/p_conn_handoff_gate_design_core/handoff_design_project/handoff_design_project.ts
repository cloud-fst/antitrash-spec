export function projectDesignKey(
  designDir: string,
  id: string,
): { readonly design_dir: string; readonly id: string } {
  return {
    design_dir: designDir,
    id,
  };
}
