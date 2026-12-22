# git-files

一些git项目中可能用到的文件：
- just
- lefthook
- pre-commit-hooks


## Lefthook

~~~shell
# mise use lefthook                    # 安装Lefthook
# mise use pypi:pre-commit-hooks

# 编辑配置文件：lefthook.yml
lefthook install                         # 安装hook到git中，以后自动运行

lefthook run pre-commit                  # 手动运行pre-commit hook
lefthook run pre-commit --all-files      # 手动运行时使用全部文件

git commit --no-verify                    # git自带参数，不运行所有hook
~~~

`.justfile` 中的 `gm` 命令通过 `git commit` 触发 Lefthook，不需要额外调用 hook。
