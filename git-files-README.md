# git-files

一些git项目中可能用到的文件：
- just
- pre-commit

## pre-commit

~~~shell
# uv tool install pre-commit            # 使用pip或uv安装

# 编辑配置文件：.pre-commit-config.yaml，见下文
# 也可以pre-commit sample-config 生成一个起步模板

pre-commit install                      # 安装hook到git中，以后自动运行
pre-commit autoupdate                   # 更新hook版本

pre-commit run --all-files              # 运行所有hooks，一般首次接入时使用
pre-commit run ruff-check               # 用id运行单个hook
pre-commit autoupdate                   # 升级来自repo的hook到最新版本
SKIP=ruff-check git commit -m "msg"     # 在某次commit中临时跳过某hook
git commit --no-verify                  # git自带参数，不运行所有hook
~~~

