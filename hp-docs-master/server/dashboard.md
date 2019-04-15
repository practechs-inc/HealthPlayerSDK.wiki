% REST API for HEALTHPLAYER

<link href="server.css" rel="stylesheet" type="text/css" />
<link href="paraiso.light.css" rel="stylesheet" type="text/css" />

## ダッシュボード表示用API

ダッシュボードを表示するための情報を取得するAPIです

### GET /v1/dashboard


#### [解説]

自分のダッシュボードに表示するための情報を取得します。

次のコレクションを参照します。


* health.user
    * target、profile、gender取得のため
* stat.avg
    * 平均値取得のため
* stat.total
    * 合計値取得のため
* stat.histgram
    * 中央値取得取得のため
* stat.last
    * ヘルスケアデータ全般の更新履歴取得取得のため
* health.data
    * 各種データ取得取得のため
* stat.ranking
    * 歩数ランキング取得


#### [クエリパラメタ]

なし

#### [リクエストデータ]

なし

#### [レスポンスデータ]


<pre>    {
        "status": {{status}},                   # API の実行結果
        "count": {{int}},                       # 本レスポンスデータで返すエントリ件数
        "userid": {{userid}},                   # ユーザID
        "entries":[                             # 各種別毎のデータ
            {
                "stat":[...,],
                "kind": {{kind}},               # 種別
                ...,
            },
            ...
        ]
    }</pre>


種別(kind)によってentriesの内容が変わります。


bodyFatPercentageの場合は次のようになります。
<pre>
            {
                "stat":[
                    {
                        "term":  {{term}},      # 期間
                        "gender": {{gender}},   # 性別
                        "age": {{str}},         # 年齢
                        "median": {{float}},    #
                        "mtime": {{datetime}},  # 更新日付
                        "avg": {{float}},       # 平均値
                        "unit": {{unit}}        # 単位
                    },
                    ...
                ],
                "kind": {{kind}},               # 種別 (bodyFatPercentage)
                "target":{
                    "value":[
                        {{int}},                # 値
                    ],
                    "unit": {{unit}}            # 単位
                }
            },
</pre>




dailyWalkStepsの場合は次のようになります。
<pre>
            {
                "stat":[
                    {
                        "term": {{term}},       # 期間
                        "gender": {{gender}},   # 性別
                        "age": {{str}},         # 年齢
                        "median": {{float}},    #
                        "mtime": {{datetime}},  # 更新日付 [必須]
                        "avg": {{float}},       # 平均値
                        "unit": {{unit}}        # 単位
                    },
                    ...
                ],
                "titles":[                      # ランキング: 表示するのは全国と地域の2つまたは全国のみのひとつ
                     {
                        "area": {{str}},        # 地域
                        "level": {{int}},       # レベル(例: 全国:0, 東京都:1, 東京都 練馬区:2)
                        "rank": {{int}},        # ランキング
                        "score": {{int}},       # 歩数
                        "title": {{str}},       # メッセージ
                        "total": {{int}},       # その地域でランキング集計されたユーザ数
                     },
                     ...
                ],
                "target":{
                    "value":[
                    {{int}},                    # 値
                    ],
                    "unit": {{unit}}            # 単位
                },
                "average":[
                    {
                        "term": {{term}},       # 期間
                        "rank": {{float}},
                        "value": {{float}},
                        "mtime": {{datetime}},  # 更新日付 [必須]
                        "unit": {{unit}}        # 単位
                    },
                    ...,
                ],
                "kind": {{kind}},               # 種別 (dailyWalkSteps)
                "yesterday":{
                    "date": {{datetime}},       # ランキング対象日付
                    "unit": {{unit}},           # 単位
                    "value": {{int}}            # 歩数
                },
                "weekavg":{
                    "thisweek":{
                        "count": {{int}},
                        "unit": {{unit}},       # 単位
                        "value": {{int}}
                    },
                    "lastweek":{
                        "count": {{int}},
                        "unit": {{unit}},       # 単位
                        "value": {{int}}
                    },
                    "twoweek":{
                        "count": {{int}},
                        "unit": {{unit}},       # 単位
                        "value": {{int}}
                    }
                },
                "total":[
                    {
                        "count": {{int}},
                        "term": {{term}},
                        "rank": {{float}},
                        "value": {{int}},
                        "mtime": {{date}},
                        "unit": {{unit}}
                    },
                    .....
                ]
            }
</pre>



currentDailyWalkStepsの場合は次のようになります。

<pre>
            {
                "kind": {{kind}},               # 種別 (currentDailyWalkSteps)
                "currentTitles":[
                     {

                        "area": {{str}},        # 地域
                        "level": {{int}},       # レベル(例: 全国:0, 東京都:1, 東京都 練馬区:2)
                        "rank": {{int}},        # ランキング
                        "score": {{int}},       # 歩数
                        "title": {{str}},       # メッセージ
                        "total": {{int}},       # その地域でランキング集計されたユーザ数
                     },
                     ...
               ]
</pre>

calorieConsumptionの場合は次のようになります。
<pre>
            {
                "stat":[
                    {
                        "term": {{term}},       # 期間
                        "gender": {{gender}},   # 性別
                        "age": {{str}},         # 年齢
                        "median": {{float}},    #
                        "mtime": {{datetime}},  # 更新日付 [必須]
                        "avg": {{float}},       # 平均値
                        "unit": {{unit}}        # 単位
                    },
                    ...
                ],
                "kind": {{kind}},               # 種別 (calorieConsumption)
                "total":[

                    {
                        "count": {{int}},
                        "term": {{term}},
                        "rank": {{float}},
                        "value": {{int}},
                        "mtime": {{date}},
                        "unit": {{unit}}
                    },
                    .....
                ],
                "average":[
                    {
                        "term": {{term}},       # 期間
                        "rank": {{float}},
                        "value": {{float}},
                        "mtime": {{datetime}},  # 更新日付 [必須]
                        "unit": {{unit}}        # 単位
                    },
                    ...,
                ],
                "target":{
                    "value":[
                    {{int}},                    # 値
                    ],
                    "unit": {{unit}}            # 単位
                }
            },
</pre>


weightの場合は次のようになります。
<pre>
            {
                "stat":[
                    {
                        "term": {{term}},       # 期間
                        "gender": {{gender}},   # 性別
                        "age": {{str}},         # 年齢
                        "median": {{float}},    #
                        "mtime": {{datetime}},  # 更新日付 [必須]
                        "avg": {{float}},       # 平均値
                        "unit": {{unit}}        # 単位
                    },
                    ...
                ],
                "kind": {{kind}},               # 種別 (weight)
                "target":{
                    "term": "0",
                    "value":[
                    {{int}},                    # 値
                    ],
                    "unit": {{unit}}            # 単位
                }
            }
</pre>


#### [ステータスコード]

* 200 : OK
* 401 : Unauthorized
    * 認証に失敗した


#### [レスポンス例]

例:

<pre><code class="json">    {
        "status": "OK",
        "hometown": "東京都 豊島区",
        "userid": "8e2c11f2-f8cf-5649-84a5-7b6f6a560a2b",
        "count": 5,
        "entries": [
            {
                "stat": [
                    {
                        "term": "90day",
                        "gender": "FEMALE",
                        "age": "40",
                        "median": 22,
                        "mtime": "2014-09-16T23:01:13.681000",
                        "avg": 22,
                        "unit": "%"
                    },
                    {
                        "term": "7day",
                        "gender": "FEMALE",
                        "age": "40",
                        "median": 20,
                        "mtime": "2014-06-06T23:03:14.786000",
                        "avg": 20,
                        "unit": "%"
                    },
                    {
                        "term": "30day",
                        "gender": "FEMALE",
                        "age": "40",
                        "median": 22,
                        "mtime": "2014-07-11T23:01:45.555000",
                        "avg": 22,
                        "unit": "%"
                    }
                ],
                "kind": "bodyFatPercentage",
                "target": {
                    "unit": "%",
                    "value": [
                        0
                    ]
                }
            },
            {
                "stat": [
                    {
                        "term": "30day",
                        "gender": "FEMALE",
                        "age": "40",
                        "median": 4279.295,
                        "mtime": "2015-07-16T23:05:14.975000",
                        "avg": 4279.295,
                        "unit": "steps/day"
                    },
                    {
                        "term": "90day",
                        "gender": "FEMALE",
                        "age": "40",
                        "median": 4093.2699999999995,
                        "mtime": "2015-07-16T23:05:14.975000",
                        "avg": 4093.2699999999995,
                        "unit": "steps/day"
                    },
                    {
                        "term": "7day",
                        "gender": "FEMALE",
                        "age": "40",
                        "median": 4872.08,
                        "mtime": "2015-07-16T23:05:14.975000",
                        "avg": 4872.08,
                        "unit": "steps/day"
                    }
                ],
                "titles": [
                    {
                        "total": 1,
                        "title": "昨日は東京都 豊島区で1位でした！",
                        "area": "東京都 豊島区",
                        "rank": 1,
                        "score": 2061,
                        "mtime": {
                            "$date": 1437074402663
                        },
                        "level": 2
                    },
                    {
                        "total": 43,
                        "title": "昨日は全国で31位！30位とは19歩差、32位とは35歩差です。",
                        "area": "全国",
                        "rank": 31,
                        "score": 2061,
                        "mtime": {
                            "$date": 1437074402663
                        },
                        "level": 0
                    }
                ],
                "target": {
                    "unit": "steps/day",
                    "value": [
                        8000
                    ]
                },
                "average": [
                    {
                        "term": "7day",
                        "rank": 93.48,
                        "value": 4397.83,
                        "mtime": "2015-07-16T23:00:55.219000",
                        "unit": "steps/day"
                    },
                    {
                        "term": "30day",
                        "rank": 91.3,
                        "value": 3803.14,
                        "mtime": "2015-07-16T23:00:55.219000",
                        "unit": "steps/day"
                    },
                    {
                        "term": "90day",
                        "rank": 86.96,
                        "value": 3803.14,
                        "mtime": "2015-07-16T23:00:55.219000",
                        "unit": "steps/day"
                    }
                ],
                "kind": "dailyWalkSteps",
                "yesterday": {
                    "date": "2015-07-15T15:00:00",
                    "unit": "steps/day",
                    "value": 2061
                },
                "weekavg": {
                    "thisweek": {
                        "count": 0,
                        "unit": "steps/day",
                        "value": 2075.75
                    },
                    "lastweek": {
                        "count": 2,
                        "unit": "steps/day",
                        "value": 4815.14
                    },
                    "twoweek": {
                        "count": 0,
                        "unit": "steps/day",
                        "value": 3100
                    }
                },
                "total": [
                    {
                        "count": 6,
                        "term": "7day",
                        "rank": 94.57,
                        "value": 26387,
                        "mtime": "2015-07-16T23:00:55.219000",
                        "unit": "steps/day"
                    },
                    {
                        "count": 21,
                        "term": "30day",
                        "rank": 94.57,
                        "value": 79866,
                        "mtime": "2015-07-16T23:00:55.219000",
                        "unit": "steps/day"
                    },
                    {
                        "count": 21,
                        "term": "90day",
                        "rank": 93.48,
                        "value": 79866,
                        "mtime": "2015-07-16T23:00:55.219000",
                        "unit": "steps/day"
                    }
                ]
            },
            {
                "stat": [
                    {
                        "term": "90day",
                        "gender": "FEMALE",
                        "age": "40",
                        "median": 1184.105,
                        "mtime": "2015-07-16T23:05:14.975000",
                        "avg": 1184.105,
                        "unit": "kcal/day"
                    },
                    {
                        "term": "30day",
                        "gender": "FEMALE",
                        "age": "40",
                        "median": 1195.08,
                        "mtime": "2015-07-16T23:05:14.975000",
                        "avg": 1195.08,
                        "unit": "kcal/day"
                    },
                    {
                        "term": "7day",
                        "gender": "FEMALE",
                        "age": "40",
                        "median": 1130.2849999999999,
                        "mtime": "2015-07-16T23:05:14.975000",
                        "avg": 1130.2849999999999,
                        "unit": "kcal/day"
                    }
                ],
                "kind": "calorieConsumption",
                "total": [
                    {
                        "count": 7,
                        "term": "7day",
                        "rank": 98.91,
                        "value": 9849.699700000006,
                        "mtime": "2015-07-16T23:00:55.219000",
                        "unit": "kcal/day"
                    },
                    {
                        "count": 22,
                        "term": "30day",
                        "rank": 98.91,
                        "value": 32975.747980000015,
                        "mtime": "2015-07-16T23:00:55.219000",
                        "unit": "kcal/day"
                    },
                    {
                        "count": 22,
                        "term": "90day",
                        "rank": 92.39,
                        "value": 32975.747980000015,
                        "mtime": "2015-07-16T23:00:55.219000",
                        "unit": "kcal/day"
                    }
                ],
                "average": [
                    {
                        "term": "7day",
                        "rank": 98.91,
                        "value": 1407.1,
                        "mtime": "2015-07-16T23:00:55.219000",
                        "unit": "kcal/day"
                    },
                    {
                        "term": "30day",
                        "rank": 98.91,
                        "value": 1498.9,
                        "mtime": "2015-07-16T23:00:55.219000",
                        "unit": "kcal/day"
                    },
                    {
                        "term": "90day",
                        "rank": 98.91,
                        "value": 1498.9,
                        "mtime": "2015-07-16T23:00:55.219000",
                        "unit": "kcal/day"
                    }
                ],
                "target": {
                    "unit": "kcal/day",
                    "value": [
                        0
                    ]
                }
            },
            {
                "stat": [
                    {
                        "term": "30day",
                        "gender": "FEMALE",
                        "age": "40",
                        "median": 54,
                        "mtime": "2014-07-11T23:01:45.555000",
                        "avg": 54,
                        "unit": "kg"
                    },
                    {
                        "term": "90day",
                        "gender": "FEMALE",
                        "age": "40",
                        "median": 54,
                        "mtime": "2014-09-16T23:01:13.681000",
                        "avg": 54,
                        "unit": "kg"
                    },
                    {
                        "term": "7day",
                        "gender": "FEMALE",
                        "age": "40",
                        "median": 31.3,
                        "mtime": "2014-06-06T23:03:14.786000",
                        "avg": 31.3,
                        "unit": "kg"
                    }
                ],
                "kind": "weight",
                "target": {
                    "term": "0",
                    "unit": "kg",
                    "value": [
                        0
                    ]
                }
            },
            {
                "kind": "currentDailyWalkSteps",
                "currentTitles": [
                    {
                        "total": 1,
                        "title": "あなたの歩数は東京都 豊島区で1位でした！",
                        "area": "東京都 豊島区",
                        "rank": 1,
                        "score": 1108,
                        "mtime": "2015-07-17T05:45:09.320000",
                        "level": 2
                    },
                    {
                        "total": 31,
                        "title": "あなたの歩数は全国で23位！22位とは176歩差、24位とは56歩差です。",
                        "area": "全国",
                        "rank": 23,
                        "score": 1108,
                        "mtime": "2015-07-17T05:45:09.320000",
                        "level": 0
                    }
                ]
            }
        ]
    }</code></pre>


<script src="./highlight.pack.js"></script>
<script>hljs.initHighlightingOnLoad();</script>
