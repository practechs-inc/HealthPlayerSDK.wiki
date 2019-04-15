% REST API for HEALTHPLAYER

## ユーザ移動情報参照 API

ユーザの移動情報を参照する機能です。
ある期間 (7日間、30日間または 90日間) における、ユーザの移動地域と歩数
を参照することができます。


### GET /v1/location

#### \[解説\]

#### \[クエリパラメタ\]

    term={7day|30day|90day}                 # 期間 (7日、30日、90日間)
                                            # デフォルトは "90day"

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "class": {{class}},                   # クラス
      "kind": {{kind}},                     # 種別 [省略可]
      "category": {{category}},             # カテゴリ [省略可]
      "count": {{int}},                     # 本レスポンスデータで返すエントリ件数
      "entries":                            # 移動情報エントリ
      [
        {
          "op": {C|U|D},                    # "C": 登録、"U": 更新、"D": 削除
          "rid": {{oid}},                   # 移動情報の OID
          "mtime": {{datetime}},            # 更新日時
        },
        ....                                # エントリ件数分だけ繰り返し
      ],
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
