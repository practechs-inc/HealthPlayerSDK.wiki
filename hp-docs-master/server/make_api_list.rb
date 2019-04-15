#! /usr/bin/ruby
# coding: utf-8
#
# 名前
#     make_index.rb - Markdown ファイルから API 一覧を作る
#
# 使用法
#     make_api_list.rb  Markdownファイル...
#
# 説明
#     引数で指定された Markdown ファイルを読み込み、API 一覧を Markdown
#     形式で標準出力へ出力します。
#     
#     本スクリプトは、読み込んだ Markdown ファイルに記された第 3 レベル
#     見出しを調べ、それが GET, POST, PUT, DELETE といった HTTP メソッド名
#     であった場合 (たとえば次のような行) に、それを API として認識します。
#
#        ### GET /v1/user
#
#     API 一覧は元の Markdown ファイルに掲載されていた順で列挙されます。
#     辞書順に整列されるわけではありません。
#
#     参照先、つまり API の説明の書かれた箇所には、add_a_name.rb
#     スクリプトを用いて <a name="..."> タグを付与しておく必要があります。
#

print("% REST API for HEALTHPLAYER\n\n")
print("## API 一覧\n\n")

ARGV.each do |md_file|
  html_file = File.basename(md_file, ".md") + ".html"
  io = open(md_file)
  title = ""
  nfunctions = 0
  while (line = io.gets) != nil
    line.chomp!
    if /^\#\# (.+)$/ =~ line
      if title == ""
	title = $1
      end
    elsif /^\#\#\# (GET|POST|PUT|DELETE) ([^\s]+)$/ =~ line
      method = $1
      path = $2
      name = method.downcase + path
      name.sub!(/^\/v1/, '')
      name.gsub!(/[\{\}]/, '')
      name.gsub!(/\//, '_')
      nfunctions += 1
      print("### #{title}\n\n") if nfunctions == 1
      print("* [#{method} #{path}](#{html_file}\##{name})\n")
    end
  end
  io.close
  print("\n") if nfunctions > 0
end
