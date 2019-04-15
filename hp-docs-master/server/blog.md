% REST API for HEALTHPLAYER

## ブログ管理 API

ユーザのブログを管理するための機能です。
各ブログデータには、「クラス」というパラメタをセットする必要があります。
これは、そのブログが何の用途のために書かれたのかを示すもので、今の
ところ "eat" (食事データ記録用) クラスだけが定義されています。

ブログそのものはテキストデータ (文章) ですが、ブログ 1 件に対して
イメージデータ 1 個以上を紐付けることができます。
これにより、食事データと一緒に、食事内容を写した写真を添付するといった
使い方が可能です。
その他、ブログデータには緯度・経度等の補助情報も付与できます。


### POST /v1/blog/{{userid}}/{{category}}

#### \[解説\]

ブログデータを登録します。
URI の {{userid}} には処理対象のユーザ ID を、{{category}} には登録したい
ブログデータのカテゴリ種別を、それぞれ指定します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

リクエストデータは JSON 形式で送る方法とマルチパート形式で送る方法の 2 通り
があります。

JSON 形式で送る場合、HTTP リクエストの Content-Type ヘッダフィールドには、
には "application/json" を指定して、以下のようなデータを送信します。

    {
      "message": {{text}},                  # メッセージ (ブログの本文)
      "date": {{datetime}},                 # 登録日時
      "images": [ {{oid}}, ... ],           # イメージデータの OID [省略可]
      "location": {{location}},             # 緯度・経度 [省略可]
      "near": {{str}},                      # 地理情報 [省略可]
      "xid": [ {{oid}}, ... ],              # 内部使用 OID [省略可]
      "x-###": {{str}},                     # オプションデータ [省略可]
      ...,                                  # (オプションデータ [省略可])
    }

マルチパートで送る場合は、HTTP リクエストの Content-Type ヘッダフィールド
には、"multipart/form-data" を指定します。
HTTP リクエストのボディには、ブログの本文、イメージデータ、登録日時、
位置情報を、それぞれパート別に記します。
ブログの本文を送る際のパートヘッダは、次のようになります。
パートのボディとして、本文のデータを送ります。

    Content-Disposition: form-data; name="message"
    Content-Type: text/plain

イメージデータを送る際のパートヘッダは、次のようになります。
「ファイル名」にはイメージのファイル名を記述します。
パートのボディとして、イメージデータを送ります。

    Content-Disposition: form-data; name="image"; filename="ファイル名"
    Content-Type: image/jpeg
    (イメージ形式により image/png または image/gif)

登録日時の情報を送る際のパートヘッダは、次のようになります。
パートのボディとして、登録日時 ({{datetime}} 形式) を送ります。

    Content-Disposition: form-data; name="date"
    Content-Type: text/plain

緯度・経度の情報を送る際のパートヘッダは、次のようになります。
パートのボディとして、緯度・経度の値 ({{location}} 形式) を送ります。

    Content-Disposition: form-data; name="location"
    Content-Type: text/plain

ブログの本文とイメージデータを一回のリクエストで両方とも送信するには、
マルチパート形式を用いる必要があります。
JSON 形式では、ブログの本文とイメージデータを一回ずつ分けて送らなければ
なりません。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "category": {{category}},             # カテゴリ種別
      "rid": {{oid}},                       # 登録したブログのイメージのレコード ID
      "images": [ {{oid}}, ... ],           # イメージデータのレコード ID
      "mtime": {{datetime}},                # 更新日時
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found


### GET /v1/blog/{{userid}}/{{category}}

#### \[解説\]

ブログデータを検索し、条件に合致したものを取得します。
URI の {{userid}} には処理対象のユーザ ID を、{{category}} には取得したい
ブログデータのカテゴリ種別を、それぞれ指定します。

#### \[クエリパラメタ\]

    key={mtime|date}                        # 検索キー (デフォルトは "mtime")
                                            #   "mtime": HP Server 上へ登録された日時
                                            #    "date": クライアントが申告した登録日時
    bTime={{datetime}}                      # 指定日時以後のデータを検索対象にする
    eTime={{datetime}}                      # 指定指定以前のデータを検索対象にする
    skip={{int}}                            # 指定した件数目からのデータだけを返却するよう指示
    limit={{int}}                           # 返却されるデータ件数の上限を指定
	x-###={{str}}                           # 拡張項目による検索条件を指定する
#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "category": {{category}},             # カテゴリ種別
      "count": {{int}},                     # 本レスポンスデータで返すブログデータ件数
      "entries":                            # 検索で見つかったブログデータ
      [
        "message": {{text}},                # メッセージ (ブログの本文)
        "images": [ {{oid}}, ... ],         # イメージデータの OID
        "date": {{datetime}},               # 登録日時
        "location": {{location}},           # 緯度・経度 [省略可]
        "near": {{str}},                    # 地理情報 [省略可]
        "xid": [ {{oid}}, ... ],            # 内部使用 OID [省略可]
        "x-###_": {{str}},                  # オプションデータ [省略可]
        ...,                                # (オプションデータ [省略可])
        "mtime": {{datetime}},              # 更新日時
        "rid": {{oid}},                     # ブログデータのレコード ID
      ],
      ...                                   # 件数分だけ繰り返し
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found


### GET /v1/blog/{{userid}}/{{category}}/{{oid}}

#### \[解説\]

ブログデータを検索し、条件に合致したものを取得します。
URI の {{userid}} には処理対象のユーザ ID を、{{category}} には取得したい
ブログデータのカテゴリ種別を、{{oid}} には取得したいブログデータの OID 
(登録時のレスポンスデータで "rid" と表されるのレコード ID) を、それぞれ
指定します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "category": {{category}},             # カテゴリ種別
      "entries":                            # 検索で見つかったブログデータ
      [
        "message": {{text}},                # メッセージ (ブログの本文)
        "images": [ {{oid}}, ... ],         # イメージデータの OID
        "date": {{datetime}},               # 登録日時
        "location": {{location}},           # 緯度・経度 [省略可]
        "near": {{str}},                    # 地理情報 [省略可]
        "xid": [ {{oid}}, ... ],            # 内部使用 OID [省略可]
        "x-###_": {{str}},                  # オプションデータ [省略可]
        ...,                                # (オプションデータ [省略可])
        "mtime": {{datetime}},              # 更新日時
        "rid": {{oid}},                     # ブログデータのレコード ID
      ],
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found


### PUT /v1/blog/{{userid}}/{{category}}

#### \[解説\]

ブログデータを更新します。
URI の {{userid}} には処理対象のユーザ ID を、{{category}} には更新したい
ブログデータのカテゴリ種別を、それぞれ指定します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

リクエストデータは JSON 形式で送る方法とマルチパート形式で送る方法の 2 通り
があります。

JSON 形式で送る場合、HTTP リクエストの Content-Type ヘッダフィールドには、
には "application/json" を指定して、以下のようなデータを送信します。

    {
      "rid": {{oid}},                       # ブログデータのレコード ID
      "message": {{text}},                  # メッセージ (ブログの本文)
      "date": {{datetime}},                 # 登録日時
      "images": [ {{oid}}, ... ],           # イメージデータの OID [省略可]
      "location": {{location}},             # 緯度・経度 [省略可]
      "near": {{str}},                      # 地理情報 [省略可]
      "xid": [ {{oid}}, ... ],              # 内部使用 OID [省略可]
      "x-###_": {{str}},                    # オプションデータ [省略可]
      ...,                                  # (オプションデータ [省略可])
    }

マルチパートで送る場合は、HTTP リクエストの Content-Type ヘッダフィールド
には、"multipart/form-data" を指定します。
HTTP リクエストのボディには、ブログデータのレコード ID、ブログの本文、
イメージデータ、登録日時、位置情報を、それぞれパート別に記します。
ブログデータのレコード ID を送る際のパートヘッダは、次のようになります。
パートのボディとして、本文のデータを送ります。

    Content-Disposition: form-data; name="rid"
    Content-Type: text/plain

ブログの本文を送る際のパートヘッダは、次のようになります。
パートのボディとして、本文のデータを送ります。

    Content-Disposition: form-data; name="message"
    Content-Type: text/plain

イメージデータを送る際のパートヘッダは、次のようになります。
「ファイル名」にはイメージのファイル名を記述します。
パートのボディとして、イメージデータを送ります。

    Content-Disposition: form-data; name="image"; filename="ファイル名"
    Content-Type: image/jpeg
    (イメージ形式により image/png または image/gif)

登録日時の情報を送る際のパートヘッダは、次のようになります。
パートのボディとして、登録日時 ({{datetime}} 形式) を送ります。

    Content-Disposition: form-data; name="date"
    Content-Type: text/plain

緯度・経度の情報を送る際のパートヘッダは、次のようになります。
パートのボディとして、緯度・経度の値 ({{location}} 形式) を送ります。

    Content-Disposition: form-data; name="location"
    Content-Type: text/plain

ブログの本文とイメージデータを一回のリクエストで両方とも送信するには、
マルチパート形式を用いる必要があります。
JSON 形式では、ブログの本文とイメージデータを一回ずつ分けて送らなければ
なりません。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "category": {{category}},             # カテゴリ種別
      "rid":    {{oid}},                    # ブログデータのレコード ID
      "images": [ {{oid}}, ... ],           # イメージデータの OID
      "mtime": {{datetime}},                # 更新日時
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found


### PUT /v1/blog/{{userid}}/{{category}}/{{oid}}

#### \[解説\]

ブログデータを更新します。
URI の {{userid}} には処理対象のユーザ ID を、{{category}} には更新したい
ブログデータのカテゴリ種別を、{{oid}} には更新したいブログデータの OID 
(登録時のレスポンスデータで "rid" と表されるレコード ID) を、それぞれ指定
します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

リクエストデータは JSON 形式で送る方法とマルチパート形式で送る方法の 2 通り
があります。

JSON 形式で送る場合、HTTP リクエストの Content-Type ヘッダフィールドには、
には "application/json" を指定して、以下のようなデータを送信します。

    {
      "message": {{text}},                  # メッセージ (ブログの本文)
      "date": {{datetime}},                 # 登録日時
      "images": [ {{oid}}, ... ],           # イメージデータの OID [省略可]
      "location": {{location}},             # 緯度・経度 [省略可]
      "near": {{str}},                      # 地理情報 [省略可]
      "xid": [ {{oid}}, ... ],              # 内部使用 OID [省略可]
      "x-###": {{str}},                     # オプションデータ [省略可]
      ...,                                  # (オプションデータ [省略可])
    }

マルチパートで送る場合は、HTTP リクエストの Content-Type ヘッダフィールド
には、"multipart/form-data" を指定します。
HTTP リクエストのボディには、ブログの本文、イメージデータ、登録日時、
位置情報を、それぞれパート別に記します。
ブログの本文を送る際のパートヘッダは、次のようになります。
パートのボディとして、本文のデータを送ります。

    Content-Disposition: form-data; name="message"
    Content-Type: text/plain

イメージデータを送る際のパートヘッダは、次のようになります。
「ファイル名」にはイメージのファイル名を記述します。
パートのボディとして、イメージデータを送ります。

    Content-Disposition: form-data; name="image"; filename="ファイル名"
    Content-Type: image/jpeg
    (イメージ形式により image/png または image/gif)

登録日時の情報を送る際のパートヘッダは、次のようになります。
パートのボディとして、登録日時 ({{datetime}} 形式) を送ります。

    Content-Disposition: form-data; name="date"
    Content-Type: text/plain

緯度・経度の情報を送る際のパートヘッダは、次のようになります。
パートのボディとして、緯度・経度の値 ({{location}} 形式) を送ります。

    Content-Disposition: form-data; name="location"
    Content-Type: text/plain

ブログの本文とイメージデータを一回のリクエストで両方とも送信するには、
マルチパート形式を用いる必要があります。
JSON 形式では、ブログの本文とイメージデータを一回ずつ分けて送らなければ
なりません。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "category": {{category}},             # カテゴリ種別
      "rid": {{oid}},                       # 登録したブログのイメージのレコード ID
      "images": [ {{oid}}, ... ],           # イメージデータのレコード ID
      "mtime": {{datetime}},                # 更新日時
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found


### DELETE /v1/blog/{{userid}}/{{category}}

ブログデータを削除します。
URI の {{userid}} には処理対象のユーザ ID を、{{category}} には削除したい
ブログデータのカテゴリ種別を、それぞれ指定します。

#### \[解説\]

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    [
      {{oid}}, ...                          # 削除するブログデータの OID
    ]

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "category": {{category}},             # カテゴリ種別
      "mtime": {{datetime}},                # 更新日時
      "count": {{int}},                     # 削除したブログデータ件数
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found


### DELETE /v1/blog/{{userid}}/{{category}}/{{oid}}

#### \[解説\]

ブログデータを削除します。
URI の {{userid}} には処理対象のユーザ ID を、{{category}} には削除したい
ブログデータのカテゴリ種別を、{{oid}} には削除したいブログデータの
レコード ID (登録時のレスポンスデータで "rid" と表される値) を、それぞれ
指定します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "category": {{category}},             # カテゴリ種別
      "mtime": {{datetime}},                # 更新日時
      "count": {{int}},                     # 削除したブログデータ件数
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found


### POST /v1/image/{{userid}}/{{category}}

#### \[解説\]

イメージデータを登録します。
URI の {{userid}} には処理対象のユーザ ID を、{{category}} には登録したい
イメージデータのカテゴリ種別を、それぞれ指定します。

#### \[クエリパラメタ\]

リクエストデータをシングルパート形式で送る場合:

    date={{datetime}}                       # 登録日時
    filename={{str}}                        # イメージファイル名
    location={{location}}                   # 緯度・経度 [省略可]
    near={{str}}                            # 地理情報 [省略可]

リクエストデータをマルチパート形式で送る場合、クエリパラメタは不要です。
(詳細は、リクエストデータの項を参照。)

#### \[リクエストデータ\]

リクエストデータはシングルパート形式を用いて送る方法と、マルチパート形式
で送る方法の 2 通りがあります。
シングルパート形式で送る場合は、HTTP リクエストの Content-Type 
ヘッダフィールドには "image/jpeg" (またはイメージ形式によって "image/png",
"image/gif") を指定して、パートのボディにはイメージデータを直接載せます。
イメージファイル名等の付帯情報は、クエリパラメタに記述します。

マルチパートで送る場合は、HTTP リクエストの Content-Type ヘッダフィールド
には、"multipart/form-data" を指定します。

HTTP リクエストのボディには、イメージデータ、登録日時、位置情報、地理情報を、
それぞれパート別に記します。
イメージデータを送る際のパートヘッダは、次のようになります。
「ファイル名」にはイメージのファイル名を記述します。
パートのボディとして、イメージデータを送ります。

    Content-Disposition: form-data; name="image"; filename="ファイル名"
    Content-Type: image/jpeg
    (イメージ形式により image/png または image/gif)

登録日時の情報を送る際のパートヘッダは、次のようになります。
パートのボディとして、登録日時 ({{datetime}} 形式) を送ります。

    Content-Disposition: form-data; name="date"
    Content-Type: text/plain

緯度・経度の情報を送る際のパートヘッダは、次のようになります。
パートのボディとして、緯度・経度の値 ({{location}} 形式) を送ります。

    Content-Disposition: form-data; name="location"
    Content-Type: text/plain

地理情報を送る際のパートヘッダは、次のようになります。
パートのボディとして、地理情報 ({{str}} 形式) を送ります。

    Content-Disposition: form-data; name="near"
    Content-Type: text/plain

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "category": {{category}},             # カテゴリ種別
      "mtime": {{datetime}},                # 更新日時
      "rid": {{oid}},                       # イメージのレコード ID
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden


### GET /v1/image/{{userid}}/{{category}}/{{oid}}

イメージデータを検索し、条件に合致したイメージの生データ (JPEG データ等)
を取得します。
URI の {{userid}} には処理対象のユーザ ID を、{{category}} には取得したい
イメージデータのカテゴリ種別を、{{oid}} にはイメージデータの OID を、
それぞれ指定します。

#### \[解説\]

#### \[クエリパラメタ\]

    size={{int}},{{int}}

イメージの幅と高さを、ピクセル数で指定します。
イメージが指定されたものとは異なるサイズで登録されている場合でも、HP Server
によって自動的にサイズ変更が行われたデータが返ります。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

イメージデータ。

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found


### GET /v1/image/{{userid}}/{{category}}/{{oid}}/img

この API は、"GET /v1/image/{{userid}}/{{category}}/{{oid}}" と同じです。
そちらを参照して下さい。


### GET /v1/image/{{userid}}/{{category}}/{{oid}}/info

#### \[解説\]

イメージデータを検索し、条件に合致したイメージの情報 (緯度・経度、登録日時、
データの大きさ等) を取得します。
URI の {{userid}} には処理対象のユーザ ID を、{{category}} には取得したい
イメージデータのカテゴリ種別を、{{oid}} にはイメージデータの OID を、
それぞれ指定します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "rid": {{oid}},                       # イメージのレコード ID
      "userid": {{userid}},                 # ユーザ ID
      "category": {{category}},             # カテゴリ種別
      "format": {{format}},                 # データ形式
      "size": [ {{int}}, {{int}} ],         # ピクセルサイズ (幅, 高さ)
      "date": {{datetime}},                 # 登録日時
      "filename": {{str}},                  # ファイル名
      "location": {{location}},             # 緯度・経度
      "near": {{str}},                      # 地理情報
      "length": {{int}},                    # ファイルの長さ
      "mtime": {{datetime}},                # 更新日時
      "md5": {{str}},                       # データの MD5 値
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found


### DELETE /v1/image/{{userid}}/{{category}}

#### \[解説\]

イメージデータを削除します。
URI の {{userid}} には処理対象のユーザ ID を、{{category}} には削除したい
イメージデータのカテゴリ種別を、それぞれ指定します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    [
      {{oid}}, ...                          # 削除するイメージデータの OID
    ]

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "category": {{category}},             # カテゴリ種別
      "mtime": {{datetime}},                # 更新日時
      "count": {{int}},                     # 削除したイメージデータ件数
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found
* 406 : Not Acceptable


### DELETE /v1/image/{{userid}}/{{category}}/{{oid}}

#### \[解説\]

イメージデータを削除します。
URI の {{userid}} には処理対象のユーザ ID を、{{category}} には取得したい
イメージデータのカテゴリ種別を、{{oid}} にはイメージデータの OID を、
それぞれ指定します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "category": {{category}},             # カテゴリ種別
      "mtime": {{datetime}},                # 更新日時
      "count": {{int}},                     # 削除したイメージデータ件数
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found
* 406 : Not Acceptable
