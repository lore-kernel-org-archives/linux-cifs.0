Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036198;
	b=PtRtoNMX61CNBil6e/2eA3Tu8sq7z/FyhztUT+eHQcc7085xLSspexxdLnD3lW1qPn9C
	 zB6prvH779EpSOGTMZLWBuWmgmgVK6YNW4WDyzOSNxM5i8+nbIELCdPjXi6z8y4Uepfq2
	 7VXYkJW+IuEPwSzL1NblaWdE+t5HkFZwCdKIQHh2/w/lJs6PG+IDNUNRXQBVZT35+sirh
	 oRppLOnrYtn6zLQLGdxNTt7KWJhz3wF/KJRMy/2GQ4LUNC+e/0C+9MYtHWCbu5OqdAA9n
	 ST7ixAj2OapA4rdxjW598mitnDNT/Uo8bOrwDsoe9Oeu/HGLOc8MMVeElxSyW7e6l7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036198;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=InwcOmY2SdNNMWl4iA4wz+7gOuvXXmG7UNsIGHscc2k=;
	b=pgG7E8LcbnQZ1vVU89j2UNU6R+7YZR6oD4K3KLfovQHHXt+TcYx9f035OhVS7yAXzQZf
	 ZTceKeTpGVYGux1hyp8pzFELR7fR4S8T2ip6X2a5vKswn57hzCo3eoU35GbvERR4y3gRg
	 bnSfLIgH2j6cu9lbAtc8BgE3uKO70DPv3mnL7dqWB9Ps6AMJf+2Ol7IY59uWksdWgTloq
	 QzoMKl2IA85L7Smi9E8dYpyKke31qIrm7UEotr/kIlmp6lxdpn5+WPcVS3t1AakhDJ2Wz
	 jNRErAYZFTe3t1yjxnTvi8bHmazlZAX+I5T+2KV40Pt+o0q+wKGgNA4nPa6hX44pE6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=URxY7rgn;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16507606A338;
	Mon, 30 Nov 2026 10:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16507606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=URxY7rgn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=InwcOmY2SdNNMWl4iA4wz+7gOuvXXmG7UNsIGHscc2k=; b=URxY7rgnZffe21ixAuL7stbGIU
	qQM2iavry07eHl7UzQ0NR17oL3y8gSkabXzkTjVLLV8FHW1KBwdwB7dEB/OSal8+NItqKiMDJlHK+
	nq7gCdPNV/qdv0vgr41wX3oGqdqEpmhIUIEnYfJMAe0t0UQhC01pqp7xOjLCokxI5zPi35HTL0+nc
	SLhDsB8snfQMOingsYOyJeCW0BBa6NV1B9tWlle9oV72i33kXOyHTyjg8ymplwT6mBjvF97zkdR41
	OaMLDjyFCkrGN98z9GJYyyAFp1qA5mjRQqsZZNq7OZmPwnaH15HxwKHwAxU3lXpibKWYacZB4GHV2
	zrIapw4QXTevpIW6LpGLRgpcZ/wN4KzY5PVPHoS9VcCxDUlKI0vf2jkmq9l4oVZhTEO93IFVM9P7E
	ScoDfFRv5FEsFfsfoelzc1payDAHg2ypUgGWpSb+xBRC35eKHCNhwZjiLRvvM3nC/naCTxz6dZq2z
	6WVBDQm1/5RuJev+EaCo+1El;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXz3i-000000026Aj-2DuK;
	Mon, 30 Nov 2026 10:56:34 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	David Howells <dhowells@redhat.com>
Subject: [PATCH v4 03/19] smb: smbdirect: handle errors from smbdirect_iter_to_sgt()
Date: Mon, 30 Nov 2026 11:55:50 +0100
Message-ID: <c5441e4293687f9eed6373c947a68b4ef68360db.1796036054.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796036054.git.metze@samba.org>
References: <cover.1796036054.git.metze@samba.org>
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

