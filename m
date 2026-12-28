Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455909;
	b=v+wxURNtmMs5ZWGw5rlKwqHagSvW3PKJj/qPYR6cWWQAj/bF6WitPtSiMZXsEUweXzCf
	 dMoH0xcvJjzBoZNwoH8ShcXRaOgta6+DbXNtWSkXGFYzKD2IhljPYcPDVkZTPsE7/Mkhe
	 AlOzXarjNzkPmMjPKl7SF1c9E8aDeesLF/ad29GBfaCtlV6Hlw8aV+qXMVvc8HC3PMHop
	 YWaEiZu1/zEzvepZxkg3XIe/pTn5A5XKTw1LghkSdrK4xhxgEFBW+d+d9b1EnhKExPaSV
	 L1pxITcFiFsl/4vqQkUlzgeUYSGFaayHT9Qieap5ffH14oVGnHsDkd/sqMPNUaz+YBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455909;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g/0T5W62pvXNeOr0AvMTkHXHGJZlGQ88Jx5GbOjuQqU=;
	b=Lq+eqFfDnJ/dp+qAl1RZ/bHy1vyxXgyUacyvhe1xuxF115rGY04F8uNxPsuP6kjnV0IU
	 kkOz5FQ1YptjF9G9cfrHOKHvG4+Gffr5MRQIvnl1Jwn+OpP0iVf45ATvOn7ISLjjJ7I3d
	 YSqbHXKAcj8RcaHrTELr9/knyZvY0TfZ3H9uFH00gHbWf1WEtBvDoTxHMyPO1iyD9hLKQ
	 ACn8ob/eL/muVy1Z3z9X19jQNoDxdjYQi3ZlTSm7R4+bNBqw9Q55FlQyXJoSunEvWwXmB
	 Ij7QeEUYPQGHyeTmYYLVvbZfjQzPUDjfOi6eU49GtjofyjY2HSuyE15JKdDwX5ytM0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaA0VH4A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D3E7606A682;
	Mon, 28 Dec 2026 11:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaA0VH4A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47D0D1F000D9;
	Mon, 28 Dec 2026 11:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455909;
	bh=g/0T5W62pvXNeOr0AvMTkHXHGJZlGQ88Jx5GbOjuQqU=;
	h=From:To:Cc:Subject:Date;
	b=AaA0VH4Aj0t5n5bjhfCieVdjOF0GNbcwXNF3m+Q3vzRZBK0TfF5Up4Jws7VMpbzpP
	 o8vzIyQPMO18c1UFyazNZ6yiuFcCxbb9adPQib/tPMCKThRyIFkGGU/qV3Wcha8Alh
	 iiOJndpzhMpENTjNA+20A7YMyIdI4CdG8i/1wiqm4L3zR6oo1PQM4lVGjFUZzD1mDb
	 iE8uM8sEeZJ4hSfPMEvjEmDC7OvlYhYsmfgXPQmXn0aV8L+m28jRF8QEDtosRmO1dY
	 P7s0TmbLf709VB9iK/GxCDxZSushJ5l6hWzC232zARKTDcGkFcKQHzyetvB33kvq8y
	 TFySj7FKbqy3Q==
From: Namjae Jeon <linkinjeon@kernel.org>
To: linux-cifs@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	OpenSec Intelligence <security@opensec.in>,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@samba.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	samba-technical@lists.samba.org,
	Stefan Metzmacher <metze@samba.org>
Subject: [PATCH v3] smb: smbdirect: size send queues for RDMA I/O without MRs
Date: Mon, 28 Dec 2026 20:05:03 +0900
Message-Id: <20261228110503.266156-1-linkinjeon@kernel.org>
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

The send queue can fill up even when enough RDMA credits are
available. Without MRs, one credit can cover more pages than fit
in one WR.

Size the send queue and CQ for the larger of the RDMA core's
reservation and the number of WRs needed for direct mappings.
Round up per credit since descriptors cannot share WRs. Check
that the QP has enough send WRs after rdma_create_qp().

Allow max_send_wr to reach the device limit since it already
includes one WR for ib_drain_qp().

Reported-by: OpenSec Intelligence <security@opensec.in>
Link: https://patch.msgid.link/20261224223857.3216903-1-metze@samba.org
Fixes: 0bd73ae09ba1 ("smb: server: allocate enough space for RW WRs and ib_drain_qp()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Namjae Jeon <linkinjeon@samba.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>
Cc: Ian Bridges <icb@fastmail.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Co-developed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
v3:
- Document how ib_create_qp_kernel() and rdma_rw_init_map_wrs()
  determine the WR count for direct mappings.
- Fill qp_attr.cap directly and add only the WRs that the RDMA core
  does not reserve.
- Check the total send WR count against max_cqe and max_qp_wr once,
  even when max_rdma_ctxs is zero.
- Check that the QP has enough send WRs after rdma_create_qp().
- Drop the early return in smbdirect_rdma_rw_map_wrs().

v2 following the Sashiko review:
- Describe the scatterlist path used by smbdirect_connection_rdma_xmit().
- Keep the MR pool and credit granularity unchanged. Size the queues
  for direct mappings per credit, including descriptor rounding.

 fs/smb/smbdirect/connection.c | 145 +++++++++++-----------------------
 1 file changed, 47 insertions(+), 98 deletions(-)

diff --git a/fs/smb/smbdirect/connection.c b/fs/smb/smbdirect/connection.c
index 0b5278e011cf..d8c1fbc94c22 100644
--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -237,116 +237,68 @@ void smbdirect_connection_init_refill_work(struct smbdirect_socket *sc)
 	spin_unlock_irqrestore(&sc->cleanup_lock, flags);
 }
 
-static u32 smbdirect_rdma_rw_send_wrs(struct ib_device *dev,
-				      const struct ib_qp_init_attr *attr)
+/*
+ * Use the SGE limits from ib_create_qp_kernel() to bound the number
+ * of WRs that rdma_rw_init_map_wrs() can build for each credit.
+ */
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
+	/* Ignore max_sge_rd on iWARP since READs always use MRs. */
+	if (!rdma_protocol_iwarp(sc->ib.dev, sc->rdma.cm_id->port_num))
+		max_sge = min_not_zero(max_sge, sc->ib.dev->attrs.max_sge_rd);
 
-	/*
-	 * Each context needs at least one RDMA READ or WRITE WR.
-	 *
-	 * For some hardware we might need more, eventually we should ask the
-	 * HCA driver for a multiplier here.
-	 */
-	factor = 1;
-
-	/*
-	 * If the device needs MRs to perform RDMA READ or WRITE operations,
-	 * we'll need two additional MRs for the registrations and the
-	 * invalidation.
-	 */
-	if (rdma_protocol_iwarp(dev, attr->port_num) || dev->attrs.max_sgl_rd)
-		factor += 2;	/* inv + reg */
-
-	return factor * attr->cap.max_rdma_ctxs;
+	/* Round up per credit since descriptors cannot share WRs. */
+	wrs_per_credit = DIV_ROUND_UP(sc->rw_io.credits.num_pages, max_sge);
+	return wrs_per_credit * cap->max_rdma_ctxs;
 }
 
 int smbdirect_connection_create_qp(struct smbdirect_socket *sc)
 {
 	const struct smbdirect_socket_parameters *sp = &sc->parameters;
-	struct ib_qp_init_attr qp_attr;
-	struct ib_qp_cap qp_cap;
+	struct ib_qp_init_attr qp_attr = {};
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
-	 */
-	memset(&qp_cap, 0, sizeof(qp_cap));
-	qp_cap.max_send_wr = sp->send_credit_target + sp->responder_resources * 4 + 1;
-	qp_cap.max_recv_wr = sp->recv_credit_max + 1;
-	qp_cap.max_send_sge = SMBDIRECT_SEND_IO_MAX_SGE;
-	qp_cap.max_recv_sge = SMBDIRECT_RECV_IO_MAX_SGE;
-	qp_cap.max_inline_data = 0;
-	qp_cap.max_rdma_ctxs = sc->rw_io.credits.max;
-
-	/*
-	 * Find out the number of max_send_wr
-	 * after rdma_rw_init_qp() adjusted it.
-	 *
-	 * We only do it on a temporary variable,
-	 * as rdma_create_qp() will trigger
-	 * rdma_rw_init_qp() again.
+	 * Reserve one SEND WR per credit, REG and INV for each of the two
+	 * MRs per responder resource, and one WR for ib_drain_qp().
 	 */
-	memset(&qp_attr, 0, sizeof(qp_attr));
-	qp_attr.cap = qp_cap;
+	qp_attr.cap.max_send_wr = sp->send_credit_target + sp->responder_resources * 4 + 1;
+	qp_attr.cap.max_recv_wr = sp->recv_credit_max + 1;
+	qp_attr.cap.max_send_sge = SMBDIRECT_SEND_IO_MAX_SGE;
+	qp_attr.cap.max_recv_sge = SMBDIRECT_RECV_IO_MAX_SGE;
+	qp_attr.cap.max_rdma_ctxs = sc->rw_io.credits.max;
 	qp_attr.port_num = sc->rdma.cm_id->port_num;
-	rdma_send_wr = smbdirect_rdma_rw_send_wrs(sc->ib.dev, &qp_attr);
-	max_send_wr = qp_cap.max_send_wr + rdma_send_wr;
 
-	if (qp_cap.max_send_wr > sc->ib.dev->attrs.max_cqe ||
-	    qp_cap.max_send_wr > sc->ib.dev->attrs.max_qp_wr) {
-		pr_err("Possible CQE overrun: max_send_wr %d\n",
-		       qp_cap.max_send_wr);
-		pr_err("device %.*s reporting max_cqe %u max_qp_wr %u\n",
-		       IB_DEVICE_NAME_MAX,
-		       sc->ib.dev->name,
-		       sc->ib.dev->attrs.max_cqe,
-		       sc->ib.dev->attrs.max_qp_wr);
-		pr_err("consider lowering send_credit_target = %d\n",
-		       sp->send_credit_target);
-		return -EINVAL;
-	}
+	core_send_wr = rdma_rw_max_send_wr(sc->ib.dev, qp_attr.port_num,
+					   qp_attr.cap.max_rdma_ctxs, qp_attr.create_flags);
+	rdma_send_wr = max(core_send_wr, smbdirect_rdma_rw_map_wrs(sc, &qp_attr.cap));
+	max_send_wr = qp_attr.cap.max_send_wr + rdma_send_wr;
 
-	if (qp_cap.max_rdma_ctxs &&
-	    (max_send_wr >= sc->ib.dev->attrs.max_cqe ||
-	     max_send_wr >= sc->ib.dev->attrs.max_qp_wr)) {
-		pr_err("Possible CQE overrun: rdma_send_wr %d + max_send_wr %d = %d\n",
-		       rdma_send_wr, qp_cap.max_send_wr, max_send_wr);
+	if (max_send_wr > sc->ib.dev->attrs.max_cqe ||
+	    max_send_wr > sc->ib.dev->attrs.max_qp_wr) {
+		pr_err("Possible CQE overrun: rdma_send_wr %u + max_send_wr %u = %u\n",
+		       rdma_send_wr, qp_attr.cap.max_send_wr, max_send_wr);
 		pr_err("device %.*s reporting max_cqe %u max_qp_wr %u\n",
 		       IB_DEVICE_NAME_MAX,
 		       sc->ib.dev->name,
 		       sc->ib.dev->attrs.max_cqe,
 		       sc->ib.dev->attrs.max_qp_wr);
-		pr_err("consider lowering send_credit_target = %d, max_rdma_ctxs = %d\n",
-		       sp->send_credit_target, qp_cap.max_rdma_ctxs);
+		pr_err("consider lowering send_credit_target = %u, max_rdma_ctxs = %u\n",
+		       sp->send_credit_target, qp_attr.cap.max_rdma_ctxs);
 		return -EINVAL;
 	}
 
-	if (qp_cap.max_recv_wr > sc->ib.dev->attrs.max_cqe ||
-	    qp_cap.max_recv_wr > sc->ib.dev->attrs.max_qp_wr) {
+	if (qp_attr.cap.max_recv_wr > sc->ib.dev->attrs.max_cqe ||
+	    qp_attr.cap.max_recv_wr > sc->ib.dev->attrs.max_qp_wr) {
 		pr_err("Possible CQE overrun: max_recv_wr %d\n",
-		       qp_cap.max_recv_wr);
+		       qp_attr.cap.max_recv_wr);
 		pr_err("device %.*s reporting max_cqe %u max_qp_wr %u\n",
 		       IB_DEVICE_NAME_MAX,
 		       sc->ib.dev->name,
@@ -357,8 +309,8 @@ int smbdirect_connection_create_qp(struct smbdirect_socket *sc)
 		return -EINVAL;
 	}
 
-	if (qp_cap.max_send_sge > sc->ib.dev->attrs.max_send_sge ||
-	    qp_cap.max_recv_sge > sc->ib.dev->attrs.max_recv_sge) {
+	if (qp_attr.cap.max_send_sge > sc->ib.dev->attrs.max_send_sge ||
+	    qp_attr.cap.max_recv_sge > sc->ib.dev->attrs.max_recv_sge) {
 		pr_err("device %.*s max_send_sge/max_recv_sge = %u/%u too small\n",
 		       IB_DEVICE_NAME_MAX,
 		       sc->ib.dev->name,
@@ -386,7 +338,7 @@ int smbdirect_connection_create_qp(struct smbdirect_socket *sc)
 	}
 
 	sc->ib.recv_cq = ib_alloc_cq_any(sc->ib.dev, sc,
-					 qp_cap.max_recv_wr,
+					 qp_attr.cap.max_recv_wr,
 					 sc->ib.poll_ctx);
 	if (IS_ERR(sc->ib.recv_cq)) {
 		pr_err("Can't create RDMA recv CQ: %1pe\n", sc->ib.recv_cq);
@@ -395,23 +347,14 @@ int smbdirect_connection_create_qp(struct smbdirect_socket *sc)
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
-	memset(&qp_attr, 0, sizeof(qp_attr));
+	/* rdma_rw_init_qp() adds core_send_wr during QP creation. */
+	qp_attr.cap.max_send_wr += rdma_send_wr - core_send_wr;
 	qp_attr.event_handler = smbdirect_connection_qp_event_handler;
 	qp_attr.qp_context = sc;
-	qp_attr.cap = qp_cap;
 	qp_attr.sq_sig_type = IB_SIGNAL_REQ_WR;
 	qp_attr.qp_type = IB_QPT_RC;
 	qp_attr.send_cq = sc->ib.send_cq;
 	qp_attr.recv_cq = sc->ib.recv_cq;
-	qp_attr.port_num = ~0;
 
 	ret = rdma_create_qp(sc->rdma.cm_id, sc->ib.pd, &qp_attr);
 	if (ret) {
@@ -420,6 +363,12 @@ int smbdirect_connection_create_qp(struct smbdirect_socket *sc)
 		goto err;
 	}
 	sc->ib.qp = sc->rdma.cm_id->qp;
+	if (qp_attr.cap.max_send_wr < max_send_wr) {
+		pr_err("QP has room for %u send WRs, need %u\n",
+		       qp_attr.cap.max_send_wr, max_send_wr);
+		ret = -EINVAL;
+		goto err;
+	}
 
 	return 0;
 err:
-- 
2.25.1

