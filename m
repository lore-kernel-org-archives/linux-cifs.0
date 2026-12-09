Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796806095;
	b=iexXsaSxbzyQiOl5GCFa3SFRuLywNvNqm6PQMKCJ5kLxgCUpNxdmyR8nN9RkXoxx7jLf
	 n6B0c89Bwsdzey6WzxLGfsQ/JX2vb70mQ0Mc3vHYu5bCHg30TfSrqV2B3v2bY1Q7xMFDr
	 GqsO7Dq3U/EngI4xUQn5+oIP/k4tSbqWoSXm41gRygBnxzhgOYVMGF6THDI8JYqDVUOhl
	 MdeHb6a8RHgiRJwakBl5yN9m3+yGeKtNKQFLfccdP2uA/VOhJNS5PTFRoxxT/3BNVjxay
	 kN83/D8uG5LOvguvgBV82pYrwWaIwMOmebbHOAuYZ9Y55LeFL+aB8hSvJAJ/LSYqWVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806095;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=oQDXqiJBdYrFaOtNvmJffL+YYTH2BAQFIIWRoHSwKms=;
	b=rkUFIySEtwxv+YkUT0dZ8QLtV5FdwSDSHH1zgL1th8hMNahGUM9nS3/aWMpMhU+hW14M
	 MrVWj929vLUdrjRmVA2v3NCgv6hLsxuzg/hU0C0VxdlVxBxeosxY54ts7EMHgdaFv6OUG
	 /jXolhzF9E9UBIu9SQXBNpPDW4xKVDuBtHVZcBTNKHFni8NA2nzosukoDZfovP61e66GM
	 FdEFIftsdK4Y3eTbh1HAQct+60vMWgkGoG4+e1lNIzVLm5GI7qY/z3ZGFFQcQbGu3fHgA
	 5he3qYd0Ftq2s25g1+Wx0SJAc5ObgzwimqygOuJ/yaljfmk5T69tCtyrG3UYspZo6IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=go8fewZy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D82606A339;
	Wed,  9 Dec 2026 08:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=go8fewZy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796806094;
	b=QfHBb00Bt+7aD0uipEuYmnyJDZ2ShrUaIA2tUM16fMKdtLqTbFnhhH5VESalbqAalFLs
	 H8qLTlq34v4qlh8bIeahWe8X7UFYJFq6UunF8byY1aUgOz7W6n+m7XMNHz6UFlxDxbs8Z
	 HCV1C3QUER+SjwZeo0lWRHkPxiYONDXYMc2qUB438ks4sVtag9rgL3idabuFjjshxn/JG
	 UZSWgqdUwJPa+SJRtlqBNuBvZ2vBvIombj+qLdmvYKuL8JDosNtmURF9wSc/sklPFKXl/
	 xg+qBz2+c8N3EN3rIEqbtkFtOuoUikZOhreVipk8PZwSH2zYZuTRGhR8/QxFWgJIkbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796806094;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=oQDXqiJBdYrFaOtNvmJffL+YYTH2BAQFIIWRoHSwKms=;
	b=XmB7wXwGBSjn65w2HBWnRLTBuSfKEJbTidJiz62hofUoEl/RYTcQ6d2GR3/eXDEF34b5
	 Rz0itS9QmdzyheeUTtWXBe2Oclbkg6IgXcUzK2Drb0pw9DmfO3p+vL9YhngXtbRnhakTo
	 MjLHCWNGGlDCcjz4ee6cwdXspQFHaPrKgHL4UNxKD1bq/jKlJFC8NmoGQmTssYYwr6m49
	 BbXOupio+5/ouH7abyL1mB71ra4RT+vx3d0jomX6Tfo9gqSKP8RwbRvILwvjq/4iiQdLS
	 wasTcYsxjuBDiOhkrH+rkUltpIWxWBLNcfeCVpL89hSnsJldVzGkXpYbBsRjlsh/Lrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2D78E1F00936;
	Wed,  9 Dec 2026 08:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806094;
	bh=oQDXqiJBdYrFaOtNvmJffL+YYTH2BAQFIIWRoHSwKms=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=go8fewZyZUdCql9T2Q8PJMqJ/Tx9YftlWmpkO7W56P9Otc5S0kI4CZkM2LRs1rpHG
	 xEbj5m5mhSFPuec9Y1AE4TgqslDv+0cl8cAfwZ5kgYsJ2FCuljITSkUXZ3cImgRWhM
	 MORrx0a6PvFwx9vnK+ViI4UkFT0+JjDTwucLUMhL3uDphsZ+/j+Yqwr8M0ra2WhuRv
	 qErqccOK8z/Om7pv4CMt9ry1kszNP9USaNn6lrk2kLAyqGiZaPPEeG26yw7NlMdXvq
	 5329jsXEG63NfKKtBBIZr3mZpgH/56TfCUc9u4y1Zzgk+Ba8JYb2kaD1F/0zI6Hulm
	 okudkprFD3sCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8676F517D7;
	Wed,  9 Dec 2026 08:48:13 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
 Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
 linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] ksmbd: fix deadlock between startup_lock and
 ipc_timer_work
Date: Wed, 09 Dec 2026 16:48:12 +0800
Message-ID: <20261209084812.364-1-luob87709@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806092; l=3624;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=sTwTifWLOvkNLJVRm0e8OhTsbsvrVFKVCcfTFLLnPM4=;
 b=HcFTOBpM9tPvh1t+RTNZX10baO7t9ByRbMi8XbJ14rGMaSKFYHcPomsGJCEVIP5pqZSXNVpub
 COI9Kp+XAIhBTHrdj1YYliu+gN6ixTandvBsxCGW6bp2V2iYKKeaYB8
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

Also re-check ksmbd_server_running() under startup_lock in
__ipc_heartbeat() after a failed heartbeat request and return 0 when
the server is no longer running, so an in-flight heartbeat that fails
because ksmbd_ipc_soft_reset() just zeroed ksmbd_tools_pid does not log
a spurious timeout error or queue a stale SERVER_CTRL_TYPE_RESET work
item.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
Changes in v2:
- Re-check ksmbd_server_running() under startup_lock in __ipc_heartbeat()
  after a failed heartbeat request so an in-flight heartbeat racing with
  ksmbd_ipc_soft_reset() returns 0 instead of queueing a stale
  SERVER_CTRL_TYPE_RESET work item (reported by Sashiko AI review).

 fs/smb/server/transport_ipc.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index e8dfc42a1d08..894f0f5a9b0e 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -995,6 +995,10 @@ static int __ipc_heartbeat(void)
 	}
 
 	mutex_lock(&startup_lock);
+	if (!ksmbd_server_running()) {
+		mutex_unlock(&startup_lock);
+		return 0;
+	}
 	WRITE_ONCE(server_conf.state, SERVER_STATE_RESETTING);
 	server_conf.ipc_last_active = 0;
 	ksmbd_tools_pid = 0;
@@ -1028,9 +1032,11 @@ void ksmbd_ipc_release(void)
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



