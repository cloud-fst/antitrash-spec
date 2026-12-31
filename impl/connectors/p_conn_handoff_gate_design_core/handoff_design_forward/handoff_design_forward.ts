import {
  readCss,
  readKit,
  readLayout,
  readTheme,
} from "../../../p_design_core/design_plane_compose/design_plane_compose";
import type {
  CssReadResult,
  KitReadResult,
  LayoutReadResult,
  ThemeReadResult,
} from "../../../p_ssot/ssot_design_schema/ssot_design_schema";
import { projectDesignKey } from "../handoff_design_project/handoff_design_project";

export function forwardReadTheme(designDir: string, themeId: string): ThemeReadResult {
  const key = projectDesignKey(designDir, themeId);
  return readTheme(key.design_dir, key.id);
}

export function forwardReadLayout(designDir: string, pageId: string): LayoutReadResult {
  const key = projectDesignKey(designDir, pageId);
  return readLayout(key.design_dir, key.id);
}

export function forwardReadCss(designDir: string, themeId: string): CssReadResult {
  const key = projectDesignKey(designDir, themeId);
  return readCss(key.design_dir, key.id);
}

export function forwardReadKit(designDir: string, kitVersion: string): KitReadResult {
  const key = projectDesignKey(designDir, kitVersion);
  return readKit(key.design_dir, key.id);
}
