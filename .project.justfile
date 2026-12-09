# 借助rg搜索文件，替换为目标字符串，默认直接删除
# rg和sed对引号等特殊符号的处理可能不能，应该还有潜在问题
replace old new="":
  @rg -l -g "!helper" '{{old}}' | xargs sed -i 's/{{old}}/{{new}}/g'

# 搜索匹配模式的文件，输出顶层路径，文件名，拓展名
search target *flags:
  @rg -l {{flags}} -g "!helper" '{{target}}' | python -c "import sys; \
    from pathlib import Path; \
    files = sys.stdin.readlines(); \
    paths = [Path(l.strip()) for l in files]; \
    [print(p.parts[0], '\t', p.name, '\t', p.suffix) for p in paths]; \
    print('\nsuffixs: '); \
    print(set([p.suffix for p in paths]))"

# 搜索匹配字符串的文件，提取连续的中文，进行统计
stat target *flags:
  @rg {{flags}} -g "!helper" '{{target}}' | rg -o '[\x{4e00}-\x{9fa5}]{2,}' | sort | uniq -c | rg "{{target}}" | sort -rn
