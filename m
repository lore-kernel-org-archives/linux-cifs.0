Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596672;
	b=mE7sFNNLbL6m6K6TNgc/23Bn9Yleb/tbT9dRxbay5gEeSZUclFpR2sTE+3raNUJ1CyzE
	 YuPZq/AYuj43As4V0S4YcgvZZvLiQL1pML/D8+5vH1Y11FTJe6JCBk4vI1rpRtF/gsOUJ
	 hFAuwoEVT5Qi1LH5ryvpC/dFqzNdFlO+dZM1/+4mVpFXu6CrNLUv7uFSDS91atFYJlCAn
	 XnvfnEGJ2QyjaqrXCW+ncKsrCbvqdQ99bGMDkqkd0pbpr1LmxXGkI92zsarKRPt//HyYS
	 jz48TtkvnKu4m0c6i1Or4a+zh9Yk9fCMKiKrB8zWxQR6AGTR/zN5AEGx7Y052X7abpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596672;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4rSz8hq/AKsleYkguygFMpakwjyVQAzC7BiLbZQ52jQ=;
	b=sd+gneSFAVfHWheG43qZK/zm+6u/HeYwcFmgtbd2wN23qVSTNGy27hUnBpNmmkcnl9ao
	 hNlD9M0Wr3HevqXQGsDwV37ePcRGJCrUqcmJKZnkqWSRSvQMCHCRYY740e3+UDXwswLrQ
	 nTMjbAyUoLWpQzsptjqfByC9jNij5zzdc/otAHoXqYMOWXKEo5kcJcNHd6H0+QTQdqwAi
	 N6EDwsSiBMsbCO51WpM7bU3/a25giBuA3aXeA7+8ykaHAAZCVY5TWt5EnKdDXiOi8+/+b
	 xd7e3kpC0LOa89AdmHsYyCsCBYz4I8HvQbrUV0mIW0pFM3V8PKpDm8n7jdoN7nv4wEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDgHQcpI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3AA606A32D;
	Fri, 18 Dec 2026 12:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDgHQcpI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C531F000D9;
	Fri, 18 Dec 2026 12:24:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596672;
	bh=4rSz8hq/AKsleYkguygFMpakwjyVQAzC7BiLbZQ52jQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eDgHQcpIpKCRXSYgHOCinBILt/b+Hbv4cQ72JPCLaMMuj3wJfT47i7mixU8TOAvK3
	 noKo4r16UJrtINYef5TaX5fM6xu8Xo7+PeGKB8rG1BFxU/yRZ5DyRpYNlZFZyhhdqa
	 /i3gkIcIUmzvx5+Zynr8OTx5S40vhOHDun6kYap7KbpI5F3gFYCKDWgvMNuQXm9xFH
	 0TVh1mgrLwPEWP8GokeqKttj3yZo9kgnE6WEHNsWOOJLzdvwflJ13ulZLUiGCGVK4h
	 ZWDaTdkJMlSeET9atn1vMTEMXs1/i2Ie23yC/Vn0IVGVkMYWmyug379EoP4icbvHE5
	 FcJ/koQGJWHug==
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
Subject: [PATCH 6.18.y] smb: smbdirect: don't expose DMA addresses as iova of our MRs
Date: Fri, 18 Dec 2026 07:24:30 -0500
Message-ID: <20261218122319.2751859-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121617-faction-unvisited-bee0@gregkh>
References: <2026121617-faction-unvisited-bee0@gregkh>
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
[ sashal: Applied the changes to the client's smbd_register_mr() because the shared SMB Direct implementation is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/smbdirect.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/fs/smb/client/smbdirect.c b/fs/smb/client/smbdirect.c
index e2b20219ba2c7..cdb64f1ac65c0 100644
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -7,6 +7,7 @@
 #include <linux/module.h>
 #include <linux/highmem.h>
 #include <linux/folio_queue.h>
+#include <linux/random.h>
 #define __SMBDIRECT_SOCKET_DISCONNECT(__sc) smbd_disconnect_rdma_connection(__sc)
 #include "../common/smbdirect/smbdirect_pdu.h"
 #include "smbdirect.h"
@@ -2897,6 +2898,8 @@ struct smbdirect_mr_io *smbd_register_mr(struct smbd_connection *info,
 	struct smbdirect_mr_io *mr;
 	int rc, num_pages, num_mapped;
 	struct ib_reg_wr *reg_wr;
+	u64 random_bits, page_offset;
+	unsigned int shift;
 
 	num_pages = iov_iter_npages(iter, sp->max_frmr_depth + 1);
 	if (num_pages > sp->max_frmr_depth) {
@@ -2941,6 +2944,32 @@ struct smbdirect_mr_io *smbd_register_mr(struct smbd_connection *info,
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
+	shift = max_t(unsigned int, 24, ilog2(mr->mr->page_size));
+	random_bits = ((u64)get_random_u32() << shift) & GENMASK_ULL(55, 24);
+	page_offset = mr->mr->iova & (mr->mr->page_size - 1);
+	mr->mr->iova = random_bits | page_offset;
+
 	ib_update_fast_reg_key(mr->mr, ib_inc_rkey(mr->mr->rkey));
 	reg_wr = &mr->wr;
 	reg_wr->wr.opcode = IB_WR_REG_MR;
-- 
2.53.0

