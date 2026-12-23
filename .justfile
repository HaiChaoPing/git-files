# 本文件配置各种项目同样的配置
import? '.project.justfile'  # 仅当前项目可用的配置
import? '.local.justfile'    # 不进入版本管理的个性化配置


#####################################################
# git相关命令

# 软回退一次commit，用来补上一些文件
gr:
  @git reset $(gl | head -2 | tail -1 | cut -d " " -f 1)


# 追溯某个文件曾经被修改的所有commit，输出其id和commit message
gfile file:
  git log --follow --oneline -- {{file}}


# 快速git提交
gm message:
  @git add . && git status
  @echo 'git commit -m "{{message}}"'
  @just _gcommit "{{message}}"


# 隐藏commit，加上confirm控制
[confirm("确认message，输入[y/yes]提交：")]
_gcommit message:
  @lefthook run pre-commit --command end-of-file > /dev/null 2>&1 || true
  @git add .
  @git commit -m "{{message}}"


# 输出git logs到文件
gh branch="main" file="history.md":
  @./.just.tool/gh.sh "{{branch}}" "{{file}}"

#####################################################
# 杂项命令

alias lb := lineBreak
# 显示某文件换行符种类
[no-cd]
lineBreak file:
    @awk '{ if (sub(/\r$/,"")) print NR": CRLF"; else print NR": LF" }' {{file}}

# 将某文件换行符统一为\n
[no-cd]
normLb file:
    @perl -i -pe 's/\r\n|\r|\n/\n/g' {{file}}
