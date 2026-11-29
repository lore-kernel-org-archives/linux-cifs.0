Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943162;
	b=jLXdG9tIRPdokglHAANtL7RkEiayP5qISk7gidSrrTFNNxLP/HGqbRa00rUcsTVrI+w3
	 rfvZy56ytBVUkr95qiqC2dsHBRR39dHOfLGRQulRvI7lxmfU+N5WTSMFih3BmnHNO7Zd1
	 Iaqe1iLgGTn1bcs141SpDRebh+n3wldDSlZxxUjP7NWBBQxB3hbohE7Yz4VAtxDTXdG9v
	 mZdk6KB0WjDFSzoqXe6EffJaulxFs0grNuLj5IlMor1nbkgCOlOtqc5gSObCA32vpe4QE
	 1vuooCRrI2UWfksD4annHUsMgP1/6MTDNCCDNEs1TmhL9i80wE6mmd9re3PSL0PoJ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943162;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hKt/VxEAV5Ch6lLElsK3jW8CoILIZ9SA244SSQ+Pdgk=;
	b=kQksly7xZFd1JjBd+N6lIQFLRr938e7HKjpJm8FkWbONseG0jDuJc3RnQXWwPzLR2+G6
	 sxVPy1Wdgcc1qcIUj65822nRxE9O0Gjd9JkL3FC5egCzmoKU+hidHGQaOOYW3P9ZS++CN
	 mOGpb/ywMaiDQxFQl8lEcUwDWIYExjs54uqbSiNqlmxJOmo21g+aGS3wRt9wWFNlvCA4L
	 Bw/2wI5yqVC/QbMz/apsg2IIvF2ItCH1DcETiF0P4ERQU5e6ADNgP9V/DJ8lxDCK/ivqt
	 O1pQ80VaWDcdTi89BoaWrUgalbpdL60u3k3x4ezn2y0NcqXTKgXWesah1fPMz6kbLpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=p61D0le0;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB260606A32A;
	Sun, 29 Nov 2026 09:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB260606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=p61D0le0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=hKt/VxEAV5Ch6lLElsK3jW8CoILIZ9SA244SSQ+Pdgk=; b=p61D0le0qCYTzCpUBOVOUF3bQ3
	StDMHANRylzTXyzOCUOoHcYTM2rgbeQez69cg7j/PzMCAr/sq/OubS/XQCs1JV8oPGQ8jB54H4FGF
	okdvs7QGHJv7utl/aYv7dw/baW5w+pCIYckyybUNQBVFGpRSws4c06d5mOG+BuoQrZPaiABtyRgAh
	urVcEfDe31vS+9/1dfwbziDphuXShAv0fC6ecTjNQ+TQrZZEWTbs4kjktnJOerhz6FY1u9XaAgOkw
	j8zRtZRPIO/cyUYWRi3DaW2r7DSfcJLJXYfh4wVn2UajNVgjoOHyGvnB5i+IWOqva1WO7MzdL0plD
	+2c3SnHV1+iWxLsE4ribJi5RYI2S2Sa9r3rpIKrxWY2KAkSXIjSlI2DUizqFGRU+LzY46ZfHG9RcO
	egK4fa7vMlh4lbtSL2apkfbklATCMvP2Ix1DbeYPY6AGPvRugnRjT7Oov4FsIy/hCKvPMfevOadHO
	KLPKoc2xgYBUMUbZ7CszYb7Y;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXaqF-00000001mfn-2XIo;
	Sun, 29 Nov 2026 09:05:03 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	David Howells <dhowells@redhat.com>
Subject: [PATCH v3 03/16] smb: smbdirect: handle errors from smbdirect_iter_to_sgt()
Date: Sun, 29 Nov 2026 10:04:20 +0100
Message-ID: <49a530144180d3eca2f41d2a44dd0209524eb163.1795891083.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1795891083.git.metze@samba.org>
References: <cover.1795891083.git.metze@samba.org>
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

smbdirect_connection_register_mr_io() ignored the return value of
smbdirect_iter_to_sgt(), so a failing extract_iter_to_sg() went on
with an incomplete or empty sg table. Fail the registration instead.

Fixes: d08089f649a0 ("cifs: Change the I/O paths to use an iterator rather than a page list")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: David Howells <dhowells@redhat.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/mr.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/fs/smb/smbdirect/mr.c b/fs/smb/smbdirect/mr.c
index af613a7405e7..182bf64426ea 100644
--- a/fs/smb/smbdirect/mr.c
+++ b/fs/smb/smbdirect/mr.c
@@ -242,15 +242,24 @@ static int smbdirect_iter_to_sgt(struct iov_iter *iter,
 				 struct sg_table *sgt,
 				 unsigned int max_sg)
 {
-	int ret;
+	size_t len = iov_iter_count(iter);
+	ssize_t ret;
 
 	memset(sgt->sgl, 0, max_sg * sizeof(struct scatterlist));
 
-	ret = extract_iter_to_sg(iter, iov_iter_count(iter), sgt, max_sg, 0);
+	ret = extract_iter_to_sg(iter, len, sgt, max_sg, 0);
 	WARN_ON(ret < 0);
 	if (sgt->nents > 0)
 		sg_mark_end(&sgt->sgl[sgt->nents - 1]);
 
+	/*
+	 * Kernel iterators return the bytes extracted so far if the
+	 * extraction stopped early, an MR covering only a part of the
+	 * buffer must not be registered.
+	 */
+	if (ret >= 0 && ret != len)
+		return -EIO;
+
 	return ret;
 }
 
@@ -323,7 +332,13 @@ smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 	smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_INFO,
 		"num_pages=%u count=%zu depth=%u\n",
 		num_pages, iov_iter_count(iter), sp->max_frmr_depth);
-	smbdirect_iter_to_sgt(iter, &mr->sgt, sp->max_frmr_depth);
+	ret = smbdirect_iter_to_sgt(iter, &mr->sgt, sp->max_frmr_depth);
+	if (ret < 0) {
+		smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_ERR,
+			"smbdirect_iter_to_sgt() num_pages=%u dir=%x ret=%d (%1pe)\n",
+			num_pages, mr->dir, ret, SMBDIRECT_DEBUG_ERR_PTR(ret));
+		goto dma_map_error;
+	}
 
 	num_mapped = ib_dma_map_sg(sc->ib.dev, mr->sgt.sgl, mr->sgt.nents, mr->dir);
 	if (!num_mapped) {
-- 
2.43.0

