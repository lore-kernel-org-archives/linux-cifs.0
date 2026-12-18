Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596318;
	b=li4xm1h0+1PSAQk8MgMABT7VnPnNirEudzjqnTc6kJvqq+6XS84EPTUTBhLKiDphRoLI
	 AwOI70qlaci2rco5dEBuDWY1jRc6MEyKdidtJPIITkyPmm7aFoD8H9LSvzy+3jFnlB4wm
	 uds2HUKXGlzAVGSkEbmLFiCYs0bBWhjaEgbpGevWAG6c2NZKNSw3IBAkIUHsYTuhj0tpF
	 vnHF0WooKGQKCvr2U7R9sg3JtYMwMS7uzOfSFkft0YEvmRjU6hdHgRWuLHR2+nPqxM00f
	 izWVUQSb9FUWxftW/zsII1H2jHCrsb7HpPUyXfWCM9fhKWNzcX8fgYPxbsauhmAVdZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596318;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xkTzNKkADE23KxRjD3a0lReBwseWEBqaHsFl2fYZqNE=;
	b=EofpxnJZ4QDmwQ9yxQxsuEzWwEludrB+egWW+ngRtEcLDJtm15iIuya/SKHKNsIEzEij
	 7M1/ugoL/iau8xkPgsP8KJW7o6qhXhgQWk7IimX+IihSqwvHDwBrb3Uujb9Lmbfs4cp/E
	 +AJOjMdXt1EHUkK5vNsdX0Wa1hpfgatdpWif9XUl+rt4DyOXmR0d0bzrLtxhbMZ/JJ5hg
	 zwWIW5B441rwFxOcm8Bv7p13isGEgc9C2uu7nqNoLciHvZLWTo9n2RG91ETgrWltLE4lt
	 URNtqQlRqE5VNjC8BksLKZw56Cv+rvVM0UsLzOJ91PLnbZi+rzLFNJUD3TlA8oDJ5rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9NSsu7o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E32B606A32D;
	Fri, 18 Dec 2026 12:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9NSsu7o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 260851F000D9;
	Fri, 18 Dec 2026 12:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596318;
	bh=xkTzNKkADE23KxRjD3a0lReBwseWEBqaHsFl2fYZqNE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g9NSsu7opil30ZXt3QbjZ4PBVl2gCyZHq2OJ6wjfLXO6hKbEcPHyuHT2do1Y0CWge
	 Yon+BBrL4AJcKZCXadD00SlIIruIyeZsFxWKDutH1cCFXou8Z1bQZQcndf0O+GkhfN
	 +cWnw+bbiNU+Dq+7x9ANABSW6eJsqDLZeLx3bqVqrMgdIOVlqVzj48HiaXtKgM/Ynz
	 zVyk/fOSwoSCGgTnlsN2J6SxdxkuXA38zNhmu+RFG3D+mCqQ0UytlI/lZb7OHgNE/K
	 qUTQXeE9tToy7A7rUaSqZ5iLDSCTDcGeVraZFk9ptH6NNR+/zK6sbsXBOKjXV98XB3
	 G9f5dEKGYpKag==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Stefan Metzmacher <metze@samba.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] smb: smbdirect: use separate cqes for MR registration and invalidation
Date: Fri, 18 Dec 2026 07:18:35 -0500
Message-ID: <20261218121753.2739663-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121649-slouchy-dynamic-5298@gregkh>
References: <2026121649-slouchy-dynamic-5298@gregkh>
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

[ Upstream commit 108fabae9ab2430f29bc0510b158c92506f6331f ]

smbdirect_connection_register_mr_io() posts a signaled IB_WR_REG_MR
with mr->cqe.done = smbdirect_connection_mr_io_register_done, and
smbdirect_connection_deregister_mr_io() reused the same mr->cqe for
IB_WR_LOCAL_INV, overwriting cqe.done with
smbdirect_connection_mr_io_local_inv_done.

If the deregistration happens before the REG_MR completion was
polled, that completion already ran local_inv_done(): it set the mr
to SMBDIRECT_MR_INVALIDATED and completed invalidate_done too early,
so the mr went back to SMBDIRECT_MR_READY (and ready.count++) while
the LOCAL_INV was still outstanding. Its real completion later set the
already reused mr to SMBDIRECT_MR_INVALIDATED again, leaving
ready.count counting mrs that are no longer READY, which can make
smbdirect_connection_get_mr_io() spin forever.

Rename mr->cqe to mr->reg_cqe and add a separate mr->inv_cqe for the
LOCAL_INV.

Fixes: c7398583340a ("CIFS: SMBD: Implement RDMA memory registration")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ sashal: adapted the changes from struct smbdirect_mr_io to the SMB client's older struct smbd_mr ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/smbdirect.c | 12 ++++++------
 fs/smb/client/smbdirect.h |  9 ++++++++-
 2 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/fs/smb/client/smbdirect.c b/fs/smb/client/smbdirect.c
index 894f5ffca909f..32332def99127 100644
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -2162,7 +2162,7 @@ static void register_mr_done(struct ib_cq *cq, struct ib_wc *wc)
 	if (wc->status) {
 		log_rdma_mr(ERR, "status=%d\n", wc->status);
 		cqe = wc->wr_cqe;
-		mr = container_of(cqe, struct smbd_mr, cqe);
+		mr = container_of(cqe, struct smbd_mr, reg_cqe);
 		smbd_disconnect_rdma_connection(mr->conn);
 	}
 }
@@ -2420,8 +2420,8 @@ struct smbd_mr *smbd_register_mr(
 		ib_inc_rkey(smbdirect_mr->mr->rkey));
 	reg_wr = &smbdirect_mr->wr;
 	reg_wr->wr.opcode = IB_WR_REG_MR;
-	smbdirect_mr->cqe.done = register_mr_done;
-	reg_wr->wr.wr_cqe = &smbdirect_mr->cqe;
+	smbdirect_mr->reg_cqe.done = register_mr_done;
+	reg_wr->wr.wr_cqe = &smbdirect_mr->reg_cqe;
 	reg_wr->wr.num_sge = 0;
 	reg_wr->wr.send_flags = IB_SEND_SIGNALED;
 	reg_wr->mr = smbdirect_mr->mr;
@@ -2463,7 +2463,7 @@ static void local_inv_done(struct ib_cq *cq, struct ib_wc *wc)
 	struct ib_cqe *cqe;
 
 	cqe = wc->wr_cqe;
-	smbdirect_mr = container_of(cqe, struct smbd_mr, cqe);
+	smbdirect_mr = container_of(cqe, struct smbd_mr, inv_cqe);
 	smbdirect_mr->state = MR_INVALIDATED;
 	if (wc->status != IB_WC_SUCCESS) {
 		log_rdma_mr(ERR, "invalidate failed status=%x\n", wc->status);
@@ -2488,8 +2488,8 @@ int smbd_deregister_mr(struct smbd_mr *smbdirect_mr)
 		/* Need to finish local invalidation before returning */
 		wr = &smbdirect_mr->inv_wr;
 		wr->opcode = IB_WR_LOCAL_INV;
-		smbdirect_mr->cqe.done = local_inv_done;
-		wr->wr_cqe = &smbdirect_mr->cqe;
+		smbdirect_mr->inv_cqe.done = local_inv_done;
+		wr->wr_cqe = &smbdirect_mr->inv_cqe;
 		wr->num_sge = 0;
 		wr->ex.invalidate_rkey = smbdirect_mr->mr->rkey;
 		wr->send_flags = IB_SEND_SIGNALED;
diff --git a/fs/smb/client/smbdirect.h b/fs/smb/client/smbdirect.h
index 207ef979cd51c..682bb2d5637c0 100644
--- a/fs/smb/client/smbdirect.h
+++ b/fs/smb/client/smbdirect.h
@@ -295,7 +295,14 @@ struct smbd_mr {
 		struct ib_reg_wr	wr;
 		struct ib_send_wr	inv_wr;
 	};
-	struct ib_cqe		cqe;
+	/*
+	 * Separate completion entries for IB_WR_REG_MR and IB_WR_LOCAL_INV:
+	 * smbd_deregister_mr() can post the LOCAL_INV
+	 * before the REG_MR completion was polled, and with a shared entry
+	 * that completion would then already run the LOCAL_INV handler.
+	 */
+	struct ib_cqe		reg_cqe;
+	struct ib_cqe		inv_cqe;
 	bool			need_invalidate;
 	struct completion	invalidate_done;
 };
-- 
2.53.0

