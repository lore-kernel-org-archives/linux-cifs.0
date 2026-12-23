Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991076;
	b=sUubiVVjliz7bKRAvGE111d2FIsBa4iaPqGCRgkMZCMHJtxx6RoTb6KnWfRk/x9x3VJn
	 bhjhRz8N5mWIfjMHosk3XpF70WduIsx30/hJoKZ2KBwVqlFlG0K91OWGqNyUJVRQ7eMTa
	 Hv6KNIjMI164Ialic5RZLehWlS/OpZGcTB8uQ2gpohvl8HU3zCN9f4noOM/Kw5Aq37l5K
	 9qmPMBoUsbbSBNWqj/fVuCYaLAl4wCXZ1MuFxtGvH5iNd/S6sx4w8QbfZ/dKaejbjKhkX
	 vlVHnAVAEiUcVqlFF2802NYQ3WwBTKMU2BDdBPccYX3MgQQNmXZdnuZvALerDiNX5Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PfrgCZ42BL0+eMmHURC8k+wxR1R5cgUVxfQHALnYJbw=;
	b=KGufBJ6/6Y1BhQe2KgJh0PWDxJjiFNIOre3nrwxiQ2gPCJ5G3WgAEENke0y08nguFgrm
	 0tOtjjODLgsoTGT6Ea1dJRr59L4JRDH/ubTDPYY285l4kZinDFGw8B3/7nsa/D4aLN39h
	 e1wzVbgKdlV3E5952Em6UnUua+fx5jJGsWJ3eHJIMZg16r2wMwPg5qEgdTusdAsOQ0dEo
	 thZOR5zjAsxv/25FJNSspqPB6jI/KTyEKVNu8UkumbGiqTbUfaWZnrF1gXGZ9bbwKOGjl
	 wwDyuYA7F0DdtidVl4MXfrJlJIzLAKF7UbbefE5egQCCuOb/qFTIaQdMa9Buz5t02iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NZ5hB4qo;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1DA606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 01:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB1DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NZ5hB4qo
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so3337290eec.1
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 17:57:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797991075; x=1798595875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PfrgCZ42BL0+eMmHURC8k+wxR1R5cgUVxfQHALnYJbw=;
        b=NZ5hB4qokz/GFAL3XfJS5wziw8zCGAlQ8Vip+MVFUgdrcbMZmfBSTp7Ecu+yBId9bQ
         YC482qH1nXXLb+Dyn72d9kii1z68xt+Y8p4HiQl8B6QzlySYQkwmOx544yyoE4cRluUQ
         rGQb0bXF9NDZDKflXm+S3zFcmaxrbbV1EKQSq2hL7VuSnkDUe0ls0P1WJb7hXMSRuLLV
         RIT3B/tNSwOFu/Six6nTSwdjoTUzP0u8jqo8CPnikHce3XPz7OO4YhxxrbULhYeDc2Bm
         KI1lnZZvYNVAcU+2NLm43q69mi4A85U2fSovg+CMH2wZYXHasP1/MNfPIggt7HqbR4zP
         xWUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797991075; x=1798595875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PfrgCZ42BL0+eMmHURC8k+wxR1R5cgUVxfQHALnYJbw=;
        b=yojkvimNbUG0TMsns4ug56zerhGCov9/Yrr0zZgdQbJdu2i/GmiPhUT/1SzDSarMeE
         9b91U8tsHsHZLnPbh/8a7sVsXo4dOItNFgQiAqXIebLAi60cvhVu/VR9yMXgvzNECa8A
         L5dSID1fKxT3TyWwPZAdEK9qZkpXvd/C0LFSNkg/xSqxRLC5+pImbE92gcFEnbaQglod
         zxEEMKM3jBDVkn5Q6RGVhg4Mj0V1PS9ONXQz8BHZYo4iA9/DUdipTjeElVfZoqARbZmH
         QeXF7DOv49x6NQL5xkrcERX1AgmHWfYwZVMnER47esQqcp+bBRg2dnTRfzljXwL6LEMY
         yLlg==
X-Forwarded-Encrypted: i=1; AL+hErEvqcnGNKseLsgNKO+82RSNHLvm6sw+jjCIPGMXRUbpbTfVaHS0HpKWJsokn9VVuTXPnnpZflC79Eo1@vger.kernel.org
X-Gm-Message-State: AB4q+uF1I6xt0lT/ZKxAjYmF3Q2ljYPsXrneRiOC6gStx8IZqmGQfiHd
	uy3D6lVH9mK68VA6f/dLt6YkaBG+VPhVt3h4iQWXMko2xjTZhWZJzePZocWTOCS5IJXn79sIs3D
	iY50T
X-Gm-Gg: AZFdTZf+iYaKQGGaj0eIvkRkOJXMWouEhNDXNIJdru9IsJaAW7bBD5CiRtSV5LgLMyv
	hVn92P17GF5iirwOqPI/8LgAJ+6yxkjymix7WjGFgMttB8XNWolpgbzauInAKPux9cl4usRZFXr
	ak/VXTdjXWPPBzzXiyghvRWMIyFNt2NQNpMXkoheUmZbU+O8mFSiSy+iLY2N7Zyak1fDelrq9m2
	nGCt0KF2iHA/awaxRLtjYzMDJcOUDbdtjHyfyM8mtLoG7EfNXZmAxwu8oVP/Eo17eltGQHkF6uJ
	/iJiZfi5L98XZ8h5+JZ7LI7f0M01ROL61vPjt0cscxHhlCk3O3/2XEs7MRvsRZPOkStNYEW+vMC
	1KDAPG8gEsPgWjwreaHuI2v6MRyhWxuUu/Bq3zy7ZvTaJNlXvv0jX8lALnQQXDzkg8cuP1/wldy
	OfSvCcKM3ncuwTt+G0FwLAJm2WoovP77GmUklVzgEWtZ81pizodIBUybHLcnrUQBWI7SytIg2Mp
	iHJlK49Nq/akfyONZ3HCDRJ6s5L0US6sxBX7SbrxARcc5U1DkU0qd1Jmcq2E1zQ+w+R/ZFw3zTY
	99RSc+Dn3DzIgkhV8s+g2zZR7rvTHRuyROsRPScYAtJ83pbqrMDslF7TgFVC/BfSNes63T9ntd6
	Zb5fBS+wsjfsDmASQbZbDlA==
X-Received: by 2002:a05:7300:7312:b0:38a:ba87:714b with SMTP id 5a478bee46e88-38b278cfe18mr5532550eec.11.1797991074670;
        Tue, 22 Dec 2026 17:57:54 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm37525873eec.20.2026.12.22.17.57.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:57:54 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Dairui Zhang <zhangdairui@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Steve French <smfrench@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sung Byeongchan <tjdqudcks0424@naver.com>,
	linux-cifs@vger.kernel.org,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: reject durable handle reconnects through another share
Date: Wed, 23 Dec 2026 10:57:15 +0900
Message-ID: <20261223015716.18278-2-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223015716.18278-1-choam2426@78researchlab.com>
References: <20260926081335.1671600-1-zhangdairui@gmail.com>
 <20261223015716.18278-1-choam2426@78researchlab.com>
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

A durable open that was preserved after a disconnect can be reclaimed
through a tree connect to any share that the same user can access.
smb2_check_durable_oplock() compares the reconnect name with the open
only for lease-backed handles. Batch oplock handles skip that check, as
MS-SMB2 3.3.5.9.7 specifies. ksmbd_reopen_durable_fd() then binds the
open to the new tree connect and its share.

Share policy such as "read only" is checked against the tree connect of
each request, but the access of the open was granted on the original
share. ksmbd grants an open with write access on a read-only share and
refuses the writes later. If that open is reconnected through a
writable share of the same user, writes to the file on the read-only
share succeed.

Dairui Zhang reported that a durable open is not bound to its original
share and suggested binding it; commit 783a7fc45499 ("ksmbd: fix OOB
read and cross-share confusion in ksmbd_validate_name_reconnect()")
checks the share path in the name validation, which only lease
reconnects go through. Sung Byeongchan reported that batch oplock
reconnects can rebind the open to another tree and proposed sending
them through that validation. That was turned down, because MS-SMB2
3.3.5.9.7 does not validate the name for them.

Reject a reconnect when the share of the tree connect is not the share
of the open, before the oplock and lease checks. The file name is still
not checked, so batch oplock reconnects keep the MS-SMB2 behaviour.
MS-SMB2 3.3.5.9.7 does not compare the share of the tree connect with
that of the open, for lease or batch oplock handles. A client
reconnects through the share on which it opened the file (MS-SMB2
3.2.4.4), so this only refuses reconnects that a conforming client
does not send. Samba also fails a durable reconnect whose share path
does not match.

Tested with "durable handles = yes", a read-only and a writable share,
and a raw SMB 3.0.2 client. Cross-share DHnC and DH2C reconnects now
fail with STATUS_OBJECT_NAME_NOT_FOUND and the file is unchanged.
Same-share reconnects, and writes after a reconnect on the writable
share, still work.

The issue was found and this patch was written with help from an AI
assistant.

Reported-by: Dairui Zhang <zhangdairui@gmail.com>
Link: https://lore.kernel.org/linux-cifs/20260926081335.1671600-1-zhangdairui@gmail.com/
Reported-by: Sung Byeongchan <tjdqudcks0424@naver.com>
Link: https://lore.kernel.org/linux-cifs/20261007074444.84875-1-tjdqudcks0424@naver.com/
Fixes: c8efcc786146 ("ksmbd: add support for durable handles v1/v2")
Cc: stable@vger.kernel.org # 7.3+
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
The patch is against ksmbd-for-next (14be9d75aaad). It was tested on
mainline (db76e4b3b62c), where it applies as is.

A lease-backed reconnect through another share was already refused by
the name check with STATUS_INVALID_PARAMETER; it now fails earlier
with STATUS_OBJECT_NAME_NOT_FOUND.

Kernels without fp->share_conf (e0386cd6498b, which 7.3.y also has)
cannot take this as is: a disconnected fp has no tcon there, so a
backport would first have to record the share of the open in the fp.

 fs/smb/server/oplock.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/oplock.c b/fs/smb/server/oplock.c
index d66baf0a8..debba73cf 100644
--- a/fs/smb/server/oplock.c
+++ b/fs/smb/server/oplock.c
@@ -2755,9 +2755,24 @@ int smb2_check_durable_oplock(struct ksmbd_conn *conn,
 			      struct ksmbd_user *user,
 			      char *name)
 {
-	struct oplock_info *opinfo = opinfo_get(fp);
+	struct oplock_info *opinfo;
+	bool same_share;
 	int ret = 0;
 
+	/*
+	 * The preserved open keeps the access it was granted under the
+	 * policy of its own share.  Do not let it be reattached to a tree
+	 * connect of another share, whose policy (e.g. read only) differs.
+	 */
+	spin_lock(&fp->f_lock);
+	same_share = !strcmp(fp->share_conf->name, share->name);
+	spin_unlock(&fp->f_lock);
+	if (!same_share) {
+		ksmbd_debug(SMB, "Durable handle reconnect failed: share mismatch\n");
+		return -EBADF;
+	}
+
+	opinfo = opinfo_get(fp);
 	if (!opinfo)
 		return 0;
 

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.47.3

