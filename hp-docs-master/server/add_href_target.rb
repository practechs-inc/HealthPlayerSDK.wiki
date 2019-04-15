#! /usr/bin/ruby
#
# 名前
#     add_href_target.rb - HTML ファイルの a href タグに、target="_top" 要素
#                          を足す
#
# 使用法
#     add_href_target.rb  HTMLファイル
#
#

ARGV.each do |html_file|
  io = open(html_file)
  title = ""
  while (line = io.gets) != nil
    line.gsub!(/<(a\s+href=[^>]+)>/, "<\\1 target=\"_top\">")
    print(line)
  end
  io.close
end
