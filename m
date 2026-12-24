Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798151956;
	b=ifNxBK/brC0PB9EqkjY09xQSrsoDBygbVK81jL9CNxIh6X6VDhfxp6PFR/3r2CEINbNY
	 EE8HQHdE1kXr4epk3hGU8JPUm/6ezgvU1IkTLQT4+tYJYEWzTYb+iJ1GXtUPrOXZzZ/qf
	 EkzysdPVl/WFRWWdnDedVmfMclAIt5qR77tLHjy4wfoh5lmGUJHtRnILmg5zzEombnPOi
	 fSPp+XhTGBwUAQsyAubyVKZq9zJ1cMW6S8NCzw3zUsZCJi1nwR2vbBeWanr1F/cI9CEYO
	 oirfTCzt4LGmBM2rNcgDRhPbdKGrA5U2DUsL5HcskrSzdD9XJSJ1U1i3hzl8FCu3Dzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798151956;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mYVY+LuzERYUIV23ZQ6jLW7+ySKdwGS1ljshY4+FC0g=;
	b=vBiJSAewD2ELSS0vVfBKtmsdP3MRcVf3I/HLu0uMRNtZ5j+8hpwpQ5viVPjR8+IRGFcJ
	 3P6smnJcS8RfWG7FLMM7H/uQltr1LygP0LFtAz6eAiCRoFVL8vThMEcu83pNzqPUq6z+M
	 NCj+ny6Z3D5Rpq/5bnyhK2Chjx54Ikx0zK9KgclPbyRwqjau5O5O/5tMDmytmUswP20xF
	 1pA535Pi6l4f6nKaxiHa8Y+aBo4vFCXd3dia5beb4w1RlX1E3N0kf7uHRPSei9jNqAy1Y
	 uxrHniLvU7oA7QRYL3Bg0JAoYjySdmRxNxutgfSlDda+RdUlzT0Mzo/mwrKMrk9QmKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=LbaPA1yc;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1557606A31A;
	Thu, 24 Dec 2026 22:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1557606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=LbaPA1yc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=mYVY+LuzERYUIV23ZQ6jLW7+ySKdwGS1ljshY4+FC0g=; b=LbaPA1ycaUcV3AwSVhSrb2EGg4
	tcEGKZ427bHX3WD65xVDuDO9eTs3Fx7LhCJf6FS166FDID/nu+08pK9E825Wi3OWCcgUkMMOwfDXM
	HV5BL4yT2oqBoXiWehvkv1DbNfowZCtKYLQge9Do+2xYrFdiOhdF73WXLE9QsHQM5GTNkKKIATv8v
	uLrxPeKml3mf3Uc0TzOEYZoMoTESGwKaIAONpb30smGq4GgXAtmd3G5nWiAJPoS7+KZINy7/hMesl
	7snIJBqsBU3j1pUEGRCvD3aL4mT+Dde1chHmH2soGDPwIdiqZSjQoiM1XaM6f1CvM/qiJvorpHec/
	UlH8wpshmZl350Ra41gSDDwSWZQ/HTlSSsUFuhUydY0/V0d8GcZU8PYK93PH2/AqIdlG7Ia8j8Mpp
	AIdGgf0taC0bB1xm8DDlx/iR3cu7qXVc8i0QtezxxwMj5elOGm3d0zRXU77UV/3VSzA5PvatWoGFx
	B0WDpsoU+mCn1Ga/tGQBYpnF;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xgrSk-000000025Tx-2AJG;
	Thu, 24 Dec 2026 22:39:06 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	OpenSec Intelligence <security@opensec.in>,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Namjae Jeon <linkinjeon@samba.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: [PATCH] smb: smbdirect: size rw credits for RDMA WRITEs without MRs
Date: Thu, 24 Dec 2026 23:38:57 +0100
Message-ID: <20261224223857.3216903-1-metze@samba.org>
X-Mailer: git-send-email 2.43.0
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

smbdirect_accept_init_params() sizes sc->rw_io.credits.max via
rdma_rw_mr_factor(), which assumes the MR based rdma_rw path whenever
rdma_rw_can_use_mr() is true, which is always the case for iWarp, and
otherwise divides by max_sge_rd. But RDMA WRITEs never use MRs, and on
devices without MRs both directions use rdma_rw_init_map_wrs_bvec() if
the IOVA based bvec path isn't available (e.g. rxe or siw, which use
virtual DMA). That needs one WR per qp->max_write_sge pages, which is
cap.max_send_sge (SMBDIRECT_SEND_IO_MAX_SGE, 6) from ib_create_qp().

credits.max is also max_rdma_ctxs, which sizes the send queue in
smbdirect_connection_create_qp(). With rxe and the default
max_read_write_size of 8 MiB, a single transfer needs 342 WRs, but only
65 were reserved, so an SMB2 READ or WRITE of the client can overfill
the send queue, also together with the SENDs the client keeps queued.
ib_post_send() then fails after the first WRs of the chain were
accepted, and the error paths free the data buffer of the request or
the messages of a send batch while the accepted WRs still use them.

With siw (max_fast_reg_page_list_len=256, max_read_write_size=1M)
credits.max was 1 + 1 = 2, but an RDMA WRITE of ~33 pages needed
DIV_ROUND_UP(33, 6) = 6 WRs, so the transfer failed with
"credits:6 > max:2".

Use the maximum of rdma_rw_mr_factor() and
DIV_ROUND_UP(maxpages, SMBDIRECT_SEND_IO_MAX_SGE). As credits.max is
also used as max_rdma_ctxs, this makes the QP's send queue and the
rdma_rw MR pool bigger, also for devices which would use MRs or the
IOVA path, but smbdirect_connection_create_qp() already checks that
the device supports the resulting size.

Before commit 0bd73ae09ba1 ("smb: server: allocate enough space for RW
WRs and ib_drain_qp()") the WRs per credit were calculated from the
number of SGEs per WR.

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
---
This patch was developed with the help of Claude (Anthropic), which was
used for code analysis and writing parts of the commit message. I
reviewed the change and take full responsibility for it.

Trees before v7.1 have this code in smb_direct_init_params() in
fs/smb/server/transport_rdma.c and need a backport.

The larger max_rdma_ctxs also enlarges the rdma_rw MR pool and the send
queue on iWarp devices (cxgb4, irdma), which
smbdirect_connection_create_qp() checks against the device limits.
---
 fs/smb/smbdirect/accept.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/smb/smbdirect/accept.c b/fs/smb/smbdirect/accept.c
index d9e2fea73e38..ca640d427cfb 100644
--- a/fs/smb/smbdirect/accept.c
+++ b/fs/smb/smbdirect/accept.c
@@ -231,6 +231,20 @@ static int smbdirect_accept_init_params(struct smbdirect_socket *sc)
 		sc->rw_io.credits.max = rdma_rw_mr_factor(sc->ib.dev,
 							  sc->rdma.cm_id->port_num,
 							  maxpages);
+		/*
+		 * rdma_rw_mr_factor() assumes the MR based rdma_rw path,
+		 * which is always the case for iWarp, but only for RDMA
+		 * READs: RDMA WRITEs never use MRs. If the IOVA based bvec
+		 * path isn't available either (e.g. siw, which uses
+		 * virtual DMA), rdma_rw_ctx_init_bvec() falls back to
+		 * rdma_rw_init_map_wrs_bvec(), which needs one WR per
+		 * qp->max_write_sge pages. That gets cap.max_send_sge
+		 * (SMBDIRECT_SEND_IO_MAX_SGE) from ib_create_qp(), see
+		 * smbdirect_connection_create_qp().
+		 */
+		sc->rw_io.credits.max = max(sc->rw_io.credits.max,
+					    DIV_ROUND_UP(maxpages,
+							 SMBDIRECT_SEND_IO_MAX_SGE));
 		sc->rw_io.credits.num_pages = DIV_ROUND_UP(maxpages, sc->rw_io.credits.max);
 		/* add one extra in order to handle unaligned pages */
 		sc->rw_io.credits.max += 1;

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

