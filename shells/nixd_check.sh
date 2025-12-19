#!/usr/bin/env bash
set -euo pipefail

echo "=== 检查 nixd 命令是否存在 ==="
if command -v nixd >/dev/null 2>&1; then
    echo "✅ nixd 命令可用"
else
    echo "❌ nixd 命令不可用"
fi

echo
echo "=== 测试 NixOS 配置表达式 ==="
if nix eval --expr '(builtins.getFlake ("git+file://" + toString ./.)).nixosConfigurations.k-on.options' >/dev/null 2>&1; then
    echo "✅ NixOS flake 表达式有效"
else
    echo "❌ NixOS flake 表达式无效"
fi

echo
echo "=== 测试 Home Manager 配置表达式 ==="
if nix eval --expr '(builtins.getFlake ("git+file://" + toString ./.)).homeConfigurations."ruixi@k-on".options' >/dev/null 2>&1; then
    echo "✅ Home Manager flake 表达式有效"
else
    echo "❌ Home Manager flake 表达式无效"
fi

echo
echo "=== 测试 formatting 工具 alejandra ==="
if command -v alejandra >/dev/null 2>&1; then
    echo "✅ alejandra 可用"
else
    echo "❌ alejandra 不可用"
fi

echo
echo "✅ 检查完成"
