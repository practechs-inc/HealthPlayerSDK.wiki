#! /usr/bin/ruby
#
# 名前
#     add_a_name.rb - Markdown ファイルに、相互参照用のタグを付ける
#
# 使用法
#     add_a_name.rb  Markdownファイル
#
# 説明
#     引数で指定された Markdown ファイルを読み込み、API やデータ型に対して
#     参照先タグ (HTML の <a name="..."> タグ) を付与します。ただし、元の
#     Markdown ファイルを直接書き換えることはせず、タグを付与した後の内容を
#     標準出力へ出力します。
#
#     本スクリプトは、読み込んだ Markdown ファイルに記された第 3 レベル
#     見出しを調べ、それが GET, POST, PUT, DELETE といった HTTP メソッド名
#     であった場合、API として認識します。たとえば、
#
#        ### GET /v1/user
#
#     という行があると、これを次のように書き換えます。
#
#        ### <a name="get_user">GET /v1/user</a>
#
#     name="..." の名称は、API 名を元に次の手順で生成します。
#
#        1. HTTP メソッド名は小文字に変える
#        2. URI パス冒頭の "/v1" は削除する。
#        3. URI パス中の "/" はすべて "_" に変える。
#        4. HTTP メソッド名と URI パスを連結する。
#
#     同様に、第 3 レベル見出しを調べ、それが {{...}} という形だった場合、
#     データ型として認識します。
#
#        ### {{str}}
#
#     という行があると、これを次のように書き換えます。
#
#        ### <a name="str">{{str}}</a>
#
#     name="..." の名称は、データ型名から {{ と }} を削除したものです。
#

ARGV.each do |md_file|
  html_file = File.basename(md_file, ".md") + ".html"
  io = open(md_file)
  title = ""
  while (line = io.gets) != nil
    line.chomp!
    if /^\#\#\# \{\{([a-zA-Z0-9]+)\}\}$/ =~ line
      name = $1
      print("### <a name=\"#{name}\">{{#{name}}}</a>")
    elsif /^\#\#\# (GET|POST|PUT|DELETE) ([^\s]+)$/ =~ line
      method = $1
      path = $2
      name = method.downcase + path
      name.sub!(/^\/v1/, '')
      name.gsub!(/[\{\}]/, '')
      name.gsub!(/\//, '_')
      print("### <a name=\"#{name}\">#{method} #{path}</a>")
    else
      print("#{line}\n")
    end
  end
  io.close
  print("\n")
end
