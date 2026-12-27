Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798369815;
	b=ZmxEUkjZsrJMbqjo/TCK7JyKtt4olvniFe8IhSBdPUxpvpG/t3n9ivekKJVFOh+EHVxK
	 OL59D88pCbBHtdoXUSN1s2bGEIo7ozg0HR3ZPBgPSYvOFB6ZRi9J9Bc/zFwIOGdPk1a91
	 ayKdoIuRm7L+VWQSay43EgRfmUDQ4QB3NKAGSrSlcNVnLgHtdsbnqci173xkUpNqpwQum
	 ZJq0/bdxhasfhoFcmVYQ/EbgnIPZ73YpbPGMMQc/AENDRvXdIVI5umwWsA8JIkgx+U6Gw
	 MVmG7itcv+nLtPWFUWK230r9KJd7b1mXbr+T0RlCTRVgOAombtrAl9pKs23y96lJrJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798369815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1pbrSBQfKzwSEzDv8dxi/5X3UxUwkKywwQ6NCDe510Y=;
	b=0RtwT5S+ubBYXwZIEdKn4npLKttQC1MLsw/OL96aHMuTzJebxuis1seGiqrXPVXWHU+3
	 D1dyv9FcXvQqcQ3LRn4q47o4EM06lbaJ/Xd3SqQ1SWQx8OApO3k36BNVrBE4bs4d6q9G+
	 mdCDbUMxhUVHHl2taq6+3cFR0Pzddje287agBNstmM0iHAhgP76qr8/Mw4fhdfhzgay9K
	 lqmzTDin8j12sCFmtHuEGe0eJ4FuCilWjqOPVpWqpCmBnq9yKKOIaqioZPiRv0nk2F8+K
	 kSLPVpE8UgPM6bLzTrq98PW+KpR4iXHZJ6Qjealf1cUVGrsNsGnkSQzzvWFcYaW2SJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmlwwtWe;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02E0606A31F
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 11:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D02E0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HmlwwtWe
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so30837735e9.3
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 03:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798369813; x=1798974613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1pbrSBQfKzwSEzDv8dxi/5X3UxUwkKywwQ6NCDe510Y=;
        b=HmlwwtWeOGv+EQOV1WtKSZOZ9BuLAcNv0Bdv3Fo9ky1BtBTHz2GCIC7r1O5dPr8bGb
         5/U7dZQQZdnWydBWcmb97u81bmw+p/mSEXWMxDyq3owp57j8Lm06jQO+9TPwFd0j8AQw
         JsfYAMiNE/XzsjMMdnEcQvzRiHK2dsPAxtsGBAprUJKprr2zCPfy5Q5ZMtvLpJHrx+hq
         KUHz60SpOgA/64PKc8hF2Fuyu1xIkC800Ibo96aehT9pD7xHfz/XvzGnobdcewk4Uwym
         LH5Nl7TwETc7CGyvb2LuZAWv4U1VjE0y7VRPB809xCPhVDgQ5r2OdqrN5Pbow5oiJdJP
         84cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798369813; x=1798974613;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pbrSBQfKzwSEzDv8dxi/5X3UxUwkKywwQ6NCDe510Y=;
        b=qQqEPm8ugIIBUVEVi3Ov2zN9xit9QqJe4w1nxySOwrjziNtMD39Dot/Oib1dtUxuMJ
         xUkBtJzTGC2tRaUPdpx8qC4y4rUXaK2sqS9r8Jj/btcZj+1kF7P1nrc7MC85n14qaump
         a9A6uxfQMhueYjhEqZA+KIoULI/RNcEqaRoOvodx2GWXQaLW1fzjI+aYdVqbSSJSlOdQ
         JuYr9y8uNQovAr5/dBBLB1Ko95Isz1o6Ac/bdMKKLLuczO0Ps8NNigYFEFUw/zH+hCm+
         9C4CyATmxjynUGCTeKpNEh8DYt9aThuiB9QpAJfvWjC19o1tHMxKfUtrZng+piv/qUAT
         Gmpw==
X-Forwarded-Encrypted: i=1; AL+hErE6SozzaT6R5cLBPf4R2G/HeW4Kh6kzPdZ4x0tcqONhJzaLtr6q4d24IV1I1Oossg2q4jTJEX+YAF1Z@vger.kernel.org
X-Gm-Message-State: AB4q+uEhlvOboY0JYCkkaIqeP/RCQsiyde4k9Q2RX5cktiAzFXSzWqWb
	lv9SRW1368sOXkwKQIaJZAY7+I3oFDy0IDcQv8aY2/4swhfPiBpHxQ7k
X-Gm-Gg: AZFdTZeRTbLG+Qz1+QpRzOCAzqRria6C5MLZgh+eT2CGXFiylDKoINwrF4JMJrztKXT
	PL7XyAuAWZq9HLIS9X0YtlDfMCSkDKv+N1ccjnT8pH1wFILqR8330vko7P5xymZ8sGejbX5bYbC
	apoJUjM+LEG6IRcGT5dmn45sAW3MjojcH4vfMozs1JG8YnxWOradfxeIOW9vfl7HxZ8xA92nB4A
	IkYjMvD6CMFWxLG3BzngD/kaSrgs1PFhED9INm6WHotihCdRjSGGilPRi0rDTyp0/QdWJTKSaJt
	fSiorN0LKmZRelJX/Ce7kJalXFTzLAkRs++4CsGxuktYvcJaqP68E5q9gzGK13OK4yAIZKZPY8e
	Ol2Ac4yJr2LXVAKZLf89A0chAYEq6rPH+m0zYyUR1BV558DkamsYJW18sm4GgY/PRKy3HiORAsd
	1PG3oTxFnhExxLVqNk76SbpdDbj1QdTM6SeR0heJ/cq9NhQ+gbYLdVhTZAbYCOvv/1jPxofx+YR
	jJUE+Xp/f+qGSzI+IvLjcZk1s++DTb+uPeQD+luA5NmiBYzWsLqWh6uYmmzUX74wS5xMrOJ+sxs
	zoV43+brFfQBSUYThs3CPLWMhROmuAraX85CpKGuMyuFB+8oA7Vp18Cbv13NnaQ449dsen5qzWd
	U03Ti0cs3CBEzxfhlnuiHYxQYuo3P+AxhXUuQLtLM34w=
X-Received: by 2002:a05:600c:3b9d:b0:4bd:ca55:7184 with SMTP id 5b1f17b1804b1-4bdcf85be56mr269671245e9.3.1798369813195;
        Sun, 27 Dec 2026 03:10:13 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:9814:0:e5cc:6901:e77a:a1a7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm636249065e9.6.2026.12.27.03.10.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 03:10:12 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	icb@fastmail.org,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] ksmbd: clear the cancel callback under request_lock
Date: Sun, 27 Dec 2026 13:10:09 +0200
Message-ID: <20261227111009.78925-1-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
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

release_async_work() unlinks the work from conn->async_requests under
request_lock, but then clears cancel_fn and frees cancel_argv after
dropping the lock. A blocked lock is still on conn->requests at that point,
and stays there until the request is finished.

An SMB2_CANCEL without SMB2_FLAGS_ASYNC_COMMAND looks the request up by
MessageId on conn->requests. smb2_cancel() holds request_lock while it
runs the callback, but nothing stops release_async_work() from freeing
cancel_argv, and smb2_lock() from freeing the file_lock it points to,
in the meantime. When a blocked lock is granted while the client
cancels it, the callback uses freed memory:

  BUG: KASAN: slab-use-after-free in smb2_remove_blocked_lock+0xaf/0xc0 [ksmbd]
  Read of size 8 by task kworker/u17:0/41
  Workqueue: ksmbd-io handle_ksmbd_work [ksmbd]
  Call Trace:
   smb2_remove_blocked_lock+0xaf/0xc0 [ksmbd]
   smb2_cancel+0x5f0/0xa50 [ksmbd]
   handle_ksmbd_work+0xaba/0x21e0 [ksmbd]
   process_one_work+0x8f9/0x1880

setup_async_work() has the matching problem. It sets cancel_fn and
cancel_argv without the lock, so a cancel by MessageId can see the
callback before its argument.

Set and clear both fields under request_lock, and free the argument
after they were cleared. A cancel then either finds no callback, or
finishes running it before release_async_work() returns.

The report is from a test kernel in which the two paths were made to
overlap.

Fixes: 3a9b557f44ea ("ksmbd: delete asynchronous work from list")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Reviewed-by: Ian Bridges <icb@fastmail.org>
---
v2: comments only. Say why the cancel callback is installed under
    request_lock, and that the work must be off fp->blocked_works before
    release_async_work() (Ian Bridges). Add Reviewed-by.

 fs/smb/server/smb2pdu.c | 34 ++++++++++++++++++++++++----------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 3d4045176db..45c433fc2e0 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1322,14 +1322,22 @@ smb2_get_name(const char *src, const int maxlen, struct nls_table *local_nls)
 	return name;
 }
 
-/* Link a fully initialized async work item unless the connection is closing. */
+/*
+ * Install the cancel callback of an async work item and link the item, unless
+ * the connection is closing. The callback is installed under request_lock,
+ * because the work is already on conn->requests and an SMB2_CANCEL that names
+ * its MessageId could otherwise see the callback without its argument.
+ */
 static bool ksmbd_conn_link_async_request(struct ksmbd_conn *conn,
-					  struct ksmbd_work *work)
+					  struct ksmbd_work *work,
+					  void (*fn)(void **), void **arg)
 {
 	bool linked = false;
 
 	spin_lock(&conn->request_lock);
 	if (!ksmbd_conn_exiting(conn) && !ksmbd_conn_releasing(conn)) {
+		work->cancel_fn = fn;
+		work->cancel_argv = arg;
 		if (list_empty(&work->async_request_entry))
 			list_add_tail(&work->async_request_entry,
 				      &conn->async_requests);
@@ -1352,14 +1360,10 @@ int setup_async_work(struct ksmbd_work *work, void (*fn)(void **), void **arg)
 	}
 	work->asynchronous = true;
 	work->async_id = id;
-	work->cancel_fn = fn;
-	work->cancel_argv = arg;
 
-	if (!ksmbd_conn_link_async_request(conn, work)) {
+	if (!ksmbd_conn_link_async_request(conn, work, fn, arg)) {
 		work->asynchronous = false;
 		work->async_id = 0;
-		work->cancel_fn = NULL;
-		work->cancel_argv = NULL;
 		ksmbd_release_id(&conn->async_ida, id);
 		return -ESHUTDOWN;
 	}
@@ -1374,15 +1378,25 @@ int setup_async_work(struct ksmbd_work *work, void (*fn)(void **), void **arg)
 void release_async_work(struct ksmbd_work *work)
 {
 	struct ksmbd_conn *conn = work->conn;
+	void **cancel_argv;
 
+	/*
+	 * The work may still be on conn->requests, where an SMB2_CANCEL that
+	 * names its MessageId can find it. Clear the callback under request_lock,
+	 * which smb2_cancel() holds while it runs the callback.
+	 *
+	 * A close runs the callback under fp->f_lock only, so the work must be
+	 * off fp->blocked_works before this function is called.
+	 */
 	spin_lock(&conn->request_lock);
 	list_del_init(&work->async_request_entry);
+	work->cancel_fn = NULL;
+	cancel_argv = work->cancel_argv;
+	work->cancel_argv = NULL;
 	spin_unlock(&conn->request_lock);
 
 	work->asynchronous = 0;
-	work->cancel_fn = NULL;
-	kfree(work->cancel_argv);
-	work->cancel_argv = NULL;
+	kfree(cancel_argv);
 	if (work->async_id) {
 		ksmbd_release_id(&conn->async_ida, work->async_id);
 		work->async_id = 0;

base-commit: 77633aa6d1cdda99a1279d2697a6c525937a5b56
-- 
2.43.0

