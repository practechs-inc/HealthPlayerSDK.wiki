% REST API for HEALTHPLAYER

<link href="server.css" rel="stylesheet" type="text/css" />
<link href="paraiso.light.css" rel="stylesheet" type="text/css" />

## ランキング対象エリア設定 API

ランキングの対象となるエリアを設定するために、次のREST APIを用意します。



* <a href="./hometown.html#get_v1_hometown_candidate">[ランキング対象エリア候補取得] GET /v1/hometown/candidate</a>
ランキング対象エリアに設定できる候補を返します

* <a href="./hometown.html#put_v1_hometown">[ランキング対象エリア設定]:PUT /v1/hometown</a>
ランキング対象となるエリアを設定します



## コレクション

ランキングの対象となるエリアはuserコレクションのprofile.homewotnで設定されます。
新規ユーザはprofile.homewotnを持ちません。
ユーザが<a href="./hometown.html#put_v1_hometown">ランキング対象エリア設定API</a>を実行することで初めて設定されます。
尚、本API実装前に存在するユーザについては、各ユーザの直近の位置情報をもとにprofile.homewotnを別途設定します。

* userコレクション
<pre>
    {
    "profile" : {
    "hometown":{{str}},                 # ランキング対象となるエリア
    "gender": {{gender}},               # 性別 [省略可]
    "birthday":                         # 誕生日 [省略可]
    {
      "year": {{int}},                  # 年
      "month": {{int}},                 # 月 [省略可]
      "day": {{int}},                   # 日 [省略可]
    },
    "height":                           # 身長 [省略可]
    {
      "value": [ {{float}} ],           # 値
      "unit": {{unit}},                 # "value" の単位
    },
    "weight":                           # 体重 [省略可]
    {
      "value": [ {{float}} ],           # 値
      "unit": {{unit}},                 # "value" の単位
    },
    "usefor":                           # 使用目的 [省略可]
    {
      "diet": {{bool}},                 # ダイエットに使用 [省略可]
      "healthy": {{bool}},              # 健康増進に使用 [省略可]
      "care": {{bool}},                 # 体調管理全般に使用 [省略可]
      "blood": {{bool}},                # 血圧管理に使用 [省略可]
      "period": {{bool}},               # 基礎体温・生理日管理に使用 [省略可]
      "medical": {{bool}},              # 疾病状態の改善に使用 [省略可]
    },
    "mtime": {{datetime}},              # 更新日時
  }
  "target":                             # 目標情報
  {
    "weight":                           # 体重 [省略可]
    {
      "value": [ {{float}}, ... ],      # 値
      "unit": {{unit}},                 # "value" の単位
      "term": {{term}},                 # 期間 [省略可]
      "until": {{datetime}} ,           # 目標日時 [省略可]
    },
    "bodyFatPercentage":                # 体脂肪率 [省略可]
    {
      "value": [ {{float}}, ... ],      # 値
      "unit": {{unit}},                 # "value" の単位
      "term": {{term}},                 # 期間 [省略可]
      "until": {{datetime}},            # 目標日時 [省略可]
    },
    "calorieConsumption":               # 消費カロリー [省略可]
    {
      "value": [ {{float}}, ... ],      # 値
      "unit": {{unit}},                 # "value" の単位
      "term": {{term}},                 # 期間 [省略可]
      "until": {{datetime}},            # 目標日時 [省略可]
    },
    "dailyWalkSteps":                   # 1日の歩数 [省略可]
    {
      "value": [ {{float}}, ... ],      # 値
      "unit": {{unit}},                 # "value" の単位
      "term": {{term}},                 # 期間 [省略可]
      "until": {{datetime}},            # 目標日時 [省略可]
    },
    "mtime": {{datetime}},              # 更新日時
  },
  "public_info":                        # ユーザーの公開情報
  {
    "name": {{str}},                    # ニックネーム [省略可]
    "title": {{str}},                   # 表示名 [省略可]
    "icon": {{str}},                    # アイコンの URL [省略可]
    "type": {{usertype}},               # ユーザー種別 [省略可]
    "mtime": {{datetime}}               # 更新日時
  }
 }
</pre>


## 処理シーケンス

次のようにREST APIが呼ばれることを想定しています。

<p>
<a href="message-sequence-native-large.png">
<img src="message-sequence-native.png" alt="処理シーケンス" />
</a>
<br>
(図をクリックすると、拡大表示されます。)
</p>



### GET /v1/hometown/candidate


#### [解説]

本日含めて3日分（仮）の位置情報（市区町村レベル）を取得します。



#### [クエリパラメタ]

なし

#### [リクエストデータ]

なし

#### [レスポンスデータ]

<pre>    {
      "status": {{status}},               # API の実行結果
      "count": {{int}},                   # 得られたエリア(市区町村レベル)の件数
      "hometown":[{{str}}, ...]           # 得られたエリア(市区町村レベル)
    }</pre>

エリア未設定の場合はcount:0、hometown:[]となります。

#### [ステータスコード]

* 200 : OK
* 401 : Unauthorized
    * 認証に失敗した







### PUT /v1/hometown


#### [解説]

ランキング対象となるエリアを設定します

#### [クエリパラメタ]

なし

#### [リクエストデータ]

<pre>    {
         "hometown":{{str}}               # ランキング対象となるエリア
    }</pre>


ランキング対象となるエリアについて、GET /v1/hometown/candidateで得られたエリアのみ指定できます。

但し、日またぎを考慮し、本日含めて4日分（仮）の位置情報が指定可能です。



#### [レスポンスデータ]

<pre>    {
      status: {{status}},               # API の実行結果
      "mtime": {{datetime}}             # 更新日時
    }</pre>



#### [ステータスコード]

* 200 : OK
* 400 : Bad Request
    * クエリパラメタに文字列以外を指定した
    * クエリパラメタのキーにhometown以外を指定した
    * ランキング対象に設定できないエリアが指定された
* 401 : Unauthorized
    * 認証に失敗した



