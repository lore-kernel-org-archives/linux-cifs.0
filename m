Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099136;
	b=aa6l/8rLyu8Fak/VVlUossVFdGrcEnXHwQT8PpT2ZSSrvR76QqD48/EJDsFofzDx/xSe
	 mrZEAYFC16l6l9EU2Kez/7JmlGmziCIzZEUnM88GSCUPiGCR/hZ8QPJEpzmSfl/r7eIZ1
	 i2cdzY5cw9a0vv2zF06YGTrCV0yymrGDvkV0aH49YMwcZDWS2URJfGUwJfHEd4DZO2K1L
	 nQRe1l9LmMewOPLDN60fXXnyIDWQNFKJQ1R8BiiLLjOYbPVk0nhPDIoiAf/Vjhpong3Lv
	 mT3ghb2EWLOgfPpXTAweJ1+8hpltDxVD3nQHY5KTo7adQAEEVpxSzPfv0Lj0KyWiYZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SycOFY50ZNU6j7loF1acqnUDTlj5IgMMKuvS28mLkPo=;
	b=UdTY6bou8fmwlRnmMAI12g2ZS7O551m3DHxXLPbNfioQ8s2N3t6NprSwv9oRB1Shv2lS
	 4I3L0o3lAg/tVQSIbmmOZfGTKnCdEKLIXrBXQiCW7PKwnV6IN5w+IVmbEb1/WuwaB41aF
	 FPUerke3cwX0GHS3kEgNmAlFX5PvkMbOMN3BwT5z/tugTPlK4WMLLV+XXS7lJvwmtj6BM
	 RM6xoVqi1rVV90gSB3a4VMYoB4DQTfCziAmRjdVVhUDu128XslZ32P2jW0OhMOTrmD8Gb
	 yGXimwqADfbfeM6ZlNkFjuuQKI7Be356eQVpjuytIb9v8vkrFQhfQKRIheWKOHhqgDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnMLhvhZ;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711F6606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 711F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnMLhvhZ
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2af4c8d00so3834512c88.0
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 10:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099135; x=1797703935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SycOFY50ZNU6j7loF1acqnUDTlj5IgMMKuvS28mLkPo=;
        b=AnMLhvhZd+yJmQjlnVED9icu5pDapWkj7h0zh+AGD912IjTN9nqyoEYSAI7fJfRN9v
         TfyFVEy82XaJyKTQnBsGrgMpeVmImYoy1J45psq54P7lBgZUVMI+GygxvjEsSRCgEDj1
         LvwnfWlZ3sVoY8yzjj1qZN0hPc/fmhosgOX2Rw3+eYWdaj261kDMPqGrv0DFdMBLYgT/
         pI7j9u8K9CE3VZIjAqhvqneHva7jJEnkEJxW1mnDyf2/QJc63iOBGwiNCZwruao3J7+F
         zK8ojLUdA4tsj3sK0SoYg1RsaR8DQcTZbviJHAprxlB81ln+cN9mNSurD7wCDlRnowTQ
         8VaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099135; x=1797703935;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SycOFY50ZNU6j7loF1acqnUDTlj5IgMMKuvS28mLkPo=;
        b=lVOqa/mi5x1nycgiwHQTKweqbWaddS6u1PitKrg/uuxLByepQh2JLD7Tqs5freWWoo
         6WY4URFcFdxIc0niiwdbBD5ckzUgTHW/JeiiEAGAZisTNpc9/m2E4lwI+V/8nlqHpW1P
         135mRsUxM1eTbLeitqSBPdGv2ekKM4UanGbbi0YSPAJ6VF2tBqklXE1Xne9ZsfJbzb6Z
         aJljH+DQN6aJFQjoRs5EeBhstjGCKsxHK5C1vlN9Idx2B6O38btW+zhUxbYcpu44Ev/X
         bDPoaz9i+E72UB5WGxgQPFrL+Rkevj3+KDL3RNbPljpEt5Cz/bJwlhxhPdT7FNOGYkke
         cwyg==
X-Forwarded-Encrypted: i=1; AL+hErGamv228mi1386JRx4ob367WGaGpcJAMCNmUTlE4R7wgZoBNL9Nv/nSqSTagI50yTYmchW0N5vuEEwS@vger.kernel.org
X-Gm-Message-State: AB4q+uH4go3yG3WEGOkIIkQaGf3VQBSldeMtHN5US/ixMkb8T79TMsfP
	kJHwuP19MnwXo+LMqD3cTut9rxGzkbUDj0wCpm+LpQU4fT67FccELoEc
X-Gm-Gg: AZFdTZfdXyJpsrM2S2+0bPTPyfvIktQI4SY7lFHrjt7lNsBcTGRnpJC60/UyOXAa5Q6
	uBsbZorevRfzKINKoAj3lYx5NQ01+WXJ+6zzwoYN9k92/xRMNN2y1mS80krbhkXPWCrnnUwjKDi
	DH+BfOMstU0Wx0fm5tFdfFJ+0kmyev0F6fKMk/9hafcuzMJTZqrjVYrjvy+zlgq9xPxNW+FTeeS
	y2mxDolLo/904kG76kjPu90jbVZJRscGVA3SyMCI0/+rOH33nlVsx5V6iofDI0FSl6MvlMmkpr3
	NkPDLomyeY12AFpjpH/QdlfYndWs0xgzL/dzfxOyW/avMhzEIHh0nAAF/NDBkQjEo6clJQSK5Zu
	ndd4K2dS6aINdulWf8R24xVHRydeOfH1rz08/AZjmjfP+5UbE417K3XR9atePUUCRrwrIb4IUmb
	selxXTjO8cm43T6xy0mZpvxvV6JiMpnNdy7BR5kHb2sEP3pDrPoJGzFMuEvBRX5JNp/+sh5Upb8
	W8ypB9hYUPEZwoh2qxwVy6OQyDOnwzvCY0uLGTvS7aFJw1/6KfMqNpVVDVX4WxHrx2Uh93hpRUp
	8EZFvKN1vhmnbycp033OMenE1Rp4FcUQV6QBgCcYz7Ed95RUpk11yGqmUEp5CgUXoyz6vsmZNY5
	Xlow9p72u1CAV09czs5G8rrCX+EXSRcRw8ltKqLkmCn9cuU01AFb1MSs=
X-Received: by 2002:a05:693c:3116:b0:386:e9bb:d9d3 with SMTP id 5a478bee46e88-389fc9623f8mr1740147eec.28.1797099135543;
        Sat, 12 Dec 2026 10:12:15 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm14333982eec.15.2026.12.12.10.12.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:12:15 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: nicholas@carlini.com,
	linkinjeon@kernel.org,
	smfrench@gmail.com,
	linux-cifs@vger.kernel.org,
	Steve French <stfrench@microsoft.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.18.y] ksmbd: fix share_conf UAF in tree_conn disconnect
Date: Sun, 13 Dec 2026 01:12:02 +0700
Message-ID: <20261212181202.47467-1-ihopenre@gmail.com>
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

From: Nicholas Carlini <nicholas@carlini.com>

commit 5258572aa5fd5a7ed01b123b28241e0281b6fb9b upstream.

__ksmbd_tree_conn_disconnect() drops the share_conf reference before
checking tree_conn->refcount. When someone uses SMB3 multichannel and
binds two connections to one session, a SESSION_LOGOFF on connection A
calls ksmbd_conn_wait_idle(conn) which only drains connection A's
request counter, not connection B's. This means there's a race condition:
requests already dispatched on connection B hold tree_conn references via
work->tcon. The disconnect path frees share_conf while those requests
are still walking work->tcon->share_conf, causing a use-after-free.

This fix combines the share_conf put with the tree_conn free so it
only happens when the last reference is dropped.

Fixes: b39a1833cc4a ("ksmbd: fix use-after-free in ksmbd_tree_connect_put under concurrency")
Signed-off-by: Nicholas Carlini <nicholas@carlini.com>
Acked-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Steve French <stfrench@microsoft.com>
[ Backport: drop the ksmbd_counter_dec() context that does not exist in 6.18.y. ]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    The bug was introduced into 6.18.y by the stable backport of b39a1833cc4a ("ksmbd: fix use-after-free in ksmbd_tree_connect_put under concurrency"); the mainline follow-up fix was never picked up. 6.12.y already has the same ordering.
    Build-tested only: make W=1 fs/smb/server/mgmt/tree_connect.o (x86_64 defconfig + SMB_SERVER=m), no warnings. Not runtime tested; no reproducer was run.

 fs/smb/server/mgmt/tree_connect.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/mgmt/tree_connect.c b/fs/smb/server/mgmt/tree_connect.c
index 6d8f3ebcbc5..c769902ec55 100644
--- a/fs/smb/server/mgmt/tree_connect.c
+++ b/fs/smb/server/mgmt/tree_connect.c
@@ -103,8 +103,10 @@ ksmbd_tree_conn_connect(struct ksmbd_work *work, const char *share_name)
 
 void ksmbd_tree_connect_put(struct ksmbd_tree_connect *tcon)
 {
-	if (atomic_dec_and_test(&tcon->refcount))
+	if (atomic_dec_and_test(&tcon->refcount)) {
+		ksmbd_share_config_put(tcon->share_conf);
 		kfree(tcon);
+	}
 }
 
 static int __ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
@@ -114,9 +116,10 @@ static int __ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
 
 	ret = ksmbd_ipc_tree_disconnect_request(sess->id, tree_conn->id);
 	ksmbd_release_tree_conn_id(sess, tree_conn->id);
-	ksmbd_share_config_put(tree_conn->share_conf);
-	if (atomic_dec_and_test(&tree_conn->refcount))
+	if (atomic_dec_and_test(&tree_conn->refcount)) {
+		ksmbd_share_config_put(tree_conn->share_conf);
 		kfree(tree_conn);
+	}
 	return ret;
 }
 
-- 
2.53.0

