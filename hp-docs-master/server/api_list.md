% REST API for HEALTHPLAYER

## API 一覧

### ユーザ管理 API

* [POST /v1/auth/regist](auth.html#post_v1_auth_regist)
* [POST /v1/auth/migrate](auth.html#post_v1_auth_migrate)
* [POST /v1/auth/unregist](auth.html#post_v1_auth_unregist)
* [POST /v1/auth/login](auth.html#post_v1_auth_login)
* [GET /v1/auth/logout](auth.html#get_v1_auth_logout)
* [POST /v1/auth/permit](auth.html#post_v1_auth_permit)
* [POST /v1/auth/revoke](auth.html#post_v1_auth_revoke)
* [POST /v1/auth/info](auth.html#post_v1_auth_info)
* [GET /v1/auth/status](auth.html#get_v1_auth_status)
* [POST /v1/token/request](auth.html#post_v1_token_request)
* [POST /v1/token/access](auth.html#post_v1_token_access)
* [GET /oauth/list](auth.html#get_oauth_list)
* [GET /oauth/login/{{fqdn}}](auth.html#get_oauth_login_fqdn)
* [GET /oauth/create](auth.html#get_oauth_create)
* [POST /v1/ssl/login](auth.html#post_v1_ssl_login)

### ユーザ情報管理 API

* [GET /v1/user](user.html#get_v1_user)
* [GET /v1/user/profile](user.html#get_v1_user_profile)
* [GET /v1/user/target](user.html#get_v1_user_target)
* [PUT /v1/user](user.html#put_v1_user)
* [PUT /v1/user/profile](user.html#put_v1_user_profile)
* [PUT /v1/user/target](user.html#put_v1_user_target)

### プッシュ通知 API

* [POST /v1/notify/subscribe](notify.html#post_v1_notify_subscribe)
* [POST /v1/notify/unsubscribe](notify.html#post_v1_notify_unsubscribe)

### ヘルスケアデータ管理 API

* [POST /v1/data/{{userid}}/{{kind}}](data.html#post_v1_data_userid_kind)
* [GET /v1/data/{{userid}}/{{kind}}](data.html#get_v1_data_userid_kind)
* [GET /v1/data/{{userid}}/{{kind}}/{{oid}}](data.html#get_v1_data_userid_kind_oid)
* [PUT /v1/data/{{userid}}/{{kind}}](data.html#put_v1_data_userid_kind)
* [PUT /v1/data/{{userid}}/{{kind}}/{{oid}}](data.html#put_v1_data_userid_kind_oid)
* [DELETE /v1/data/{{userid}}/{{kind}}](data.html#delete_v1_data_userid_kind)
* [DELETE /v1/data/{{userid}}/{{kind}}/{{oid}}](data.html#delete_v1_data_userid_kind_oid)

### ブログ管理 API

* [POST /v1/blog/{{userid}}/{{category}}](blog.html#post_v1_blog_userid_category)
* [GET /v1/blog/{{userid}}/{{category}}](blog.html#get_v1_blog_userid_category)
* [GET /v1/blog/{{userid}}/{{category}}/{{oid}}](blog.html#get_v1_blog_userid_category_oid)
* [PUT /v1/blog/{{userid}}/{{category}}](blog.html#put_v1_blog_userid_category)
* [PUT /v1/blog/{{userid}}/{{category}}/{{oid}}](blog.html#put_v1_blog_userid_category_oid)
* [DELETE /v1/blog/{{userid}}/{{category}}](blog.html#delete_v1_blog_userid_category)
* [DELETE /v1/blog/{{userid}}/{{category}}/{{oid}}](blog.html#delete_v1_blog_userid_category_oid)
* [POST /v1/image/{{userid}}/{{category}}](blog.html#post_v1_image_userid_category)
* [GET /v1/image/{{userid}}/{{category}}/{{oid}}](blog.html#get_v1_image_userid_category_oid)
* [GET /v1/image/{{userid}}/{{category}}/{{oid}}/img](blog.html#get_v1_image_userid_category_oid_img)
* [GET /v1/image/{{userid}}/{{category}}/{{oid}}/info](blog.html#get_v1_image_userid_category_oid_info)
* [DELETE /v1/image/{{userid}}/{{category}}](blog.html#delete_v1_image_userid_category)
* [DELETE /v1/image/{{userid}}/{{category}}/{{oid}}](blog.html#delete_v1_image_userid_category_oid)

### アプリケーション固有データ管理 API

* [GET /v1/store/{{table}}](store.html#get_v1_store_table)
* [POST /v1/store/{{table}}](store.html#post_v1_store_table)
* [PUT /v1/store/{{table}}](store.html#put_v1_store_table)
* [DELETE /v1/store/{{table}}](store.html#delete_v1_store_table)

### コンテンツフィード API

* [GET /v1/feed](feed.html#get_v1_feed)
* [GET /v1/feed/{{channel}}](feed.html#get_v1_feed_channel)
* [GET /v1/content/{{oid}}](feed.html#get_v1_content_oid)
* [GET /v1/servicefeed](feed.html#get_v1_servicefeed)

### デバイス情報 API

* [GET /v1/device](device.html#get_v1_device)

### 更新情報 API

* [GET /v1/last](update.html#get_v1_last)
* [GET /v1/last/{{class}}](update.html#get_v1_last_class)
* [GET /v1/hist/data/{{kind}}](update.html#get_v1_hist_data_kind)
* [GET /v1/hist/blog/{{category}}](update.html#get_v1_hist_blog_category)
* [GET /v1/hist/image/{{category}}](update.html#get_v1_hist_image_category)

### 地理情報参照 API

* [GET /v1/gis/near](gis.html#get_v1_gis_near)

### ユーザ移動情報参照 API

* [GET /v1/location](location.html#get_v1_location)

### 統計情報 API

* [GET /v1/stat](stat.html#get_v1_stat)
* [GET /v1/stat/{{kind}}](stat.html#get_v1_stat_kind)

### CRM サービス連携 API

* [GET /service/login](crm.html#get_service_login)

### PHR インポート API

* [POST /v1/phr/import/{{fqdn}}](phr.html#post_v1_phr_import_fqdn)

