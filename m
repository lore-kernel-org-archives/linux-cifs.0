Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360385;
	b=MwN18E0Gy6xY2bQZpe4JGqWUY4pIxpAB/B5XlKFyw0tNN6Ptc6xUooc/D4ejPhOxAxKZ
	 Ik+VxUA51e8vlQTYfkNJrK6IWDjx/glSTypok8qgejV63v/deirrFC+T7bljF5nJDDbF1
	 sk38Faf8etN0YuIpu+TQ7ClJwTNMoFBhVcbb9VPHNakUPZK93449q5cLFPrtwY59veEiT
	 tfzwRyEXLTbMtUTMs1thddM3C/8h4344MjxBA++Egkqea6THXc/puJnZaS6BWqk2q5UTG
	 TizRhoGV10D5aZqBgE0Psm+6WIBriA+h9cQsTAEaVN5hDqeMvnNVO6naUviWsAy733A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lW3PH5LPHqfmzb7DeCRxPBz4wPGQ3cFD97GK/Vm+1iw=;
	b=jAJ/fDZIzn4aQat5GWwWg2Rs58Nlr+x4obytBMfJ5B7CsdZ4l/YQRqfyuQdTMyc9J7A6
	 Seu6Vw188KsyGwbH2p1C1yaEbowQDftJQ//6Jf+vN+BWFbfZAA5o6opjoHqhxolCFrVwF
	 BrivT61DZQMOwg/XB6jJ9CGbqzVg8EEVnFPsRQCukbaJ2ngFZGtp2y+W/rlDjfErwT6+g
	 ffnQ6dfiE5hkDYLc1TgEtNhVGg3QoS6fwhxWgPxF/k6NYyUf6Z06NxM2NFKsyk6z+KDAD
	 sd0F4FFKM2r8XbZhPVIDyrGz7BgzIfo2lan4OjsXKOug1qBRRi9cMtWHbX/RrUyn6mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQSsJwK1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A189606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 18:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQSsJwK1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BFE21F01564;
	Tue, 15 Dec 2026 18:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360384;
	bh=lW3PH5LPHqfmzb7DeCRxPBz4wPGQ3cFD97GK/Vm+1iw=;
	h=From:To:Cc:Subject:Date;
	b=SQSsJwK1loPSqf3AiDy0Omw6t+FnJlM7OodL1JQfKLGH1wU6d6De2EYO0qZpy5NPo
	 tho876zS5Wfl8uzJb7N5eVLi9Fs/guFkGHnUfzteh+QlLM5ol1AXaZdTqQs6BEyz+B
	 C1WRwzDAE1m9xXTFEhlhqofPkSwOKj6EDB5eDIwmoTIrAx5uVsXNwGKjbeNAafTUjG
	 hnLNl7xx9RqwSUgjUwMtYCjsSIo1MYJrs0gvHCD4ZOgTBQKYxZNsOzcjLx9Q+Yjsfs
	 jC9x5BOIj6WDx+kpo1VrLE7/z2D1bE1TLCXEObMQpSio6DoObvaUiq6n2cg9SCUSyH
	 7YanP8SG+XkGw==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH] ksmbd: give global_ft.lock its own lockdep class
Date: Tue, 15 Dec 2026 13:46:21 -0500
Message-ID: <20261215184623.1475736-1-sashal@kernel.org>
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

ksmbd_rebind_replay_fd() holds the session file table lock for reading
and then takes global_ft.lock for writing. Every file table lock is
set up by the one rwlock_init() in ksmbd_init_file_table(), so both
locks are in the same lockdep class, and lockdep complains when a
durable CREATE replay is rebound to a new channel, for example in
smbtorture's smb2.replay.dhv2-pending2n-vs-oplock-sane:

  WARNING: possible recursive locking detected
  7.4.0-rc7-00014-g741be8d29b7e #1 Not tainted
  --------------------------------------------
  kworker/0:1/11 is trying to acquire lock:
  ffffffffad1e5f78 (&ft->lock){++++}-{3:3}, at: ksmbd_rebind_replay_fd+0x224/0x630

  but task is already holding lock:
  ffff88810cde92d0 (&ft->lock){++++}-{3:3}, at: ksmbd_rebind_replay_fd+0x8d/0x630

  other info that might help us debug this:
   Possible unsafe locking scenario:

         CPU0
         ----
    lock(&ft->lock);
    lock(&ft->lock);

   *** DEADLOCK ***

   May be due to missing lock nesting notation

This cannot deadlock. global_ft is a static table and the other lock
is embedded in a session, so they are never the same lock. No path
takes a session file table lock while it holds global_ft.lock;
ksmbd_reopen_durable_fd() drops global_ft.lock before it adds the
handle to the session table.

Give global_ft.lock a lock class of its own when the global table is
initialised, and state the order in a comment. lockdep then tracks the
two locks separately, and still reports a cycle if it sees them taken
in both orders.

Found with slockdep.

Fixes: 864bbcd5dc5e ("ksmbd: rebind completed CREATE replays without draining the old channel")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/vfs_cache.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index c846023e5adad..257098d99c273 100644
--- a/fs/smb/server/vfs_cache.c
+++ b/fs/smb/server/vfs_cache.c
@@ -2111,11 +2111,23 @@ void ksmbd_close_session_fds(struct ksmbd_work *work)
 
 int ksmbd_init_global_file_table(void)
 {
+	static struct lock_class_key global_ft_lock_key;
+	int ret;
+
 	INIT_DELAYED_WORK(&oplock_break_timer_work, ksmbd_oplock_break_timer);
 	oplock_break_timer_pending = false;
 	if (create_proc_files())
 		pr_warn("Unable to create files procfs entry\n");
-	return ksmbd_init_file_table(&global_ft);
+	ret = ksmbd_init_file_table(&global_ft);
+	if (ret)
+		return ret;
+
+	/*
+	 * global_ft.lock may be taken while a session file table lock is
+	 * held, never the other way around.
+	 */
+	lockdep_set_class(&global_ft.lock, &global_ft_lock_key);
+	return 0;
 }
 
 void ksmbd_free_global_file_table(void)
-- 
2.53.0

