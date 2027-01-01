Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793980;
	b=WadVoZ00HvmiktwCqHkB7otNATxU+iJggflc0af5wlLugZGnUO/Y7X6+SngpSsKbi/Zr
	 Obu69NdywC3rpCk4qeFdA/uDUENSJqOmLW+pL7IuNAF5XqnhN+VZOLcq4wp5zaDQ/3A97
	 AzdymFAV6InYfn6Tdw87zyf6fmiKkm96wfwEtfkSeepGDPPKa3Lk0duLrm+SM3r92YL/H
	 +eocIMbTmkgTS18XXoRIjouEJ0jWRhZohbHd3RGW82Kfg8a11Q5yzSGHEB3Y82wY83AAf
	 7Vnfj5WcZblEOnmdwfKZuJ1KHFG+i/Nmwjae9nIVOAkJSpDxKfEFy4KSlb8l9D331hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=be6JUjFl4a9/9laHy6Ny75T/sQZkf65XGF0pPdAUIpE=;
	b=JiJO77cm7ZebowRdqFKgV6kAhqeZAEyEVXowfJLpg6l+XWmNPRDFqjwXFfVYud7v6z2k
	 4YqN9PxFwOXTAaHDSPAEjEPVWii1vi1iRPPoypIlw2nPp28+NuHEJWH3pYl53d62/hhu1
	 rCWL7Ac0F1KgA1mTASeU9zJUhV5EHYTuzyStip3OrDVdrepNvGRpD5iEZSoE0LTAcqPy8
	 zRo7KrUidDlQ30L4ZawkU5CJdzP8CZuKLePF+gZkH3UQ9ikuX5ZzCBewt5Zd19UVXNJfw
	 Fjp/AURKoDiUW02HvWfTb1E0i3FNmGzaCNoNe8xB+1JInyrjDQ2kXEw1YLb7Qtzjvfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJPQS0g5;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CBE606A31F
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 08:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60CBE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJPQS0g5
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso16473802eec.0
        for <linux-cifs@vger.kernel.org>; Fri, 01 Jan 2027 00:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798793979; x=1799398779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=be6JUjFl4a9/9laHy6Ny75T/sQZkf65XGF0pPdAUIpE=;
        b=TJPQS0g53LKw1T9gHWrylV3reyaDUvIaux4tcd6LXg7KrAOZM2VD7YkHlg85Fai8ky
         Oc66mLILpRlHdA27Z2PKo5wWMN1zvZy7jVUPzdXFCttPBG/wZFGYhT9Mmn9eWDJtrvcM
         lT6fENqWaArIvZ+uON74p28rkzMsNkl3OSIXTY+27C17Rq23ZiAVZoBqTlSx9GoLbK2v
         GWelOdt18Nq8EUVT14s8FH5o8UxwyB/Zbvm179ook/LMpdIdyC6OFwIPRG2j2M4cxvgz
         h2PLNlC0qOzHfX+9i5ZG0DXd8ak7gRy9GMOQBx1wG4/LWmeEBFUN81H7J9OAqiPxZjod
         mE/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798793979; x=1799398779;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=be6JUjFl4a9/9laHy6Ny75T/sQZkf65XGF0pPdAUIpE=;
        b=RPhKUbc2UiC92d6ZstSeXOESYWr3yKZvun+RhWgYeuHktowX6CaQJ+dSDAxdHSfn05
         k/D17ow83eSEo/eYgFMgBboG/cl+0iUjsUQ+5GNRHQJ8XjqmwtGoOc7a+qcZXwXaKJDz
         0bMBj1pDoh9W0JRlG2F5cNjn9+fIMT3FJr0K8EvDobZogGNtXcFeL5Lo8+vEwpuBdaUe
         Qc6xKc5xQENeuhs1cnQFWf7zPpgAo3Vin/RHYQak4qgUM17OK8ESxg2eRPijUbEQJiG0
         M8Mf+XQvp0GV1V8pGbNBuiksj9cViUj3hX2YiI+FgrlLw3PlXG1ALNLVztpxR9UEPZXc
         Bh3Q==
X-Forwarded-Encrypted: i=1; AL+hErFtgKlVAYoQF8fUR0BnQeAERHbKVCQdZRgJYDrsYtx/hhCBnvObGuN0YgW1BnRw1iZL722ibv8ZxNMC@vger.kernel.org
X-Gm-Message-State: AB4q+uFtFxkDhoSlOPXnUHSFcv+GMl9R4H3DqtV5Bm5aiNzY66DT4BaM
	9ZqDWx5g7gnaZ18DbaYQ2B/lQ4ca3teHCHwgOcnLdIQtz99cO+X73FFTVLK65ZTvz8A=
X-Gm-Gg: AZFdTZdLN3B6V7e9i2ZqEmoJyHNZm14FBIxNRcAT5czrUQjCdxGf+fq7J9W4d3g1q5w
	nqqHb+KNbDXmkO32ZzLsdT/no/Zr8Jg8MuzZfAbWwE81wqy7oRwVOVPkWWk2TXVDhAk6KoP1yBA
	7azoxtgsiKThg9PgZ+7+BONP1vk0dyE4ink0bLC+cCIdOYou1niQvkpUsNSRIXyh69XslHT04W9
	/EvIafiOtTjtdimxXaLVA2ZPjzeP1K6eOX0xGUo2irN+76QwA7GsYW1pLcIp27xcbokoBIV4N9m
	rr1xIjZ6sF199kKFtLuBeb0YxeuFxiFYuaEflwMX+elpNBYVc7X2FQJV3qzirqiSiG4fPC103tK
	G7XZfYaCfxgiudXhzjnDIOYdR041A/GmYldVZPGN6i5RyESzdjw49n2w+lmsp8433RFT2aGeO1U
	o9utR8cjVSb4tmvTgvKRHUZfVo1Kts3+WU1jk+/4AdAT7ZvLX8+u5LL/Ohjmf9uKqeITtQK7GUE
	WdLrZ2eZxNSTvPgM0bL1UfOVQ/k5EQEHROiFnrtDKBU0/oc5y3iUPysVhDC/UswxxD/iG/FDrQ9
	0WM+gGe2l0q7L5pmxq252nm7Ob+Rj1HI4vGHHaTdWWJ6cEqTZxLRVCXEOb9av6Yrc2weYFPJeV6
	Yl2VEvwBOUakpCHfavVQiEsJ0DDUI3EXyVmmEe9lBPKI=
X-Received: by 2002:a05:7300:80d6:b0:387:43db:4d6 with SMTP id 5a478bee46e88-38b18345ef5mr51613242eec.5.1798793979356;
        Fri, 01 Jan 2027 00:59:39 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38da5a22b2csm4074623eec.24.2027.01.01.00.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:59:39 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.18.y] ksmbd: refuse encrypted messages that are not SMB2 requests
Date: Fri,  1 Jan 2027 00:59:14 -0800
Message-ID: <20270101085917.24795-1-macncheesetay@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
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

[ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]

ksmbd_verify_smb_message() accepts a message that starts with an SMB1
NEGOTIATE header without calling ksmbd_smb2_check_message(). On a
connection that is already negotiated, ksmbd_init_smb_server() refuses
such a message, but it only sees the outer header. If the SMB1 header is
inside an encrypted message, nothing refuses it after decryption. The
request is then dispatched as an SMB2 request, although its offsets and
lengths were never checked against the size of the message. The command
handlers rely on that check and read past the request buffer.

Close the connection unless the decrypted payload is a complete SMB2
request.

This is a partial backport. Upstream got the check in
commit 6639b6928ba2 ("ksmbd: handle encrypted compressed requests"),
whose changelog does not mention this problem. The rest of that commit
extends SMB2 compression, which this tree does not support.

The follow-up commit d00f935ad0f1 ("ksmbd: fix smb2_cancel()
use-after-free during request decompression") is not needed for this
backport. It fixes the part that replaces the request buffer, which is not
taken here.

An AI tool was used to help test and make this patch.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>
---
Tested on 6.18.71 with KASAN: requests that caused reports before are now
refused, and file sharing with smbclient and the kernel client works as
before.

 fs/smb/server/server.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index ba625b5..6a66654 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -186,6 +186,14 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		}
 		work->encrypted = true;
 
+		/* the decrypted payload must now be a complete SMB2 request */
+		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
+			SMB2_PROTO_NUMBER ||
+		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu)) {
+			ksmbd_conn_abort(conn);
+			return;
+		}
+
 		rc = ksmbd_check_transform_session(work, tr_sess_id);
 		if (rc < 0) {
 			ksmbd_conn_abort(conn);
