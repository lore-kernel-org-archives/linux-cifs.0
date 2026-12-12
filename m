Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099124;
	b=BmVcfpfLcjdTGpEZ53NlkWo0WxZsu5MhzpbksZX+sIDF7uFkt5mP2lW9FWZDmLKo4Sfn
	 S9Vryu4Hh40v1TeZN0wbgv0TtUZxk7oWea2/kVBnkcgrc1Q29NgLCINupuMUBw+l7597q
	 kowX/jX/neVwoIQQcYeLhSe1vVi4WxUIvzICStJ0+Vp54XK4lq+yxhBE6wUm0F3C38Gsr
	 +jt5YxYnfziv0ioXDPS0nhoU2ZbJUCo3xzMHUYdIDWFNW9ySwV4ull2Cnzh6kGS7O+hZh
	 ZHMkXerJ8F01+nuG3IYZ69mewAejBAlhunpWqmzU6kyZocas2ibifRqi+1LZrcARqGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9qBXU0C9UIeUoNmIfZVWRVXphOBu6S9upaOsSTbiFPc=;
	b=Z12eV07DcsL/Mb61oyZSK5Xjr7dCtyhk547cfLRs13c7ZwOb7fsEinc3kELNJmg0Ck+X
	 APbYCoJajZ9E6jaZJgD5z0TqkegWKTNvAQmuKFN0ZLGKWoszfzlc5Ksa9yNy45ZNh5m0/
	 gc4z0K+KVzsEGLzBCg1diw9XlIqO6UZuWTN0xa3pDEc2jwqFeoBqfk19watacCjD9g0ZV
	 Hl+Vn5gVnwDK2DGFZAgPTTbLx7NlpLUsxOD9FyueIGrOh29Bb351ch5/L579FHxTc1eph
	 Nu7JY+FFAoCmEt0CwBErACdw7agwVxgEu0YcNDEXQW56uuU3S8udh5IRie5SXDDWYBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxCSd2yR;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C973606A31D
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C973606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxCSd2yR
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f49818eabfso9936875ad.0
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 10:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099122; x=1797703922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9qBXU0C9UIeUoNmIfZVWRVXphOBu6S9upaOsSTbiFPc=;
        b=xxCSd2yRgrnQWrNoS6ANOHN+eTmWKd7Cxeu7qkwFy1TpUo7ojz/TsjLaq4UXnqBuBU
         QlpDzMtWIlQSe73EnyAu6GbGEmfXQM+y/5FY/HK/iBf9IypeMCoevZyC54+q3bTYFnFV
         S2i9c/seMsoEdIy2RXQB8O7uwPu44rghdZq7SXZVNKu7UFWuiAEsUtajFl0Fd8uVZURK
         nB2X98bGo+KpTIA93pnUiXnI+O9JC6Rk75rLeL7QVBSSc3mT9rYuhUl5wj5+JCTJOrsR
         hnXWEJ7pKtrmgFiZXW5yO8hjaZKBBMz43/hQ2ZSvjLdmk5TRAjdfgMnFna/iP52F1KiS
         /xOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099122; x=1797703922;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9qBXU0C9UIeUoNmIfZVWRVXphOBu6S9upaOsSTbiFPc=;
        b=FiAif4rF0O7hHol/nnoK5ZsUuKjK5/2kxJYuTVwo3vGaSNsSP6HxwcBT5ebf27nLr0
         KFVZfh2ioBigLfGJGtPyUkipSQ/WEUndpFXDVFrS0LzNyhnTmMR/PIlsXo0jhwrl/WqZ
         MKigjVXZfXOM1ujTi5CKChJFTjq5LFWuHDWYiq9KfUvE9DWRVAqmQtdSmd6SGhQ1yrLz
         Ru1yk4jmyPuj+xRYsyIjJ5hdNPd1WIQ5LyzETWqAOVMql8rrQfZdNH3nQ+Q+a+AivDZU
         B4V6INIQqFaGKKXou20i3WdRmWHPCVFQQCANSD1ffnvOcDssRzTMD5CwSmITUxkBokMn
         dIQw==
X-Forwarded-Encrypted: i=1; AL+hErHbPAT1p9yPsPTiKlR+ulN9qKkqVKVfatUtPeTANfg0nz2wF/05Aby3/DSyG/2BaJI2ZvA1La+w2E8s@vger.kernel.org
X-Gm-Message-State: AB4q+uHOo0RTmhBkOZWwJ4cH+U9tl2oufr2H+74T09zxt+LhltqZEInh
	zoW9JhHc7WwemwZIHLGiravFU0mxDHFZkOZ5MQ+UQ7oDE2b4Cgj/NQcw
X-Gm-Gg: AZFdTZcS9wlkKuQ6htvobwofN0sYlbyfuidCRw/kl/YKshf16rsdE7agkngeg3PjBUY
	EoVsFM+1FyGPl7swIGCzhqneUzplv0+DP3awOiEjUxXSsqJZy8wMbu4iXI+Ti+iHjSNGZaman26
	nseU8x9gPbkbsyiRUBK+N/J6dSwhOx4hw2Gmv6/zbNN/oGHFFnAoDQOyteM5vDvHuVniyl5YL8O
	TMQexJ9HhZoZbbj84lx5ffm5+voRJsE82wNYmEaLRHHQSEyol9RVtNZpR4V1RLRLo5NKcibUDx7
	YlGoWenp/Y2xTxFzRQZ64bMmSgSAQOmQFp4Gjc6YgV4HMKYhO5dVBrW0k16Nexw7sWBzylpqczj
	YiSxA5qIVk43z9N01dueC29rPlRNbnObu7/Td3hop9rH1WVRvr+19S8aR2GfzpLDaChbfp1Jn3e
	Gs1jDDPo0rV3rIr/6/pgSZmv+Uzcvk9uNg4sooMtHYBf7kdSQhgm1NC3Fg91CtRkMgHpaenNGdf
	KTofU4A+CM1F09VTS/bQ6QqBqnz53TNSRV9YToI3hbqbmTH29uzjTVyRHKmyRDFry5ec5VxH4Cq
	hw50GTyn9Napp6E6AWL41MO8dspbP7FpVLjGyXwV7HntIBpx2KGW6W7nb0D6P62BNKIjmZZ+tkm
	j89jHCwTwpgVCi7sSBNtHLNsf07xu8DUdpIw6U53ZKzTu03FQIDCPPZs=
X-Received: by 2002:a17:90b:558b:b0:3ab:3384:1a44 with SMTP id 98e67ed59e1d1-3b8e9fdd1c6mr1158490a91.12.1797099122280;
        Sat, 12 Dec 2026 10:12:02 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf507f8esm9175834a91.14.2026.12.12.10.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:12:00 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: nicholas@carlini.com,
	linkinjeon@kernel.org,
	smfrench@gmail.com,
	linux-cifs@vger.kernel.org,
	Steve French <stfrench@microsoft.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.6.y] ksmbd: fix share_conf UAF in tree_conn disconnect
Date: Sun, 13 Dec 2026 01:07:41 +0700
Message-ID: <20261212180747.46456-1-ihopenre@gmail.com>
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
[ Backport: drop the ksmbd_counter_dec() context that does not exist in 6.6.y. In 6.6 the disconnect body is open-coded in ksmbd_tree_conn_disconnect(). ]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    The bug was introduced into 6.6.y by the stable backport of b39a1833cc4a ("ksmbd: fix use-after-free in ksmbd_tree_connect_put under concurrency"); the mainline follow-up fix was never picked up. 6.12.y already has the same ordering.
    Build-tested only: make W=1 fs/smb/server/mgmt/tree_connect.o (x86_64 defconfig + SMB_SERVER=m), no warnings. Not runtime tested; no reproducer was run.

 fs/smb/server/mgmt/tree_connect.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/mgmt/tree_connect.c b/fs/smb/server/mgmt/tree_connect.c
index 8f963602935..e1d53a56325 100644
--- a/fs/smb/server/mgmt/tree_connect.c
+++ b/fs/smb/server/mgmt/tree_connect.c
@@ -98,8 +98,10 @@ ksmbd_tree_conn_connect(struct ksmbd_work *work, const char *share_name)
 
 void ksmbd_tree_connect_put(struct ksmbd_tree_connect *tcon)
 {
-	if (atomic_dec_and_test(&tcon->refcount))
+	if (atomic_dec_and_test(&tcon->refcount)) {
+		ksmbd_share_config_put(tcon->share_conf);
 		kfree(tcon);
+	}
 }
 
 int ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
@@ -119,9 +121,10 @@ int ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
 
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

