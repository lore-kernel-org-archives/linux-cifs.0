Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991125;
	b=CZ7n7PiomPGnNLW/O/jBx/PnqcyW18sOtQy8Sk2F3QEJKRgaDAm48TTxbk+We6dtbIeK
	 K8p/QyQy7fEhlsUsS6AhNAg2vj9f/A5NDbdlAJcuMyQHYLcGakkCJQ6WPwxOWuS8CkiD2
	 TPJaNQqHwhdYbeHRZWJ1EbaCnDGJZkFmVsah3itNZHv6yc9HSr8LRp1q92mFwcv8i1ml/
	 OaUA+lsmQE6D41Bih1TTbqHeLYaHebSSrUy8PydmwAs43/JgdoaIdIDsgOrUQfJ6VFMba
	 bWjcri32XQsUsp2muZlZuPpDrVQd91yMx+AJM2/orlJgUmuGmwauY8NytUX5u64bN9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WxVA+IQq2YdK8hzQna3+FwpAxmmSqRPBQBXY02pZsGs=;
	b=Sy75aAMDEfDLvu1zEyDMByPlZfwakpppLeNcQy6VSbDDeg+mHXB/Fx4tncRgd0aLtX0G
	 cMvTEfhz7731xTcuCmGrVLJZUCVllKcPJzaZeo9knk6aDGYP98cKzsUrbWy7Anwo/3HeK
	 52zV0crZ6PLxkhAP5N544Yf8S6gtsh8h5c5SMQlmCB4wmiPlqJtjF7//ilY/L+bl/ANG5
	 mMMe7n+WfvAlx6lotgsLFXXy29eq85s3g553H7T540x9sc6nqG7oCeLJjXHf7r45FT3jr
	 YBS6HXQ5FqIvMHH2FAhBOTOrwlMGNtKFo6uFeEJV+LYNYwoAo65WNyBZzEQlvDCYT2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KxU5xyuG;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E51C606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 01:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E51C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KxU5xyuG
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b6202bd026so463958c88.0
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 17:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797991124; x=1798595924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WxVA+IQq2YdK8hzQna3+FwpAxmmSqRPBQBXY02pZsGs=;
        b=KxU5xyuGiG6w7QQg4NsCxmaWs8wLHRCuS1hBevyujynoj3m49QA2yDHFR1vmHJmkGE
         o535Z4oRAofQzrsWJ4NX/5rb3sUKv66YAi5hBqL3OMS402JKugEC6nJDj7vwAvpbsk+Z
         IUmW/tsksPSDYDeejwaoB9a5/6kj3HECStvp+ULJDpWXoFxSHy1/p69xqkonOHuKx8NY
         nbxYWGV6MxyIqxTX7IXKkHEFPGlFHlh31u9CpQuULqajMOAxCHJwA7aALyCCVfo25Egb
         6uDviX2K2LLM/d+jOFPXJKcDcAOGiRPVR9LvNOPj3tK77uakSh+jGXyRnffDAi0iONqy
         RI0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797991124; x=1798595924;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WxVA+IQq2YdK8hzQna3+FwpAxmmSqRPBQBXY02pZsGs=;
        b=XI0gwngY6htOUmHcXblGA/422LnC3Q3MaXsYqZKaC/1p+VBsngdl45CPRezJVPR4Gz
         LK6PDDghzJrfq4jbg9ws2/+piNfp1+c3WAUUghsKAAD0PvIdIfrdsFeYMlMYqGs2rnei
         l6fVu2NfPeZbPj0tY0fbDNHjvcH5DqRj9Kh7Jdjg5lom66q3sr0NDvZ1GmbeEChXUEyo
         Mtdk26+H4Vl7RByn8G1Nh3jnSPfynDSkHpZxaali9fcAEPF5kc2wfPYy4kKV5vNLsxut
         0CHa+GB8d5Cx3Epa3bxQzxoVsKAyi5nHh377HUhDqzYCCNiP/rvd9IbecE1XbUK80lcq
         +ixg==
X-Forwarded-Encrypted: i=1; AL+hErHqHPfAqF2AQfYHNtvJAQwjdhjOWZHaADcpgQWxNtZ23h3VeX4rIL0A+H074Toop3jz0E0a6yRCxKr7@vger.kernel.org
X-Gm-Message-State: AB4q+uFtkZutLhNdrf7E3Xu9Oo6Wy0g87KBM/kKwDtgTft2Be9REaXcA
	Dscvz/Hn2OJ/voMCNQojqzUe5s3FORuXvYRuYt+6RgQQc45nbGLBAKmuUQatct8AVGU=
X-Gm-Gg: AZFdTZeR72jwG3hXhFCufXdtlbjOEIFpw0bfQ3FB9TXRcA53xHH2UEulWg77ZZElZrX
	0u9P2LTiAQp2v+APOiolLPRRNqAs7Ew+/WQY+A53Td6Xw1qR/EuzhS4qgbaQAGJUAHURtoq/DIt
	0T1Jo2KykXiEsXVq5jrr8BgaC6hy3pWZyStRAYXeFEUqNn+ZGCqoJOfIxotsZH1OSCiI+K7CoAB
	A3ueKBjwAcT3oIaEMAsP0ro7D6+twmv5cM+caHM+LIlwLELbEGDAZabMnDElZh7bwkjejBINKdW
	GflLa/ieSpVeIW9MUdPtVE0fHw6/kRnnBXgjl8DQ8GRq77kdSs8sdqC1TfFtC9iWrRHNXNrZ2TQ
	MR1knzTW74ayu678ykqDU6KMTZNbeCFMk9mUDwpg143kMw2HqxWDxeCvmbnh4rGbND09N8RyKUg
	g2dVT+xXbfbapeA/0c3PFCBMl9R0AIhvWJTo6OJCwSZHKVPpyuwwmXJPotryr1HrF+hPVS86Ct9
	pGQwbr2uM9Sgj6GJVL33UcSZIsI/BV2CGcvfgYnvvVu7BoHKJX4FXz6y+QpuhkcyO0wU3KTk+r+
	LAfZNSrIiOe+KVDVVq8E8Cc+D2DaUwOcAMQdL9rB6VntqEy7dzox+zPpmaCmioy9xnN9f51Vmhk
	Liu7gE1+9ddo2/kcZzy2gOA==
X-Received: by 2002:a05:7023:c9e2:20b0:1c5:f60c:f87d with SMTP id a92af1059eb24-1c8b6996d15mr5062159c88.11.1797991124000;
        Tue, 22 Dec 2026 17:58:44 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm37260478c88.7.2026.12.22.17.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:58:43 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH] ksmbd: bound request buffers queued behind busy workers
Date: Wed, 23 Dec 2026 10:58:29 +0900
Message-ID: <20261223015829.18319-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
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

ksmbd_conn_handler_loop() allocates a buffer of the full PDU size for
every request it reads and hands it to a work item on the ksmbd-io
workqueue.  The only limit is max_inflight_req (8192 by default)
requests per connection; the bytes are not limited, and nothing limits
the total over all connections.  A request may be up to
SMB3_MAX_MSGSIZE plus max_write_size (about 4 MiB with the default max
write size).

While all workers are busy, the queued work items cannot start and
their request buffers stay allocated, so the memory held for queued
requests can grow until the system runs out of memory.

Account the buffers that have been read but whose work has not started
yet in a global counter.  The connection thread charges the buffer
before allocating it, the work releases the charge when it starts, and
the charge is released on every path that drops the buffer.  A request
that was decompressed is charged with its decompressed size.  When the
total would exceed 1/16 of RAM, the connection thread waits before
allocating, so further PDUs stay in the socket and TCP flow control
slows the sender.  A request is always admitted when nothing is queued,
so progress does not depend on the limit.

Work items that already started are not counted; their number is
bounded by the workqueue max_active.  This change does not make busy
workers available sooner; it only keeps the backlog from exhausting
memory.

Tested in KVM guests with the default ksmbd-tools configuration.  With
the workers kept busy, the queued buffers grew until the guest ran out
of memory without this change.  With it, memory stayed bounded, and
the server answered other clients again once the workers were free.
CIFS mount, read, write and directory listing work as before.

The problem was found, and this patch written and tested, with the
help of an AI assistant.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
The patch is against ksmbd-for-next (14be9d75aaad). It was tested on
mainline (db76e4b3b62c). On for-next only the place of the new field in
struct ksmbd_work and of the new prototype in connection.h differ,
because of req_mid and ksmbd_conn_set_request_id().

I did not test the unbound request workqueue that is now in for-next:
https://lore.kernel.org/linux-cifs/20261201032749.2224354-1-huiwen.he@linux.dev/
It is allocated with the default max_active as well, so I expect the
same backlog there.

The reproducer and the test details go to Namjae separately, not to
the list.

 fs/smb/server/connection.c | 53 ++++++++++++++++++++++++++++++++++++++
 fs/smb/server/connection.h |  3 +++
 fs/smb/server/ksmbd_work.h |  2 ++
 fs/smb/server/server.c     |  4 +++
 4 files changed, 62 insertions(+)

diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
index 0535019d9..a6dc34670 100644
--- a/fs/smb/server/connection.c
+++ b/fs/smb/server/connection.c
@@ -750,6 +750,49 @@ static void ksmbd_session_expiration_worker(struct work_struct *work)
 #define SMB2_TRANSFORM_MIN_SUPPORTED_PDU_SIZE	\
 	(sizeof(struct smb2_transform_hdr) + sizeof(struct smb2_hdr))
 
+/*
+ * Bytes of request buffers that have been read but whose work has not
+ * started yet, summed over all connections.  When the workers are busy
+ * these buffers pile up in the queue, so readers stop reading new PDUs
+ * once the total reaches a share of RAM.
+ */
+static atomic_long_t req_backlog = ATOMIC_LONG_INIT(0);
+static DECLARE_WAIT_QUEUE_HEAD(req_backlog_wq);
+
+static long req_backlog_max(void)
+{
+	return min_t(unsigned long, totalram_pages() / 16,
+		     LONG_MAX >> PAGE_SHIFT) << PAGE_SHIFT;
+}
+
+void ksmbd_conn_backlog_release(long size)
+{
+	if (!size)
+		return;
+	atomic_long_sub(size, &req_backlog);
+	if (wq_has_sleeper(&req_backlog_wq))
+		wake_up_all(&req_backlog_wq);
+}
+
+/* Always admit a request when nothing is queued, so a large PDU can pass. */
+static bool ksmbd_conn_backlog_reserve(struct ksmbd_conn *conn, long size)
+{
+	while (ksmbd_conn_alive(conn)) {
+		long cur = atomic_long_add_return(size, &req_backlog);
+
+		if (cur == size || cur <= req_backlog_max()) {
+			conn->req_backlog = size;
+			return true;
+		}
+		ksmbd_conn_backlog_release(size);
+		wait_event_freezable_timeout(req_backlog_wq,
+					     atomic_long_read(&req_backlog) + size <=
+					     req_backlog_max() ||
+					     !atomic_long_read(&req_backlog), HZ);
+	}
+	return false;
+}
+
 /**
  * ksmbd_conn_handler_loop() - session thread to listen on new smb requests
  * @p:		connection instance
@@ -778,6 +821,8 @@ int ksmbd_conn_handler_loop(void *p)
 
 		kvfree(conn->request_buf);
 		conn->request_buf = NULL;
+		ksmbd_conn_backlog_release(conn->req_backlog);
+		conn->req_backlog = 0;
 
 recheck:
 		if (atomic_read(&conn->req_running) + 1 > max_req) {
@@ -814,6 +859,8 @@ int ksmbd_conn_handler_loop(void *p)
 		/* 4 for rfc1002 length field */
 		/* 1 for implied bcc[0] */
 		size = pdu_size + 4 + 1;
+		if (!ksmbd_conn_backlog_reserve(conn, size))
+			break;
 		conn->request_buf = kvmalloc(size, KSMBD_DEFAULT_GFP);
 		if (!conn->request_buf)
 			break;
@@ -846,6 +893,10 @@ int ksmbd_conn_handler_loop(void *p)
 			if (ksmbd_decompress_request(conn))
 				break;
 			pdu_size = get_rfc1002_len(conn->request_buf);
+			/* Account for the decompressed buffer. */
+			atomic_long_add(pdu_size + 5 - conn->req_backlog,
+					&req_backlog);
+			conn->req_backlog = pdu_size + 5;
 		}
 
 		if (!ksmbd_smb_request(conn))
@@ -870,6 +921,8 @@ int ksmbd_conn_handler_loop(void *p)
 			break;
 		}
 	}
+	ksmbd_conn_backlog_release(conn->req_backlog);
+	conn->req_backlog = 0;
 
 	/* Exclude new break senders before draining their work references. */
 	spin_lock(&conn->request_lock);
diff --git a/fs/smb/server/connection.h b/fs/smb/server/connection.h
index 891612382..2a6b23701 100644
--- a/fs/smb/server/connection.h
+++ b/fs/smb/server/connection.h
@@ -73,6 +73,8 @@ struct ksmbd_conn {
 #endif
 	unsigned int			inet_hash;
 	char				*request_buf;
+	/* Backlog bytes charged for request_buf, see ksmbd_conn_handler_loop() */
+	long				req_backlog;
 	struct ksmbd_transport		*transport;
 	struct nls_table		*local_nls;
 	struct unicode_map		*um;
@@ -246,6 +248,7 @@ int ksmbd_conn_rdma_write(struct ksmbd_conn *conn,
 void ksmbd_conn_set_request_id(struct ksmbd_work *work);
 void ksmbd_conn_enqueue_request(struct ksmbd_work *work);
 void ksmbd_conn_try_dequeue_request(struct ksmbd_work *work);
+void ksmbd_conn_backlog_release(long size);
 void ksmbd_conn_init_server_callbacks(struct ksmbd_conn_ops *ops);
 int ksmbd_conn_handler_loop(void *p);
 int ksmbd_conn_transport_init(void);
diff --git a/fs/smb/server/ksmbd_work.h b/fs/smb/server/ksmbd_work.h
index ef9fd66f3..1c2400316 100644
--- a/fs/smb/server/ksmbd_work.h
+++ b/fs/smb/server/ksmbd_work.h
@@ -38,6 +38,8 @@ struct ksmbd_work {
 
 	/* Pointer to received SMB header */
 	void                            *request_buf;
+	/* Backlog bytes released when the work starts */
+	long				req_backlog;
 	/*
 	 * MessageId and Command of the request, set under conn->request_lock
 	 * once request_buf holds a plain SMB2 header, for smb2_cancel()
diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index f1e15ce80..d8298d766 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -509,6 +509,8 @@ static void handle_ksmbd_work(struct work_struct *wk)
 	struct ksmbd_conn *conn = work->conn;
 
 	atomic64_inc(&conn->stats.request_served);
+	ksmbd_conn_backlog_release(work->req_backlog);
+	work->req_backlog = 0;
 
 	__handle_ksmbd_work(work, conn);
 
@@ -543,6 +545,8 @@ static int queue_ksmbd_work(struct ksmbd_conn *conn)
 	work->conn = conn;
 	work->request_buf = conn->request_buf;
 	conn->request_buf = NULL;
+	work->req_backlog = conn->req_backlog;
+	conn->req_backlog = 0;
 
 	ksmbd_conn_enqueue_request(work);
 	ksmbd_conn_r_count_inc(conn);

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.47.3

