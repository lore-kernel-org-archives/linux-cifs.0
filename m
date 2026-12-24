Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798147422;
	b=bPzvuD43Vv3o0Bh9Wm1s8TpDD2cwgIHROS1bS/QD9355KWK/k5WUJDJ9P2gNecsjhlY6
	 iBiAcwKZlL1F+6Vge6G0wIkTGJilA09J2mSsT5NJAoC3JwmQD4gBb7tR6qdt3RWRR/S2Y
	 fo2HlXIf2j4mihIbDRvf+TQ6W4o8jhjz2JO5+F3KxCH+yYiJqcQwX2zBW9drlwYXL25Vt
	 H/CWvcU+tYoa2bFmGVMdKi4cluTKWpM6CZl08XzPrpvEvlLugPWPoDCDXKx8et6isQXrt
	 j2A4GaEDi8r1Y2mZI1UsvaZSBOBqB6RjgUd5GdcAlRuEnwYqgaz6rZ51egULwirOX/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798147422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cob3hEM4ceCAcpjLpQVoxEF+jxUs5M446pRnvUDZdwQ=;
	b=E6h4+M4h9RpBljHm0msquKSLxGWwsUwcYMuf2j2MIF380DWD8iBCP/uM4MslA5OXyZwC
	 iCA3PIBAgMwnBORXvxIFkfbnvsya97piNdVjpywlTOZeS9nmo/XX964MaINT0C5+CH6qZ
	 60IK8geJir8QRR/L/5gNSykRjrJx3ZTuq9fIIK2eDvXnVL8+GtjttlFbxPF5lGgJFvzM5
	 soAAEerxydtXVHYEs9onuGjkdcdOS+Md0kowymLFeB2VTm/KNvZc0fG2AMW20NNSPxO/a
	 W5OWS05p79braXGJ4nXYnwpV2UIOKjEisGSlXsYbsA/5r50i3rRCLBMQLRwSwMoZRJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iBmyRfs5;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8600F606A68A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 21:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8600F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iBmyRfs5
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so21496915e9.3
        for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 13:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798147420; x=1798752220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cob3hEM4ceCAcpjLpQVoxEF+jxUs5M446pRnvUDZdwQ=;
        b=iBmyRfs56cTuC0H+CD9OCViz5yUBdH0ALb4fIbN+/Vsj90xn9cqiQQ9LkGB0mkKcje
         IxjRbBiKo03lbhxtLPmAahj2NP9mYc+3RFN7S7be8YMGn/Mo9DPPGrnjw6ZGt4FfGifF
         sxn5zAWu1mHlpCrKvjjCnP4B8HOr/NexQ4KvYJcPa035Y3X/i2NrPltZn/A/hJ3RTxNN
         ZgmFAEqnZik/MMZ233XS0s8o6VFbb79ZNM0Dq1pUIa4yvqgp0ZL40xbJRJTllVJX6XzS
         G5FGADyqbiMd8GkLisiVGlRixrUqP9W30Nmqsb1tAGqv+zsZowCLcStj23X1dzFachDo
         vavA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798147420; x=1798752220;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cob3hEM4ceCAcpjLpQVoxEF+jxUs5M446pRnvUDZdwQ=;
        b=GOT0x/Y2BpEWSSP3fMvTYMxhRXvsDB6qK+8EPD4EkVS4m4FL0X2YhpyyazUfJcXQao
         M7wxRXdQb9se7ncOhMacqGXISspASrBqvToaOAwPHGYeTqLQ2JD7TuUxv2EP0Fc+doTp
         PL3RWNNZYf7umeXJh/mpdt3Ko7rmSiDnq8djAhXAVGNoF/HDUzN8ACjEiXiyBIdZXP/l
         Tbkg4LfqvLEWJtxFos0tJ2GZjlW6ddFjNzTXWTvGAtgPpWqBjshwr+czsVvzFzGW7Lcr
         oi+gzejqtCHcUUt/35PRh+tUYMxhUWCA499KIqKmSLPkAPY2OPebEYlLCuXfj1bgo6Ok
         IulQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ33H5iSdCIoXaYCWHZ62x5DbdVsEBd5Zzocq1oUw9FdEYJCqIb7HeNMQW2p1ZZgoJoSpTbRQSav7D@vger.kernel.org
X-Gm-Message-State: AB4q+uHbkPM8gvpj5j0FBLeVlpUTx05ZVCAB6UGlGr9/BFzTNucLGCZk
	ohWhF7dq5LA1pzrJaYM6I+kB2cE1zXpSA6aIq+UNOiv5C87ufWIbAUozS9QNs+Cd7+U=
X-Gm-Gg: AZFdTZepYG/SC7QfWsNXbkBnH3/gQz9qzh1qpe2RbELTKeKeEEyGaevZ2pQyvw+vkHp
	WNUGsNQNpR+ivT0TwuzXVF05+oELeotIKyZbl51IFoi2FOztqmMY7vjyJr8EebMEj6rmR9vNbFX
	qYdLIj1s0n5voBRfDHQuvZ0Qx6aJDlEfEQSqnSaHX52EdXEg/pvMAW9MS+WbTHtvaBKmfGN79dQ
	hlk9C0xY/svi8wNbYFTDk1Zy3TuFT2FZL8R1GSzb4z50qba6HYDnB1Qm1czjenpzNg+NywLAZu+
	OgYspVq44X0tQMEwl47FvHbF4pa5CY1ct/1s6Jqko/T4Wfi/pW/B/g4BbosRhwkW227wLmoftXf
	e+LPwkTIaAAH1iB4CobkykSGdd9onZsbeVa0l8slMaDwleTVsJBYr2SqaBO9tI+17FuIGM1JQ90
	O93aEd3dti8y7Nhg7h9Pr6XeFHSNqKyU8YcfuYCAg6lJDADVltbq8cSUiouUMZMuKj68mw/uZiz
	pnICGHe5D8ZM2r14MQgEmaFL2cq+LPIUfQxXJOLG1heV/vPkGoHXXoS34D0Mc0SH5Au0CVVo7Wc
	TuaDW7Dj81mZ17ijmIsGQPZGYMgFkZO8hyhJSbHRoN0Vr85pf6lbzZfYF19c0LKS/yi0FxUvyoS
	zJaew9Ntt28egHkSygsB6dsOuBHyos6CgweXW6CCnKj9qL4Eg
X-Received: by 2002:a05:600c:c107:b0:4bd:c114:f278 with SMTP id 5b1f17b1804b1-4bdcf8a16f6mr135495255e9.17.1798147419942;
        Thu, 24 Dec 2026 13:23:39 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:9813:6900:7410:d523:29f4:53a5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm22674408f8f.54.2026.12.24.13.23.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 13:23:39 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: clear the cancel callback under request_lock
Date: Thu, 24 Dec 2026 23:23:37 +0200
Message-ID: <20261224212337.66978-1-mike.michalo@gmail.com>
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
---
 fs/smb/server/smb2pdu.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 0888639227e..0656a6f9124 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1323,12 +1323,15 @@ smb2_get_name(const char *src, const int maxlen, struct nls_table *local_nls)
 
 /* Link a fully initialized async work item unless the connection is closing. */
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
@@ -1351,14 +1354,10 @@ int setup_async_work(struct ksmbd_work *work, void (*fn)(void **), void **arg)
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
@@ -1373,15 +1372,22 @@ int setup_async_work(struct ksmbd_work *work, void (*fn)(void **), void **arg)
 void release_async_work(struct ksmbd_work *work)
 {
 	struct ksmbd_conn *conn = work->conn;
+	void **cancel_argv;
 
+	/*
+	 * The work may still be on conn->requests, where an SMB2_CANCEL that
+	 * names its MessageId can find it. Clear the callback under request_lock,
+	 * which smb2_cancel() holds while it runs the callback.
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

base-commit: a7d0bbf322f05eff5c875cec15387adad2821fcd
-- 
2.43.0

