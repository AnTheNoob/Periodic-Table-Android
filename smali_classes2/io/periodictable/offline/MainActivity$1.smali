.class Lio/periodictable/offline/MainActivity$1;
.super Landroid/webkit/WebViewClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/periodictable/offline/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/periodictable/offline/MainActivity;


# direct methods
.method constructor <init>(Lio/periodictable/offline/MainActivity;)V
    .locals 0
    .param p1, "this$0"    # Lio/periodictable/offline/MainActivity;

    .line 70
    iput-object p1, p0, Lio/periodictable/offline/MainActivity$1;->this$0:Lio/periodictable/offline/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method private handleNavigation(Landroid/webkit/WebView;Landroid/net/Uri;)Z
    .locals 5
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "uri"    # Landroid/net/Uri;

    .line 93
    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    .line 94
    .local v0, "scheme":Ljava/lang/String;
    if-eqz v0, :cond_9

    const-string v1, "file"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 95
    const-string v1, "data"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "about"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 98
    :cond_0
    const-string v1, "http"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    const-string v1, "https"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 99
    return v2

    .line 101
    :cond_1
    iget-object v1, p0, Lio/periodictable/offline/MainActivity$1;->this$0:Lio/periodictable/offline/MainActivity;

    invoke-virtual {p2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lio/periodictable/offline/MainActivity;->access$000(Lio/periodictable/offline/MainActivity;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 103
    :try_start_0
    iget-object v1, p0, Lio/periodictable/offline/MainActivity$1;->this$0:Lio/periodictable/offline/MainActivity;

    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.VIEW"

    invoke-direct {v3, v4, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v1, v3}, Lio/periodictable/offline/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 106
    goto :goto_0

    .line 104
    :catch_0
    move-exception v1

    .line 107
    :goto_0
    return v2

    .line 110
    :cond_2
    iget-object v1, p0, Lio/periodictable/offline/MainActivity$1;->this$0:Lio/periodictable/offline/MainActivity;

    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lio/periodictable/offline/MainActivity;->access$100(Lio/periodictable/offline/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 111
    .local v1, "path":Ljava/lang/String;
    if-nez v1, :cond_3

    .line 112
    return v2

    .line 114
    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 115
    const-string v1, "index.html"

    goto :goto_1

    .line 116
    :cond_4
    const-string v3, "."

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 117
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".html"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 119
    :cond_5
    :goto_1
    iget-object v3, p0, Lio/periodictable/offline/MainActivity$1;->this$0:Lio/periodictable/offline/MainActivity;

    invoke-static {v3, v1}, Lio/periodictable/offline/MainActivity;->access$200(Lio/periodictable/offline/MainActivity;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 120
    return v2

    .line 123
    :cond_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "file:///android_asset/site/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 124
    invoke-virtual {v3}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v3

    .line 125
    .local v3, "localUrl":Landroid/net/Uri$Builder;
    invoke-virtual {p2}, Landroid/net/Uri;->getEncodedQuery()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_7

    .line 126
    invoke-virtual {p2}, Landroid/net/Uri;->getEncodedQuery()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/net/Uri$Builder;->encodedQuery(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 128
    :cond_7
    invoke-virtual {p2}, Landroid/net/Uri;->getEncodedFragment()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_8

    .line 129
    invoke-virtual {p2}, Landroid/net/Uri;->getEncodedFragment()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/net/Uri$Builder;->encodedFragment(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 131
    :cond_8
    invoke-virtual {v3}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 132
    return v2

    .line 96
    .end local v1    # "path":Ljava/lang/String;
    .end local v3    # "localUrl":Landroid/net/Uri$Builder;
    :cond_9
    :goto_2
    const/4 v1, 0x0

    return v1
.end method

.method private localAssetResponse(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 6
    .param p1, "urlPath"    # Ljava/lang/String;

    .line 136
    iget-object v0, p0, Lio/periodictable/offline/MainActivity$1;->this$0:Lio/periodictable/offline/MainActivity;

    invoke-static {v0, p1}, Lio/periodictable/offline/MainActivity;->access$100(Lio/periodictable/offline/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 137
    .local v0, "path":Ljava/lang/String;
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 141
    :cond_0
    :try_start_0
    iget-object v2, p0, Lio/periodictable/offline/MainActivity$1;->this$0:Lio/periodictable/offline/MainActivity;

    invoke-virtual {v2}, Lio/periodictable/offline/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "site/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 142
    .local v2, "stream":Ljava/io/InputStream;
    invoke-static {v0}, Ljava/net/URLConnection;->guessContentTypeFromName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 143
    .local v3, "mimeType":Ljava/lang/String;
    if-nez v3, :cond_1

    .line 144
    iget-object v4, p0, Lio/periodictable/offline/MainActivity$1;->this$0:Lio/periodictable/offline/MainActivity;

    invoke-static {v4, v0}, Lio/periodictable/offline/MainActivity;->access$300(Lio/periodictable/offline/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v3, v4

    .line 146
    :cond_1
    new-instance v4, Landroid/webkit/WebResourceResponse;

    const-string v5, "UTF-8"

    invoke-direct {v4, v3, v5, v2}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v4

    .line 147
    .end local v2    # "stream":Ljava/io/InputStream;
    .end local v3    # "mimeType":Ljava/lang/String;
    :catch_0
    move-exception v2

    .line 148
    .local v2, "ignored":Ljava/io/IOException;
    return-object v1

    .line 138
    .end local v2    # "ignored":Ljava/io/IOException;
    :cond_2
    :goto_0
    return-object v1
.end method


# virtual methods
.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 3
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "request"    # Landroid/webkit/WebResourceRequest;

    .line 85
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    .line 86
    .local v0, "uri":Landroid/net/Uri;
    iget-object v1, p0, Lio/periodictable/offline/MainActivity$1;->this$0:Lio/periodictable/offline/MainActivity;

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lio/periodictable/offline/MainActivity;->access$000(Lio/periodictable/offline/MainActivity;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 87
    const/4 v1, 0x0

    return-object v1

    .line 89
    :cond_0
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lio/periodictable/offline/MainActivity$1;->localAssetResponse(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object v1

    return-object v1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 1
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "request"    # Landroid/webkit/WebResourceRequest;

    .line 73
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lio/periodictable/offline/MainActivity$1;->handleNavigation(Landroid/webkit/WebView;Landroid/net/Uri;)Z

    move-result v0

    return v0
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 1
    .param p1, "view"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    .line 79
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lio/periodictable/offline/MainActivity$1;->handleNavigation(Landroid/webkit/WebView;Landroid/net/Uri;)Z

    move-result v0

    return v0
.end method
