% REST API for HEALTHPLAYER

<link href="server.css" rel="stylesheet" type="text/css" />

# 拡張 API

## 特定用途向けの複合RESTを定義する

### GET /v1/ext/disclosures/list

#### \[解説\]

ログイン中のサービスに情報開示しているユーザ情報一覧を取得する

#### \[クエリパラメタ\]

    target={all|active|inactive} # "all", "active", "inactive"のいづれかを指定
    content={all|user}           # "all" :すべての情報を出力, "user" : スマホアプリがデータ開示設定で使用する情報


##### target

表示する内容を制御する

デフォルト(引数なし)はallの挙動とする


<ul>
<li>inactive</li>
<ul><li>credに存在しないユーザを表示</li></ul>
<li>active</li>
<ul><li>credに存在するユーザを表示</li></ul>
<li>all</li>
<ul><li>credおよびstoreいづれかに存在するユーザを表示する</li></ul>
</ul>

targetで使用するパラメータall, active、inactiveの定義は次のとおり
<p><img src="active_inactive.png" alt="targetで使用するパラメータall, active、inactiveの定義" /></p>


##### content

レスポンスとして返す項目を制御する

content={user}の場合表示される情報が絞り込まれる。

詳細はレスポンスデータで記載。


#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

引数によって表示内容が変わる。

content=allの際はすべての項目が表示されるが、content=userの場合は一部項目が表示されない。

デフォルト(引数なし)はallの挙動とする。

credにデータがあるユーザはアクティブユーザとして処理される。

結果は

* アクティブか否か(isActive)

* 来店者の識別ID(customer_id)

をそれぞれキーにソートされる

    {
     status: {{status}},                            # API の実行結果                       # content=[all|user]
     count: {{int}},                                # 本レスポンスデータで返すエントリ件数 # content=[all|user]
     userid: {{userid}},                            # ユーザ ID                            # content=[all|user]
     entries:[
      {
       "userid":  {{userid}},                       # 来店者ユーザID                       # content=[all|user]
       "customer_id": {{str}},                      # 来店者の識別ID                       # content=[all|user]
       "icon": {{str}},                             # アイコン                             # content=[all|user]
       "gender": {{str}},                           # 性別                                 # content=[all|user]
       "year": {{int}},                             # 生年                                 # content=[all|user]
       "isActive": {{bool}},                        # アクティブか否か                     # content=[all|user]
       "sortkey" : {{str}},                         # ソート用文字列                       # content=[all|user]
       "name": {{str}},                             # ニックネーム                         # content=[all|user]
       "title": {{str}},                            # タイトル                             # content=[all|user]
       "startdate": {{datetime}},                   # 利用開始日                           # content=all
       "lastdate": {{datetime}},                    # 最終利用日                           # content=all
       "dailyWalkStepslist": {{kind}},              # 1日の歩数                            # content=all
       "visitlist" :[                               # /v1/records/visits/<visitorid>records 取得結果に順ずる
          {
                visitor: {{userid}}                 #    来店者ユーザID                    # content=all
                section: {{str}}                    #    サービスを提供する店舗            # content=all
                userid:  {{userid}},                #    サービスのユーザID                # content=all
                mtime: {{datetime}},                #    来店日(mtimeとdateは同じ値となる) # content=all
                date: {{datetime}},                 #    来店日(mtimeとdateは同じ値となる) # content=all
                rid: {{oid}}                        #    oid                               # content=all
          },
          ...
        ],
      },
     ...
     ]
    }



これらはクエリパラメタtargetで指定されたユーザをキーにして

* ヘルスケアデータ管理 APIを内部的に呼び出し歩数を取得
* records コレクションAPIを内部的に呼び出し来店履歴を取得
* その他項目はuserコレクション等から取得

したものを結合したものである。




#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
      * GET /v1/store/{{table}}_で使用しているパラメータを付加してリクエストを送信するとエラーチェックが行われる。
        ( GET /v1/store/{{table}}_の内部処理を流用しているため)<br>
        よって、400 Bad Requestが返る可能性がある。<br>
        但し、これらパラメータは絞込みの条件である。現状絞込みなしの結果を利用しているため、仮にパラメータを付加して操作されても問題にはならない。
* 401 : Unauthorized
      *  認証に失敗した

### GET /v1/ext/disclosures/state

#### \[解説\]

開示されているユーザのうち指定の期間内に指定のデータ種別が登録されていないユーザ情報を取得する

#### \[クエリパラメタ\]

    from : {{datetime}} 　　　　# 対象日時 from (必須)
    to : {{datetime}} 　　　　　　# 対象日時 to (必須)
    kind : {{str}} 　　　　　　　　# 対象データ種別 CSV (必須）
    target: {{str}}          # "all", "active", "inactive" (default=all)
    excludezero: {{int}}     # 0 | 1 (default=0) 1のとき0を除外する

#### \[リクエストデータ\]

なし

#### \[レスポンスデータ\]

    {
      "status": "OK",
      "count": {{int}},            # entries の数
      "userid": {{userid}},        # service id
      "entries": [
        {
          "title": {{str}}        # publicinfo.title
          "name": {{str}},        # publicinfo.name
          "year": {{int}},        # publicinfo.year
          "gender": {{str}},      # publicinfo.gender
          "inactivekinds": [
            {{str}},              # 存在しないデータ種別
          ],
          "customer_id": {{str}},　# 識別ID
          "userid": {{str}}        # userid
          "isActive": {bool}},     # ユーザ状態（activeのみ）
          "icon": {{str}}　　　　     # publicinfo.icon
        },
        ...
      ]
    }
* user.publicinfo のデータをすべて含む（上記は2016/07/27現在）


#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
  * リクエストデータが不正
* 404 : Not Found
