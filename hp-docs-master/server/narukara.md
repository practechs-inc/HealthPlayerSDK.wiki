% REST API for HEALTHPLAYER

<link href="server.css" rel="stylesheet" type="text/css" />

## 健康Q&A

ユーザに興味を持たれそうな健康に関する質問をなるカラサイトから取得し提供する仕組み。

バッチ処理で事前にデータ取得及びリコメンドを行い、WebAPIで経由で質問内容を返す。

### GET /narukara/v1/list

#### \[解説\]

健康Q&Aの画面表示で使用される。

本APIへアクセスしたユーザへリコメンドされた質問を返す。

アクセスしたユーザへのリコメンドのデータが作成されていれば、次のように処理される。

* db.narukara.pushから(ログイン中の)ユーザへリコメンドされている質問のリストを取得
* 得られたリストをキーにdb.narukara.listを検索しその結果をレスポンスとして返す


アクセスしたユーザへのリコメンドのデータが作成されていなければnarukara.listからランダムに抽出されたデータを返す。

尚、リコメンドのデータについて、下記条件に該当するユーザは、narukara.pushにリコメンドの情報がない 

* ユーザ作成後まだバッチが起動されていない
    + 現状の運用では毎日4:00にバッチが実行される(後述)
* ヘルスケアのユーザではない
    + cred.oauth.appidがhp-で始まらない、またはcred.oauth.appidがない
        - 新しいユーザはnarukara.pushにデータを持たない。
          ただし、過去のデータには、ヘルスケアのユーザでなくてもnarukara.pushにデータを持つものもいる。これは、改修作業時、データ作成後に「ヘルスケアのユーザではない場合はリコメンドしない」という処理を入れたからである。これらユーザのデータは過去リコメンドされたデータを持ち続けるが、リコメンド対象外のため以降更新されない。
* narukara.pushにリコメンドの情報がないユーザが健康Q&Aを閲覧する際、表示される質問は「ランダム」となる
    + 男性であっても女性系の質問が表示されるなど、性別など考慮せず「ランダム」な表示となる

尚、仕組み上、/v1/outh/loginで認証が通ったユーザは本APIにアクセスでき、健康Q&Aの内容が表示される。したがって、ヘルスケアのユーザでない場合でも、アクセスすることで質問が表示される。新しいユーザであれば「ランダム」なもの、古いユーザなら以前リコメンドされたものとなる。

limitパラメータを設定することで表示件数を制御する。指定されない場合は10件のデータが返される。

これらの処理はhandle_list()で行われる。


本APIは/html/narukara.htmlにリクエストした際/hp_src/server/templates/narukara.js経由でアクセスされる。



#### \[クエリパラメタ\]

##### limit

表示する件数を制御する

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
        "count": 10,
        "entries":[
        {
            "account":{
                "icon": {{uri}},
                "generation": {{str}},
                "best_answered": {{str}},
                "created_at": {{datetime}},
                "job_confirm_status": {{str}},
                "modified_at": {{datetime}},
                "linked_site_userid": {{str}}
                "departments": {{str}},
                "sex": {{str}},
                "answered": {{str}},
                "job": {{str}},
                "job_departments":[
                    ],
                "job_confirmed": {{str}},
                "job_confirm_required": {{str}},
                "linked_site_id": {{str}},
                "nickname": "kozy",
                "id": {{str}},
                "birth_year": {{str}}
                },
            "linked_site_id": {{str}},
            "fetch_time": {{float}},
            "access_count": {{str}},
            "title": {{str}},
            "question": {{str}},
            "created_at": {{datetime}},
            "qatype_id": {{str}},
            "modified_at": {{datetime}},
            "answer_count": {{str}},
            "id": {{str}},
            "comment_count": {{str}},
            "invalid": {{str}},
            "closed": {{str}},
            "category_icon": {{uri}},
            "remaining_days": {{str}},
            "_id":{
                "$oid": {{oid}}
                },
            "best_answer":{
                "account":{
                    "icon":  {{uri}},
                    "generation": {{str}},
                    "best_answered": {{str}},
                    "created_at": {{datetime}},
                    "job_confirm_status": {{str}},
                    "modified_at": {{datetime}},
                    "linked_site_userid": {{str}},
                    "departments": {{str}},
                    "sex": {[str}},
                    "answered": {{str}},
                    "job": {{str}},
                    "job_departments":[
                        {"job_department":{
                                "name": {{str}},
                                "departments": "1" }
                         }, 
                        ...
                        ],
                    "job_confirmed": {{str}},
                    "job_confirm_required": {{str}},
                    "linked_site_id": {{str}},
                    "nickname": {{str}},
                    "id": {{str}},
                    "birth_year": {{str}},
                    },
                "created_at": {[datetime}},
                "modified_at":  {[datetime}},
                "invalid":{{str}},
                "id": {{str}},
                "answer_type":{{str}},
                "answer": {{str}},
                "linked_site_id":{{str}},
                "posted_at": {{str}},
                "question_id": {{str}},
                },
            "posted_at": {{str}},
            "tags":[
                {
                    "tag":{
                        "id": {{str}},
                        "name":  {{str}},
                        "tagtype": {{str}},
                        }
                    },
                    ...,
                ]
            }
        }
    }



#### \[ステータスコード\]

* 200 : OK
* 401 : Unauthorized
      *  認証に失敗した



### GET /narukara/v1/detail/[qid]

#### \[解説\]

健康Q&Aの画面表示で使用される。

質問ID[qid]の詳細を返す。

質問ID[qid]はなるカラのサイトの質問のIDと一致している。なるカラのサイトで該当する質問を閲覧する場合次のようなURLとなる。

    https://narukara.com/question/[qid]

質問ID[qid]が存在しない場合、及び本APIにアクセスしたアカウントにその質問がリコメンドされていない場合、次のような空のデータが返される。このときのステータスコードは200: OKである。

    {
      "count": 0,
      "entries":[
      ]
    }

質問の詳細はnarukara.detailに格納されている。これはapp_narukara.py で引数fetchが指定され実行されたタイミングで作成される。

本APIにアクセスすると、narukara.historyに閲覧した質問として記録される。

narukara.historyのデータは削除されないので、永遠に増え続ける。

これらの処理はhandle_detail()で行われる。


本APIは/html/narukara_detail.html?id=[qid]にリクエストした際/hp_src/server/templates/narukara.js経由でアクセスされる。

#### \[クエリパラメタ\]

なし

#### \[リクエストデータ\]

なし。

#### \[レスポンスデータ\]

    {
    "count": {{int}},
    "entries":[
        {
            "account":{
                "icon": {{uri}},
                "generation": {{str}},
                "best_answered": {{str}},
                "created_at": {{datetime}},
                "job_confirm_status": {{str}},
                "modified_at": {{datetime}},
                "linked_site_userid": {{str}},
                "departments": {{str}},
                "sex": {{str}},
                "answered": {{str}},
                "job": {{str}},
                "job_departments":[
                    ],
                "job_confirmed": {{str}},
                "job_confirm_required": {{str}},
                "linked_site_id": {{str}},
                "nickname": {{str}},
                "id": {{str}},
                "birth_year": {{str}}
                },
            "linked_site_id":{{str}},
            "child_articles":[
                {
                    "child_article":{
                        "answer":{
                            "account":{
                                "icon": {{uri}},
                                "generation": {{str}},
                                "best_answered": {{str}},
                                "created_at": {{datetime}},
                                "job_confirm_status": {{str}},
                                "modified_at": {{datetime}},
                                "linked_site_userid": {{str}},
                                "departments": {{str}},
                                "sex":{{str}},
                                "answered": {{str}},
                                "job": {{str}},
                                "job_departments":[
                                    {
                                        "job_department":{
                                            "name": {{str}},
                                            "departments": {{str}}
                                            }
                                        },
                                    ... 
                                    ],
                                "job_confirmed": {{str}},
                                "job_confirm_required": {{str}},
                                "linked_site_id": {{str}},
                                "nickname": {{str}},
                                "id": {{str}},
                                "birth_year": {{str}}
                                },
                            "created_at": {{datetime}},
                            "modified_at": {{datetime}},
                            "invalid": {{str}},
                            "id": {{str}},
                            "answer_type": {{str}},
                            "answer": {{str}},
                            "linked_site_id": {{str}},
                            "posted_at": {{datetime}},
                            "question_id": {{str}}
                            }
                        }
                    },
                ...
                ],
            "access_count": {{str}},
            "title": {{str}},
            "question": {{str}},
            "created_at": {{datetime}},
            "qatype_id": {{str}},
            "modified_at": {{datetime}},
            "answer_count": {{str}},
            "id": {{str}},
            "fetch_time": {{float}},
            "comment_count": {{str}},
            "invalid": {{str}},
            "closed": {{str}},
            "category_icon": {{uri}},
            "remaining_days": {{str}},
            "_id":{
                "$oid": {{oid}}
                },
            "best_answer":{
                "account":{
                    "icon": {{uri}},
                    "generation": {{str}},
                    "best_answered": {{str}},
                    "created_at": {{datetime}},
                    "job_confirm_status": {{str}},
                    "modified_at": {{datetime}},
                    "linked_site_userid": {{str}},
                    "departments": {{str}},
                    "sex": {{str}},
                    "answered": {{str}},
                    "job": "1",
                    "job_departments":[{"job_department":{"name": {{str}}, "departments": {{str}} }, ... ],
                                       "job_confirmed": {{str}},
                                       "job_confirm_required": {{str}},
                                       "linked_site_id": {{str}},
                                       "nickname": {{str}},
                                       "id": {{str}},
                                       "birth_year": {{str}}
                                       },
                    "created_at": {{str}},
                    "modified_at": {{str}},
                    "invalid": {{str}},
                    "id": {{str}},
                    "answer_type": {{str}},
                    "answer": {{str}},
                    "linked_site_id": {{str}},
                    "posted_at": {{datetime}},
                    "question_id": {{str}}
                    },
                "posted_at": {{datetime}},
                "tags":[
                    {
                        "tag":{
                            "id": {{str}},
                            "name": {{str}},
                            "tagtype":{{str}}
                            }
                        },
                    ...
                    ]
                }
            ]
        }

#### \[ステータスコード\]

* 200 : OK
* 401 : Unauthorized
      *  認証に失敗した



### その他(バッチ機能について)

本APIは、HEALTHPLAYERアプリのWebViewでなるカラ( https://narukara.com/ )の質問事項を表示するために使用する。

質問内容はHEALTHPLAYERアプリを使用しているユーザに興味を持たれそうなものをリコメンドし表示することになっている。

本APIはapp_narukara.pyで実装されているが、リコメンドや質問情報取得はバッチ処理され、これもapp_narukara.pyで実装されている。

つまり、app_narukara.pyはWebAPIを提供すると同時にバッチとしても稼働するプログラムである。

     app_narukara.py [-d] [-q|-v] [fetch] [push] [localfetch]

    "fetch" : なるカラサイトよりデータの取得を行う

    "push"  : データの推薦を実行する

    "localfetch" : ローカルに置かれたXMLよりデータの取得を行う

    "-d" : fetchの際データをdev.narukara.com から取得し、指定がないと本番サーバから取得する
           尚、なるカラのサイトではアクセス制限を行っておりnarukara.com へはapp01.healthplaeyr.netからのみアクセスできる
           dev.narukara.comへは dev01.healthplaeyr.net及び srapc3210.sra.co.jp からのみアクセスできる
    "-v" : データ取得のトレース情報を表示する
    "-q" : 全てのトレース情報を表示しない

通常は、"fetch" と "push" の両方を指定する。

現在の運用において、app_narukara.pyはmdb03上で毎日04:00に次のように起動されている。

    0 4  *  *  * root /var/www/apps/app_narukara.py fetch push

バッチとして起動されると、下記のタイミング・内容でsyslogへログを出力する

* 開始時 : main start : target-date=[時刻]
* 終了時 : main end : target-date=[時刻]
* 起動時引数指定なし : error : len(args) == 0 at [時刻]
* 起動中エラー発生 : error : [エラーの内容] at [時刻]

#### \[fetch\]

fetchが指定されると、なるカラのサイトからhttplib モジュールで XML 形式のデータを取得し、それを変換してnarukara.listに質問のリストを、narukara.detailに各質問の詳細を格納する。

格納の際は、まだ蓄えられていない質問のみを格納する。

なるカラからの質問には回答受付中及び回答受け付け終了のステータスがあるが、双方とも特に区別なく取得する。

質問はmongodbに格納され続け、特に削除されることはない。

これらの処理はupdate_data()及びupdate_data()から呼び出されるsave_data()で行われる。

update_data()は下記のタイミング・内容でsyslogへログを出力する

* 開始時 : fetch list pages from narukara start : [時刻]
* 終了時 : fetch list pages from narukara end : [時刻]

save_dataは下記のタイミング・内容でsyslogへログを出力する

* 開始時 : save_data start : : [時刻]
* 終了時 : save_data  end : [時刻]


#### \[push\]

pushが指定されると、各ユーザにあった質問内容をリコメンドしnarukara.pushへ格納する。


主な処理はupdate_push()、スコアの計算はget_score()で処理が行われる。

get_score()では記事の情報とユーザのプロフィール情報、既読情報を利用して、記事のスコア値を計算している。

get_score()ではまた、

* 自分と違う性別の質問を表示しないために

    + 性別が"MALE"(男性)なら質問のカテゴリが1: [妊娠・出産・子ども] 3: [婦人科・女性の病気]のスコアを0にする

    + 性別が"FAMALE"(女性)なら 4 : [薄毛・体臭・ED] 9: [男性の悩み]のスコアを0にする

* すでに閲覧済の質問はリコメンドしない

といった処理も行われる。

スコアの計算については足し算で計算する方法を採用。実装者に意図を確認したところ、

    引き算や掛け算の方法も考えられるが、掛け算だと差が大きくなるので単純な足し算にした

とのこと。これはアドホックなもので特に教科書的な方法ではない。

update_push()では、同じスコアのものがあればランダムに選択した一つだけ使用し残りはリストから削除する処理もある。

update_push()は下記のタイミング・内容でsyslogへログを出力する

* 開始時 : update_push collections for narukara start : [時刻]
* 終了時 : update_push collections for narukara end : [時刻]

#### \[localfetch\]

localfetchが指定されると、なるカラのサイトと通信せず、ローカルに置かれたXMLファイルを読み込む

ディレクトリは内部の下記変数によって定義されている

    list_xml_path   : https://narukara.com/eapi/v1/q/list.xml のレスポンスを配置
    detail_xml_path : https://narukara.com/eapi/v1/q/%s/detail.xmlのレスポンスを配置

XMLファイルの形式はなるカラのサイトから送信されたレスポンスをそのまま保存したものとなる。

localfetchはなるカラ改修の際、前もってデータを作成するため用意されたものである。今後使用されるケースはないと思われる。

