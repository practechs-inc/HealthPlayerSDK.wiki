#! /usr/bin/ruby
#
# 名前
#     add_type_href.rb - HTML ファイルに、データ型の定義参照タグを付ける
#
# 使用法
#     add_type_href.rb  HTMLファイル
#
# 説明
#     引数で指定された HTML ファイルを読み込み、データ型に対して参照元タグ
#     (<a href="..."> タグ) を付与します。ただし、元の HTML ファイルを直接
#     書き換えることはせず、タグを付与した後の内容を標準出力へ出力します。
#
#     本スクリプトは、読み込んだ HTML ファイルに {{...}} という文字列を
#     データ型として認識し、すべてに対して、<a href="..."> タグを埋め込み
#     ます。たとえば、
#
#        ここで、{{str}} は、位置情報を表す。
#
#     という文字列は、次のように書き換えられます。
#
#        ここで、<a href="str">{{str}}</a> は、位置情報を表す。
#
#     参照先、つまりデータ型の定義説明の書かれた箇所には、add_a_name.rb
#     スクリプトを用いて <a name="..."> タグを付与しておく必要があります。
#

type_md_file = "type.md"
type_html_file = File.basename(type_md_file, ".md") + ".html"

ARGV.each do |md_file|
  html_file = File.basename(md_file, ".md") + ".html"
  io = open(md_file)
  title = ""
  while (line = io.gets) != nil
    if /^<h\d/ !~ line
      line.gsub!(/\{\{([a-zA-Z0-9]+)\}\}/, "<a href=\"#{type_html_file}#\\1\">\\0</a>")
    end
  print(line)
  end
  io.close
end
