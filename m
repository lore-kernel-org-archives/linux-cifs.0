Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099444;
	b=IdItNjk0lkdhwqLXgL550U4YBYvn5PVtNJfWyg0+W/9jtpnkBTMVAZZVBneh76ay2dUY
	 DoTTuXWJ2kHzU8nrRIhPS5TASDb4CiEmtU1FWQ4Ks8D5Lgc04Js3hLFQ83d+swPh0AmTX
	 ObI389k1UHEguHZvqUU6VYQHbfhzv0KUeLHsZFfI2keDodfRcI7bWTEel4f6eD00Z87oi
	 0CuFlQ+WxX0VSAGd0Dkkf/TlbAW/2//94b3i0kkZeDG3IO4C0iiOiE7U/BZxUbW9M90ae
	 6j/YQneUfLCRgdRY0S9IOk9hSAiEocZvRfwQ4nAEBREK53+p62zhelwQdvSvJx/DGTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FUPvAEZLk0xhAel1vb40jNVKLxFQBoMAI8kJbD9gng0=;
	b=DuxVyMUv00lywC/L8WCZaGAc/MgL5e9wwSzsObC4sfZ6cJc3fcYh4xxckyiROQoGrOpr
	 RRLo5xRHsTNys6JVGAVVC87jNJjG1dHZ8yXrFSHkUk5EwVgJxFc5mwufoB8SUcBjINsfq
	 c5+me7asPlT8nOQIibtXDSAgQV0im79Z+ESu/YAm1k3H3zf9vocdMZ5oUBF/yRotlKbYb
	 H9nlGYbQklpnSW2bkBLiQ75CJsYRCHbc6ZDd4IB7sCGRSUeZpuRXM6s2JBfVKR6pGshP7
	 92CdGYzesI81hiBSYscRipb0sUumnG+jh7jTnH/64XujPKzTzOWsE7l4O86f9XZ15EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVVQ2YJR;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C671D606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C671D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVVQ2YJR
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so4136914eec.1
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 10:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099443; x=1797704243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FUPvAEZLk0xhAel1vb40jNVKLxFQBoMAI8kJbD9gng0=;
        b=ZVVQ2YJR0sMOy9kGS/1j+dv5S2f2R6GGDRehx8f7ewv2k0VhvYcg2Yi6q4QvedADHY
         +njn8zp+Sy2A1RImJAJXp78MEenv6DYEmyI/uE/8R8EBZEjQPgDKl/gg066cFZO6jY/9
         UNZlhiq6XbopNkptJIbIAadlOrD+Spwc5mfd2eoW0oA1CFXPtN37oBvPnNuVXZZ0D512
         RotKX9R5dMqZZXQVCdWkg/By3JtTaeTS9lXCQ2Bc7tZukCSNma4Pg/i1+bx8XP8BgkJR
         TMlyrmr9CccHyDvvm5qnbQafFyDoMKU24ze9VjVl8z/k6oi/GF/GbOE+vBX/1ov3MAF2
         b45Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099443; x=1797704243;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUPvAEZLk0xhAel1vb40jNVKLxFQBoMAI8kJbD9gng0=;
        b=sKeIdsLEA5edzswz0sv7hMKiVE3b/T14IqRTeVBUeMRk9lJOWfS2tFadXcdcIVPOr2
         AHp3Mzs+f7tJD4DL720txfwTzM80dErhcxod7NFYP5gc/Uc+/IpHsf2zUxIQALWY7zzl
         L4rYcTS8GWPiIsgiERTt0k1+tOzO44C64WMHcx/cSOcfbclg8k2vYCCNPhA1NYTocyof
         YyEv31YKaN5E77UQflaWt4Jx6JBXC6ZsuioJukRZwOZpGtWZtb6bCCssm7Z7g8aiDWdD
         uCx40whBI1z2jwjah7XhpOMsStWcqhS8siKju3zVMJ/3niBr7AzjKwFlwtLhny/0RR6y
         7jzw==
X-Forwarded-Encrypted: i=1; AL+hErFEn8kJsi9ZBQllwi3g1ZFTvcsGz9+B+2IA52cznyScgGWkSB0SqsIHxPtoJulTkX6Yy8cQCRYkxjhi@vger.kernel.org
X-Gm-Message-State: APuU4Z9+Ppnp6K8L3PXg0OBGP6JkLfeRenWKqRzvtrkgsrGQy14xTjGS
	dCaJn57rFlafBNH69cGwWSnR31Gec49+4nso2JLLHV1Qa1VVwPwv1569
X-Gm-Gg: AZFdTZcHJaVcrx3C3A0PHsu//SN9CTRS6wIngAWIXcFPSju4l/jvj/Sacogu0mv8mrh
	8NwotyTABG8pUZohZiXEDEHt6jT+GxpnXMuAK9MESsNRF7h7suPWKO+qmz56gswBKJvm+scNlOL
	rdJTFVaJazRnvRqrdDdrRP4H0/txaeY3GV5CxWeCmkFl+bHSF1TWuEDFer2dHsXInDPUXlnkUx/
	aoIiak8iabBNSSBxyCPg0T+iq5PJkNK08u9LpEhGjWIc9prxkPTI0ap4+2I0a4VXyR6efVLx8T0
	3brNkbgdi3GoWt+sJLZ9q29M6vj8f1YVIQqRY7uHPF4xy3zZGKiHbin3h7ftdKxhHzPLm8NaEal
	Crql42+wkHTwDsmHRJ6QLJjTrmpi+zJdBtc3jLIgtGSGE1z2IhwvgDKlJD8/wsio614p6Q1DcfP
	4PN1Tceeg9/vxycT1w6bMv1KMhc3m24KybEfdn3Jx8DCo9QJ76+0zkQGKuPaCSnSI3/aVirVqse
	6gdy7J21bP2YcP08FNl5+EzNGd7eOYqReWNBoq0Iz5AtsDzRNTVfjUC9KWtSsl0fQFSLsUEX4Gw
	Y2tCtodynPQsxUogjfm+Ph/wMOR5mBaYsZauR0Gr6QylbvT4ZJlWm0Qjq+E7AWUOcU5hubIxlGk
	rynuOgcSWj2ztm8rwxfhmomd7I24yKNpsdc3YBzGluk/92FBHnU6sqF0=
X-Received: by 2002:a05:7300:7c0d:b0:381:1eb7:938e with SMTP id 5a478bee46e88-389fc804f83mr1715424eec.4.1797099442855;
        Sat, 12 Dec 2026 10:17:22 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm11767017eec.19.2026.12.12.10.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:17:22 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: pc@manguebit.org,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	sorenson@redhat.com,
	Namjae Jeon <linkinjeon@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.12.y] smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2
Date: Sun, 13 Dec 2026 01:17:12 +0700
Message-ID: <20261212181712.59062-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Frank Sorenson <sorenson@redhat.com>

commit 730d0bb19507b9e19c2fe5343109ac618e2fbce5 upstream.

When a valid primary TRANSACT2 response has been received (mid->resp_buf
set, mid->multiRsp true) and a subsequent secondary response causes
cifs_check_trans2() to return false -- either because the SMB header is
invalid (malformed != 0) or because check2ndT2() rejects the PDU --
handle_mid() overwrites mid->resp_buf with the new buffer (leaking the
primary buffer) and, because mid->multiRsp is set, skips the
server->smallbuf/bigbuf NULL-out.  When the user thread frees
mid->resp_buf, server->smallbuf or server->bigbuf is left dangling; the
demux thread reuses it for the next packet, resulting in a use-after-free.

Combine both early-exit conditions and, when mid->multiRsp is already
set, abort the pending transaction inline: set multiEnd, call
dequeue_mid() with malformed=true, and return true so handle_mid() exits
without touching mid->resp_buf or the server buffer pointers.

Fixes: 316cf94a910f ("CIFS: Move trans2 processing to ops struct")
Cc: stable@vger.kernel.org # cifs_check_trans2() is in smb1ops.c on kernels < 7.0
Signed-off-by: Frank Sorenson <sorenson@redhat.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ Backport: cifs_check_trans2() lives in smb1ops.c before the SMB1 split, and dequeue_mid() takes (mid, malformed). ]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    Build-tested only: make W=1 of the touched object (x86_64 defconfig + CIFS=m), no warnings. Not runtime tested; no reproducer was run on this branch.

 fs/smb/client/smb1ops.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/smb1ops.c b/fs/smb/client/smb1ops.c
index 5556601abfe..721e2de06ad 100644
--- a/fs/smb/client/smb1ops.c
+++ b/fs/smb/client/smb1ops.c
@@ -405,10 +405,18 @@ static bool
 cifs_check_trans2(struct mid_q_entry *mid, struct TCP_Server_Info *server,
 		  char *buf, int malformed)
 {
-	if (malformed)
-		return false;
-	if (check2ndT2(buf) <= 0)
+	if (malformed || check2ndT2(buf) <= 0) {
+		/* mid->multiRsp blocks the server buf detach in handle_mid();
+		 * returning false here would leak resp_buf and leave a dangling
+		 * server->smallbuf/bigbuf after the user thread frees resp_buf.
+		 */
+		if (mid->multiRsp) {
+			mid->multiEnd = true;
+			dequeue_mid(mid, true);
+			return true;
+		}
 		return false;
+	}
 	mid->multiRsp = true;
 	if (mid->resp_buf) {
 		/* merge response - fix up 1st*/
-- 
2.53.0

