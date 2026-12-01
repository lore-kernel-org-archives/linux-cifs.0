Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095704;
	b=GrGN7OVXCtKQsEPgqVxOph9JmLF19v8xkaxCaDWyAmiSS/I4hBDjGAMTcuPtKhxJGaTg
	 ZOH/wGawl8VP24e3B//3S5pOfAMjb7Q4JG/YswDb+qkgZhIOK9ELryfR3wB3Cbnl/Rn4J
	 xKqgOxH+atWKP7YFrHjLC1FH+MHOjHugA81muhvPAuNxAtWZkC/vjuI8a1w75I5aVanOJ
	 eIUIQ47kVrcJDlxajkZHMvTpFC3saMOd4Js62rp7uAw7jsNFn+H1KV/rBpGsN09xdTLle
	 WVGP+vbmul5L+xE1ic8tRkvne1+ViTIvLSPBmHlffOk3Ja1zJt29gE9eEQTQ2mfVrKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095704;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QLJPll4iHcjyeJgJsMWZGjQkEJFkd6AdE401PhAf1PY=;
	b=z9S5TVN/EFlTrgJ6TwfjB4/IYpQWFFfoOLO0LDWADUWM/Mkdt5DI80vGFGN7TXQO22aJ
	 10XQ8sS69qd733d5nLpVl9aGoFs3z2xU/7kNqT4PmSzGA6rQWOAvOzK4odsewRtE4Lxpb
	 u5DFYlCsq2uBTVeW2Npr2AGPMbGZfd6dQ1ge8HTzejVh7ufWSpC2b+beUx6pHynnCDDeB
	 U1Gb7T8kSpw3mahG1w8AtRl52wH4y7ecBim00hDcxhM15kcCmSjs22/tEbhX2rc4fNWw2
	 5Bp4D4K/iHPtvzo5Xx3pF8GZmVCybHcg6yzojbG9Z/4v5u/XtL0A/V+egjbgK4w586g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="X/g+nUzg";
	arc=none smtp.remote-ip=91.218.175.166
Received: from mta0.migadu.com (out-166.mta0.migadu.com [91.218.175.166])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5A6606A325
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 03:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD5A6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X/g+nUzg
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nV7oYJl6Pnr06lurKTrfUjh5HZLEBDRb+vFbSlolZb8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796095701; v=1; x=1796700501;
 b=X/g+nUzgmdprgqae4WLIcCLgqQp1kYTHuUTFxCw6+pEYVq3ESdj9fd/LCeH+X49CUffcdwg7
 NxhgKp8Iq0AYPWMJTTl19U1+RqurxRkF2ZzomYyiDJQeGG3bxyMi4XezKbnzfmOFj+Mqwjb0PQj
 gv0CPFxPpmGdOV5sCrgwuZAM=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d8cfa4d6585f8252;
	Tue, 01 Dec 2026 03:28:21 +0000
X-Mizu-Trace-ID: d8cfa4d6585f8252
X-Migadu-Flow: FLOW_OUT
From: Huiwen He <huiwen.he@linux.dev>
To: linkinjeon@kernel.org
Cc: linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	tj@kernel.org,
	jiangshanlai@gmail.com,
	stefan.chulski@broadcom.com
Subject: [PATCH 2/4] ksmbd: reset the server directly on startup failure
Date: Tue,  1 Dec 2026 11:27:46 +0800
Message-ID: <20261201032749.2224354-3-huiwen.he@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201032749.2224354-1-huiwen.he@linux.dev>
References: <20261201032749.2224354-1-huiwen.he@linux.dev>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Huiwen He <hehuiwen@kylinos.cn>

If transport initialization fails, ksmbd queues another control work
item to reset the server. If allocating that item fails, the server
never schedules the reset.

Return the initialization error to the control worker and run the
reset there while it still holds ctrl_lock.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Huiwen He <hehuiwen@kylinos.cn>
---
 fs/smb/server/server.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 32a2201284f3..af3d2a81157a 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -596,19 +596,18 @@ static int server_conf_init(void)
 	return 0;
 }
 
-static void server_ctrl_handle_init(struct server_ctrl_struct *ctrl)
+static int server_ctrl_handle_init(void)
 {
 	int ret;
 
 	ksmbd_proc_reset();
 	ret = ksmbd_conn_transport_init();
-	if (ret) {
-		server_queue_ctrl_reset_work();
-		return;
-	}
+	if (ret)
+		return ret;
 
 	pr_info("running\n");
 	WRITE_ONCE(server_conf.state, SERVER_STATE_RUNNING);
+	return 0;
 }
 
 static void server_ctrl_handle_reset(struct server_ctrl_struct *ctrl)
@@ -630,7 +629,8 @@ static void server_ctrl_handle_work(struct work_struct *work)
 	mutex_lock(&ctrl_lock);
 	switch (ctrl->type) {
 	case SERVER_CTRL_TYPE_INIT:
-		server_ctrl_handle_init(ctrl);
+		if (server_ctrl_handle_init())
+			server_ctrl_handle_reset(ctrl);
 		break;
 	case SERVER_CTRL_TYPE_RESET:
 		server_ctrl_handle_reset(ctrl);
