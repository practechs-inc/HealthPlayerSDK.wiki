% REST API for HEALTHPLAYER

<link href="server.css" rel="stylesheet" type="text/css" />

## [PRIVATE]ユーザ管理 API
ユーザ管理APIで汎用的に使用しない目的のAPI群


### POST /v1/private/auth/regist

#### \[解説\]

新規ユーザを作成する

既存のユーザ作成では、oauthの使用の有無によらず同一シーケンスで実行される。
Windows固有の問題があり既存の処理ではユーザが作成できないため、別APIとして定義する

##### Windows固有の問題
* http://xxx@xxx の形式のURLを処理できない
* HTTP status 302(redirect)を受信した場合に自動的にredirectが行われる

#### \[クエリパラメタ\]

なし

#### \[リクエストデータ\]

	{
		"appid" : {{str}},        # アプリケーションID (省略可　指定を推奨）
		"xapp" : {{str}},         # 補助（appid相当、省略可）
		"xid" : {{str}}           # 補助（appid相当、省略可）
	}
* 各項目で空文字が指定された場合には未指定の場合と同じ挙動
	
#### \[レスポンスデータ\]

	{
		"status": {{status}},        # API の実行結果
		"userid": {{userid}},        # 作成したユーザ ID
		"secret": {{str}},　　　　　　 #　作成したユーザのsecret
		"mtime": {{datetime}}        #作成（更新）日時
	}
#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
      *  認証に失敗した

