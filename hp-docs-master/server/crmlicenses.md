% REST API for HEALTHPLAYER

<link href="server.css" rel="stylesheet" type="text/css" />
<link href="paraiso.light.css" rel="stylesheet" type="text/css" />

## CRMライセンス API

CRM事業者に許可されたライセンスを取得するAPI


### GET /v1/crmlicenses

#### [解説]

ログインしているサービスのライセンスを取得する

#### [クエリパラメタ]

なし

#### [リクエストデータ]

なし

#### [レスポンスデータ]

ライセンス情報

<pre>   
	{
		status: {{status}},        # API の実行結果
		result: {
			permitted : {
				pushnotification : {{bool}},　	# push通知の使用可否
				statistics : {{bool}},			# 統計の使用可否
				downloadpastdata : {{int}},		# 過去データCSVの保持月数
				disclosetome : {{bool}}			# abbrevコードによるデータ開示の可否
			}
		}
	}
</pre>

#### [ステータスコード]

* 200 : OK
* 400 : Bad Request
    * その他エラー
* 401 : Unauthorized
    * 認証に失敗した



