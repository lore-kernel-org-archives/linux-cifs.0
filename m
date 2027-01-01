Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806424;
	b=sOjGPjJjuRU+r8XEU4oba6fRlB76oKNeoI/Ej2XOurFJ+bzFj1TS9VXJEAXo7Ekmlxmb
	 NJ7kPyNjNhaA4ADVBKsvD/k833MKElj8e19zYx4AIq9zwETbhve+XdgBk3EwLY1xzRAhW
	 /WBWC2Lqu3rOyHwUNg/AmCjKL9ULpkhbKCM/xCCYG0wyPwvXXyNldxJ0g9McDRXXf+en0
	 UEXiqkT1UGj5DWZkjXmSGSLWcET59DfXw0t0hCcWKnQqeDrLtxBDmP9b+oPrzZ1e1d/xk
	 3T5t3qzexN/uYzaxE8Nn9IsSFm2dMTChR+3rXIB+Yd+WmIOAMzLzs5SYBq2G8OxRJEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806424;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=eeQAmAhCIHOtrYaH57MLhhB7FmeaVpVsTAdqLbZX0vU=;
	b=z0crQLN/q5+/UQj1rbosQLgqcDSZ9/uxbBKizSWf3byrvtdgVFOcjl+mdJqMaxRieGal
	 PxOLdP+jqs9jUER/HbR5729YnioGeXXPzuHYYv0HVX4j1xSugSU2koWh3XcOly2aSQcC6
	 VSnX/XL/Uphe6LQulRHcIxzGFKhfB5Im2A8a/3hQ5czUgXRdyrJeO9x7LnY0hWMpI0LWh
	 zgLOLIaNSdLEjRWq7Dzyr4sC6TU3j+lKDL1hpwp+hjCuY1Ky3krKgiy2NgI73bs1z592h
	 wZw0sKOEfkw/SgK2F6nPNr5GPuJgLzDgWT3TI76ArgOlAY1E5yYgeo2MDghn0mnv4Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b="a//owlGL";
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B753606A31F;
	Fri,  1 Jan 2027 12:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B753606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=a//owlGL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ee
	QAmAhCIHOtrYaH57MLhhB7FmeaVpVsTAdqLbZX0vU=; b=a//owlGLdadhZW+zcc
	uP1qbDPUMvJaeh1QRqmla9wvYq6gOf/Bi/xvSFAniFBbhFauO54olJ2+Z43aH4zY
	696AKUbd5ZYYpLWSCaC5B/1vk4+ZiE3A8Mequbt2o5fJWsRHKeMT2CSVyN3YIol9
	J0FKM9r2fJOxq4DT6/Ep/A3PU=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3H69Emzdr_TorDA--.10694S2;
	Fri, 01 Jan 2027 20:25:41 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <smfrench@gmail.com>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] smb: client: fix 32-bit integer overflow in get_neg_ctxt_len()
Date: Fri,  1 Jan 2027 20:25:40 +0800
Message-Id: <20270101122540.3191732-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3H69Emzdr_TorDA--.10694S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZF1rAFWUGFW3JFy7Kr13XFb_yoW5WF1kpF
	Wqyw4kCFWrJF1UAa1qy3Wqg343X3s5CF45GrykGFy8A34Utr1UWas7GryUKayjyay8Crya
	9FsrtFWSg3Wj9FJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UlhFsUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlgWgKGs3m0XEKQAA30

In get_neg_ctxt_len(), the negotiate context bounds check should ensure
that nc_offset plus the minimal smb2_neg_context header array fits
within the received frame without 32-bit unsigned wraparound.

Currently, get_neg_ctxt_len() checks whether len is smaller than
nc_offset + (neg_count * sizeof(struct smb2_neg_context)). On 64-bit
kernels, sizeof(struct smb2_neg_context) promotes the expression to
64-bit size_t so the addition cannot wrap. On 32-bit kernels,
however, size_t is 32-bit unsigned: a crafted 136-byte SMB3.1.1
NEGOTIATE response with SecurityBufferLength = 65535 (non_ctxlen =
65663), NegotiateContextOffset = 0xffffff00, and NegotiateContextCount =
32 passes nc_offset + 1 >= non_ctxlen and wraps nc_offset + 32 * 8 to 0
modulo 2^32. get_neg_ctxt_len() then returns (len - nc_offset) +
(nc_offset - non_ctxlen), which cancels non_ctxlen modulo 2^32 in
smb2_check_message() so that calc_len equals len and SMB2_negotiate()
reads past the end of the 448-byte cifs_small_rq buffer in
decode_negTokenInit().

Use check_add_overflow() when computing the end offset of the minimal
negotiate context array before comparing it against len.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research.

Fixes: 136ff1b4b65e ("SMB3: Fix length checking of SMB3.11 negotiate request")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 fs/smb/client/smb2misc.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/smb2misc.c b/fs/smb/client/smb2misc.c
index 5f13bd7ce73c..d6cab08c4f3e 100644
--- a/fs/smb/client/smb2misc.c
+++ b/fs/smb/client/smb2misc.c
@@ -9,6 +9,7 @@
  */
 #include <crypto/sha2.h>
 #include <linux/ctype.h>
+#include <linux/overflow.h>
 #include "cifsglob.h"
 #include "cifsproto.h"
 #include "smb2proto.h"
@@ -121,7 +122,7 @@ static __u32 get_neg_ctxt_len(struct smb2_hdr *hdr, __u32 len,
 			      __u32 non_ctxlen)
 {
 	__u16 neg_count;
-	__u32 nc_offset, size_of_pad_before_neg_ctxts;
+	__u32 nc_offset, ctx_end, size_of_pad_before_neg_ctxts;
 	struct smb2_negotiate_rsp *pneg_rsp = (struct smb2_negotiate_rsp *)hdr;
 
 	/* Negotiate contexts are only valid for latest dialect SMB3.11 */
@@ -154,7 +155,10 @@ static __u32 get_neg_ctxt_len(struct smb2_hdr *hdr, __u32 len,
 		size_of_pad_before_neg_ctxts = nc_offset - non_ctxlen;
 
 	/* Verify that at least minimal negotiate contexts fit within frame */
-	if (len < nc_offset + (neg_count * sizeof(struct smb2_neg_context))) {
+	if (check_add_overflow(nc_offset,
+			       (__u32)(neg_count * sizeof(struct smb2_neg_context)),
+			       &ctx_end) ||
+	    len < ctx_end) {
 		pr_warn_once("negotiate context goes beyond end\n");
 		return 0;
 	}
-- 
2.43.0

