Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077781;
	b=V/Fz10T+H8uoXnVgzzl/kOFAMi7XvmvW/Xq2DB94jCV9Y7cHYHmwwvZquef+oisefNDi
	 m64UYYI3WOVBAsB2K0M6WAt6O3bWJp9sF+a53NwuVG/9auEbJGJYAP7LxRy1Gci4lqOEg
	 88SRVdHEdvLgmiV+yUdEY4lfUgMBWC+B1XWvD3Lyz/Fkr9YCdeNMB9tgiB9w+Aea/uDED
	 pXwnbL8q5cWn6cJOyeBNgI5kmxSWUsGOoTUBYywR3o2Gfy9L0xCMCqsZOrHrNf8hVDbJL
	 pfaMvYqTicLGMOeDdof4erSCdXKm5MZ6b0DbfVBq/0rleztk0EVoQ+4eXeifXIYMgoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077781;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wfHxUJlcOqRjZcywijfUso/0Ve6xpb9Sl7SgcKEgb48=;
	b=CLXyGZgWlUfVFsZRoE4jQR6BjrGfvLgQUYmkARLpdtj9sSHtlntp+xLceS/cfIAzmVoQ
	 gZnwJ7IQklQmuxCVDBAZk9L3Imq+Lt1ubWVnhAqVRYUx8ZjuayU0SwGTSIzFiBIGfljtA
	 /5i7hLmnaO78jhZYxe4L6v5FNoir3BTYaWZ3QUL5UaOvACOO34nN90CfU+lpiYNxuN03s
	 KwtMzWcYn3B20AA8t7Zn2n44OTuzapwQJ4YbkdgCvQjsh39TiXzoTYT5RX1+aLJQmwFar
	 l2ejQV3tukkJTfUP5t6zwhyH/3X3RIwyOOiw+syY4jvjDRCtZ0HwelX+7wyDrlTN+bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=bMOpRYqk;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D161606A32C;
	Mon, 30 Nov 2026 22:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D161606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=bMOpRYqk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=wfHxUJlcOqRjZcywijfUso/0Ve6xpb9Sl7SgcKEgb48=; b=bMOpRYqktBfrcsyHfTHVu9XrTg
	xrjNzecoqN2LC0n42644Zj9OMheTm6rLBROvY1btexVfqjwWXl5ykYo1rYB7QQsrEi2mQVaIZSVxl
	lzuJNexQHFAP69vVY15vhGgAWq+2T3MgcG30FWDgOpcl3fLJcIIJkEfi0912bk1eoCjqR8mjw+1Sa
	Tl5uPzTDB0fw+/4VooQcEHAHy5F0nTeJuqMCsL5wjck6MJlaS5PJ7evS/kMYf5C0vdgl7zZttbDq9
	Hlg+QmMnDSRxxCCfzcFXv6k9GrEjKczqhW6wCRv1+AZwzB64fJy+ZGR7EPpNWs91xZd+YRFb9dgi6
	DJloZpMYFHAXEa6BRylFQpqZg1/kSzqd4/ffKgxxcPi/xEfjxOb3Bxw/6O/i5HdcovGMe+qJ/FmdU
	bLg5NL3RgAu6vs2YZJAXVtuUO+nAp6hWekEQUeGvwLOqjNA7kkPSi7S11lfTihK5w4DPeVHv/vnK8
	pBepxF+pUTROKMVJHmoDv8zS;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xY9sP-000000006L6-2akS;
	Mon, 30 Nov 2026 22:29:37 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot+sashiko@kernel.org>
Subject: [PATCH v5 02/20] smb: smbdirect: don't post sends on a torn-down connection
Date: Mon, 30 Nov 2026 23:28:59 +0100
Message-ID: <bb3f1136b10283ef11359656b4368d9c321e9c8d.1796077472.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796077472.git.metze@samba.org>
References: <cover.1796077472.git.metze@samba.org>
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

smbdirect_connection_post_send_wr() only checked sc->first_error before
ib_post_send(sc->ib.qp, ...). If smbdirect_socket_release() ran
concurrently, the teardown could reach
smbdirect_connection_destroy_qp(), which zeroes sc->ib.qp, in the window
between that check and the ib_post_send(), leading to a NULL pointer
dereference.

The owners of the socket don't do that: cifs serializes smbd_send() and
smbd_destroy() with cifs_server_lock() and ksmbd waits for all requests
before it frees the transport, our own work items that send are
disabled at the start of smbdirect_socket_destroy(). But smbdirect
neither documented that contract nor protected itself.

Document it in smbdirect_socket_destroy() and add a safety net:
re-check sc->first_error after incrementing send_io.pending.count, and
wait in smbdirect_socket_destroy() for send_io.pending.count to reach 0
before the QP and the memory pools are destroyed.

The send completions that drop send_io.pending.count run on the CQ
workqueue and don't take the handler lock held during destroy, and the
QP is already drained at that point, so the wait does not block.

smbdirect_connection_send_io_done() also has to drop
send_io.pending.count for a signaled send completing with an error,
e.g. after a link down, otherwise smbdirect_socket_destroy() would
wait forever. The unsignaled siblings arriving via skip_free are not
counted.

smbdirect_connect_negotiate_send_done() and
smbdirect_accept_negotiate_send_done() now also wake up
send_io.pending.zero_wait_queue when the count reaches 0, like all
other places. They can't hang smbdirect_socket_destroy(), as it calls
ib_drain_qp() before waiting, but we shouldn't depend on that.

Fixes: 422a2436697d ("smb: smbdirect: introduce smbdirect_socket_destroy[_sync]()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot+sashiko@kernel.org>
Closes: https://sashiko.dev/#/patchset/cover.1791225453.git.metze%40samba.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/accept.c     |  3 ++-
 fs/smb/smbdirect/connect.c    |  3 ++-
 fs/smb/smbdirect/connection.c | 38 ++++++++++++++++++++++++++++++++++-
 fs/smb/smbdirect/socket.c     | 18 +++++++++++++++++
 4 files changed, 59 insertions(+), 3 deletions(-)

diff --git a/fs/smb/smbdirect/accept.c b/fs/smb/smbdirect/accept.c
index 85e37d11f43d..9fb0676a3035 100644
--- a/fs/smb/smbdirect/accept.c
+++ b/fs/smb/smbdirect/accept.c
@@ -697,7 +697,8 @@ static void smbdirect_accept_negotiate_send_done(struct ib_cq *cq, struct ib_wc
 
 	/* Note this frees wc->wr_cqe, but not wc */
 	smbdirect_connection_free_send_io(send_io);
-	atomic_dec(&sc->send_io.pending.count);
+	if (atomic_dec_and_test(&sc->send_io.pending.count))
+		wake_up(&sc->send_io.pending.zero_wait_queue);
 
 	if (unlikely(wc->status != IB_WC_SUCCESS || WARN_ON_ONCE(wc->opcode != IB_WC_SEND))) {
 		if (wc->status != IB_WC_WR_FLUSH_ERR)
diff --git a/fs/smb/smbdirect/connect.c b/fs/smb/smbdirect/connect.c
index 0d02f03063ac..ce00e6466690 100644
--- a/fs/smb/smbdirect/connect.c
+++ b/fs/smb/smbdirect/connect.c
@@ -560,7 +560,8 @@ static void smbdirect_connect_negotiate_send_done(struct ib_cq *cq, struct ib_wc
 
 	/* Note this frees wc->wr_cqe, but not wc */
 	smbdirect_connection_free_send_io(send_io);
-	atomic_dec(&sc->send_io.pending.count);
+	if (atomic_dec_and_test(&sc->send_io.pending.count))
+		wake_up(&sc->send_io.pending.zero_wait_queue);
 
 	if (unlikely(wc->status != IB_WC_SUCCESS || WARN_ON_ONCE(wc->opcode != IB_WC_SEND))) {
 		if (wc->status != IB_WC_WR_FLUSH_ERR)
diff --git a/fs/smb/smbdirect/connection.c b/fs/smb/smbdirect/connection.c
index e6c7b343fe87..e375584ab447 100644
--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -885,13 +885,32 @@ int smbdirect_connection_post_send_wr(struct smbdirect_socket *sc,
 		return sc->first_error;
 
 	atomic_inc(&sc->send_io.pending.count);
+	/*
+	 * Re-check first_error after counting ourselves in
+	 * send_io.pending.count, and pair it with the drain in
+	 * smbdirect_socket_destroy(): that path sets first_error, drains
+	 * the QP and then waits for send_io.pending.count to reach 0
+	 * before smbdirect_connection_destroy_qp() zeroes sc->ib.qp. So
+	 * either we observe first_error here and back off before touching
+	 * sc->ib.qp, or our increment is observed by that wait and the QP
+	 * stays alive across the ib_post_send() below.
+	 */
+	smp_mb__after_atomic();
+	if (unlikely(sc->first_error)) {
+		ret = sc->first_error;
+		if (atomic_dec_and_test(&sc->send_io.pending.count))
+			wake_up(&sc->send_io.pending.zero_wait_queue);
+		return ret;
+	}
+
 	ret = ib_post_send(sc->ib.qp, wr, NULL);
 	if (ret) {
-		atomic_dec(&sc->send_io.pending.count);
 		smbdirect_log_rdma_send(sc, SMBDIRECT_LOG_ERR,
 			"ib_post_send() failed %1pe\n",
 			SMBDIRECT_DEBUG_ERR_PTR(ret));
 		smbdirect_socket_schedule_cleanup(sc, ret);
+		if (atomic_dec_and_test(&sc->send_io.pending.count))
+			wake_up(&sc->send_io.pending.zero_wait_queue);
 	}
 
 	return ret;
@@ -1406,6 +1425,12 @@ static void smbdirect_connection_send_io_done(struct ib_cq *cq, struct ib_wc *wc
 		 * of the siblings too, which will cause
 		 * use after free problems for the others
 		 * triggered from ib_drain_qp().
+		 *
+		 * We also must not drop send_io.pending.count
+		 * here: smbdirect_connection_post_send_wr()
+		 * counted the whole chain only once and the
+		 * signaled final message drops it, also on
+		 * failure, as all posted messages are flushed.
 		 */
 		if (wc->status != IB_WC_SUCCESS)
 			goto skip_free;
@@ -1435,6 +1460,17 @@ static void smbdirect_connection_send_io_done(struct ib_cq *cq, struct ib_wc *wc
 	lcredits += 1;
 
 	if (unlikely(wc->status != IB_WC_SUCCESS || WARN_ON_ONCE(wc->opcode != IB_WC_SEND))) {
+		/*
+		 * The signaled send_io was counted in
+		 * send_io.pending.count by
+		 * smbdirect_connection_post_send_wr(),
+		 * so drop it also on failure, otherwise
+		 * smbdirect_socket_destroy() waits forever.
+		 * The unsignaled siblings arriving via
+		 * skip_free were not counted.
+		 */
+		if (atomic_dec_and_test(&sc->send_io.pending.count))
+			wake_up(&sc->send_io.pending.zero_wait_queue);
 skip_free:
 		if (wc->status != IB_WC_WR_FLUSH_ERR)
 			smbdirect_log_rdma_send(sc, SMBDIRECT_LOG_ERR,
diff --git a/fs/smb/smbdirect/socket.c b/fs/smb/smbdirect/socket.c
index e270e36b3145..5d995694a74e 100644
--- a/fs/smb/smbdirect/socket.c
+++ b/fs/smb/smbdirect/socket.c
@@ -669,6 +669,24 @@ static void smbdirect_socket_destroy(struct smbdirect_socket *sc)
 			"freeing mr list\n");
 	smbdirect_connection_destroy_mr_list(sc);
 
+	/*
+	 * smbdirect_socket_release() is only called once the owner of
+	 * the socket no longer sends on it: cifs serializes smbd_send()
+	 * and smbd_destroy() with cifs_server_lock() and ksmbd waits for
+	 * all requests before it frees the transport. Our own work items
+	 * that send were disabled above.
+	 *
+	 * So this is only a safety net: first_error is set by now, so
+	 * smbdirect_connection_post_send_wr() backs off after its
+	 * re-check, and the drain above completed all posted messages,
+	 * this only makes sure every send_io.pending.count reference is
+	 * dropped before the QP and the memory pools are destroyed. It
+	 * does not block, the send completions run on the CQ workqueue
+	 * and don't take the handler lock we hold here.
+	 */
+	wait_event(sc->send_io.pending.zero_wait_queue,
+		   atomic_read(&sc->send_io.pending.count) == 0);
+
 	if (sc->listen.backlog == -1) /* was not a listener */
 		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO,
 			"destroying qp\n");
-- 
2.43.0

