Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758949;
	b=Jo34SSFPNbZ4a8GYwHjW+JSQKUggPc2/7Pr/8p15ynXV9cUxTXRvNQ9IwZkA2JXmOsBR
	 miwmlusBpADN9gBCUwsQVRFFEHd4eAjBX5HEW8mc7PN57FVKJg8ZcoTnfEOGfyyduvdj/
	 HZLy3ZdvJy8TtM2WG9TDbFlhdRvPzz0S2fvefV7oCQZY1Yi7JdjFNTN/p2rzr20nDJBwp
	 wGQlvlKSdFUAeLiMmwsLU9oGEeC1AkUp+gBaIJL2+ZhcBzBaHY5TnhjS2043fvPDdd4ZP
	 7GSjKP14C80a1DKS7fCpJb770/fsfcyON16BpfvXRwyxbzqIxk2sjiW8W4x99YUaOnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P6T724IcZE3v+wCiH6MXdIvCkjcE5P6v1Y3OUk2PG8g=;
	b=uZFNvo/RTnaqVBMQT5lT2P9A0mQCVi2MIqXj8o0ZdDJMurjU0bvLuHMB4jxHMmSdR/2Z
	 WcKMrSJK8fRz/hVZdyFkdoH6PDZxsqDLeMOfVYbUqNTTxMAGXkirZb91KVaQYEmXQq0uk
	 ornGi+Z8Nj/O+4Q+uLN/k8X9YMKXYsBWfkmQvzPOOkf0KuP0OUn2V8/t/jPcVViE3ZhPM
	 Br+HAfEDu9g/KHalHWseez/Oszn0tQS8ccufcbHxm81Nj2A7xbTqbQ4DHq4jf3vz/As1t
	 2LOsJN8YzlYtM7PrpeVFGq6WqU6ZNw8ZvS9Dn71RO1sBjitFDIoYpIGCEgBzKk/WpLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5lpoIUB;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7B2606A325
	for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 09:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A7B2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5lpoIUB
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso624250f8f.1
        for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 01:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797758947; x=1798363747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P6T724IcZE3v+wCiH6MXdIvCkjcE5P6v1Y3OUk2PG8g=;
        b=f5lpoIUBh4xkxjQ64Z6Yvvnq64AEtjT4T7D5YL+soualzjGogwG2LrQpyobpWQcg9+
         S3/Mzklu4qztHaas+db84K1HTCBQJuOGEjvxYxNRd+/VGoiYSINbqizZU+4D/2Vxn7S9
         51tyAU6B8MF+7VapbqMRqU5jYu5jdkFTzuVtRir0oRI6AgOx7Lk4EybvkmKwqjS/mMxa
         E35UL/JpNTsGIM4iYajWRBg3zh1k8r+YG5OK/AbOGnzEViFQIwDxWvBskdNHwp51xllP
         Ef4QeSQkCTTR+sMKzHzUD3aWNTSmLoH/1OzIms8xLWYxlsGfNNgajiO6a7vn5z/scBvz
         RHJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797758947; x=1798363747;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P6T724IcZE3v+wCiH6MXdIvCkjcE5P6v1Y3OUk2PG8g=;
        b=oeY+Osf+Kv018YKxy+SR1xzLQ5hRyBcktkQ4jVoaSe/ieLUpKKqIgHK3F0a2Gef9Ky
         2sErJbZrWgqIAQlAUtkxZQKSyt1yaykwAW42a16OnWlJdB8dayHpdfrk+fJHC+38regA
         jcSHqo0vt0v8GhKeWB2IIld7WTbIyEAK5aVncMmowhFiyf1meZnstK8gL1oigIR838oX
         LwFgopyE1Y/6+AuxPy61lnNKfGs4OHWODUNrtXnhU8cHxXyhcq4tkzbfXorrispDL5HP
         UOq3aZYgm3WECTxIrs3TjY3LlD4RBWo1OtxbgUcbSmbsKyQMaY5WomEuKOC4ZEufZRCe
         ukJw==
X-Forwarded-Encrypted: i=1; AL+hErE8ACHY7Nt1fDakisMnsk72mkTi6IKxiIAgXDPPsZgpVJ1t+GBpagQHCzjIz6Mc4RN7NZxg8Kmpo8c8@vger.kernel.org
X-Gm-Message-State: AB4q+uEbpazY45sDiDNn5HLgMvnB9gdqFJCmso6XftnUa4LAGJJrXkQ1
	iTtBR/fon3/Y2sHMZd1jbd5vNGioVFvtCqa0rOc2RYqbajIYCgbul+E1
X-Gm-Gg: AZFdTZfNPAIIyl5X4CmOUI3glCbJLZyCWEeWAFQqh8yshFpWfm6iRizhMCQz9yYPrl0
	r0V2TC++Rlwim6vzk6AUuZ/Sg5cWwPkmNGMPtE9ZHq/nu/3d1uGCVXAuplXyB2ok2T/1TY0bzwJ
	JgEpMfrIKtPX/fm6g/wzop8Sx35xQSQ53cQCqqaUa8N48Hu35Ws3yDE0vkDQQCaZP8l17wTa4bY
	faMCLF/ocFFPgVF03HlLekVv/poizJlvv82v/mz5lZfdwpQhBWudyeqIjSXZ8VanUqc+/CoV2T4
	9C26rf9+ms7tNYlYYbnzItZ2y5gFbAhsiUVx7q3PP7jc9oI9oIOtcOSDtxoCUbnXwRwt2SsWcjf
	uEbvrKTX2NC/HVncoCefEcpTq3DLosOzq0Ufk4COvnPq3G8o3QoiLouD+HcgLfz92AtXkyo7spZ
	+JObFzffv7e6qjZVWaXJRA9SR+X3fMYaHjTfuzo1VBp74REg8ed1CH4drRm1BXgbiaIyn1ASV4u
	oVoXT5YxrJuZLeQ0+1wCRbEUF3D7ByaN4SG2HbbJ7Vec5PAcKKL93KsBQNgPE/rHhTHSJIMelxI
	dUf9aJ5qxVPPknYghuJ9owo5jsJRUIojur6mDYaMf99O2A==
X-Received: by 2002:a5d:6f0a:0:b0:4ce:a6cc:18d2 with SMTP id ffacd0b85a97d-4eee32f1c3dmr6243091f8f.10.1797758946639;
        Sun, 20 Dec 2026 01:29:06 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm2265640f8f.0.2026.12.20.01.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:29:06 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Andrey Misiurov <andrey.misyrov@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Steve French <smfrench@gmail.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: do not overwrite a delivered ipc response
Date: Sun, 20 Dec 2026 10:28:53 +0100
Message-ID: <20261220092856.917494-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

handle_response() sets entry->response to NULL before it checks the
response type, and it allocates the new buffer without freeing the old
one.

The messages of one netlink sendmsg() are handled back to back. If the
waiter in ipc_msg_send_request() has not taken ipc_msg_table_lock yet,
a second message with the same handle still finds the entry:

- a reply of the expected type replaces the first reply, which leaks;
- a reply of another type sets the response to NULL and is ignored.
  The first reply leaks, and the request fails: the waiter gets NULL,
  and may sleep until IPC_WAIT_TIMEOUT first.

ksmbd.mountd sends one reply per request, so this needs a buggy or
misbehaving daemon with CAP_NET_ADMIN. kmemleak reports the lost reply
when a duplicate login reply arrives in this window:

  unreferenced object 0xffff888042ed1e00 (size 192):
    comm "python3", pid 20399, jiffies 4299988025
    backtrace (crc 5dc9dc02):
      kmemleak_alloc+0x61/0xd0
      __kmalloc_node_noprof+0x4e5/0x750
      __kvmalloc_node_noprof+0x15a/0x210
      handle_generic_event+0x32c/0x640 [ksmbd]
      genl_family_rcv_msg_doit+0x216/0x340
      genl_rcv_msg+0x4bc/0x850
      netlink_rcv_skb+0x150/0x420
      genl_rcv+0x38/0x60
      netlink_unicast+0x5b2/0xa80
      netlink_sendmsg+0x8b2/0xea0
      __sock_sendmsg+0x1ab/0x200
      __sys_sendto+0x1eb/0x300

Check the type first, and ignore a reply for an entry that already has
one.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Found by code review.

Tested on a 6.12.88 debug kernel with KASAN and kmemleak, with one CPU
online. A small netlink test client stood in for ksmbd.mountd and
answered each login request with an "unknown user" reply, either sent
twice in one sendmsg() or followed by a tree connect reply with the
same handle. Without this patch kmemleak reported 77 leaks in 200
logins with a duplicate reply, and 5 of 40 logins with a wrong-type
reply waited for the 2 s timeout. With it there were no leaks and no
stalls, and dmesg shows the "Duplicate IPC response" and "Ignore."
messages for the extra replies.

 fs/smb/server/transport_ipc.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index e8dfc42..0a28445 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -279,7 +279,6 @@ static int handle_response(int type, void *payload, size_t sz)
 		if (handle != entry->handle)
 			continue;
 
-		entry->response = NULL;
 		/*
 		 * Response message type value should be equal to
 		 * request message type + 1.
@@ -290,6 +289,12 @@ static int handle_response(int type, void *payload, size_t sz)
 			continue;
 		}
 
+		if (entry->response) {
+			pr_err("Duplicate IPC response for handle %u. Ignore.\n",
+			       handle);
+			break;
+		}
+
 		entry->response = kvzalloc(sz, KSMBD_DEFAULT_GFP);
 		if (!entry->response) {
 			ret = -ENOMEM;
-- 
2.43.7

