% REST API for HEALTHPLAYER

<link href="server.css" rel="stylesheet" type="text/css" />
<link href="paraiso.light.css" rel="stylesheet" type="text/css" />

## メッセージ API

お知らせ・見守りサービスなどで使うメッセージのやりとりのために、次のREST APIを用意します。
(今回実装する対象には○、実装しないAPIには×をつけました)


* <a href="./message.html#get_v1_message_[from|to]">○[メッセージ取得]:GET /v1/message/[from|to]</a>
* <a href="./message.html#get_v1_message_[from|to]_oid">×[メッセージ取得]:GET /v1/message/[from|to]/{{oid}}</a>
* <a href="./message.html#get_v1_message_existsunread">○[未読メッセージ確認]:GET /v1/message/existsunread</a>
* <a href="./message.html#post_v1_message">×[メッセージ登録]:POST /v1/message</a>
更新するメッセージの更新情報をリクエストで送信する
複数のメッセージを更新可能
* <a href="./message.html#put_v1_message">○[メッセージ更新]:PUT /v1/message</a>
既読フラグ更新等で用いる
* <a href="./message.html#delete_v1_message_[from|to]">×[メッセージ削除]:DELETE /v1/message/[from|to]/{{oid}}</a>
リクエストデータでoidを複数指定可能



メッセージの登録について、将来的にはメッセージ送信を行うための管理画面(Web)よりメッセージ登録REST APIを用いて行うことになります。
しかし、当面はfeed同様直接スクリプトやRockMongo等で直接mongodbを操作する想定です。

一般ユーザがメッセージ送信できることを防ぐため、事業者及び運営のみがこのREST APIを使用できるよう制限をかけます。

送信されるメッセージの文字数は管理画面及びREST APIで128文字に制限します。
尚、見守りサービスの処理を行うバッチは、メッセージ登録REST APIを使わず、直接mongodbを操作する想定です。

クライアントアプリは未読メッセージ確認REST APIで未読メッセージの有無を確認し、未読メッセージがあればメッセージ表示を行います。

メッセージ削除は事業者及び運営のみが実行できることを想定しています。

メッセージの取得はアプリまたは管理画面(web)が行う想定です。クライアント側ではメッセージ表示を行うアプリがSDK経由でREST APIを叩く処理を実装することになります。

メッセージが取得されたら未読フラグを設定します。設定にはSDK経由でメッセージ更新のREST APIを使います。

これらAPIは他のAPI同様、事前に認証を行った状態でアクセスされます。

認証されたユーザが各処理の対象となります。任意のユーザを指定することはできません。


## 全体像

<p>
<a href="big-picture-view_nativeapp-large.png">
<img src="big-picture-view_nativeapp.png" alt="全体像" />
</a>
<br>
(図をクリックすると、拡大表示されます。)
</p>


## コレクション

メッセージはメッセージコレクションで次のように管理されます。

* メッセージコレクション
<pre>   {
    "priority":{{int}},                # メッセージ重要度 [必須] (1:重要, 2:少し重要, 3:普通)
    "category":{{message_category}},   # メッセージ種別 [必須]
    "from":{{userid}},                 # 発信者 [必須]
    "to":{{userid}},                   # 受信者 [toまたはgrouptoのいづれか必須]
    "groupto":[{{str}}, ...,]          # 受信者グループ(一斉送信用) [toまたはgrouptoのいづれか必須]
    "message":{{string}},              # お知らせメッセージ本体 (改行可, UTF-8, as is で格納(html タグもそのまま)) [必須]
    "notification":{{bool}},           # notification 要否 [必須]
    "date":{{datetime}},               # 発行日付(配信予定日) [必須]
    "unread":{{bool}},                 # 未読フラグ [必須]
    "url":{{url}},                     # メッセージ詳細用URL  [省略可]
    "images":                          # 画像 [省略可(部分省略不可)]
      [
        {
          "src": {{uri}},              # URI[省略可]
          "alt": {{str}},              # 代替文字列 [省略可]
          "width": {{int}},            # 幅 (ピクセル数) [省略可]
          "height": {{int}},           # 高 (ピクセル数) [省略可]
          "style": {{str}},            # スタイルシート [省略可]
        },
        ...                            # 件数分だけ繰り返し
      ],
     "ctime":{{datetime}},             # 作成日付 [必須]
     "mtime":{{datetime}}              # 更新日付 [必須]
   }</pre>

* 「一斉送信」についての検討

    『#1419「一斉送信」について検討する』にあるように、messageコレクションに送信済みかどうかを表す"state"が必要ではないかという議論があがりました。

    そこで、管理画面の仕様検討の際は、"state"についても要件を固めるようにし、messageコレクションへの追加も検討するようにしてください。

* インデックスは次のように設定することを検討しています

    <span style="background-color: #ffff00;">これでよいか要検討</span>
    <pre><code class="json">  db.message.create_index( [( "from" , ASCENDING )] )
      db.message.create_index( [( "to" , ASCENDING )] )
      db.message.create_index( [( "groupto" , ASCENDING )] )
      db.message.create_index( [( "from" , ASCENDING ), ( "to" , ASCENDING ) ] )
      db.message.create_index( [( "from" , ASCENDING ), ( "groupto" , ASCENDING ) ] )
      db.message.create_index( [( "from" , ASCENDING ), ( "to" , ASCENDING ), ( "groupto" , ASCENDING ) ] )
      db.message.create_index( [( "from" , ASCENDING ), ( "to" , ASCENDING ), ( "groupto" , ASCENDING ), ( "date" , ASCENDING ) ] )
    </code></pre>

* このコレクションはgroupto:とto:の状況により下記三パターンのデータが入っています
    * grouptoのみ
        * 展開前
    * grouptoとto:が設定されている
        * 展開後
    * to:のみ
        * 個人宛
        * 詳細は下記図参照
<p>
<a href="groupto-large.png">
<img src="groupto.png" alt="to:とgroupto:について" />
</a>
<br>
(図をクリックすると、拡大表示されます。)
</p>
* お知らせ等ユーザに通知を行う際、事業者、運営がメッセージコレクションにメッセージを登録します。このときfromには事業者、運営が設定されます。
* お知らせを一斉送信する場合はgrouptoに送信対象グループを指定します。
* 一斉送信のタイミングで、展開前のメッセージを元に、grouptoとtoが設定された展開後のメッセージが作成されます
    * 展開後メッセージは送信済みの扱いとなります

* 見守りサービスでなんらかの異常を検知した際、バッチにより次のようにメッセージが登録されます。
    * from:異常を検知されたユーザ
    * to:データ開示先ユーザ


## おしらせ表示の処理シーケンス

次のようにREST APIが呼ばれることを想定しています。

<p>
<a href="message-sequence-native-large.png">
<img src="message-sequence-native.png" alt="処理シーケンス" />
</a>
<br>
(図をクリックすると、拡大表示されます。)
</p>



### GET /v1/message/[from|to]

<span style="background-color: #ffff00;">
今回の実装対象です
</span>

#### [解説]

メッセージを取得します。

取得できるメッセージは自分のuseridがfrom:またはto:のいづれかに設定されているものです。

* GET /v1/message/fromの場合はfrom:に自分のuseridが設定されている次の二種類のデータを取得します
    * fromが自分でtoがエントリに存在しgrouptoにエントリが存在しない(個別送信メッセージ)
    * fromが自分でgrouptoがエントリにあってtoエントリが存在しない(展開前メッセージ)
* GET /v1/message/toの場合はto:に自分のuseridが設定されているデータを取得します

#### [クエリパラメタ]

##### bTime={{datetime}}

* 指定された発行日付(配信日/date:)以後のデータを検索対象にします
* btimeが指定されていない場合は日付指定なしとします

##### eTime={{datetime}}

* 指定された発行日付(配信日/date:)以前のデータを検索対象にします
* etimeが指定されていない場合は日付指定なしとします

##### skip={{int}}

* 先頭から指定件数分を飛ばして、その次からのデータを返却するよう指定
* skipが指定されていない場合は"skip=0"(飛ばさない)が設定された挙動とします

##### limit={{int}}

* 返却されるデータ件数の上限を指定(デフォルトは件数上限なし)
* limitが指定されていない場合は"limit=0"(件数上限なし)が設定された挙動とします

##### priority={{int}}

* 重要度が{{int}}以上の未読メッセージがあるか確認します
    * メッセージ重要度は次のように定義されています
        * 1:重要
        * 2:少し重要
        * 3:普通
    * URLパラメータでpriorityを指定すると、検索対象となるメッセージは次のようになります
        * priority=1を設定→priority=1のメッセージが対象となります
        * priority=2を設定→priority=1、priority=2のメッセージが対象となります
        * priority=3を設定→priority=1、priority=2、priority=3のメッセージが対象となります
* priorityが指定されていない場合は重要度指定なしとします

#### [リクエストデータ]

なし

#### [レスポンスデータ]

クエリパラメタで指定した条件をもとにコレクションを検索しデータをすべて返します。

検索で使用する条件は今のところfrom:またはto:となります。

検索結果は発行日付(配信日/date:)で降順にソートされます。

メッセージが見つからない場合、entriesが空のデータが返ります。

<pre>    {
      status: {{status}},        # API の実行結果
      count: {{int}},            # 本レスポンスデータで返すエントリ件数
      entries:[
       {
        "priority":{{int}},                # メッセージ重要度 [必須]
        "category":{{message_category}},   # メッセージ種別 [必須]
        "from":{{userid}},                 # 発信者 [必須]
        "to":{{userid}},                   # 受信者 [必須]
        "groupto":[{{str}}, ...,]          # 受信者グループ(一斉送信用) [省略可]
        "message":{{string}},              # お知らせメッセージ本体 () [必須]
        "notification":{{bool}},           # notification 要否 [必須]
        "date":{{datetime}},               # 発行日付(配信予定日) [必須]
        "unread":{{bool}},                 # 未読フラグ [必須]
        "url":{{url}},                     # メッセージ詳細用URL  [省略可]
        "images":                          # 画像 [省略可]
          [
            {
              "src": {{uri}},              # URI
              "alt": {{str}},              # 代替文字列 [省略可]
              "width": {{int}},            # 幅 (ピクセル数) [省略可]
              "height": {{int}},           # 高 (ピクセル数) [省略可]
              "style": {{str}},            # スタイルシート [省略可]
            },
            ...                            # 件数分だけ繰り返し
          ],
         "rid":{{oid}},                    # ObjectID({{oid}}/"_id"を返す)
         "ctime":{{datetime}},             # 作成日付 [必須]
         "mtime":{{datetime}}              # 更新日付 [必須]
       }
       ...
      ]
    }</pre>

#### [ステータスコード]

* 200 : OK
* 400 : Bad Request
    * クエリパラメタにbTime、eTimeに日付型以外が設定された
    * クエリパラメタにskip、limit、priorityにint以外が設定された
* 401 : Unauthorized
    * 認証に失敗した


### GET /v1/message/[from|to]/{{oid}}

<span style="background-color: #aaaaaa;">
今回の実装対象外です
</span>

#### [解説]

"_id"={{oid}}のメッセージを取得します。

但し、取得できるメッセージは自分のuseridがfrom:またはto:のいづれかに設定されているものです。


#### [クエリパラメタ]

なし

#### [リクエストデータ]

なし

#### [レスポンスデータ]

<pre>    {
      status: {{status}},        # API の実行結果
      count: {{int}},            # 本レスポンスデータで返すエントリ件数
      entries:[
       {
        "priority":{{int}},                # メッセージ重要度 [必須]
        "category":{{message_category}},   # メッセージ種別 [必須]
        "from":{{userid}},                 # 発信者 [必須]
        "to":{{userid}},                   # 受信者 [必須]
        "groupto":[{{str}}, ...,]          # 受信者グループ(一斉送信用) [省略可]
        "message":{{string}},              # お知らせメッセージ本体 () [必須]
        "notification":{{bool}},           # notification 要否 [必須]
        "date":{{datetime}},               # 発行日付(配信予定日) [必須]
        "unread":{{bool}},                 # 未読フラグ [必須]
        "url":{{url}},                     # メッセージ詳細用URL  [省略可]
        "images":                          # 画像 [省略可]
          [
            {
              "src": {{uri}},              # URI
              "alt": {{str}},              # 代替文字列 [省略可]
              "width": {{int}},            # 幅 (ピクセル数) [省略可]
              "height": {{int}},           # 高 (ピクセル数) [省略可]
              "style": {{str}},            # スタイルシート [省略可]
            },
            ...                            # 件数分だけ繰り返し
          ],
         "rid":{{oid}},
         "ctime":{{datetime}},             # 作成日付 [必須]
         "mtime":{{datetime}}              # 更新日付 [必須]
       }
      ]
    }</pre>

#### [ステータスコード]

* 200 : OK
* 401 : Unauthorized
    *  認証に失敗した
* 403 : Forbidden
    * データは存在するがアクセスできない(from:またはto:のいずれかに自分のuseridが設定されてないデータを取得しようとした場合)
* 404 : NOT FOUND
    * データが存在しない


### GET /v1/message/existsunread

<span style="background-color: #ffff00;">
今回の実装対象です
</span>

#### [解説]

未読メッセージがあるか確認します

#### [クエリパラメタ]

priorityとcategory双方を同時に指定することが可能です。

##### priority={{int}}

* 重要度が{{int}}以上の未読メッセージがあるか確認します
    * メッセージ重要度は次のように定義されています
        * 1:重要
        * 2:少し重要
        * 3:普通
    * URLパラメータでpriorityを指定すると、検索対象となるメッセージは次のようになります
        * priority=1を設定→priority=1のメッセージが対象となります
        * priority=2を設定→priority=1、priority=2のメッセージが対象となります
        * priority=3を設定→priority=1、priority=2、priority=3のメッセージが対象となります
* priorityが指定されていない場合は重要度指定なしとします

##### category={{str}}

* categoryが{{str}}の未読メッセージがあるか確認します
* categoryが指定されていない場合はcategory指定なしとします

#### [リクエストデータ]

なし

#### [レスポンスデータ]

<pre>    {
      status: {{status}},          # API の実行結果
      existsunread: {{bool}},      # 未読メッセージがあればTrue、なければFalse
    }</pre>

#### [ステータスコード]

* 200 : OK
* 400 : Bad Request
    * クエリパラメタpriorityにint以外が設定された
* 401 : Unauthorized
    *  認証に失敗した


### POST /v1/message

<span style="background-color: #aaaaaa;">
今回の実装対象外です
</span>

一般ユーザがメッセージ送信できることを防ぐため、事業者及び運営のみがこのREST APIを使用できるよう制限をかけます。

判定にあたり、user.publicinfo.typeがserviceであるユーザを事業者とします。

送信されるメッセージの文字数は255文字に制限します。

送信しようとするデータに一件でも問題があればエラーとし、登録されません。

(但し、mongodbにトランザクション処理がないため、登録時になんらかの障害が発生した場合は、障害発生前までのデータが登録されてしまう可能性があります)

本APIが呼ばれた際は/var/log/apps/message.logに次のようなログが記録されます。

<pre><code class="ruby">YYYY-MM-DDTHH:mm:ss  [実行したuserのuserid] POST /v1/message [実行結果(status)] [リクエストデータ]</code></pre>

#### [クエリパラメタ]

なし

#### [リクエストデータ]

<pre>      [
       {
        "priority":{{int}},                # メッセージ重要度 [必須]
        "category":{{message_category}},   # メッセージ種別 [必須]
        "from":{{userid}},                 # 発信者 [必須]
        "to":{{userid}},                   # 受信者 [必須]
        "groupto":[{{str}}, ...,]          # 受信者グループ(一斉送信用) [省略可]
        "message":{{string}},              # お知らせメッセージ本体 () [必須]
        "notification":{{bool}},           # notification 要否 [必須]
        "date":{{datetime}},               # 発行日付(配信予定日) [必須]
        "unread":{{bool}},                 # 未読フラグ [必須]
        "url":{{url}},                     # メッセージ詳細用URL  [省略可]
        "images":                          # 画像 [省略可(部分省略不可)]
          [
            {
              "src": {{uri}},              # URI
              "alt": {{str}},              # 代替文字列 [省略可]
              "width": {{int}},            # 幅 (ピクセル数) [省略可]
              "height": {{int}},           # 高 (ピクセル数) [省略可]
              "style": {{str}},            # スタイルシート [省略可]
            },
            ...                            # 件数分だけ繰り返し
          ],
       },
       ...
      ]</pre>

#### [レスポンスデータ]

<pre>    {
      "status": {{status}},             # API の実行結果(エラー詳細含む)
      "mtime": {{datetime}},            # 更新日時
      count: {{int}},                   # 登録したメッセージの件数
      "rid": [ {{oid}}, ...  ]          # 登録したメッセージの OID
    }</pre>

#### [ステータスコード]

※原因が特定できるようエラーメッセージは詳細に出力します

* 200 : OK
* 400 : Bad Request
    * リクエストボディのデータ形式が不正
    * リクエストボディのデータが空
    * messageが256文字以上
* 401 : Unauthorized
    *  認証に失敗した


### PUT /v1/message

<span style="background-color: #ffff00;">
今回の実装対象です
</span>

#### [解説]

rid=ObjectID({{oid}}/"_id")を指定してメッセージを更新します。

このAPIが使われるケースは次を想定しています。

* 受信者が自分宛メッセージを既読にする
* 送信者が送信されていないメッセージを編集

任意の相手にメッセージ送信される、送信されたメッセージが改ざんされるといった脅威を防ぐため、次のような制約があります。

* 受信者はunread(既読/未読)以外、レコードの編集ができません
* 送信者はgrouptoを含みtoを含まない自分が送信したレコードなら、unread(既読/未読)以外の項目を編集ができます
* 送信者はgrouptoを含まずtoを含む自分が送信したレコードなら、unread(既読/未読)、groupto以外の項目を編集ができます
* grouptoとtoを含むレコードは送信済みメッセージとなり、送信者は編集できません
* from、toはいかなる場合も更新できません。from、toをリクエストに含めた場合は無視されます。
* 本APIで更新できる項目は下記となります。リクエストに下記とfrom、to以外が含まれていた場合エラーとなります。
<pre>    "priority",     # メッセージ重要度
    "category",     # メッセージ種別
    "groupto",      # 受信者グループ(一斉送信用)
    "message",      # お知らせメッセージ本体
    "messageid",    # メッセージID
    "notification", # notification 要否
    "date",         # 発行日付(配信予定日)
    "unread",       # 未読フラグ
    "url",          # メッセージ詳細用URL
    "images"        # 画像</pre>

本APIが呼ばれた際は/var/log/apps/message.logに次のようなログが記録されます。

<pre><code class="ruby">YYYY-MM-DDTHH:mm:ss  [実行したuserのuserid] PUT /v1/message [実行結果(status)] [リクエストデータ]</code></pre>

更新時、メッセージの文字数は255文字に制限します。

更新しようとするデータに一件でも問題があればエラーとし、更新されません。

(但し、mongodbにトランザクション処理がないため、更新時になんらかの障害が発生した場合は、障害発生前までのデータが更新されてしまう可能性があります)

#### [クエリパラメタ]

なし

#### [リクエストデータ]

body にデータの一部だけ指定されていれば、その項目だけを更新します。
rid{{(oid}})のみ必須となります。ridの追加はできません。
また、from、toは更新できません。from、toがリクエストデータにあっても無視されます。
grouptoとtoがあるレコードはunread以外更新できません。またunreadを更新できるのはtoに自分が設定されている場合に限ります。
展開前データ(toが含まれていないかつgrouptoが含まれている)か個別データ(to含まれていてgrouptoが含まれていない)でfromに自分が設定されている場合に限り、from、to、_id、unreadを除くエントリを更新できます。

<pre>      [
       {
        "priority":{{int}},                # メッセージ重要度 [省略可]
        "category":{{message_category}},   # メッセージ種別 [省略可]
        "groupto":[{{str}}, ...,]          # 受信者グループ(一斉送信用) [省略可]
        "message":{{string}},              # お知らせメッセージ本体 () [省略可]
        "notification":{{bool}},           # notification 要否 [省略可]
        "date":{{datetime}},               # 発行日付(配信予定日) [省略可]
        "unread":{{bool}},                 # 未読フラグ [省略可]
        "url":{{url}},                     # メッセージ詳細用URL [省略可]
        "images":                          # 画像 [省略可(部分省略不可)]
          [
            {
              "src": {{uri}},              # URI [部分省略不可]
              "alt": {{str}},              # 代替文字列 [部分省略不可]
              "width": {{int}},            # 幅 (ピクセル数) [部分省略不可]
              "height": {{int}},           # 高 (ピクセル数) [部分省略不可]
              "style": {{str}},            # スタイルシート [部分省略不可]
            },
            ...                            # 件数分だけ繰り返し
          ],
        "rid":{{oid}}                      # [必須]
       },
       ...
      ]</code></pre>


#### [レスポンスデータ]

<pre>    {
      status: {{status}},               # API の実行結果
      "mtime": {{datetime}},            # 更新日時
      count: {{int}},                   # 登録したメッセージの件数
      "rid": [ {{oid}}, ...  ]          # 登録したメッセージの ObjectID({{oid}}/"_id")
    }</pre>

#### 更新の例

次のようなレコードを更新しようとします。

<pre><code class="json">{
        "_id" : ObjectId("55542c2e14d47805c4e5a5f2"),
        "category" : "other",
        "ctime" : ISODate("2006-06-19T00:00:00Z"),
        "date" : ISODate("2006-06-19T00:00:00Z"),
        "from" : "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
        "groupto" : "bungei",
        "images" : [
                {
                        "src" : "yy.jpg",
                        "alt" : "xx",
                        "width" : "11",
                        "style" : "xx",
                        "height" : "11"
                }
        ],
        "message" : "文化祭のお知らせ",
        "messageid" : "55542c2e14d47805c4e5a5f2",
        "mtime" : ISODate("2006-06-19T00:00:00Z"),
        "notification" : 1,
        "priority" : 1,
        "unread" : 0,
        "url" : ""
}</code></pre>

##### unreadの更新

このようなリクエストを送信します。

<pre><code class="json">{
        "images" : [
                {
                        "unread" : 1
                }
        ],
        "rid":"55542c2e14d47805c4e5a5f2"
}</code></pre>

これにより、"unread"に1が設定されます。

<pre><code class="json">{
        "_id" : ObjectId("55542c2e14d47805c4e5a5f2"),
        "category" : "other",
        "ctime" : ISODate("2006-06-19T00:00:00Z"),
        "date" : ISODate("2006-06-19T00:00:00Z"),
        "from" : "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
        "groupto" : "bungei",
        "images" : [
                {
                        "src" : "yy.jpg",
                        "alt" : "xx",
                        "width" : "11",
                        "style" : "xx",
                        "height" : "11"
                }
        ],
        "message" : "文化祭のお知らせ",
        "messageid" : "55542c2e14d47805c4e5a5f2",
        "mtime" : ISODate("2006-06-19T00:00:00Z"),
        "notification" : 1,
        "priority" : 1,
        "unread" : 1,
        "url" : ""
}</code></pre>

##### images［0］.srcの更新(失敗)

imagesについて、部分省略不可となります。
例えば、このレコードのimages［0］.srcを"yy.jpg"から"zz.jpg"に更新しようとする場合注意が必要です。

このようなリクエストを送信します。

<pre><code class="json">{
        "images" : [
                {
                        "src" : "zz.jpg"
                }
        ],
        "rid":"55542c2e14d47805c4e5a5f2"
}</code></pre>

すると、次のように更新されます。

<pre><code class="json">{
        "_id" : ObjectId("55542c2e14d47805c4e5a5f2"),
        "category" : "other",
        "ctime" : ISODate("2006-06-19T00:00:00Z"),
        "date" : ISODate("2006-06-19T00:00:00Z"),
        "from" : "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
        "groupto" : "bungei",
        "images" : [
                {
                        "src" : "zz.jpg"
                }
        ],
        "message" : "文化祭のお知らせ",
        "messageid" : "55542c2e14d47805c4e5a5f2",
        "mtime" : ISODate("2006-06-19T00:00:00Z"),
        "notification" : 1,
        "priority" : 1,
        "unread" : 0,
        "url" : ""
}</code></pre>

images配下の項目がsrcを除きすべて消えました。

##### images［0］.srcの更新(成功)

images配下の項目を残したまま更新する場合、このようにimages配下を省略せずすべて指定してリクエストを送信します。

<pre><code class="json">{
        "images" : [
                {
                        "src" : "zz.jpg",
                        "alt" : "xx",
                        "width" : "11",
                        "style" : "xx",
                        "height" : "11"
                }
        ],
        "rid":"55542c2e14d47805c4e5a5f2"
}</code></pre>

すると、次のように更新されます。

<pre><code class="json">{
        "_id" : ObjectId("55542c2e14d47805c4e5a5f2"),
        "category" : "other",
        "ctime" : ISODate("2006-06-19T00:00:00Z"),
        "date" : ISODate("2006-06-19T00:00:00Z"),
        "from" : "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
        "groupto" : "bungei",
        "images" : [
                {
                        "src" : "zz.jpg",
                        "alt" : "xx",
                        "width" : "11",
                        "style" : "xx",
                        "height" : "11"
                }
        ],
        "message" : "文化祭のお知らせ",
        "messageid" : "55542c2e14d47805c4e5a5f2",
        "mtime" : ISODate("2006-06-19T00:00:00Z"),
        "notification" : 1,
        "priority" : 1,
        "unread" : 0,
        "url" : ""
}</code></pre>

images配下の項目が残ったままimages［0］.srcが更新されました。

#### [ステータスコード]

※原因が特定できるようエラーメッセージは詳細に出力します

* 200 : OK
* 400 : Bad Request
    * リクエストに規定されていない項目が含まれていた
    * リクエストボディのデータ形式が不正
    * リクエストボディのデータが空
    * ridが含まれていない、ridがoidの形式でない、ridが空文字
    * unread、priority、nortifyがintでない
    * messageの型がunicodeでない
    * messageが256文字以上
    * dateのフォーマットが不正
* 401 : Unauthorized
    *  認証に失敗した
* 403 Forbiddnen
    * 更新対象レコードのfrom:またはto:に自分が設定されていない
    * to:に自分が設定されているレコードでunread以外を更新しようとした
    * fromに自分が設定されtoがありgrouptoがないレコードでunreadまたはgrouptoは更新しようとした
    * fromに自分が設定されtoとgrouptoがあるレコードで任意の項目を更新しようとした
* 404 : Not Found
    * rid({{oid}})で指定したデータが見つからなかった
* 500 Internal Server Error
    * 更新対象レコードにfromがない


### DELETE /v1/message/[from|to]

<span style="background-color: #aaaaaa;">
今回の実装対象外です
</span>

#### [解説]

メッセージを削除します。

削除できるメッセージは自分のuseridがfrom:またはto:のいづれかに設定されているものです。

判定にあたり、user.publicinfo.typeがserviceであるユーザを事業者とします。

本APIが呼ばれた際は/var/log/apps/message.logに次のようなログが記録されます。

<pre><code class="ruby">YYYY-MM-DDTHH:mm:ss  [実行したuserのuserid] DELETE /v1/message/[from|to] [実行結果(status)] [リクエストデータ] </code></pre>

#### [リクエストデータ]

<pre>      [
        {{oid}}, ...               # 削除するメッセージの ObjectID({{oid}}/"_id")
      ]</pre>

#### [レスポンスデータ]

<pre>    {
      status: {{status}},               # API の実行結果
      "mtime": {{datetime}},            # 更新日時
      count: {{int}},                   # 削除したメッセージの件数
      "rid": [ {{oid}}, ...  ]          # 削除したメッセージの ObjectID({{oid}}/"_id")
    }</pre>

#### [ステータスコード]

※原因が特定できるようエラーメッセージは詳細に出力します

* 200 : OK
* 400 : Bad Request
    * リクエストボディのデータ形式が不正
    * リクエストボディのデータが空
* 401 : Unauthorized
    *  認証に失敗した
* 404 : Not Found
    * ridで指定したデータが見つからなかった
<script src="./highlight.pack.js"></script>
<script>hljs.initHighlightingOnLoad();</script>


## その他

app.cfgに設定を追加することで、メッセージAPIで実行されるすべてのクエリのexplain()の結果を取得できます。
以下は/var/log/apps.test/explain.logにexplain()の結果を出力する設定です。
<pre><code class="ruby">EXPLAIN = True
EXPLAIN_LOG = '/var/log/apps.test/explain.log'</code></pre>

出力例
<pre><code class="json">2015-05-25T18:23:33 handle_message_get() :
===query===
 db.message.find({"$and": [{u'to': u'aaaaaaaa-aaaa-aaaa-aaaa-a00000000001'}]}, {"_id": 0}).sort([("date", -1), ("_id", -1)]).explain()
===explain===
{u'allPlans': [{u'cursor': u'BtreeCursor to_1',
                u'indexBounds': {u'to': [[u'aaaaaaaa-aaaa-aaaa-aaaa-a00000000001',
                                          u'aaaaaaaa-aaaa-aaaa-aaaa-a00000000001']]},
                u'n': 3,
                u'nscanned': 3,
                u'nscannedObjects': 3},
               {u'cursor': u'BasicCursor',
                u'indexBounds': {},
                u'n': 1,
                u'nscanned': 3,
                u'nscannedObjects': 3}],
 u'cursor': u'BtreeCursor to_1',
 u'indexBounds': {u'to': [[u'aaaaaaaa-aaaa-aaaa-aaaa-a00000000001',
                           u'aaaaaaaa-aaaa-aaaa-aaaa-a00000000001']]},
 u'indexOnly': False,
 u'isMultiKey': False,
 u'millis': 0,
 u'n': 3,
 u'nChunkSkips': 0,
 u'nYields': 0,
 u'nscanned': 3,
 u'nscannedAllPlans': 6,
 u'nscannedObjects': 3,
 u'nscannedObjectsAllPlans': 6,
 u'scanAndOrder': True,
 u'server': u'ext525.sra.co.jp:27017'}
----------------------------------------------------------------------------------------------------</code></pre>
