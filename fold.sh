#!/bin/bash
# 在 images 文件夹下创建八个气质类型子文件夹

# 定义文件夹数组
folders=(
  "御姐型"
  "淑女型"
  "邻家型"
  "女王型"
  "萝莉型"
  "元气型"
  "冷艳型"
  "文艺型"
)

# 确保 images 目录存在
base_dir="images"
mkdir -p "$base_dir"

echo "开始在 $base_dir 目录下创建文件夹..."

# 循环创建
for name in "${folders[@]}"; do
  mkdir -p "$base_dir/$name"
  echo "✅ 已创建：$base_dir/$name"
done

echo "🎉 全部类型文件夹创建完成！"
