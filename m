Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077860;
	b=i4UxCSiQZz/9vj55uT3bmljdqFN+m/+atKkMbleukSMozRal60JkhBrcu6U7h51Xjox1
	 XETcatOcTR8cKV5kWCKrZGLd6dUufWxO58oUnr2XHc5z6+cw3Qsc21ZMUdAh8unCWC04l
	 cs7URpKy/m8f7IHeFdAmbk0J/TqlJpTfPC3TpfY/pl+v+0DhQe0IPUYcdWve98glTgivC
	 Dx/jnCN6HZq8rPSR5/qWLCh4RboRD4huto8cmKGFRdkqKYJwkljIYQK6YDvhwW771Jsmo
	 kIwEZChiT2jIgjQ1Umd+a7OnWBpK+Z1duy5L2eSLudwCyYyeC/uNMzLe9nHe5EbWu9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077860;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dNueW7/+DfcrILUUWfxvDUm7o9lYq7oZKNUdTDLroQY=;
	b=pMut+ueple8/4f3fVTDG3AJDrotfAJS/n84nJ4WDGFyjpE0QcvXwCBhXdqVejYHsH8BQ
	 UONN9/yyLsNtR3fIi56yS15La6u3DI1Vry5cD9Ryc041wLUOiHksJc5Z6UweQKMBm3rkH
	 oLDtSPGMA5kfuAUic8k9XydXCpQNM9lpblxit6Zsb5K2nSmhLnO9FPMyvvY8udkfSPUZL
	 I5dyIcrIa53SZiDLXtf+1+inHcHGq7dI97lnl6a7AtxIx8x/Zhu4aBnEwJv9JSu3C8+bx
	 5GcLpOpDgUznRH+i3rVvs+qMpfrSuYplsGfg7iYP+VkooiDsteuebOb3Nx1fH7oHe1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=DzrufyOi;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3F0606A31A;
	Mon, 30 Nov 2026 22:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A3F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=DzrufyOi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=dNueW7/+DfcrILUUWfxvDUm7o9lYq7oZKNUdTDLroQY=; b=DzrufyOi2Dsfh63zK1LsBDmJGu
	xgluSmJtV+vMX9C+vQmQrwAKPdukfCDXB+6j2X9gYOk/XKD0NjvbihBLI4LNF3YyEkzbvURUKk+Gq
	oD3+QQ6Dexja3SKAZn4lbyQEC6hGw5qlTJ8QmFMIsu3HPBIu8hQaQn93Var3fBmzrcHmtLPNCexFz
	edX/xadncdvbHg2NaS7PVYqHrNTjD9o5nLjgIlwFlzNx+M28VQbviByncAtNBDPFtwswcqiyBXgHQ
	5En1AMADskaktZtmEsBj3YeiZwCDWDaSx34hEu+DhpCIJ7FoXhoqs9+1ypJay6jQsxh6tLyZSpVhP
	Q4uhw/OyAu5i0rkhRDLScAC6QdA+ipbxbAGxuATeSCpRfhpuY3lKBgMZyiHzyV9VcZOChgKnM8plr
	ZnquzRL2oNAZWeg9RY+2EuWFE1OkED8vvugDHIiuApfhVDohEx05dd1heyd/Do2dYopZykjg+LYp9
	gvcB/87I+Ztz0gqVACdHiOq6;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xY9tb-000000006SW-3rnL;
	Mon, 30 Nov 2026 22:30:52 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v5 11/20] smb: smbdirect: don't let MR work requests miss the QP drain
Date: Mon, 30 Nov 2026 23:29:08 +0100
Message-ID: <0ac2297ee0a3872c37cd4480d6856bb4c0c85138.1796077472.git.metze@samba.org>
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

smbdirect_connection_register_mr_io() and
smbdirect_connection_deregister_mr_io() check sc->status under
mr->mutex and then post IB_WR_REG_MR or IB_WR_LOCAL_INV.
smbdirect_socket_destroy() changes the status and drains the QP
without that mutex, it only waits for it later in
smbdirect_connection_destroy_mr_list():

CPU0                     CPU1
register_mr_io()
  mutex_lock(&mr->mutex)
  status == CONNECTED
                         smbdirect_socket_destroy()
                           status = DISCONNECTED
                           ib_drain_qp()
                           destroy_mr_list()
                             mutex_lock(&mr->mutex) [waits]
  ib_post_send(REG_MR)
  mutex_unlock(&mr->mutex)
                             disable_locked(mr)
                             mr->socket = NULL
                             kref_put(&mr->kref)
<send cq>
mr_io_register_done()
  schedule_cleanup(mr->socket == NULL)

The work request posted after the drain is flushed asynchronously, so
its completion handler passes the NULL mr->socket to
smbdirect_socket_schedule_cleanup(), and if the caller already dropped
the last reference of the mr, the cqe is part of freed memory. The
same happens with IB_WR_LOCAL_INV from
smbdirect_connection_deregister_mr_io().

Take and release each mr->mutex in smbdirect_socket_destroy() after
the status changed and before ib_drain_qp(), so a work request posted
after a status check that still saw CONNECTED is posted before the
drain, which then also runs its completion while the mr is still
attached. Later callers see the new status under the mutex and don't
post anything.

Fixes: b0432201a11b ("smb: client: let destroy_mr_list() keep smbdirect_mr_io memory if registered")
Fixes: de5ef8ec3c46 ("smb: smbdirect: introduce smbdirect_mr.c with client mr code")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-4461fbd8-a522-43ee-81d1-651432a55de9
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/internal.h |  2 ++
 fs/smb/smbdirect/mr.c       | 31 ++++++++++++++++++++++++++++++-
 fs/smb/smbdirect/socket.c   | 10 ++++++++++
 3 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/fs/smb/smbdirect/internal.h b/fs/smb/smbdirect/internal.h
index a1e6a6ec64ec..3215f76302f8 100644
--- a/fs/smb/smbdirect/internal.h
+++ b/fs/smb/smbdirect/internal.h
@@ -136,6 +136,8 @@ void smbdirect_connection_invalidate_rkey(struct smbdirect_socket *sc, u32 rkey)
 
 int smbdirect_connection_create_mr_list(struct smbdirect_socket *sc);
 
+void smbdirect_connection_wait_mr_io_posts(struct smbdirect_socket *sc);
+
 void smbdirect_connection_destroy_mr_list(struct smbdirect_socket *sc);
 
 int smbdirect_accept_connect_request(struct smbdirect_socket *sc,
diff --git a/fs/smb/smbdirect/mr.c b/fs/smb/smbdirect/mr.c
index dd64ec50bec1..c839bae0d81b 100644
--- a/fs/smb/smbdirect/mr.c
+++ b/fs/smb/smbdirect/mr.c
@@ -145,6 +145,33 @@ static void smbdirect_mr_io_free_locked(struct kref *kref)
 	kfree(mr);
 }
 
+/*
+ * smbdirect_connection_register_mr_io() and
+ * smbdirect_connection_deregister_mr_io() check the status under
+ * mr->mutex before they post IB_WR_REG_MR or IB_WR_LOCAL_INV.
+ * smbdirect_socket_destroy() calls this once the status is no longer
+ * CONNECTED and before ib_drain_qp(), so every work request posted
+ * after a check that still saw CONNECTED is posted before the drain
+ * and its completion runs while the mr is still attached to the
+ * socket. Later callers see the new status and don't post anything.
+ *
+ * The list is only changed by smbdirect_connection_create_mr_list(),
+ * from connect.work, which smbdirect_socket_destroy() already disabled
+ * and waited for, and by smbdirect_connection_destroy_mr_list() after
+ * us. Each mr on the list also holds a reference of the socket until
+ * smbdirect_connection_destroy_mr_list(), so we can walk it without
+ * sc->mr_io.all.lock and sleep on the mutexes.
+ */
+void smbdirect_connection_wait_mr_io_posts(struct smbdirect_socket *sc)
+{
+	struct smbdirect_mr_io *mr;
+
+	list_for_each_entry(mr, &sc->mr_io.all.list, list) {
+		mutex_lock(&mr->mutex);
+		mutex_unlock(&mr->mutex);
+	}
+}
+
 void smbdirect_connection_destroy_mr_list(struct smbdirect_socket *sc)
 {
 	struct smbdirect_mr_io *mr, *tmp;
@@ -351,7 +378,9 @@ smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 	 * smbdirect_connection_destroy_mr_list() (which runs before
 	 * smbdirect_connection_destroy_qp() zeroes sc->ib.qp) blocks on
 	 * this mutex, so the QP can't be destroyed under the
-	 * ib_post_send() below.
+	 * ib_post_send() below. smbdirect_socket_destroy() also waits
+	 * for this mutex before it drains the QP, see
+	 * smbdirect_connection_wait_mr_io_posts().
 	 *
 	 * If the teardown already disabled this mr, it also detached it
 	 * from the socket and dropped its reference, so we only drop
diff --git a/fs/smb/smbdirect/socket.c b/fs/smb/smbdirect/socket.c
index 384cf152d40f..a1c0572a79ca 100644
--- a/fs/smb/smbdirect/socket.c
+++ b/fs/smb/smbdirect/socket.c
@@ -649,6 +649,16 @@ static void smbdirect_socket_destroy(struct smbdirect_socket *sc)
 		smbdirect_socket_wake_up_all(sc);
 	}
 
+	/*
+	 * An IB_WR_REG_MR or IB_WR_LOCAL_INV posted after a status check
+	 * that still saw SMBDIRECT_SOCKET_CONNECTED needs to be posted
+	 * before the drain below, so that its completion runs while the
+	 * mr is still attached to the socket. An earlier drain from the
+	 * rdma cm event handler doesn't cover that, as such a post can
+	 * still happen after it.
+	 */
+	smbdirect_connection_wait_mr_io_posts(sc);
+
 	if (sc->ib.qp) {
 		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO,
 			"drain qp\n");
-- 
2.43.0

