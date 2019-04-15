% REST API for HEALTHPLAYER

## ユーザ情報管理 API

エンドユーザが、自身のユーザ情報を管理する機能です。
エンドユーザは HP Server に、自身の性別、生年月日、身長、体重などの情報を
登録することができます。
これらの情報を利用することで、継続的に基礎代謝や運動量の計測に役立てること
を想定しています。
また、ユーザは目標値や実施期間を設定することができ、ユーザの目標と、それに
対する進捗を把握することができます。

現在のところ、目標として設定することが可能なデータは、下記の通りです。

* 体重
* 体脂肪率
* 消費カロリー
* 歩数


### GET /v1/user

#### \[解説\]

エンドユーザが、自身のユーザ情報を一式すべて取得します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "profile":                            # プロファイル情報
      {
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

#### \[ステータスコード\]

* 200 : OK
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found
* 500 : Internal Error


### GET /v1/user/profile

#### \[解説\]

エンドユーザが、自身のユーザ情報のうち、プロファイル情報を取得します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "profile":                            # プロファイル情報
      {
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
    }

#### \[ステータスコード\]

* 200 : OK
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found
* 500 : Internal Error


### GET /v1/user/target

#### \[解説\]

エンドユーザが、自身のユーザ情報のうち、目標情報を取得します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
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
          "term": {{term}},                 # 期間
          "until": {{datetime}},            # 目標日時 [省略可]
        },
        "mtime": {{datetime}},              # 更新日時
      }
    }

#### \[ステータスコード\]

* 200 : OK
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found
* 500 : Internal Error


### PUT /v1/user

#### \[解説\]

エンドユーザが、自身のユーザ情報すべて一式 (プロファイル情報、目標情報) 
を更新するために使用します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    {
      "profile":                            # プロファイル情報
      {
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

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "mtime": {{datetime}},                # 更新日時
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found
* 500 : Internal Error


### PUT /v1/user/profile

#### \[解説\]

エンドユーザが、自身のプロファイル情報を更新するために使用します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    {
      "profile":                            # プロファイル情報
      {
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
      }
    }

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "mtime": {{datetime}},                # 更新日時
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found
* 500 : Internal Error


### PUT /v1/user/target

#### \[解説\]

エンドユーザが、自身の目標情報を更新するために使用します。

#### \[クエリパラメタ\]

なし。

#### \[リクエストデータ\]

    {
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
      }
    }

#### \[レスポンスデータ\]

    {
      "status": {{status}},                 # API の実行結果
      "userid": {{userid}},                 # ユーザ ID
      "mtime": {{datetime}},                # 更新日時
    }

#### \[ステータスコード\]

* 200 : OK
* 400 : Bad Request
* 401 : Unauthorized
* 403 : Forbidden
* 404 : Not Found
* 500 : Internal Error
