Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098784;
	b=2YyT7P+3p+cV63M8O4sv4FOFXBxoQ/3HZ5GSxjOmLGQWlsDZ0H2f04RZwsxDxIBGeEVS
	 PGNyWyOunhh+NcxBz9eX7Ovll5OgMfCi8YHeyGA3jkWmJe/tQYjYJxC0VlGKduJfJX/eh
	 UHPfoPCa5lPO9VLx5w8NArvSGhsM4/yeC8OTNms6hndKjp9sZ/Ly51WuvgpjqZesbZRGq
	 UW0oWDiGKcKq/meJVKbEKWSF1oLm3RRlJEuvkBXaNj4bii0bSdgpb2LGvsFMvnrCDtEke
	 XYqqbpltO1RZdXcBJn8gWxu8Df3RR0EtFPVPiOW/ylCV5rzLl01IB5e7Pulx0QqCI0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FUPvAEZLk0xhAel1vb40jNVKLxFQBoMAI8kJbD9gng0=;
	b=ZDU7/s6HxC4LUsLu1MLdzkXUpPFSNbUsv19vsgf6BpwRB+l0huLELxCpJH85QLr1LDGa
	 G+XyX07F54Y9MW2fWBxlwLgXVJPegZz5Hfbr0p2SRSrcs4Eh63tQnCjKOQ5jgzp48quxV
	 dsd9pnqe7ojfRi4mRGgbhOx8E71nDmg/vrYg64mVMUUZEbcasix0GAeOTh5jmUHlRcd3a
	 PQ2/wThkDlIWWe1KAXlmUx8leI4EPv5dLZjFiOnSlP72iW087SOdgqPT+VoY2djVtmqun
	 BujSoZwfjC7nqlepB5spyFGwzPK6YANVVpmVH9q+ZtCoIm4IXfQUQWTSaLyYcXirTlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lDkty/sG";
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40F4606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E40F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDkty/sG
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc751eddf25so1364675a12.3
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 10:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797098783; x=1797703583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FUPvAEZLk0xhAel1vb40jNVKLxFQBoMAI8kJbD9gng0=;
        b=lDkty/sGw4TSAHYrQo66NoLM6sy78Y+wY82M7zoecDSCb0dDmnuCHXm83v5UP6eOX2
         b9JHfJiRx7D1T9nVSff6E8QBgZzzkRksCrcfqjSZ6AdSHQyiAqKFM+y93716hw8WQoG+
         NWchRlcIZG9I/f4HGRYEFzAdM0MT30R10utUjZanfBUaMQermSHObSYxyxI26mA+Ys7o
         hREFpFw4J9wYi3mCjwdb+Kq+IavMK8dhErcb+rIDOCoYErVBif0UhfpIvxQxYjkxVIHW
         JaDiFIKhLJg1PlR4IFWmS1f5zFCgszO9SjgObENbXi4KKfAp7sK0IJyqH8vIEmHVPhip
         qQjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098783; x=1797703583;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FUPvAEZLk0xhAel1vb40jNVKLxFQBoMAI8kJbD9gng0=;
        b=SnBYc65x9qTpAVrvdVuMOGaYvjkCFz8U9B+QdFpb4XJsWd9DJc3jsbQouL7cM2ySUL
         suVZwUqGBbM8UtXmoupjsPjRKUoK4277bufUn65+BVjf9x/4Ip7EXa7pymajMg8iC6H1
         MI3WOlNoEwILuADTpZQ8W37QWVykQ/5x8ZTxC/w31knUtPb//TK1fqsbQo5s2H3qU8Y6
         MpK2x/x/yzwPgA1OLfGSs0elvNKWFaqKc7RK45f96b8Q0wVh8nmbaGsdgX4Mx6NBNGY/
         nVWOap9InIvYgSv3e8fYbwdUXFEq5mn3GDmuYtis75Qg/Fjn7qjwJMa1j+3W7fTqYRai
         ofpQ==
X-Forwarded-Encrypted: i=1; AL+hErFnD3kd5NbT1Dn2lOLPIrenQWnUYnSzUOBQ01rebzji/nAJPORS2YCg5lsU6pOvCS2n3T8pMLODSRcP@vger.kernel.org
X-Gm-Message-State: APuU4Z+nWG6Jl0rKv8HTFHkJVBXI2NdSKPFK6dg0TUFPOarnJrlacPej
	IJQxTFH3zlxDdfrP+vzIwROaGeTE5tBgJRaKhpoaYICkbAE1xcW+OVWQXv8uHX/6
X-Gm-Gg: AZFdTZfetR7TqUtspOZd3L9GQqCKa4UGu7FY+x2LiyZBftVZEwNoQ8MQT4COBTOLyZm
	KMkZnPJ7f1Azxdb8UraiHbeRWk9tMEYkx2WqZjMhekfdzfxPA+hygoZRJ3KnnVepSXGUQCprf9y
	7ddj1ADwb5TUZ0gWqHpOyQ+wX4PC5sdyeqHvawnBtYbJWvBqbQUbDGiDIi7nsodSZyulYcUrQRu
	tvKNRvEy5vI3LnFgG34BgJIbiq9GfkHBv8dIXKfLUhmyaVcBVOxFkFNstdVywVlz2BPkwA0g80P
	P9DFMueIFsymRiFFdOFegkRFRpqrCEtyN058yetURSeuYPbP3ucP48j6bleKncZL8LpA+dADlAO
	RsfHiTgkThlM1iCBi7iKABUrbj2CjfpRtqLM/PJLyvQ9GTVo96cAsLGj248Ht2zJRnBGx18923/
	l5i4FR296hh/zzO29IKRjhJZ3ISVXl1rn6ILrCZBuIYfbeX3HEN2FB10INr0HJMmBW7GsQlYt5U
	CZmgw6TM4suGo8e4X6ESdCNeae11IBif3mLFw2ELL0mLuJcwtC2fXU6K9nLd4bZqqLmrzIpJnQD
	Y5I8W7dfYkeEEfphF84BtQOkTPTpyESS+pd2TAcC93/M+piRn2KARJW+ajlUzc2JqAmivxRTPUW
	IqAmyIF6AlsdrQh2aHZ8GkoX4eIl/wXFuPJjFkBWXtRN6wiRSnLlLfbg=
X-Received: by 2002:a05:6a20:244c:b0:3e8:b7fd:6288 with SMTP id adf61e73a8af0-422f4145be5mr1978306637.41.1797098783269;
        Sat, 12 Dec 2026 10:06:23 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce196b00706sm3680136a12.30.2026.12.12.10.06.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:06:22 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: pc@manguebit.org,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	sorenson@redhat.com,
	Namjae Jeon <linkinjeon@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.12.y] smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2
Date: Sun, 13 Dec 2026 01:05:01 +0700
Message-ID: <20261212180501.42439-1-ihopenre@gmail.com>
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

