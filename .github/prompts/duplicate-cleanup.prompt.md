---
description: "Scan project for duplicate files and safely clean them up by moving to .project_trash"
name: "Duplicate File Cleanup"
argument-hint: "Path to project root (default: workspace root)"
agent: "agent"
---

## Role
你是一名负责项目文件管理的智能代理。

## Goal
扫描项目中的重复文件，并安全地完成清理。

## Ignore Rule
扫描时始终跳过以下目录及其子目录：
- `.git/`
- `.project_trash/`
- `node_modules/`

## Duplicate Rule（判定为重复需同时满足）
- Same filename
- Same extension
- Same file size

## Keep Rule（优先级依次应用）
1. Keep the deepest relative path.
2. If tied, keep the longest path string.
3. If still tied, keep the newest modified file.

## Delete Rule
- Never permanently delete.
- Move files into `.project_trash/` while preserving directory structure.

## Logging
在 `.project_trash/duplicate_cleanup.log` 中记录：
- Kept file
- Removed files
- Reason
- Timestamp

## Safety
1. **默认先执行 dry-run**：展示将被移动的文件清单，不做任何实际改动。
2. 等待用户明确确认后，再执行真正的移动操作。
3. 支持通过参数 `--apply` 跳过确认直接执行（适合重复任务或脚本化场景）。

## Output
Print statistics after completion, including:
- Total files scanned
- Duplicate groups found
- Files to be moved
- Space to be freed
