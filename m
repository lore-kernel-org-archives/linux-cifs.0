Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595860;
	b=OQHq8vF0qOAFOvakg/UkBjnoaJ7XDn9FhoRFFK0KXzkWbnCzR+2D6lxqu4ZyTj5y58Te
	 P9P8ZHoCqIMClwGvoWGNi8MgbdBQdS13cJQZ0dsCbDmp3rpZgFrN5mOUds1M56Z6euvbF
	 F9A5DUst5uUnVigAaceCJDvWeBMEnLrCA92f/ZDMe6ohZMmvvxdL+nROUffP46TcL4QN4
	 A/WDPNopx34ZV26J8+Ecd1UeIMm3Mt+kn1x0ic2WI5cTH+m+ND/TyhSuHIEWXbsr4+Y2a
	 UmEQMGBjB4n6Z3OdGet8nUdF6H9PektIUlFZzUJUEDRYHMUogqsfpNvMljt9boVDt4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595860;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9kMTnou8h9KPcMgnaCJfrMF9Y9zkJfv8JTwAgNrS/zs=;
	b=Fg7sTAD3Mtt6V3AJjAxQDYxNrK9a3kOhtIRx4hQxK6xiv48/Xq89MPT4hE+hfLD8JJBw
	 RutH3CxlpT3BeiFHuNOhYNzt0O68Dhx+nyUbO2yjSNyH0+PdXfaj6xPIMqmX4oOj4/Fp/
	 SJvz6cKP82fkGIhU5i7C+o5qvnDb1wCGBIZkbdX+Ye0HURgEfR6/pSh0SVQKv6LXcHExg
	 vOlZzcSwumi/mTtR+Be/D1LG5QKW2sB41hKsInt8ZnnzK8gaS711mwN9G/RoGZDcKZ7i1
	 N0K7AgJmE1wlTBHJ5Jn7u5SDHqLhAY4DnymMiDpqUGbUeL1m4i5JS60t8g9ssKEP+BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7qHtbm9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5795C606A32D;
	Fri, 18 Dec 2026 12:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7qHtbm9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F07EE1F000D9;
	Fri, 18 Dec 2026 12:10:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595859;
	bh=9kMTnou8h9KPcMgnaCJfrMF9Y9zkJfv8JTwAgNrS/zs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H7qHtbm9+QPD1npnqWNoj1YF/XpXCEl94PqBl5I6tgkjXpyZsIYbcHddLhlZpo9Xq
	 8TyWlj0JmfTgNf7kO/i8pWoWtQEd6b7BjVNYAKx1jF7aP2FnknOxYkcwD3/jH+3Xh4
	 hKG5C3wQh9mQWj4XqYPdShHYfc5NMQ8kKWcioLJR4Cvfc84SVpOx+YQ9xYxyizd8u5
	 fZRVHS72If4H1TNL6Yly1lYk+6D1V27hl3dlVY8/XCiLnDwjIrmiR0NMzoCOJU/dhF
	 /odCO/VMvLb6QF3PswqOO60Ujw+/MzulUh71WgM/bLpSi3HQWDMaMsZly4TT+8vzE1
	 P89/2Xe7eCcDQ==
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
Subject: [PATCH 6.12.y] smb: smbdirect: use separate cqes for MR registration and invalidation
Date: Fri, 18 Dec 2026 07:10:57 -0500
Message-ID: <20261218121017.2684311-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121647-very-overlaid-1217@gregkh>
References: <2026121647-very-overlaid-1217@gregkh>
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
[ sashal: Adapted the patch from the shared SMB Direct implementation to the CIFS client's memory registration code. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/smbdirect.c | 12 ++++++------
 fs/smb/client/smbdirect.h |  9 ++++++++-
 2 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/fs/smb/client/smbdirect.c b/fs/smb/client/smbdirect.c
index c4c1435e8114f..8f61d9a3f74a9 100644
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -2015,7 +2015,7 @@ static void register_mr_done(struct ib_cq *cq, struct ib_wc *wc)
 	if (wc->status) {
 		log_rdma_mr(ERR, "status=%d\n", wc->status);
 		cqe = wc->wr_cqe;
-		mr = container_of(cqe, struct smbd_mr, cqe);
+		mr = container_of(cqe, struct smbd_mr, reg_cqe);
 		smbd_disconnect_rdma_connection(mr->conn);
 	}
 }
@@ -2281,8 +2281,8 @@ struct smbd_mr *smbd_register_mr(struct smbd_connection *info,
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
@@ -2324,7 +2324,7 @@ static void local_inv_done(struct ib_cq *cq, struct ib_wc *wc)
 	struct ib_cqe *cqe;
 
 	cqe = wc->wr_cqe;
-	smbdirect_mr = container_of(cqe, struct smbd_mr, cqe);
+	smbdirect_mr = container_of(cqe, struct smbd_mr, inv_cqe);
 	smbdirect_mr->state = MR_INVALIDATED;
 	if (wc->status != IB_WC_SUCCESS) {
 		log_rdma_mr(ERR, "invalidate failed status=%x\n", wc->status);
@@ -2350,8 +2350,8 @@ int smbd_deregister_mr(struct smbd_mr *smbdirect_mr)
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
index fb8db71735f32..84cbd9d6007af 100644
--- a/fs/smb/client/smbdirect.h
+++ b/fs/smb/client/smbdirect.h
@@ -238,7 +238,14 @@ struct smbd_mr {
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

