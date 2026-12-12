Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099490;
	b=eEEqMesa0xfO7j1miwg1tmZtXWf4uyA0nx6bhp2kt1x44Ey+BGAM6ycHFmaEGj+GJ9u6
	 oA9pcwBIqaOLwb0ylwAxW7hg1ft6pthdqq7wtDRkwC/+P9K+PQtJ26wh6nYFqeT5j83x2
	 jOigIagqd2Yz3YXr9UXVQMfGuowqpXBxzIvPDx6k1XZNCNxi0tYDgatdtRAx6iQWvYSzE
	 3HXwZ951LYxsX0qjjn6aHoph2+Fum8skOWh7p9BH5gN0l9UcR5j82ZEvYuyLiGmKX92k7
	 /Md3T7H0O+djFXDN40L4xFnbJtWzOPPrQrhgwoNRD/XrbCWkD3HuvtQGD+CwiOAT/qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9qBXU0C9UIeUoNmIfZVWRVXphOBu6S9upaOsSTbiFPc=;
	b=06TwE7QpM9q9XjPX8mv239nEs/Jz8TVNDlxuOowbqfc/CLpIdYnaIf4K5GkHtJ72TV73
	 Btq6NHh5KqM/zXwihO8Py47BK7RSMtKZd+HHeZdx+82uwOek0VxAnCluMbETaZXu7iCtR
	 bWP9MgkEmMHp2LNsVVu4MZeHjX6dwYUkS3lDQxEksDoNNm0Jp2YoyPJNnUZ6yuEWHDmGN
	 fVa/ULSWPWOqM/BsewMtqTbqPsMqNSyW4v6FT6JT0RrqN+tUkMBOo3ZhY6K3o/l2ZWKyf
	 FaJPY0p9nh95zO4tgoCl4eNGbwQFvaJ4xzzdn5iueau2gJtdVNQeqmR6MAhxt/ePmvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q326cUzk;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8A08606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8A08606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q326cUzk
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4976807eec.0
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 10:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099489; x=1797704289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9qBXU0C9UIeUoNmIfZVWRVXphOBu6S9upaOsSTbiFPc=;
        b=Q326cUzkf+IPfcwFXOZ5/o3KlMCSer6lS6I7XMOLD9p/6Tcsdmlk+2sbOzNNLhNPlP
         5zdC6eSsDN5APCw/dVuyNS5no40LDUv9JDc4ZkhWsoyaQm6HPabSP1DSGBlSSVPny7Gr
         MMks/GtlrzXldCjradfU2Wg2hiqkOh8jU0YxzQlJ4502NGReTOd0+F6pJth5+6+Q3/yE
         hFZDGPuPKFi7gWrVywaIIq0S+/WJYfaZ9BNwMOyJXKFRVOlD04BzttCzg4EkucfG+m/w
         I3ssZIUQRwweWoIS1mgHy/Z2piTNgdMlFlggQKQR7fUWLuyGdouw7C8kXJJQY8OEGg26
         5b2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099489; x=1797704289;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9qBXU0C9UIeUoNmIfZVWRVXphOBu6S9upaOsSTbiFPc=;
        b=NPShi7+AXUVaQKY0o/EZeymMQROwXwak0NfABrJv/E1hT8IBGXEdW7AOADa33OKcF4
         IUfOSzWB9N7QvtWGo9P+/4Np6SauvWBDZ2u6+gyNJpk116ZtW/5Pm4qM7tZM9BeXm4Cw
         5YgMd7iJpcfrufpM2BmapZa1huvnqtC5VmdzK0IbTeu7G5vUi7pP8QhU2tyXRYe5M/Vu
         R7UIBRJ45tSZxk58BksEdKPuZS+gvyUq1xRGR5F0FPOld0GLDNmDCrTPkbFg9jAQACP6
         Pv8V8sO6WPdtPr8J3Bj+3fijH2/+MsFCPH1K3tx7E/4rQ54B9HHt1IZ7FtT25kMXYxDZ
         2hHg==
X-Forwarded-Encrypted: i=1; AL+hErG7gFJsoXxe6+XqpycL3DRq210sNL04pDEV7TEkui29UQQHihj0l7L4Tpn8yBLvVpdi5y+i9VRf9LY5@vger.kernel.org
X-Gm-Message-State: AB4q+uH3FAF7Gv8hSuIWtjxOnFCNtgW7rTB1Og7HdYAD5Zz8vz9xQLQ7
	SZtGArsez1SfH6CEPQVVP5ysxPvy2F/vYv81ZqImUE4WZg/0TZInWH0U
X-Gm-Gg: AZFdTZdVuBm9jDo+wWflA5lGkzRx3izl7smdrBP9JZJw9Pnwi2Nj5XYnwxaS+6tX+a1
	H8VQy7JRBph3FU+nEI0xSDgN0GtwqPDKXCoWQ0w+F+iL1gfmcT4vrqMvPJag61HcJf0Cq6hnxAW
	eGdvywtGe7Otphnx1pORcGXrTV0p8Q6Phi0x4wZFFkHc4cj5mYvt/FOs3OSsmfTATR9A2hk3A2d
	mZjCORD72uk7tMs01JGjOwKTkfyhEDPT22N3YDf+kPFRs9tjB/QY6p2JWNsCZh9tK7Y9vZB0Xu1
	HhVstfMdOjMTOUgkfQ7Gw8MMFUHInlRSsoO8LRdNhFPb0s2RzFAbx/DT6ai0cBui5J64tcKiZHu
	ze0nXlb88thDMIrlRwcN4lekViAzNwgKSHdpjnbELEn1/wZwXePTtwgKUIlK29Ph7pDCv4qesFQ
	ddJXoJasLVtNGtb4Ug9q8/JWq9CDmniD5HfAKH7X9BYMdeK61B6tmGBs0+KLbDEoXqi+IY+Aiuk
	a+dEN0fFaIbzKgRbJKyLm8K4xSUJOvQG/R+cY1RL4U42WbT0HWhZFGE73so/461WNobyN32A+Un
	xy9lhSqnm4U4Ypov/YOPgddh7VUz8nJgDPn3vTwnU28pek5N2AJPJVd3C1fZqlfUNxAf7mNLXGU
	glQUS7MTqCWjY/tawaeYAi2zxnrtjY+R7sEqlzbW9yN80ZDBlP/7GE1E=
X-Received: by 2002:a05:7301:2907:b0:387:48df:e851 with SMTP id 5a478bee46e88-389fc98a552mr1685339eec.36.1797099488939;
        Sat, 12 Dec 2026 10:18:08 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm9270028eec.12.2026.12.12.10.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:18:08 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: nicholas@carlini.com,
	linkinjeon@kernel.org,
	smfrench@gmail.com,
	linux-cifs@vger.kernel.org,
	Steve French <stfrench@microsoft.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.6.y] ksmbd: fix share_conf UAF in tree_conn disconnect
Date: Sun, 13 Dec 2026 01:17:36 +0700
Message-ID: <20261212181736.59174-1-ihopenre@gmail.com>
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

