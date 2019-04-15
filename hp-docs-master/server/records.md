% REST API for HEALTHPLAYER

<link href="server.css" rel="stylesheet" type="text/css" />

## records コレクション

各種履歴を扱うための汎用コレクション

とりあえずは、CRM 向け「来店履歴」で使用する。 


## データ登録

### POST /v1/records/{{table}}

#### \[解説\]

店舗ユーザが自身の店舗に来たユーザの各種履歴を登録する際用いる。

来店履歴は {{table}}:visits を使用する。

実行に際し、事前に認証を行う必要があり、店舗ユーザの認証情報が登録の際条件として用いられる。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

現状visits以外のテーブルだと400 Bad Requestを返す

{{table}}:visits の場合

    [
            {
                 "visitor": {{userid}},                   # 来店者 ユーザID
                 "section": {{str}}                       # 店舗名
            },
            ...
    ]

visitor、sectionは必須。但しデータ取得APIではvisitor、sectionがないレスポンスが返る可能性がある<br>
(このAPI以外でデータを登録した場合そのようなデータが存在する可能性がある)

#### \[レスポンスデータ\]


    {
        "status": {{status}},                             # API の実行結果
        "userid": {{userid}},                             # ユーザ ID(本APIを実行した店舗ユーザの認証情報より取得)
        "mtime": {{datetime}},                            # 更新日時

        "table" : {{str}},                                # テーブル名(現状ではvisitsのみ)
        "rid":
	      [
                  {{oid}},                                # 追加されたデータ毎のoid
		   ...
	      ],
        "data"  : {{datetime}},                           # 登録された日付(mtimeと同じ)
     }
                                                  

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
      * POSTしたデータがjsonではない
      * jsonの配列の要素が辞書ではない
      * POSTした項目にvisitorまたはsectionがない
      * {{table}}にvisits以外が指定された
* 401 : Unauthorized
      *  認証に失敗した

#### \[その他\]
レスポンスの"data"は"date"の誤り(実装のミス)

recordsコレクションに次のようなデータがinsertされる

    {
        "userid": {{userid}},                             # ユーザ ID(来店者ではなくAPIを叩いたユーザ)
        "visitor": {{userid}},                            # 来店者 ユーザID
        "section": {{str}}                                # 店舗名
        "mtime": {{datetime}},                            # 更新日時
        "table" : {{str}},                                # テーブル名(現状ではvisitsのみ)
     }

useridは本APIを実行した店舗ユーザの認証情報より取得する


##### 実際に本APIを使用した例

###### リクエスト

    [
        {
             "visitor": "11111111",
             "section": "aaaaaaaa"
        },
        {
             "visitor": "22222222",
             "section": "bbbbbbbb"
        }
    ]


###### レスポンス

    {
        "status": "OK",
        "userid": "3ccec25f-aff0-5b91-a650-500de944bfa3",
        "mtime": "2015-03-26T04:42:51.662761",
        "table": "visits",
        "rid":[
            "55138e4b14d4780663ef38ee",
            "55138e4b14d4780663ef38ef"
        ],
        "data": "2015-03-26T04:42:51.662761"
    }

###### mongodbのrecordsコレクションに投入されたデータのドキュメント(レコード)


    {
        "_id" : ObjectId("55138e4b14d4780663ef38ee"),
        "visitor" : "11111111",
        "section" : "aaaaaaaa",
        "userid" : "3ccec25f-aff0-5b91-a650-500de944bfa3",
        "mtime" : ISODate("2015-03-26T04:42:51.662Z"),
        "table" : "visits"
    }
    {
        "_id" : ObjectId("55138e4b14d4780663ef38ef"),
        "visitor" : "22222222",
        "section" : "bbbbbbbb",
        "userid" : "3ccec25f-aff0-5b91-a650-500de944bfa3",
        "mtime" : ISODate("2015-03-26T04:42:51.662Z"),
        "table" : "visits"
    }









##データ取得

### GET /v1/records/{{table}}/{{userid}}

#### \[解説\]

店舗ユーザに紐付くユーザの各種履歴の取得をおこなう。

実行に際し、事前に認証を行う必要があり、店舗ユーザの認証情報が検索条件として用いられる。

来店履歴は {{table}}:visits を使用する。

URLで指定される{{userid}} は、店舗ユーザに紐付くユーザを個別で指定し、検索結果を当該ユーザに絞り込む。
指定されない場合は店舗ユーザに紐付くユーザすべてが対象となる。

現状visits以外のテーブルだと400 BAD REQUESTを返す。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

{{table}}:visits の場合の entries

URLで

{{userid}} が指定された場合は、検索結果からvisitor: {{userid}} のドキュメント(レコード)が絞り込まれて返される。

{{userid}} が指定されなかった場合はすべての検索結果が返される。

mtimeが存在しないドキュメントはレスポンスに含まれない。

もし、recordsコレクションのドキュメント(レコード)中にmtime以外のフィールドがない場合そのフィールドはレスポンスに含まれない。



    {
        status: {{status}},                            # API の実行結果
        count: {{int}},                                # 本レスポンスデータで返すエントリ件数
        entries:[
            {
                visitor: {{userid}}                    # 来店者ユーザID
                section: {{str}}                       # サービスを提供する店舗
                userid:  {{userid}},                   # サービスのユーザID
                mtime: {{datetime}},                   # 来店日(mtimeとdateは同じ値となる)
                date: {{datetime}},                    # 来店日(mtimeとdateは同じ値となる)
                rid: {{oid}}                           # oid
            },
            ...
        ]
    }

entriesの配列はmtimeをキーに昇順ソートされている。

利用開始日はentriesの先頭、最終利用日はentriesの末尾となる。




### \[ステータスコード\]

* 200 : OK
* 401 : Unauthorized
      *  認証に失敗した
* 400 : BAD REQUEST
      * テーブルがvisits以外(現状はvisits以外エラーになる)



