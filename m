Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796798354;
	b=KO8s7eaLtw4F0NxoLovRjAiOXDoUQW/Bp4KQqOQR1RO6QJP87HoooZmaWHYdYH4+ZNiz
	 kJKSFMaplsYjsUXIkhFTgtgmxkyb9Aw7PqxGACX4rOEsHjUuK74Emv+45PbafB1QDm92+
	 PVtws48O4/qiEZBqNPjSGamMKI4kWOk3x48yzggbLPS2X/IGN60YOmaajQYNTZAMqZMnf
	 CDn6/mKfyXsS4TALfNRnkBPYJPSvRQVXGN7ZEsS05P/1KK7Ncdl8nWjCO4ywfQ67HIGcU
	 QHQrl6gXBGo8Xh4xuCTP5vtcE+zDzXZb2Az53i8zZBtkomtkKF7b0yoa7tqC8zY41SA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798354;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=TP5mXrp7DASq/8/cN7P0me8DAz//9jQGoEM5civu1eg=;
	b=jDmLpEhuNGdvFDJAI5cFeShk2cKRLHVS3oXa4V54S8Ic1qKfdKCjM+RarzSvd9kNfspI
	 fWApskLEUFuj72ZlRot2fiAlOAGYRJ/IBiKXzQHdXz03j4ugTdh1Tr/G97S7Yl60JuF05
	 PGRvYxdRujBlzJLhmh0UJPcMNBhCjbcPQ+8cWPHUJb3LPEbyxCkfAt0xy/JKiml0Fpk3m
	 xqQPYOWnytLZ38gtj2X4bCAZyAWdxMTMZq81HCfCIOufha80rPODumnD83N29yMSkZbz9
	 9rPEiOfDed90WNTVqSCvXF2C9pp6pJWKZG9dG/xZnUQTXYJoDQwCbScVaWRj+gSlpKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcdxZsXq;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994E5606A32F;
	Wed,  9 Dec 2026 06:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcdxZsXq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796798354;
	b=iW/VpglSq6qm7y8yNWRE9fwIjaH/KUOQOcj7BeVfM0XYzfMrknuYJB7QFDsR/xBy0FtF
	 3f+hK1zNs1gpjB6ANNoNljpg8PgAIkgFeKP3hwMIm8W6hn6YQEBpIfF3xqDuBD3pU5AZ9
	 aNUwVginH0QPlhmghwWAkp8VNeCKM07c6fuAtKpTqT6i+PDQ9+TwdzSqkSSnSymqBTRV9
	 POjFkPnACZlUkRjnjN9oor5GxFkFXSx6eKE35kxD5icnsAHnh/c1LswuMMqE+gKl8niMO
	 tILal1lyjfiI/+SQtlfnnCG8XcKA2KaX9haR1Qm47Np/zQJ3IlZy7Yvq+h312Xi3x1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796798354;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=TP5mXrp7DASq/8/cN7P0me8DAz//9jQGoEM5civu1eg=;
	b=QjHAM7ENbtdGf0+JIfsQ8OSFuxqxa14ebydPInu+etHQXM7o5VPrYd0dRoSi6qlIyfRV
	 R75wP8zhHQAlxf7NcCACqaO9uBEY/d73RHZNhtX8e2QO2PP5EIGgqfRDAWtzusoG67+ZW
	 pNKGek62bSXSyK05pPNMnQg0cUnivr8yWH8MghnKks86YwJTxV2qxedBdAT1r+CQJzkCp
	 Roo/FG8EvNxa7DE2FcYFDGAe+ecxPABB6X1b0/O15QhGx0Dxhp+1MLJUOHPwnnEPES4CO
	 Lkn0n97K+u3YJ0XWBVzbV2eistG34nFgcU2va/yoo000Nvi9A2zYjDkyGIMIwZ52xHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 026551F0092B;
	Wed,  9 Dec 2026 06:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798354;
	bh=TP5mXrp7DASq/8/cN7P0me8DAz//9jQGoEM5civu1eg=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=WcdxZsXqtXixIF4Tn8YIuwAycS6HNxYH0OHvmeWmgMLuLdlTVms51vDX2U7fjwPlF
	 ahAg1BzxAZX33MzICC4rvCbgzKdwSwEZ4PfP36BzZ+TssrcYnPUV7VPYgwiTtdS7F2
	 4IQIjy/LIRLCVwT+vqvkE2MTN4HsMjQRrAT1J6Zh+L6SeIqIHjKVFPGSiOaNC+kgL3
	 IFg+B2vB6l0QEXDxe/G73DDtJKaKNaSe8ZYjsX/rIZ6CgLdZF2dJVDJWS/RcwRZrRi
	 roir3g/u+bF6/W00RocXKxEZTEOFBQXkCHsAZwClUHW1NPpJc6bHrw0EH3tIdaWvMd
	 /6t2arQNxQp5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 768AE51760;
	Wed,  9 Dec 2026 06:39:13 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
 Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
 linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ksmbd: fix deadlock between startup_lock and
 ipc_timer_work
Date: Wed, 09 Dec 2026 14:39:12 +0800
Message-ID: <20261209063912.372-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796798352; l=2669;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=UZTz9H8HQshO1f/HAF1eh3fMtjbD9m2cI0k1V1wFjUY=;
 b=ZaFiBbEs8qouQyIS+TS6o1qPcWV6zxnH7us0XovBoim6t6dJ6dg25EjUmT8KZyJ5QQNNBt8WS
 WIkeKhloxtSBoBLc92VeYzyRthPmRiYlI4D8Jr2I/+88NL/TTTNBBm5
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

ksmbd_ipc_soft_reset() acquires startup_lock and then calls
cancel_delayed_work_sync(&ipc_timer_work) while holding it. However,
ipc_timer_heartbeat() calls __ipc_heartbeat(), which acquires
startup_lock when a heartbeat request fails. This creates an AB-BA
deadlock between startup_lock and ipc_timer_work:

  CPU0                                CPU1
  ----                                ----
  ksmbd_ipc_soft_reset()              ipc_timer_heartbeat()
    mutex_lock(&startup_lock)           __ipc_heartbeat()
                                          mutex_lock(&startup_lock)
    cancel_delayed_work_sync(&ipc_timer_work)

This is reproducible via Generic Netlink startup followed by a hard
reset through /sys/class/ksmbd-control/kill_server while the heartbeat
worker is executing, triggering lockdep's circular locking warning:

  WARNING: possible circular locking dependency detected
  init/1 is trying to acquire lock:
  ((work_completion)(&(&ipc_timer_work)->work)) at: __flush_work+0x52a/0xc40
  but task is already holding lock:
  (startup_lock) at: ksmbd_ipc_soft_reset+0x17/0x40
  which lock already depends on the new lock.
  -> #1 (startup_lock):
         ipc_timer_heartbeat+0x301/0x440
  -> #0 ((work_completion)(&(&ipc_timer_work)->work)):
         cancel_delayed_work_sync+0x85/0xb0
         ksmbd_ipc_soft_reset+0x2d/0x40
         kill_server_store+0x62/0x230

Fix this by ensuring server_conf.state is set to SERVER_STATE_RESETTING
(when still configurable) and clearing ksmbd_tools_pid under
startup_lock, then dropping startup_lock before calling
cancel_delayed_work_sync(&ipc_timer_work). Because handle_startup_event()
checks ksmbd_server_configurable() under startup_lock, no concurrent
startup event can reschedule ipc_timer_work while the reset is in
progress.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 fs/smb/server/transport_ipc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index e8dfc42a1d08..adb29fbd9a0b 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -1028,9 +1028,11 @@ void ksmbd_ipc_release(void)
 void ksmbd_ipc_soft_reset(void)
 {
 	mutex_lock(&startup_lock);
+	if (ksmbd_server_configurable())
+		WRITE_ONCE(server_conf.state, SERVER_STATE_RESETTING);
 	ksmbd_tools_pid = 0;
-	cancel_delayed_work_sync(&ipc_timer_work);
 	mutex_unlock(&startup_lock);
+	cancel_delayed_work_sync(&ipc_timer_work);
 }
 
 int ksmbd_ipc_init(void)
-- 
2.43.0



