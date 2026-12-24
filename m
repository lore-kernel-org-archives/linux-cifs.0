Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075218;
	b=QarnMZrTD68pkoziWHNt4UYFh8n1/MPZWzo7xduSNQsYMDTYWP+crVtSxZvafkAWtXAP
	 i6ZBYlL+LqGbxFXmSI9hUJCs+es24exSwPro8ynm2aY0EiYM2/T3EQtY13ZsWzMXblKFY
	 aLAJF9x9AxQ5rFWuLZDSMwBUu2kG2owtmrhGyoCQWS/F4zhUS9swNHQLP1x4XaFl1vsRX
	 ChkJLrVGqAzlGXuaOE2ftRYuCe2pXvUyNNzVnAYW7eSrqavPuZWfgt5ttaFyPrYyGkrx7
	 stlNIdRUeN8UbYjqp0h05X2VDUeelbsH/BgaO3+uH7/GywQrlIVbCzj29Y9HH3iygSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CNvLA4mMohvekn7aTr6XneaFGtqh1Em/e5VZtvcaQh8=;
	b=JFwtcAEuo+HrFi0Npf6LalwKr2MO45eO4E1fk0C/CTAeBVurFixHjOTCZ6H/85V1C6zM
	 Wak77BOkSqCDKAFyKpytLCiBjmfpsWCgzbu4w9Jafr5hBM1iD/CvRjOaNslerd/k7EVm5
	 nXOhTQGmCWej/vm48f1z4gPiE7VAL+SaeZXAl3goo3IsoNXt1ce/rQiZLRhbv0uys1nE5
	 b0hXwUaHj4mxzsXqs+lelc895Tl9EaLdkQOk2NoPMPiXdIn+nP3k4JBQnLw/verX4g1si
	 v5gCiIh4AvJO6Wm2mJVSqVOZd6hirBd6hU/QXSWO+/IAYbGyC4UggYcN7c5n/ySABiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BQftYbIV;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650E5606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 650E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BQftYbIV
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a3a7cb097so4664265eec.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 17:20:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798075217; x=1798680017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CNvLA4mMohvekn7aTr6XneaFGtqh1Em/e5VZtvcaQh8=;
        b=BQftYbIVFDzI4UC2gceXKhxrA6W915uOI9V7kNCX7G/0w0BoiHRd0iYDyPNk42TqCt
         qoZE/h7ZmlBMAqqG4jnsw9w17C4Nl+ilwpeyWxp8QZVdms7FZw8gnhZ8VQuoBlZr7hYD
         3uIkTKVxVQcTh8HomIyU2Z3oayH6BiyIKzMpGJ/XkH/ojBOg9QMIrN3J4QB1bDI9atg9
         w4ldXA+tCKBdcatRYm+AFy0r+61XlUHpl4v5+Y/g6EcSHnci6b8ikjbtwaqpoxTwyRZG
         fSkpR74yI/2e6e2AuhfzHT0dglhKpZfsQDCQH4WZzzJCFCoJQMkkA/D8wCpU2tleGRAj
         2Eeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075217; x=1798680017;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CNvLA4mMohvekn7aTr6XneaFGtqh1Em/e5VZtvcaQh8=;
        b=C3zvNbmjlpgXFTqxvquvYvLGgUUv344PHQG41TDtlQ2cVWG5NSfM1+cYzncSImjVV1
         TNiUvDT5hEZoisTKJ/IQcrxE9LTCsRXHcwsjIyUTrSczWKbwT8IhWZr/O9ui1EpkHLEO
         q4Ksx/QyQ8p1Xm0vYRm89nMbNVZsyIe7d2LMS9JEa1/SMSfS/76/RhUmcrXrjydt0M6N
         n34WlvFqV95ENFBRJ3aygfPnEYwwnSCfsaxkga0MZXusojoZD2oo3Q7Y8d7KOvr35mWv
         R343FCYV17meLS4/HrsEtZ2ppttvpJAGNu3AYOS/HBZ35S6vC59vfPY+S7F904o6vRVY
         CkGw==
X-Forwarded-Encrypted: i=1; AL+hErEYTOYlQbUzBHfHIPPUhRExBJ9Eif8u1akMBiR2KeCOZukJDNCDHjdyxfkITBUk9ywoDbmvIlZ+MfmT@vger.kernel.org
X-Gm-Message-State: AB4q+uG3OolLs1Ild3Dx3zSDIbRTwTFXjounSZXBVMgIFFfy2/wo/q1R
	pQXezW9EGg7NOSuPME9MZY1vwrP2Ts3a8vQ+LOamXTTyDZS5QN5xaXB//o/cvJw1dBoJuNKBiLG
	YYNmA
X-Gm-Gg: AZFdTZdcYWfo4BOG+LE+4YIK+ZaLOtM5gmrU9S3t4zSVvUEgMqfMW0EWHfouTD07izy
	eMm7yCnneWs6y+ke+ZRRG/Olfv/3PVyurr4qAlXzxpWMN673OpFEeUtta0gKpidNwguak6nJgyy
	rtuL23fFN7iLlepUntQlbwV2uMb9F06s7xlNdImZHgC1zrH95x9fjZ2APa2dEVgWf6wop1s7ku5
	1AJ3Oy1gYpRE+8/VDd8EDnV71K+TK8QQRlzwVPDPbwmsGp9K5nB3bEIRlfBmjKz34u/9oYAYNCH
	32Kj44XOJeCh/ZopgHl/upxKDtSEgC9Ls5zUwo4Q5nJxOOvSW3QVr9YdhaH6Q0ckOoiZZdAgvc3
	HogiaiqOq4TFdRzr2q1RA/kPGbzr9go8mxkLz5LTqSRo4wcN/02ySKJ1NTD1rco8YilyEYTxnvT
	k0X8FQXxYz07LzLvFfbJRWIHIcKHcmtEcpWnFTm8HtayWmJArL5psaDQnOpqPlQJljMWzQldHbT
	i/U8kpLrFlmJ8ic6OsO21LPo7Tz58G2MB0E6BRhceO3mPtmwl10JQKqSOtDscqKqL5CEMzBYuvZ
	7TQbJg/kea8KNK14yVK9ZxwaMGAE8v2M1o3eORdAYce+OJd+/uVLToAAwiolxkvfuwmF471KeuZ
	hS8Vi65rO2UIoZ62o12TH2g==
X-Received: by 2002:a05:701a:699f:20b0:1b2:4e79:bfb0 with SMTP id a92af1059eb24-1c9b8c28015mr6271809c88.23.1798075217409;
        Wed, 23 Dec 2026 17:20:17 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm47204998c88.0.2026.12.23.17.20.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:20:17 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH v2] ksmbd: bound the request buffers held per connection
Date: Thu, 24 Dec 2026 10:20:06 +0900
Message-ID: <20261224012006.772-1-choam2426@78researchlab.com>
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
every request it reads, and the buffer stays allocated until the work
of the request is freed.  For a request that waits in a worker, that
can be much later.  The only limit is max_inflight_req (8192 by
default) requests per connection; the bytes are not limited.  A request
may be up to SMB3_MAX_MSGSIZE plus max_write_size (about 4 MiB with the
default max write size), so the memory held for the requests of one
connection can grow until the system runs out of memory.

Count in the connection the bytes of the request buffers that its works
hold, from the time a work is queued until its buffer is freed.  While
they are at least ksmbd_max_allowed_pdu_size(), the largest request
the connection may send, stop reading from that connection until
buffers are freed.  The client then waits in TCP flow control, and other
connections are not affected.  One request of the largest size is
always admitted, so a connection holds at most about twice that size
(plus one request being decompressed): 32 KiB before the session is
set up, about 8 MiB after it with the default max write size.  The
total over all connections grows with their number, which the max
connections setting bounds.

On a connection that negotiated compression, an encrypted request can
turn out to be compressed, so it is charged as the largest request it
may be decompressed to until its work has decrypted it, and then as the
size of its buffer.  A compressed request that is not encrypted is
decompressed before its work is queued and is charged its decompressed
size.

Requests that wait are cancelled only when the connection ends, which
the handler notices by reading the socket.  While it waits for buffers,
it therefore checks once a second, through a new transport op, whether
the peer has closed the connection, and then ends the connection
without reading the rest: a compressed request can take far more
memory than it takes on the wire.  stop_sessions() wakes the handler.

Tested in KVM guests (2 vCPUs, 1 or 2 GiB, KASAN and lockdep) on
mainline 204d9a62039b with the default ksmbd-tools configuration, 3
runs per case.  The cases that ran the guest out of memory without this
change, with plain and with compressed requests held by up to 34
connections, kept MemAvailable above 1 GiB (about 1.3 GiB when idle)
with it.  With 120 authenticated connections, each sending more
waiting requests than its limit, the guest still ran out of memory
with this change (3 of 3 runs), as it did without it (1 run).

While some connections sent large requests slowly, ECHO,
SESSION_SETUP and byte-range lock requests of other clients were
answered within 15 ms.  Stopping the server while connections waited
for buffers ended them within a second.

cifs.ko (vers=3.1.1, 4 MiB rsize and wsize) wrote, read and compared
256 MiB buffered and with O_DIRECT, wrote and read files in parallel
over one and over four connections, and ran metadata operations, which
it sends as compounds.  A raw SMB2 client sent a compounded CREATE,
WRITE, READ and CLOSE, a 4 MiB WRITE, pipelined 4 MiB WRITEs and 120
concurrent connections.  All passed, and the times were within the
run-to-run variation of those without this change.  No KASAN or
lockdep report.

The problem was found, and this patch written and tested, with the
help of an AI assistant.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
Changes in v2, after Sashiko's review of v1:
https://lore.kernel.org/linux-cifs/sashiko-outbox-285256@kernel.org/

v1 limited the buffers of requests whose work had not started, over
all connections together (1/16 of RAM).  The review was right that
this neither bounds the memory nor keeps the server responsive, and
testing confirmed both:

- v1 released the charge when a work started, so requests that wait
  in a worker were not counted.  With v1 the guest still ran out of
  memory, as without it.
- One client could fill the global limit and stop the reading of every
  connection, including the one that would release the waiting
  requests.  With v1, ECHO, SESSION_SETUP and byte-range lock requests
  of other clients timed out while some connections sent large
  requests slowly.

v2 drops the global limit.  Each connection is limited by itself, and
a buffer is counted until it is freed.  This also covers the other
points of the review: compressed requests are counted by their
decompressed size, the counter is a per-connection atomic_long_t, only
the handler of that connection waits for it, on the existing
req_running_q, which is woken when a buffer is freed, and the handler
is woken when the server stops.

The subject of v1 was "ksmbd: bound request buffers queued behind busy
workers":
https://lore.kernel.org/linux-cifs/20261223015829.18319-1-choam2426@78researchlab.com/

With cifs.ko the limit was reached when more than one 4 MiB WRITE was
outstanding on a connection; the handler then waited until one of them
was freed.

On a connection that negotiated compression, an encrypted request is
charged the largest size until its work has decrypted it.  Such
requests are therefore read one at a time ahead of the workers.
cifs.ko mounted with seal,compress, with seal and with compress wrote,
read and compared 256 MiB buffered and with O_DIRECT and ran metadata
operations, 3 runs each with and without this change.  All passed, and
no time was longer than without this change by more than the
run-to-run variation.  With seal,compress the handler waited before
almost every request (1635 of 1639 in an instrumented run).  These
guests are slow (an encrypted 256 MiB write took 4 to 5 s), so the
effect on a faster network or CPU is not known.

A connection whose waiting requests alone reach the limit stops reading
until one of them completes or the connection is closed.  The requests
that normal clients leave waiting (LOCK, CHANGE_NOTIFY) are a few
hundred bytes.  With cifs.ko, two blocking byte-range locks waited on a
connection while buffered 4 MiB writes on it reached the limit (seen
in an instrumented run).  The cancel of one waiter, the unlock and the
close by the holder worked as expected, 3 rounds in each of 3 runs.

A client that closes a connection with data still unsent puts its FIN
behind that data, so the handler does not see it.  In one test, with
the client's tcp_orphan_retries set to 1, such connections stayed for
about 4 to 5.5 minutes, until the client's TCP gave up; with the
default this can take longer (not tested).  They hold no more than
connections that are still open.

The patch is against ksmbd-for-next (14be9d75aaad), where it was built
with W=1 but not run.  It was tested on mainline 204d9a62039b, to which
it applies with git am.  SMB Direct was built but not tested.  It does
not apply to v7.3.10 as is (context in connection.h, ksmbd_work.h and
transport_tcp.c); not backported or tested there.

 fs/smb/server/connection.c     | 59 ++++++++++++++++++++++++++++++++++
 fs/smb/server/connection.h     |  5 +++
 fs/smb/server/ksmbd_work.c     |  1 +
 fs/smb/server/ksmbd_work.h     |  2 ++
 fs/smb/server/server.c         | 22 +++++++++++++
 fs/smb/server/transport_rdma.c |  6 ++++
 fs/smb/server/transport_tcp.c  |  7 ++++
 7 files changed, 102 insertions(+)

diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
index 0535019d9..6ad02d90f 100644
--- a/fs/smb/server/connection.c
+++ b/fs/smb/server/connection.c
@@ -304,6 +304,7 @@ struct ksmbd_conn *ksmbd_conn_alloc(void)
 		conn->um = NULL;
 	INIT_WORK(&conn->release_work, __ksmbd_conn_release_work);
 	atomic_set(&conn->req_running, 0);
+	atomic_long_set(&conn->req_bytes, 0);
 	atomic_set(&conn->r_count, 0);
 	atomic_set(&conn->refcnt, 1);
 	atomic64_set(&conn->session_count, 0);
@@ -421,6 +422,41 @@ void ksmbd_conn_try_dequeue_request(struct ksmbd_work *work)
 	wake_up_all(&conn->req_running_q);
 }
 
+/*
+ * Charge the request buffer of @work to its connection as @size bytes, in
+ * place of what was charged for it before.  The charge stays until the work
+ * frees the buffer, also while the work waits for a lock or a change
+ * notification.
+ */
+void ksmbd_conn_charge_request(struct ksmbd_work *work, unsigned int size)
+{
+	struct ksmbd_conn *conn;
+	long delta = (long)size - (long)work->req_charge;
+
+	if (!delta)
+		return;
+
+	conn = work->conn;
+	work->req_charge = size;
+	atomic_long_add(delta, &conn->req_bytes);
+	if (delta < 0)
+		wake_up(&conn->req_running_q);
+}
+
+/* The requests of @conn hold a maximum-size request worth of buffers */
+static bool ksmbd_conn_req_bytes_full(struct ksmbd_conn *conn)
+{
+	return atomic_long_read(&conn->req_bytes) >=
+		ksmbd_max_allowed_pdu_size(conn);
+}
+
+static bool ksmbd_conn_peer_closed(struct ksmbd_conn *conn)
+{
+	struct ksmbd_transport *t = conn->transport;
+
+	return t->ops->peer_closed && t->ops->peer_closed(t);
+}
+
 static void ksmbd_conn_cancel_async_requests(struct ksmbd_conn *conn)
 {
 	struct ksmbd_work *work, *tmp;
@@ -786,6 +822,27 @@ int ksmbd_conn_handler_loop(void *p)
 			goto recheck;
 		}
 
+		/*
+		 * Likewise stop reading from this connection while its requests,
+		 * including those that wait in a worker, hold a maximum-size
+		 * request worth of buffers.  The client then waits in TCP flow
+		 * control, and the other connections are not affected.
+		 *
+		 * Waiting requests are only cancelled when the connection ends,
+		 * so check every second whether the client has closed it, and
+		 * then end it without reading the rest: a compressed request
+		 * can take far more memory than it takes on the wire.
+		 */
+		if (ksmbd_conn_req_bytes_full(conn)) {
+			if (ksmbd_conn_peer_closed(conn))
+				break;
+			wait_event_interruptible_timeout(conn->req_running_q,
+							 !ksmbd_conn_req_bytes_full(conn) ||
+							 !ksmbd_conn_alive(conn),
+							 HZ);
+			continue;
+		}
+
 		size = t->ops->read(t, hdr_buf, sizeof(hdr_buf), -1);
 		if (size != sizeof(hdr_buf))
 			break;
@@ -996,6 +1053,8 @@ static void stop_sessions(void)
 		t = target->transport;
 		if (t->ops->shutdown)
 			t->ops->shutdown(t);
+		/* The handler can wait for buffers instead of reading. */
+		wake_up_all(&target->req_running_q);
 		if (atomic_dec_and_test(&target->refcnt)) {
 			ida_destroy(&target->async_ida);
 			t->ops->free_transport(t);
diff --git a/fs/smb/server/connection.h b/fs/smb/server/connection.h
index 891612382..cf9319a0d 100644
--- a/fs/smb/server/connection.h
+++ b/fs/smb/server/connection.h
@@ -86,6 +86,8 @@ struct ksmbd_conn {
 	unsigned long			last_active;
 	/* How many request are running currently */
 	atomic_t			req_running;
+	/* Bytes of request buffers held by the works of this connection */
+	atomic_long_t			req_bytes;
 	/* References which are made for this Server object*/
 	atomic_t			r_count;
 	unsigned int			total_credits;
@@ -187,6 +189,8 @@ struct ksmbd_transport_ops {
 	void (*shutdown)(struct ksmbd_transport *t);
 	int (*read)(struct ksmbd_transport *t, char *buf,
 		    unsigned int size, int max_retries);
+	/* The peer has closed the connection or it has failed. */
+	bool (*peer_closed)(struct ksmbd_transport *t);
 	/* Retained bytes must be privately owned before a full result is returned. */
 	int (*writev)(struct ksmbd_transport *t,
 		      const struct ksmbd_transport_write *tx);
@@ -246,6 +250,7 @@ int ksmbd_conn_rdma_write(struct ksmbd_conn *conn,
 void ksmbd_conn_set_request_id(struct ksmbd_work *work);
 void ksmbd_conn_enqueue_request(struct ksmbd_work *work);
 void ksmbd_conn_try_dequeue_request(struct ksmbd_work *work);
+void ksmbd_conn_charge_request(struct ksmbd_work *work, unsigned int size);
 void ksmbd_conn_init_server_callbacks(struct ksmbd_conn_ops *ops);
 int ksmbd_conn_handler_loop(void *p);
 int ksmbd_conn_transport_init(void);
diff --git a/fs/smb/server/ksmbd_work.c b/fs/smb/server/ksmbd_work.c
index 33e930a62..014122a50 100644
--- a/fs/smb/server/ksmbd_work.c
+++ b/fs/smb/server/ksmbd_work.c
@@ -93,6 +93,7 @@ void ksmbd_free_work_struct(struct ksmbd_work *work)
 	kfree(work->tr_buf);
 	kvfree(work->compress_buf);
 	kvfree(work->request_buf);
+	ksmbd_conn_charge_request(work, 0);
 	if (work->iov != work->iov_inline)
 		kfree(work->iov);
 
diff --git a/fs/smb/server/ksmbd_work.h b/fs/smb/server/ksmbd_work.h
index ef9fd66f3..99eaef86a 100644
--- a/fs/smb/server/ksmbd_work.h
+++ b/fs/smb/server/ksmbd_work.h
@@ -38,6 +38,8 @@ struct ksmbd_work {
 
 	/* Pointer to received SMB header */
 	void                            *request_buf;
+	/* Bytes charged to conn->req_bytes for request_buf */
+	unsigned int			req_charge;
 	/*
 	 * MessageId and Command of the request, set under conn->request_lock
 	 * once request_buf holds a plain SMB2 header, for smb2_cancel()
diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index f1e15ce80..5d7cb474a 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -261,6 +261,8 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 
 	if (conn->ops->is_transform_hdr &&
 	    conn->ops->is_transform_hdr(work->request_buf)) {
+		/* Decryption keeps the buffer, decompression replaces it. */
+		unsigned int buf_size = get_rfc1002_len(work->request_buf) + 5;
 		u64 tr_sess_id;
 
 		if (get_rfc1002_len(work->request_buf) <
@@ -290,7 +292,9 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 				ksmbd_conn_abort(conn);
 				return;
 			}
+			buf_size = get_rfc1002_len(work->request_buf) + 5;
 		}
+		ksmbd_conn_charge_request(work, buf_size);
 
 		/* The decrypted payload must now be a complete SMB2 request. */
 		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
@@ -517,6 +521,22 @@ static void handle_ksmbd_work(struct work_struct *wk)
 	ksmbd_conn_r_count_dec(conn);
 }
 
+/*
+ * Bytes to charge for the request buffer of a new work.  An encrypted
+ * request can turn out to be compressed once its work has decrypted it, so
+ * until then charge it as the largest request it can be decompressed to.
+ */
+static unsigned int ksmbd_request_charge(struct ksmbd_conn *conn, void *buf)
+{
+	/* 4 for rfc1002 length field, 1 for implied bcc[0] */
+	unsigned int size = get_rfc1002_len(buf) + 5;
+
+	if (conn->compress_algorithm != SMB3_COMPRESS_NONE &&
+	    conn->ops->is_transform_hdr && conn->ops->is_transform_hdr(buf))
+		size = max(size, ksmbd_max_allowed_pdu_size(conn) + 5);
+	return size;
+}
+
 /**
  * queue_ksmbd_work() - queue a smb request to worker thread queue
  *		for processing smb command and sending response
@@ -543,6 +563,8 @@ static int queue_ksmbd_work(struct ksmbd_conn *conn)
 	work->conn = conn;
 	work->request_buf = conn->request_buf;
 	conn->request_buf = NULL;
+	ksmbd_conn_charge_request(work,
+				  ksmbd_request_charge(conn, work->request_buf));
 
 	ksmbd_conn_enqueue_request(work);
 	ksmbd_conn_r_count_inc(conn);
diff --git a/fs/smb/server/transport_rdma.c b/fs/smb/server/transport_rdma.c
index 86e575d9c..0296ea43e 100644
--- a/fs/smb/server/transport_rdma.c
+++ b/fs/smb/server/transport_rdma.c
@@ -289,6 +289,11 @@ static void smb_direct_disconnect(struct ksmbd_transport *t)
 	free_transport(st);
 }
 
+static bool smb_direct_peer_closed(struct ksmbd_transport *t)
+{
+	return !smbdirect_connection_is_connected(SMBD_TRANS(t)->socket);
+}
+
 static void smb_direct_shutdown(struct ksmbd_transport *t)
 {
 	struct smb_direct_transport *st = SMBD_TRANS(t);
@@ -554,6 +559,7 @@ static const struct ksmbd_transport_ops ksmbd_smb_direct_transport_ops = {
 	.shutdown	= smb_direct_shutdown,
 	.writev		= smb_direct_writev,
 	.read		= smb_direct_read,
+	.peer_closed	= smb_direct_peer_closed,
 	.rdma_read	= smb_direct_rdma_read,
 	.rdma_write	= smb_direct_rdma_write,
 	.free_transport = smb_direct_free_transport,
diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
index 09ec71199..fcc6cde85 100644
--- a/fs/smb/server/transport_tcp.c
+++ b/fs/smb/server/transport_tcp.c
@@ -496,6 +496,12 @@ static int ksmbd_tcp_read(struct ksmbd_transport *t, char *buf,
 	return ksmbd_tcp_readv(TCP_TRANS(t), &iov, 1, to_read, max_retries);
 }
 
+/* Set once a FIN or a reset has been received */
+static bool ksmbd_tcp_peer_closed(struct ksmbd_transport *t)
+{
+	return READ_ONCE(TCP_TRANS(t)->sock->sk->sk_shutdown) & RCV_SHUTDOWN;
+}
+
 static bool ksmbd_tcp_tx_has_space(struct tcp_transport *t, size_t pdu_size,
 				   size_t charge)
 {
@@ -1190,6 +1196,7 @@ int ksmbd_tcp_set_interfaces(char *ifc_list, int ifc_list_sz)
 
 static const struct ksmbd_transport_ops ksmbd_tcp_transport_ops = {
 	.read		= ksmbd_tcp_read,
+	.peer_closed	= ksmbd_tcp_peer_closed,
 	.writev		= ksmbd_tcp_writev,
 	.is_acked	= ksmbd_tcp_is_acked,
 	.disconnect	= ksmbd_tcp_disconnect,

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.47.3

