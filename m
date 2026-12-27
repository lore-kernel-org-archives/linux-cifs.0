Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383439;
	b=eAYrOhEQt47X/6V4PSoRQ/lN/QW/S+KRUB990pF+SWGjgCf1K9u9AH2SCNoyNtasHff2
	 rgPAmwiyxQcISLXcBMcc/88TTLO+v79kUHQgIxVZvYJGtZZTyBnRXWIzA2x387P0dSiri
	 DEmfXHna78hZcCLwstKDrHdd2I7FDkEY2Abw+wj+8AapPT0nwtgEy7hLp5gJsvt0OoJtK
	 s5MbaVg2eQWtxB5Vnj6qt2fI+BT+Y2sE/dHynqeB1ZDOFbOX/at8wOcrv1erS8fDmf+qv
	 b6K7Z7remi7yTzExndTTcEfvrukYfeya/Iv6lOcN5VsUeB4F7vO0QAeBN56v6C8fdJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oMQ64RQgScRCFrX2uff1TmhOc1QO0s1XupBHhnCUG3g=;
	b=Yl/46iTwC8BHUpm2Den8EviTZCHmpGUjLNkBlnAOyURVjVzmes25U5PvzqMAPdz4OW9c
	 UgyigFkQ7Ze/5OHOYOzojAPa/PLr9YtLh+02U7iiA3io6+cCX7t8X5wqv4ikf2e4J9+YK
	 OBUl/K4virfMlyRPjKFHk/dUQuuQp0yTeIun1G2Z4Ru8cYQ8/9sulqsb55Ywtcp2ul6mv
	 +I7AfKEhzO/G0vxb3TJ932xlxUYkyvdu2Taty7IlGcTQv6j/5MQnEALNNxuQDwYat0Lla
	 iYHUQqVnInGClPFTbGoz+OJkoP3w9gbTCrp2b8dfqCKHWuEygnlRZPQIddUJKjZsz/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6JCkgtA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239D0606A31A;
	Sun, 27 Dec 2026 14:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6JCkgtA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3F221F000D9;
	Sun, 27 Dec 2026 14:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798383438;
	bh=oMQ64RQgScRCFrX2uff1TmhOc1QO0s1XupBHhnCUG3g=;
	h=From:To:Cc:Subject:Date;
	b=W6JCkgtAqzdM+izWPBC2segJMFIQ4MYNdH1jEZ7Fm/Z8gQfYlT4kpVjGBJSONCFEH
	 l4D+SbqAvFFBCmVmltUBlUS2Ch4JrkFFxF9d2StZavkwpOIK0oLB3x6ogYrrYEGITL
	 URKgppUUId9rqWr2BvuxVcvg2/+VuHeLqsG9evq6bl9UoZg+DZll6evhnQl/SqF7vl
	 nZe0Jc/IV0hKCAq9ZIKYDlBdPQrCLJYgQOY2QtipZseFEjH4qAwBM27zHSbU/qti+5
	 kHNmNJi8GPTSsIV25gEOfV65KgzJ4f7mkZE0AZfyJQyemWMor8UFJSWuoAcER6uKTx
	 YuHKwG4OLLBZg==
From: Namjae Jeon <linkinjeon@kernel.org>
To: linux-cifs@vger.kernel.org
Cc: Stefan Metzmacher <metze@samba.org>,
	OpenSec Intelligence <security@opensec.in>,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Namjae Jeon <linkinjeon@samba.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	samba-technical@lists.samba.org
Subject: [PATCH v2] smb: smbdirect: size send queues for RDMA I/O without MRs
Date: Sun, 27 Dec 2026 23:56:53 +0900
Message-Id: <20261227145653.4382-1-linkinjeon@kernel.org>
X-Mailer: git-send-email 2.25.1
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

From: Stefan Metzmacher <metze@samba.org>

The send queue can fill up even when we have enough RDMA credits. One
credit can cover more pages than fit in one WR. If ib_post_send() fails
after posting some WRs, the error path can free buffers still in use.

Size the send queue and CQ for RDMA I/O without MRs. Round up the WR count
per credit since descriptors cannot share WRs.

Allow max_send_wr to reach the device limit since it already includes
one WR for ib_drain_qp().

Reported-by: OpenSec Intelligence <security@opensec.in>
Fixes: 0bd73ae09ba1 ("smb: server: allocate enough space for RW WRs and ib_drain_qp()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Namjae Jeon <linkinjeon@samba.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Co-developed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
v2 following the Sashiko review:
- Describe the scatterlist path used by smbdirect_connection_rdma_xmit().
- Keep the MR pool and credit granularity unchanged. Size the queues
  for direct mappings per credit, including descriptor rounding.

 fs/smb/smbdirect/connection.c | 82 ++++++++++-------------------------
 1 file changed, 22 insertions(+), 60 deletions(-)

diff --git a/fs/smb/smbdirect/connection.c b/fs/smb/smbdirect/connection.c
index 0b5278e011cf..268bd82a4e72 100644
--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -237,37 +237,22 @@ void smbdirect_connection_init_refill_work(struct smbdirect_socket *sc)
 	spin_unlock_irqrestore(&sc->cleanup_lock, flags);
 }
 
-static u32 smbdirect_rdma_rw_send_wrs(struct ib_device *dev,
-				      const struct ib_qp_init_attr *attr)
+static u32 smbdirect_rdma_rw_map_wrs(struct smbdirect_socket *sc,
+				     const struct ib_qp_cap *cap)
 {
-	/*
-	 * This could be split out of rdma_rw_init_qp()
-	 * and be a helper function next to rdma_rw_mr_factor()
-	 *
-	 * We can't check unlikely(rdma_rw_force_mr) here,
-	 * but that is most likely 0 anyway.
-	 */
-	u32 factor;
+	u32 max_sge = cap->max_send_sge;
+	u32 wrs_per_credit;
 
-	WARN_ON_ONCE(attr->port_num == 0);
-
-	/*
-	 * Each context needs at least one RDMA READ or WRITE WR.
-	 *
-	 * For some hardware we might need more, eventually we should ask the
-	 * HCA driver for a multiplier here.
-	 */
-	factor = 1;
+	if (!cap->max_rdma_ctxs)
+		return 0;
 
-	/*
-	 * If the device needs MRs to perform RDMA READ or WRITE operations,
-	 * we'll need two additional MRs for the registrations and the
-	 * invalidation.
-	 */
-	if (rdma_protocol_iwarp(dev, attr->port_num) || dev->attrs.max_sgl_rd)
-		factor += 2;	/* inv + reg */
+	/* Ignore max_sge_rd on iWARP since READs always use MRs. */
+	if (!rdma_protocol_iwarp(sc->ib.dev, sc->rdma.cm_id->port_num))
+		max_sge = min_not_zero(max_sge, sc->ib.dev->attrs.max_sge_rd);
 
-	return factor * attr->cap.max_rdma_ctxs;
+	/* Round up per credit since descriptors cannot share WRs. */
+	wrs_per_credit = DIV_ROUND_UP(sc->rw_io.credits.num_pages, max_sge);
+	return wrs_per_credit * cap->max_rdma_ctxs;
 }
 
 int smbdirect_connection_create_qp(struct smbdirect_socket *sc)
@@ -275,22 +260,14 @@ int smbdirect_connection_create_qp(struct smbdirect_socket *sc)
 	const struct smbdirect_socket_parameters *sp = &sc->parameters;
 	struct ib_qp_init_attr qp_attr;
 	struct ib_qp_cap qp_cap;
+	u32 core_send_wr;
 	u32 rdma_send_wr;
 	u32 max_send_wr;
 	int ret;
 
 	/*
-	 * Note that {rdma,ib}_create_qp() will call
-	 * rdma_rw_init_qp() if max_rdma_ctxs is not 0.
-	 * It will adjust max_send_wr to the required
-	 * number of additional WRs for the RDMA RW operations.
-	 * It will cap max_send_wr to the device limit.
-	 *
-	 * We use allocate sp->responder_resources * 2 MRs
-	 * and each MR needs WRs for REG and INV, so
-	 * we use '* 4'.
-	 *
-	 * +1 for ib_drain_qp()
+	 * Reserve a SEND WR per credit, REG and INV for each of the two
+	 * MRs per responder resource, and one WR for ib_drain_qp().
 	 */
 	memset(&qp_cap, 0, sizeof(qp_cap));
 	qp_cap.max_send_wr = sp->send_credit_target + sp->responder_resources * 4 + 1;
@@ -300,18 +277,9 @@ int smbdirect_connection_create_qp(struct smbdirect_socket *sc)
 	qp_cap.max_inline_data = 0;
 	qp_cap.max_rdma_ctxs = sc->rw_io.credits.max;
 
-	/*
-	 * Find out the number of max_send_wr
-	 * after rdma_rw_init_qp() adjusted it.
-	 *
-	 * We only do it on a temporary variable,
-	 * as rdma_create_qp() will trigger
-	 * rdma_rw_init_qp() again.
-	 */
-	memset(&qp_attr, 0, sizeof(qp_attr));
-	qp_attr.cap = qp_cap;
-	qp_attr.port_num = sc->rdma.cm_id->port_num;
-	rdma_send_wr = smbdirect_rdma_rw_send_wrs(sc->ib.dev, &qp_attr);
+	core_send_wr = rdma_rw_max_send_wr(sc->ib.dev, sc->rdma.cm_id->port_num,
+					   qp_cap.max_rdma_ctxs, 0);
+	rdma_send_wr = max(core_send_wr, smbdirect_rdma_rw_map_wrs(sc, &qp_cap));
 	max_send_wr = qp_cap.max_send_wr + rdma_send_wr;
 
 	if (qp_cap.max_send_wr > sc->ib.dev->attrs.max_cqe ||
@@ -329,8 +297,8 @@ int smbdirect_connection_create_qp(struct smbdirect_socket *sc)
 	}
 
 	if (qp_cap.max_rdma_ctxs &&
-	    (max_send_wr >= sc->ib.dev->attrs.max_cqe ||
-	     max_send_wr >= sc->ib.dev->attrs.max_qp_wr)) {
+	    (max_send_wr > sc->ib.dev->attrs.max_cqe ||
+	     max_send_wr > sc->ib.dev->attrs.max_qp_wr)) {
 		pr_err("Possible CQE overrun: rdma_send_wr %d + max_send_wr %d = %d\n",
 		       rdma_send_wr, qp_cap.max_send_wr, max_send_wr);
 		pr_err("device %.*s reporting max_cqe %u max_qp_wr %u\n",
@@ -395,18 +363,12 @@ int smbdirect_connection_create_qp(struct smbdirect_socket *sc)
 		goto err;
 	}
 
-	/*
-	 * We reset completely here!
-	 * As the above use was just temporary
-	 * to calc max_send_wr and rdma_send_wr.
-	 *
-	 * rdma_create_qp() will trigger rdma_rw_init_qp()
-	 * again if max_rdma_ctxs is not 0.
-	 */
 	memset(&qp_attr, 0, sizeof(qp_attr));
 	qp_attr.event_handler = smbdirect_connection_qp_event_handler;
 	qp_attr.qp_context = sc;
 	qp_attr.cap = qp_cap;
+	/* rdma_rw_init_qp() adds core_send_wr during QP creation. */
+	qp_attr.cap.max_send_wr = max_send_wr - core_send_wr;
 	qp_attr.sq_sig_type = IB_SIGNAL_REQ_WR;
 	qp_attr.qp_type = IB_QPT_RC;
 	qp_attr.send_cq = sc->ib.send_cq;
-- 
2.25.1

