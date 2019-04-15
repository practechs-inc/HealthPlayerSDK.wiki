#! /usr/bin/ruby
# coding: utf-8
#
# 名前
#     make_toc.rb - Markdown ファイルから目次を作る
#
# 使用法
#     make_toc.rb  Markdownファイル...
#
# 説明
#     引数で指定された Markdown ファイルを読み込み、目次を Markdown 形式
#     で標準出力へ出力します。
#     
#     本スクリプトは、読み込んだ Markdown ファイルに記された第 2 レベル
#     見出し (たとえば以下) を調べ、それを目次に載せます。
#
#        ## ヘルスケアデータ管理 API
#
#     目次は元の Markdown ファイルに掲載されていた見出し順に生成されます。
#     辞書順に整列されるわけではありません。
#

print("## 目次\n\n")

ARGV.each do |md_file|
  html_file = File.basename(md_file, ".md") + "-frameset.html"
  io = open(md_file)
  title = ""
  while (line = io.gets) != nil
    line.chomp!
    if /^\#\# (.+)$/ =~ line && title == ""
      title = $1
    end
  end
  io.close
  if title != ""
    print("* [#{title}](#{html_file})\n")
  end
end
