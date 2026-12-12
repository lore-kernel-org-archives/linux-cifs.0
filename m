Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099457;
	b=kKxZb0dQAiafm1cnZWoYTbcGzBJmxZLGixGrUEmCnPHyn/E/+CZM/ga0ifuH8xJjqT+D
	 WaZcKSO9IWQHUWWFZRpZXiD3xHv2DXquZZ+ItCpZqRo+IsQRJpK5oGlGY0r51Smo1QTk2
	 kJLKtxYnfEYxBXUsrLIg344FDIpuAyDXua+FehvrBgaxjMYXufrmtO9th3fHqWuULyY+5
	 kN63kPFurPJGyAk/Po3y/Um4x1U10Ah/t7O2c14YndGB9Nx3OQ7hT2wpmeVeZWCu+TqnI
	 wv62VFGeDRU5vXIjRgR/YoUTHOD99sXlhfQxvOpHUGY2gZakH0SB3MokHZjT1uRrqmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f9IG6pU1d3/Rk4O6W9ZQUbebgkxd6U0B9xDQTQRadgI=;
	b=ifX6ASoOBA8XsgXP78igUmfngaVzGvu+bp95KMn1tXSk5LtTqQ7OyOlbxZ8BHV9+xixd
	 JwP+NE/q9RYhmlaqpDSxZT00qhHg5oJTKJH/EUxN58ktiz8Q57GiBOukWkaopNPUTedlM
	 f4pFnVsBTFQ8VEKWxLCjmM9mkpTwp9T3+g4Hge1kckWnG4If60yNZeVSlKFIRJzA793SA
	 9QQIXkZenuJYl/+FkyUou4LovBetA2KejHa/WTyBrVaDHiHtu5DxyLUIq2emCTqU6udx+
	 3HFVNTD/D7Pf8Rqab8BCvg5hGeVYGkVxhD1+rFnAT+7ywtUioDIl5tq4SbDvzqLI6gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgnsllka;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DA7606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75DA7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xgnsllka
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1269789a91.1
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 10:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099456; x=1797704256; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f9IG6pU1d3/Rk4O6W9ZQUbebgkxd6U0B9xDQTQRadgI=;
        b=xgnsllkavw2agMxUVpGzPXB26BWQW/tbxczv44zyT/oAr5A+AXWe6poR0oLYY4DSMv
         JosqyFUMS2WlZOohkZfgavCRxeI/OItsMEIcBLZ38DlzVdxluzz2w7OWXKZO0XFXHU/E
         hZJjtcSFSd+nfLFcFqa/ufxVzh0SrK+/QdGv2E3va3l3rG3w/btNCA3xgKVy+D+NP9Zv
         XTaOdI9nD9V/EfGHlvRXj0BC25Vr5r3ZUBMkmXS1JCLlnUXoCRgtjn3gKuC9pezpQ5Di
         pj7NPXS6fiOA8MGOEHl8qUYxVlQcicv5ACxfKtA9+MCoR8eD683OjiKsxcyfbuc4KRGW
         yvlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099456; x=1797704256;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9IG6pU1d3/Rk4O6W9ZQUbebgkxd6U0B9xDQTQRadgI=;
        b=a7l+8pbxMMd6aD9XJl0+JmkSSTxLuBDccbO4zvGT7xQN7ixkTfzZOnJbFyxvIZncdi
         YoaMUSJDGKqOULMF8y7PTbNAgPt6G3fCeCnTR3QCrzCmcpVJA0vvjQz9hQ/LR4a8zayL
         wCVAF6lIFKV84vt5bb/lECCkGBSDV0Rrbm7iaF2TSCiiBfejvM8Q98TbeDWZu+iInetc
         1gUXZ9NNjfibhZ9ysFOwKEdf1ij4pbcRDvm+UcqY4TEJbzgeVSf0pC04sjAxhvIVDAEO
         mn8GYCr1PiRoxB/+OvHO48KbqfPb3eNcTmi0gOy5ldcI6s/wbLRId+pz3DERxlP9N5jd
         Oaow==
X-Forwarded-Encrypted: i=1; AL+hErGKbTkGb+ZGsxDiSeRZqQwiQeCYOJeFn9yOrVf54uJbYuG10C3+db1PiSD+HBgafbfas1f3fKbbfpr9@vger.kernel.org
X-Gm-Message-State: AB4q+uFb3SUfRT6/U/dqBLaYR1Z5rWTJg6BV3j93/cnj19W91hkb1If+
	+CnNpXXSve6ilT6mvoGk2N2Z76JfydJ2HtX/0v2/yYEpniu0J3S8ilagsalarT5j
X-Gm-Gg: AZFdTZezqgObHKU4klfq3dmWgPihY9wJ0vqPa9plTKVzoXfIFLB6Ejw9Bz+PfZGCVMa
	sGIxe1k73zdUkOOy6JxeXxnuryA5X9Ly5ZYZV+MVBNftbZcBeeDxh+CX3UZlNkmfvNRu/cvHpQk
	k/ixiQEPaC4U0MQzsG8wZZxWJZ6112W3mWs0nsl0ynTksXGuHRv/sGg+KW44Cdz7HZYXSwF2smt
	rCY20d67UIR6ssE811b0F/wt2NAnNLf/KpzlcsJE+PUh6KRICVXpgaGG9+8h6uvYOK/FfdQlENI
	Xy14YJqX6llpEmLglyxAxpGPiTD94VwJUlgGbXAi8SFDGFMBK7sUtXtxKw/Kk0Z1s8/QWIAvQW+
	23sjNwiwVMiAFO6GvRrqYUX0VHKKT13gOm92GDqoV1QMqrWUsrovJmsoo1M+BEwSMywyYG3VHTy
	DSUhef3/tzirIFN/2DIODWeP1aFLtXrF05gfU7g+KvD/k9sEcWok8KES/nngsZRHm2Os1HkTAOL
	Ns0fHSfmrWhxYDs9T5C3G44PFTjVKD2Yo+3pc2Q7PyLHsZ3QEInOhZWsVCq8Hb8pg7+Dye7SxTu
	W2tw3kjMUgq+TvcGY5PmvAmk2TPT1Y4paUVeBfAwxKhDOS378hztOITWKQS07dvRGF9FzDAVmiJ
	UPDzbvLgUSWd408nvMoDwCkW3SGcFBED2juRhlwctxQmvRtDlJKNxOhk=
X-Received: by 2002:a17:90b:4b05:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3b8e9fe1dffmr934459a91.20.1797099455652;
        Sat, 12 Dec 2026 10:17:35 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b556bsm6457005ad.36.2026.12.12.10.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:17:34 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: pc@manguebit.org,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	sorenson@redhat.com,
	Namjae Jeon <linkinjeon@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.6.y] smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2
Date: Sun, 13 Dec 2026 01:17:23 +0700
Message-ID: <20261212181723.59132-1-ihopenre@gmail.com>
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
index c43b75128e0..720dce6a532 100644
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

