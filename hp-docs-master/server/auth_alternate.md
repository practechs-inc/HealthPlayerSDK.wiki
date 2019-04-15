% REST API for HEALTHPLAYER

<link href="server.css" rel="stylesheet" type="text/css" />

# 代替ID管理 API
代替IDに関する以下の機能を提供する
1. 代替IDの登録
1. 代替IDN登録解除
1. 代替ID情報の取得
1. 代替IDによるログイン
1. PIN(暗証番号)のリセット
1. PIN(暗証番号)の更新

代替IDはHPユーザを一意に特定する
PINと併用することで　ID/Passwordのような認証機能として使用することを想定する
代替IDはシステム内部ではハッシュ化され管理されている

---
## 代替IDの登録
### POST /v1/auth/alternate

#### \[解説\]

代替IDを登録する

#### \[クエリパラメタ\]

なし

#### \[リクエストデータ\]

    {
        "id" : {{str}},      # 外部ID
        "salt" : {{str}},    # 追加キー
        "pin" : {{str}},     # 暗証番号（optional)
        "name" : {{str}},    # 名称
    }

#### \[レスポンスデータ\]

	{
		"status" : "OK",
		"userid" : {{userid}},
		"id" : {{oid}}
	}

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
  * リクエストデータが不正
  * 既存IDの場合にPIN設定が違う
* 401 : Unauthorized
	*  認証に失敗した
* 409 : Forbidden
	* 既存IDの場合に、自分のリソースではない
---
## 代替IDの登録解除
### DELETE /v1/auth/alternate
### DELETE /v1/auth/alternate/<rid>
#### \[解説\]

代替IDを登録解除する

#### \[クエリパラメタ\]

    id : 削除するID(rid指定する場合には不要)

#### \[リクエストデータ\]

なし

#### \[レスポンスデータ\]

	{
		"status" : "OK"
	}

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
	*  認証に失敗した
* 404 : Not Found
  * 指定したridの代替IDが未登録
  * 指定したidの代替IDが未登録
* 409 : Forbidden
	* 自分のリソースではない
---
## 代替IDの取得
### GET /v1/auth/alternate
#### \[解説\]

ログインユーザの代替ID情報の一覧を取得する

#### \[クエリパラメタ\]

なし

#### \[リクエストデータ\]

なし

#### \[レスポンスデータ\]

	{
      "status" : "OK",                # 処理結果
      ”userid" : {{userid}},          # ユーザID
      "count" : {{int}},              # entries数
      "entries" : [
        {
          "rid" : {{rid}},            # 代替IDのオブジェクトID
          "ctime" : {{datetime}},     # 代替IDの登録日時
          "name" : {{str}},           # 代替IDの名称
          "status" : {{str}}          #　代替IDの状態
        },
        ...
      ]
	}

* 代替IDの状態について
  * available 有効
  * unavailable　無効（16/05/19時点では未使用）
  * suspend　一時的に無効（16/05/19時点では未使用）
  * pinreset PINがリセットされている

#### \[ステータスコード\]

* 200 : OK
* 401 : Unauthorized
	*  認証に失敗した

### GET /v1/autth/alternate/info
#### \[解説\]

指定したIDの代替ID情報を取得する
このAPIはログイン状態に依らず使用可能

#### \[クエリパラメタ\]

    id : ID

#### \[リクエストデータ\]

なし

#### \[レスポンスデータ\]

	{
      "status" : "OK",                 # 処理結果
      "ispininclude" : {{bool}},       # PINを含む代替IDか否か
      "status" : {{str}},              # 代替IDの状態
	}

* 代替IDの状態について
  * available 有効
  * unavailable　無効（16/05/19時点では未使用）
  * suspend　一時的に無効（16/05/19時点では未使用）
  * pinreset PINがリセットされている

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
  * パラメータが不正
* 401 : Unauthorized
	*  認証に失敗した
* 404 : Not Found
  * 指定のIDの代替IDが未登録
---
## 代替IDによるログイン
### POST　/v1/auth/alternalte/login

#### \[解説\]

代替IDを使用してログインを行う

#### \[クエリパラメタ\]

なし

#### \[リクエストデータ\]

	{
      "id" : {{str}}    # 外部ID
      "salt": {{str}}   # 追加キー（今回は0000で固定とする）
      "pin" : {{str}}   # PIN(optional)
	}

#### \[レスポンスデータ\]

	{
	  "status": {{status}},                 # API の実行結果
	  "userid": {{userid}},                 # ユーザ ID
	  "secret" : {{str}}, 					# ユーザのsecret
	  "scope": [ {{scope}}, ... ],          # 割り当て済みの scope
	  "cookies": [                          # 使用可能なクッキー
		{
		  "name": {{str}},
		  "value": {{str}},
		  "_domain_": {{str}},
		  "_path_": {{str}},
		  "_expire_": {{str}}
		}, ...
	  ]
	}

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
  * リクエストデータが不正
* 401 : Unauthorized
  *  認証に失敗した
---
## PIN(暗証番号)のリセット
### PUT /v1/auth/alternate/pinreset
#### \[解説\]

指定したユーザの代替IDのPINをリセットする
このAPIは例外的にサービスが開示されたユーザのPINをリセットすることを許容する

#### \[クエリパラメタ\]

なし

#### \[リクエストデータ\]

    {
        "userid" : {{userid}}   # 対象のユーザID
    }

#### \[レスポンスデータ\]

	{
      "status" : "OK",
      "userid" : {{userid}},      # ユーザID
      "count" : {{int}}           # リセットした代替ID数
	}

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
	*  認証に失敗した
* 403 : Forbidden
  * 権限がない
---
## PIN(暗証番号)の更新
### PUT /v1/auth/alternate/pinupdate
#### \[解説\]

指定したIDの代替IDのPINを設定する

#### \[クエリパラメタ\]

なし

#### \[リクエストデータ\]

    {
        "id" : {{str}}   # ID
        "salt" : {{str}} # salt
        "pin" : {{str}}  # 設定するPIN
    }

#### \[レスポンスデータ\]

    {
        "status" : "OK",
        "id" : {{oid}},             # 更新した代替IDのオブジェクトID
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
  * パラメータが不正
* 403 : Forbidden
  * 許可されない（PINを含まない代替IDにPINを設定するなど）
* 404 : Not Found
  * 代替IDが未登録
