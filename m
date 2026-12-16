Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426707;
	b=Nw/xIpM/QCFuVw/tYId8zH8uVWsVVQWWQ6hs9VD+NWUmkoInA5wa4CymY7LhjB4xQvY4
	 YvEfnEe80fHJ3DWYyqztHVowGrQF3mTRUtp0sHATTdbkfAflxWlyneYt5yI5QbzGYWvqd
	 azJBXQog1NYFOWYTmO5d2zjo5tIZYe9Hu/qkrY6qVpKJ+N7jdf2/X1ijK/sCIRVS5EQ56
	 g4wmdkk+eOa9aoYqsQN2ybBJR//i5GJ6ERrzbmjoEw7rydn84BrMKdKpa2SHUBoElQTu/
	 iaUujg+fezgj+YO0GWndGFswlC0JJpU2qwlISjhoa9vNgfBWoCoFAsCJxWCwLnDH/ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426707;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LH00NqIA5M7pdKgLTl4eg0C7gaQ3XrXnNJ4GbvOqR7M=;
	b=NvWf5Zk8HfBAdltX+e+0Bvd4YN8HpfbXuWi1UsOgkB/gbtfcVh22jv2ZMiPzCPwEIXID
	 088yQsTkUB/W2utZHP2Xz625ytCLeiroXrP7ysCsGgGkhdnrmWH1Or+G+DSO0RSXEhRxT
	 xfLxLQrL/mdYp7dRZoYLeBH9gMuh4GrtIRo5/Qh50hGTZytTB9+NZuaw4Xw8nQB/i+X2E
	 R2bmZbJaCbQ8um5oWOcKkGgO1Wx7sXPQU+oLjyqBd4DDFDQ4MZ2hyfaQkwIEULmHeACFe
	 kmegAltf3XMnlD1O3YUGS8NR3CRHnlf/0qEiEBk45KimGJOwBaFqLa9SsbcEBj3Qs/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkrWZQzd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6930F606A336
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 13:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkrWZQzd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90F291F01562;
	Wed, 16 Dec 2026 13:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426707;
	bh=LH00NqIA5M7pdKgLTl4eg0C7gaQ3XrXnNJ4GbvOqR7M=;
	h=From:To:Cc:Subject:Date;
	b=VkrWZQzdOvyCTieHQDEasLtgJl1Jq5QDohWSl65xiYVg0EPDHCe7zpZtuvpRFk7f+
	 laH04dAbHSECLjq4r2TPWcJVaaGSl+NR5BP//J6rr/KWPY12FWgZAMWIxcCP/G9K1I
	 eQCyxoftsH0SQeiGofxOupBTF5FszbfY0JbuD2469Oe25Au1R/5mPTtwHM93q+C7tq
	 b2NYKPRgxQAMf2Xe/cjMq5Tj570uPUhGt4etB2PGO4IQ3sZhCg6f4d+XiVBcdVFrDG
	 o0pv/54ZA0g4l+7pA0QnJo+ahzDI20vAl8S913zOh7QRLfUSeqnPFG+O/6ZRBrvlh9
	 d0RhUlrAhW+WA==
From: Namjae Jeon <linkinjeon@kernel.org>
To: linux-cifs@vger.kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	atteh.mailbox@gmail.com,
	chenxiaosong@chenxiaosong.com,
	chenxiaosong@kylinos.cn,
	icb@fastmail.org,
	mike.michalo@gmail.com,
	wangzhaolong633@gmail.com,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: [PATCH] ksmbd: statically initialize ipc_timer_work
Date: Wed, 16 Dec 2026 22:11:26 +0900
Message-Id: <20261216131126.53330-1-linkinjeon@kernel.org>
X-Mailer: git-send-email 2.25.1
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

ksmbd_server_init() registers the ksmbd-control class before calling
ksmbd_ipc_init(). Write of "hard" to the kill_server attribute can
therefore reach ksmbd_ipc_soft_reset() before ipc_timer_work has been
initialized. Calling cancel_delayed_work_sync() on it then triggers
a warning in __flush_work() because the work function is NULL.

Use DECLARE_DELAYED_WORK() to initialize ipc_timer_work before the
kill_server attribute becomes visible.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
 fs/smb/server/transport_ipc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index f2335145edaf..aac93cd8158f 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -69,7 +69,8 @@ struct ipc_msg_table_entry {
 	unsigned int		msg_sz;
 };
 
-static struct delayed_work ipc_timer_work;
+static void ipc_timer_heartbeat(struct work_struct *work);
+static DECLARE_DELAYED_WORK(ipc_timer_work, ipc_timer_heartbeat);
 
 static int handle_startup_event(struct sk_buff *skb, struct genl_info *info);
 static int handle_unsupported_event(struct sk_buff *skb, struct genl_info *info);
@@ -1056,7 +1057,6 @@ int ksmbd_ipc_init(void)
 	int ret = 0;
 
 	ksmbd_nl_init_fixup();
-	INIT_DELAYED_WORK(&ipc_timer_work, ipc_timer_heartbeat);
 
 	ret = genl_register_family(&ksmbd_genl_family);
 	if (ret) {
-- 
2.25.1

