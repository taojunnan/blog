#!/usr/bin/env sh

# 确保脚本抛出遇到的错误
set -e

# 生成静态文件
npm run docs:build

# 进入生成的文件夹
cd docs/.vuepress/dist

# GitHub Pages 不使用 Jekyll 处理 VuePress 产物
touch .nojekyll

git init
git add -A
git commit -m 'deploy'

# 发布到 https://taojunnan.github.io
# 不写入 CNAME，否则 GitHub Pages 会跳到当前打不开的自定义域名
git push -f git@github.com:taojunnan/taojunnan.github.io.git HEAD:master

cd -
