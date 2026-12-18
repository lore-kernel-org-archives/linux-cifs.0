Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597568;
	b=hhpUlwIlgUG40AA7BGLlc4JINleDwUXj04+CvMyFd5oFTmcvSV9+CvBrRFLL1qjhjQe8
	 rSiGkkEOdEoHPSzgOlK4tVVXK0ssarJFJjIXXcMaICODwgPx7/GP9QRH4Pg/ytlgrC94f
	 CAjTSnYzvZDoglliuzIPrGlftjq49hgGQCuh1DtnNPpST/nr6HOvVrnM1l5U01LahGLVY
	 r6ulle0RZyKGTKesOkNklqkEjOWF9D1ne09yddplWUge6X0IBuJ3YkGnRPs/yepJtdtCw
	 GAL99sXkUPAU9hg8mT7Q8d/GVCfqGV9HoJ7kxY22HeaSb0sDG8dqSuJPMGmfjFXuGbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xMtscZXuQMN1z5YR/xbmzsDkWhVLUgTRdTcAuFwxOWw=;
	b=HAPrFW3pBnLG+7GuKVhTuugtkUQXqRW9dF+7rbT/pYeISGYkO4+25/0P1IKAXjjSJAA+
	 5qtAxzA16bTRmN0FGzK8Ksnl5/rL6K+7OpzVXwJrQn78o0TJ1XD6yEYbc67sRG4g86AZO
	 VUtzoxeDze9c8HTmPDaEyVIz9kI//HNkGGQw/esUGefbBGEuXwhXH9Jce2le9uxlw3FmL
	 d/5bii/lxGpvSx029KsaOYtAzJR/CPjnNuo7ZrfSSozOvklxU6e11k4utR+rZUbQnpaYz
	 W4wT1QXsjxx6kzjKnOqJWB+FGcc8W8qmWPLi+RnduYReGtIXstyEX+ABe2kS/g6xmGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nORrvo6A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3CA606A698;
	Fri, 18 Dec 2026 12:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nORrvo6A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 918B51F000DD;
	Fri, 18 Dec 2026 12:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597567;
	bh=xMtscZXuQMN1z5YR/xbmzsDkWhVLUgTRdTcAuFwxOWw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nORrvo6AS/jnwTEDNyy2M5GtSoAht7EFGELgwdC9aYJT/YFAoVwApvt17JIMAP72/
	 yAikOnlc+jTUcfo8SKpOnExjHdvDmTtsQj4uM7GTNhiyxB1OpI2NE0wssnUgaAutLu
	 6XDRIR2RlOw71bkWUBoJqaupJxeRx0n2Alzv7K69V1Wk9+ZG+p75vEesSG7dMG24Gm
	 dawkdG/Frk7oOeWmigwyydDISXCcCw5SEiqhrBRSXEoN97TM+5z98n/crVcp5Y5Mso
	 k1ENQv3NUtOx7X3yKM7kyswnJoHyjoqYWnENLP6zcA08y3zoFSPNw3NGXqSzAvTFb2
	 ngVfeRO1kENOA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Stefan Metzmacher <metze@samba.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Jacob Moroni <jmoroni@google.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-rdma@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] smb: smbdirect: don't expose DMA addresses as iova of our MRs
Date: Fri, 18 Dec 2026 07:39:25 -0500
Message-ID: <20261218123826.2818009-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121620-quickness-truck-1457@gregkh>
References: <2026121620-quickness-truck-1457@gregkh>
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

[ Upstream commit bb1a167d17eba1a77efe02e128424500bd956081 ]

ib_map_mr_sg() uses the DMA address of the first page as iova of the
MR and smbdirect sends that iova to the peer as offset of the buffer
descriptor, so the peer learns our DMA addresses, without an IOMMU
these are the physical addresses of the buffers.

The peer just uses the offset as base address of its RDMA READs and
WRITEs, so the value is up to us, the hardware only needs the offset
within the first page in the low bits of the iova. So keep these bits,
leave the rest of the low 24 bits zero (more for a page size above
16 MiB), so that the addresses the peer uses show the position within
the MR in traces, and put random bits above them up to bit 55, which
also makes it harder to reuse an old offset with a token whose key
wrapped around.

The top byte is always 0, so iova + length stays far below 2^64 even
for a length of U32_MAX. This also avoids a problem with irdma: with
an IOMMU that allocates IOVAs top-down, the first 64-bit IOVA range of
a device ends exactly at 2^64. If that is the buffer of an MR,
iova + length is 0 and irdma rejects the RDMA READ of the peer with
IRDMA_AE_AMP_TO_WRAP (ae_id 0x10a), even if the last byte of the MR is
at 2^64 - 1, so the connection is torn down.

Fixes: c7398583340a ("CIFS: SMBD: Implement RDMA memory registration")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>
Cc: Jacob Moroni <jmoroni@google.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-rdma@vger.kernel.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ sashal: Adapted mr->mr accesses to smbdirect_mr->mr in smbd_register_mr(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/smbdirect.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/fs/smb/client/smbdirect.c b/fs/smb/client/smbdirect.c
index 894f5ffca909f..60c9cd78b0771 100644
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -6,6 +6,7 @@
  */
 #include <linux/module.h>
 #include <linux/highmem.h>
+#include <linux/random.h>
 #include "smbdirect.h"
 #include "cifs_debug.h"
 #include "cifsproto.h"
@@ -2362,6 +2363,8 @@ struct smbd_mr *smbd_register_mr(
 	int rc, i;
 	enum dma_data_direction dir;
 	struct ib_reg_wr *reg_wr;
+	u64 random_bits, page_offset;
+	unsigned int shift;
 
 	if (num_pages > info->max_frmr_depth) {
 		log_rdma_mr(ERR, "num_pages=%d max_frmr_depth=%d\n",
@@ -2416,6 +2419,32 @@ struct smbd_mr *smbd_register_mr(
 		goto map_mr_error;
 	}
 
+	/*
+	 * ib_map_mr_sg() uses the DMA address of the first page as
+	 * iova, which goes to the peer as offset of the buffer
+	 * descriptor. Don't expose DMA addresses (without an IOMMU
+	 * physical addresses) to the peer, the hardware only needs
+	 * the offset within the first page in the low bits, all
+	 * other bits are up to us.
+	 *
+	 * The low 24 bits (or more for a page size above 16 MiB) are
+	 * only that page offset, so in traces they show the position
+	 * within the MR plus that offset (an SMB3 READ/WRITE is at
+	 * most 16 MiB). The bits above up to bit 55 are random, which
+	 * makes it harder to reuse an old offset with a token whose
+	 * key wrapped around.
+	 *
+	 * The top byte is always 0, so iova + length stays far below
+	 * 2^64 even for a length of U32_MAX. irdma rejects the access
+	 * to an MR ending exactly at 2^64 with IRDMA_AE_AMP_TO_WRAP,
+	 * which happened with an IOMMU that allocates the first
+	 * 64-bit IOVA range at the very top.
+	 */
+	shift = max_t(unsigned int, 24, ilog2(smbdirect_mr->mr->page_size));
+	random_bits = ((u64)get_random_u32() << shift) & GENMASK_ULL(55, 24);
+	page_offset = smbdirect_mr->mr->iova & (smbdirect_mr->mr->page_size - 1);
+	smbdirect_mr->mr->iova = random_bits | page_offset;
+
 	ib_update_fast_reg_key(smbdirect_mr->mr,
 		ib_inc_rkey(smbdirect_mr->mr->rkey));
 	reg_wr = &smbdirect_mr->wr;
-- 
2.53.0

