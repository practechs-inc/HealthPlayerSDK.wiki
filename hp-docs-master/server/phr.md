% REST API for HEALTHPLAYER

## PHR インポート API

HP Server 以外の PHR (Personal Health Record) サービスのデータをインポート
する機能です。
Fitbit や Jawbone といった、PHR を蓄積しているサービスから、ヘルスケアデータ
をインポートすることができます。


### POST /v1/phr/import/{{fqdn}}

#### \[解説\]

外部のヘルスケアデータをインポートします。
URI の {{fqdn}} には、インポートする外部サービスのドメイン名を指定します。

この API を使用すると、デフォルトで自動インポートを設定します。
パラメータに "term"を指定すると、自動インポート設定と同時に即時インポートを行います。

"term" には、"day", "week", "month" が指定できます。
未指定の場合は即時インポートを行いません。

"kind" には、"dailyWalkSteps", "calorieConsumption", "weight" ,
"bodyFatPercentage" が指定できます。
Jawbone は "dailyWalkSteps"、"calorieConsumption" のみです。

既に連携済みの場合、同じ HEALTHPLAYER ユーザの場合はエラーは返りませんが、
別の HEALTHPLAYER ユーザで連携した場合 409が返ります。(Fitbitのみ)

Fitbitに限り、リクエストデータに"keep_import":0を加えると、Fitbitから通知されるのを解除することができます。
ただし通知のみの解除なので、Fitbit承認済アプリケーションにはHEALTH PLAYERのエントリが残っており、token等も削除されません。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    {
      "kinds":  [ {{str}}, .. ],            # インポートするヘルスケアデータ種別
      "term":   {{str}},                    # インポートするデータの期間
      "oauth_userid": {{str}},              # OAuth ユーザ ID
      "oauth_token":  {{str}},              # OAuth トークン
      "oauth_token_secret": {{str}}         # OAuth 秘密トークン
      "keep_import": {{bool}}               # 通知の解除(省略可、Fitbitのみ)
    }

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "domain": {{fqdn}},                   # 外部サービスのドメイン名
      "userid": {{userid}},                 # ユーザ ID
      "kinds":  [ {{kind}}, .. ],           # インポートしたヘルスケアデータ種別
      "term": {{str}},                      # 期間
      "count": {{int}}                      # インポートしたデータ件数
    }

#### \[ステータスコード\]

* 200 : OK
* 204 : No Content (通知解除に成功した/Fitbitのみ)
* 400 : Bad Request
* 401 : Unauthorized
* 404 : Not Found (tokenとsubscription idの組み合わせが見つからない等の理由で通知解除に失敗した/Fitbitのみ)
* 409 : Already Coordinated with Another User (別の HEALTHPLAYER ユーザで連携した/Fitbitのみ)

#### \[その他(Fitbitの「subscriptionid」について)\]

Fitbitの場合、https://api.fitbit.com/1/user/-/apiSubscriptions/「subscriptionid」.jsonへリクエストが行われる。
今後、新規で subscribe する際には、「HEALTHPLAYER userid」+ phr_idを 「subscription id」 として使用するが、「subscription id」についてこれまで次のような推移があった。

* HP userid (tag:server/deploy/20150206-01 あたりにSubscribeされたパターン)
* phr_userid (tag:server/deploy/20150206-01 以降?～2015年までにSubscribeされたパターン)
* HP userid + phr_userid (2016年よりこの形式になった)

どのパターンでsubscribe/unsubscribeされても対応できるよう、内部的には上記3パターンで成功するまでリクエストするようになっている。
