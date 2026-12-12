Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098859;
	b=m6GbrTzXmRqDSavD6MKbnySEyWcUO/pM5WFDjoIt1OpmKezmPBcZSUe0/ampd/5NhgHY
	 9wd4KSR2TzSY1uQnVdkCnguGF4zX1Z6ra55ebRXWD33Vso4NLpsRZpMiYkN03+2wVE+Kj
	 yj6jRYzuMVDbVe6EECA/Wx/uumw272I0UKqUbLXQTCh999JFzG4D3LS4rzDNpKwYTiosY
	 drCnPq0gd1FNjZ9xxILGTkog/fNNbzio8qfCHEf4e5kMBv6NlpW/XlqvK0FRgiKi9CfKX
	 6CMnnkF7bHMb5UNKBIkwGFWIGw2wDFzsE69vFbZ4JkCg9r1FpkNc2hUxEhuUIdMnI5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f9IG6pU1d3/Rk4O6W9ZQUbebgkxd6U0B9xDQTQRadgI=;
	b=QixLHTSfdIpYZClHpuIf8ZMYsDsacsPSiqkFg0eqRDOorzX2som3GQp2yaDhnUuvKZA5
	 mAIj6NqMfFhwHzlUmU0Jgpid1fZMt8X8B4cToi08KGJ3d97Pw0Fw7ncb6ja/YO24SPLXR
	 bv2JRxU1c6ZElx4YwQzEYu4Ft/swtqzKTCK4dE1tshAMkx5v+AK8UdhXc3wDOIp72+kjz
	 gXZlvZo+5CgtBTK4f3R3RgOBtS8z5yq5srEwskTkgYwmTwN/gq4IOOCtXjuahLCtXrlEZ
	 1G2I5stGF613q0hcdgbbjFz4VEHf+S5xIDQNMVjz6GVRhGZ2aerAVWSvHxiaaCFq+8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcrmEFlA;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E70606A325
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E70606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcrmEFlA
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso970314a91.2
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 10:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797098858; x=1797703658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f9IG6pU1d3/Rk4O6W9ZQUbebgkxd6U0B9xDQTQRadgI=;
        b=dcrmEFlA02qhGNyEIaLFZd51cRM8haWRXkfXt12IBHVL37cmaWYDbydh8fZUmcwioa
         Fe94RrAzsXa4p+n0uXpKsCn5ZFQu5cHlowIogiy49Rh4HP8sRJCyimZR9ob6noo8pXDp
         5azPJxKoMTBiZPs1tNutj8SIGMGLLAqdDiwj0nApmtY+BDgqILluk2G2EC6wEA07tm9X
         /7KJWXFXv0sLd9bU93yke+3kOkOGVa/dORHchZiYjc3lPp6pN9ENxVqUAQvl3qZ6TrZ+
         7C8qwGTXNIrReTh8ONL+dG3gXdEFdlQaT5UpF/0zdDUVh5OvGanuRwRzfdpk0e4BTiD6
         DMEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098858; x=1797703658;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9IG6pU1d3/Rk4O6W9ZQUbebgkxd6U0B9xDQTQRadgI=;
        b=sclLX3y2FUoMEE9tb0gUecGY4uo5RkW5Vor6TQ3XaQ4/f+gRL8+phFs5GvuIDXWAgx
         /MB+lzFhYDeXRLKY2GhCa1ZRJcPFYFdaQm4O8IzPMf8HxLvXlnagEPhmNVLq3wZGE0Fe
         Qx2bcgF7aK1e67UgLWlvVOiKW9YvCKPenSC/JLJ3OZK2kV+JIvkWxEr67MBphXev7vml
         n88w6IWqDYRhcm5mD3vHmEFBO8Z3OSO4OoxMxIxdbVtLkbq1bwR+Q7crkkO+XrlNZOFN
         2ips2tXIyKFOkp7L/8ToRmRzIMV5aRZi10i6vuN3lFo6iOlobPk+5rxetCb2Rv0aT4Z/
         6Eqw==
X-Forwarded-Encrypted: i=1; AL+hErEyVvPhcW/JFJPckXPfO0FWS/Jsy278MG9/XFTjgWiZku1OCB9b5rXl+h2arWO0QS3Nva+UhwWjhF87@vger.kernel.org
X-Gm-Message-State: AB4q+uG2bICEp3B7J2G76OnpnIKKYpUVU6zF7F4/G4ol34QHnvnjzeLH
	NsmgyjnvLm3IgfOdtNotowJ6RIKFYYPpu5k1lHnfQoFrCXtPjk1Ud9r4
X-Gm-Gg: AZFdTZcusT0W7wLdqsmYYO2S0fJ3d2b6ujOrnImXXRTZqvEK75gYi10oNh2OrMKLvL/
	sineyU9XL6eupaCRI2C1eKqftGXENAAQadN3JJlA9Sx6bMdHYba8gpTTUsLvz+Y7JnNqVTK+pCS
	QKI+xrX5bM1gXCMOcVx4PE2Rb0aLl46XQsTMoZksZv8H3eqHlt50l2puLhnnZounyMTLoAAzPji
	zSwZWBUxKsdzApwd7bOZmAYecozsJILyvpSwOMyfbSysmpA2Xp+cplvwAomSAPL0zMOIZ2xT5Go
	mpnBl24o4sYPqoTWvQm3OXSulYmtAEHFq+BuKTRPrNSb4ao2UL+9hIpJ16qJjwuugOrvF1fxAK+
	ZcDT4/fRCarppFjGFSOLHMfasi6txOOg8IwMCTXIlKFk428sOKz2wQq2ptfyU+vh6SMgjX3htZr
	g7EQdzvyTKGHtBp5ql2ociOJIaaGkXSTWpBmXZEFsDtJMUxXBhBXmuQhRD6O4J6YV5nwKHp8uPE
	5GYkcbfI9+vDxg5IM23XSrYVRJ4gbFoKRbZ+zof4B6DRT2wVRmuHlYWojYgTCrV+UXferTKTHI7
	U69SfulFUSU12naE2mdbjeXMDHTZ5I94iMCeaG2Rxc5CpJEIbOUEfZiV15kSGs65o0POHNSGV3k
	nK3hkSGaFsLLLC0xDqyJlt8fhBs6FxWhPif/PzWmOHcaG8KIZMIA1jtk=
X-Received: by 2002:a17:90b:3ece:b0:3b4:1997:3495 with SMTP id 98e67ed59e1d1-3b8e0723b06mr1858403a91.57.1797098858230;
        Sat, 12 Dec 2026 10:07:38 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf500fccsm9084028a91.12.2026.12.12.10.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:07:37 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: pc@manguebit.org,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	sorenson@redhat.com,
	Namjae Jeon <linkinjeon@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.6.y] smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2
Date: Sun, 13 Dec 2026 01:06:23 +0700
Message-ID: <20261212180623.44264-1-ihopenre@gmail.com>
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

