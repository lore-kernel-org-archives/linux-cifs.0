Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077787;
	b=IrPZgU66fheM2vnPDWC7XaMYGtQxh8RtDjckmczqLH4I/rQvOSBV9QDiKdL7IcT18XGN
	 6Z7z7APfqw7DklAC0OjhilBMJMTWDDps0LjOTB6Y3EtRZZVqfnKjpHSvebgxPfWldXIb+
	 XqsZcutPpHt9vZNlgeWOktEeVdfzgCgZblJQPky5Wb002hxi8rh/NghK607FHGxw2+QBb
	 Whrgt+mpkn3TJ3iaGcsS7m8pEX4grcngEUfhdLFZOF7mWFnnTucMJ5ENdSsMafnEVIVHk
	 jF+sCOj2vACJ3KBeOtkXYTfgST2tLGenuqhjCCZTOMslmcgge07hTr2RN0If4zbsRVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077787;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=InwcOmY2SdNNMWl4iA4wz+7gOuvXXmG7UNsIGHscc2k=;
	b=MfqjgJYsOEI4EC8rW0RZWSH6m05ty710jglxkQ8w08DiEy7lp82NgiRU8hOuEZyuufNM
	 Wy7/tC1DgbVDF6LsPJRI7362y5mPWeDXtm0kSbFOVD0EHHpHzJlLtUKHDJnMhWBHYmHpi
	 OwZfBzYDCCvxefQs6EgOIrBcAAnUicUKv89NpYpfY1Pn3IP5FSclP+ko4jtfEAsEQtSNm
	 9uFgd//DPO8RD1o4Lqj0UvrrKkeDKQAaq7AoaUv2ysHREHykF6yiW/BzXaQmNHJC7Oqox
	 WW1AFtksw092qtHKYLESfStN2RlzmDf4iiiDJIBcHx6myyFfRbFcU/salmcP9VCeMRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=BaWMi4Bp;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8E3606A684;
	Mon, 30 Nov 2026 22:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF8E3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=BaWMi4Bp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=InwcOmY2SdNNMWl4iA4wz+7gOuvXXmG7UNsIGHscc2k=; b=BaWMi4BpjlABHaqHvtq4opIGJG
	AhaDmc4ATfP5jc+d1cuPEYSCct6W9hRBDznVZgpQe9TKoq+YnE4hx5U/jJqpZvU9E9HmqSXySPZz6
	bXoIFBKj23EvkZtK5nUIzqgyx/myyWBYm25vdrRtYDNGgzRfxw92Llej+0S9XpovCsg6VJKzZjry7
	0sunJjCL0cbYqa+1sfdU+3qiwxjCu7FvDF8pqvQVDQ7iEMHoBizu9LvI6zuU0DGM3Nw9KjVW59AMF
	HYwUXtLQow5emB3zDg/6UtQ8jJrT9G3CGdtUBTN7GOmoEhXZxm7IjGJkJFFIN+eXoEi3wBEtLcIEc
	8Wjb/pWnftuqsHUNxdfL1U2+uAz5uuyu9FP1wObGm3Ga/01iygRtkv4nUD2tC6bjI6kO7864GvXIH
	SNZlPCKDLxkB2RFYaoRgxt8KDUl1oDAYyX/SnG2iP9aSu8cxXMVnTcD1wDEk0ABO/+EctIGogW7Cw
	qArABEl7yKvmXEv4Qi56w7lv;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xY9sW-000000006Le-0U5s;
	Mon, 30 Nov 2026 22:29:44 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	David Howells <dhowells@redhat.com>
Subject: [PATCH v5 03/20] smb: smbdirect: handle errors from smbdirect_iter_to_sgt()
Date: Mon, 30 Nov 2026 23:29:00 +0100
Message-ID: <a25421a956783ec9d419860a7cba45fc7e395775.1796077472.git.metze@samba.org>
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
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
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

