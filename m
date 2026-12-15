Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360385;
	b=pCpimEFr4/gkcP7xEVQNnEVdgzCP58K+qB24rrO7gcDnW7e0YPPBTwLfg4otPYl0DjZi
	 iTsxOBlfdg/e/zjq1pVyUtBlbHn85kexYcyI79n4JFmBNWk9BbijBiuDFbt0L3jkKYye/
	 C64pqSO+fOGzZM8HIi/IZI10QI9rMwYYkzpzD8HqGQwOXNIEhCcw3lrtraWCAoibdfvlb
	 uDpO8KTpybgN5R2Z6po373QB9criO0Wa4ClBmByG2EVty74FhFJ+dFX0BW3+9NjnLsM32
	 kASbGvq3JqfAI1w8MZ8+0/MZ/hSLtBnZGi6XRAUH1HODwgOy9qVY8AgKaDcY5QVWNCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7n8Ockl7XpL6SaguznoXgrHefsE1aSR2SApoTUjkajA=;
	b=awCp+Aw8lsNWEm6YMIxI/bgPW6wjxqpQLpw2tIlYV0lmdkeFhUglTJUoeItbxC0PXxmc
	 A6kSAdhs8aYxPFoW7gsfuQHsWP0xJAtMO95s9JjRtENYjN/DMY0jlj4giQRlalvA9mgqu
	 bJpyYI1k1olzodUUamOe81k+kHF/+TGhDGXQySGdJcTC2nTODTkp0IbGKfE8MQQYFyCGl
	 qP+EFdpsZDZwGaSjvIyISgZTC0jM0tUNJEr2KFrTWtki4wpbZjzIgdRpW3F0Y4TQ6fApb
	 vsDcgOj0FjNDX57LnFY2wVrbc5JT7QR54dLGxR7XeC3nbBReQWY9TuoRfsXa+nflkQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Di/zwWCk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97649606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 18:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Di/zwWCk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCA971F00936;
	Tue, 15 Dec 2026 18:46:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360385;
	bh=7n8Ockl7XpL6SaguznoXgrHefsE1aSR2SApoTUjkajA=;
	h=From:To:Cc:Subject:Date;
	b=Di/zwWCkfkVWRPUcur5olQ5mE/AMOZzLUCnVHqS5MMT3cGD6fBXRCv4LRU+LWLUBt
	 SaRnlDd5PlKospS2FD63ZTw1a8JdTApkb22vCSeKqHNgOaYRucYrfepcKt5YV1VDV8
	 ljfoFZd0EkLV77SVq8URDn8j72sbFlI6b3qTiDQk5eVMYY/ZPNUV0KJawi82YWX5IN
	 XHz+MhIri16CUkF8UXScWsTVGZ3wuEa3YXKMz30G+rzBLX94l1CpXsqFGJumcPEYdi
	 smAdSqa4hKVXFOWbBjg76iMZgf+cmnLQDA6gxgQ9GxZQ54P7NBj3CglGZvAY4uttIw
	 lk1zZoGtFBrrA==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH] ksmbd: don't take conn->session_lock in show_proc_sessions()
Date: Tue, 15 Dec 2026 13:46:22 -0500
Message-ID: <20261215184623.1475736-2-sashal@kernel.org>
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

show_proc_sessions() takes chan->conn->session_lock for read while it
holds session->chann_lock. destroy_previous_session() and
ksmbd_conn_sessions_cleanup() take conn->session_lock and then a
session's chann_lock. Lockdep reports this as a possible circular
locking dependency once it has seen both orders, for example a read of
/proc/fs/ksmbd/sessions/sessions followed by smbtorture's
smb2.session.reconnect1:

  WARNING: possible circular locking dependency detected
  7.4.0-rc7-00014-g741be8d29b7e #1 Not tainted
  ------------------------------------------------------
  kworker/0:2/42 is trying to acquire lock:
  ffff888109cb7100 (&sess->chann_lock){++++}-{4:4}, at: destroy_previous_session+0x1d6/0x4e0

  but task is already holding lock:
  ffff88810ca64168 (&conn->session_lock){++++}-{4:4}, at: destroy_previous_session+0x40/0x4e0

  which lock already depends on the new lock.

  the existing dependency chain (in reverse order) is:

  -> #1 (&conn->session_lock){++++}-{4:4}:
         lock_acquire+0x18d/0x300
         down_read+0x91/0x520
         show_proc_sessions+0x2dd/0x4e0
         seq_read_iter+0x2e4/0x1280
         proc_reg_read_iter+0x1ba/0x330
         vfs_read+0x6e9/0xb20
         ksys_read+0x111/0x250
         do_syscall_64+0x110/0x600
         entry_SYSCALL_64_after_hwframe+0x77/0x7f

  -> #0 (&sess->chann_lock){++++}-{4:4}:
         check_prev_add+0xdb/0xea0
         __lock_acquire+0xd89/0x1ce0
         lock_acquire+0x18d/0x300
         down_write+0x77/0x1c0
         destroy_previous_session+0x1d6/0x4e0
         smb2_sess_setup+0xde1/0x6510
         handle_ksmbd_work+0x898/0x1d50
         process_one_work+0x907/0x1650
         worker_thread+0x4b5/0xd10
         kthread+0x32f/0x420
         ret_from_fork+0x520/0x770
         ret_from_fork_asm+0x1a/0x30

  other info that might help us debug this:

   Possible unsafe locking scenario:

         CPU0                    CPU1
         ----                    ----
    lock(&conn->session_lock);
                                 lock(&sess->chann_lock);
                                 lock(&conn->session_lock);
    lock(&sess->chann_lock);

   *** DEADLOCK ***

It cannot deadlock. Every nesting of the two locks runs under
sessions_table_lock, held for read in show_proc_sessions() and for write
everywhere else, so the two orders never run at the same time. Lockdep
does not know about such an outer lock.

The session_lock acquisition is also not needed. conn->session_lock
protects conn->sessions, which show_proc_sessions() does not read.
chan->conn is pinned by the channel's connection reference, and
channels are removed only with chann_lock held for write. The session
is pinned by the table reference while sessions_table_lock is held.
The address fields are set when the connection is created, before it
can join a session, and sess->user is set once and freed only when the
session is destroyed. ksmbd_session_get_channels() reads the channel
list under the same two locks, and show_proc_session() prints the same
connection fields under chann_lock alone.

The only thing the lock excluded was the sess->state write in
smb2_session_logoff(). destroy_previous_session() also writes it under
conn->session_lock, but with sessions_table_lock held for write. The
other writers do not take conn->session_lock, and show_proc_session()
already reads the state without it, so read it with READ_ONCE() in
session_state_string() instead.

Drop the conn->session_lock acquisition. After this no path takes
conn->session_lock while holding chann_lock.

Found with slockdep.

Fixes: 0080608706b3 ("ksmbd: fix missing chann_lock while iterating session channel list")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/mgmt/user_session.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/fs/smb/server/mgmt/user_session.c b/fs/smb/server/mgmt/user_session.c
index 15662fd745abb..8190a56691320 100644
--- a/fs/smb/server/mgmt/user_session.c
+++ b/fs/smb/server/mgmt/user_session.c
@@ -71,7 +71,7 @@ static const struct ksmbd_const_name ksmbd_signing_const_names[] = {
 
 static const char *session_state_string(struct ksmbd_session *session)
 {
-	switch (session->state) {
+	switch (READ_ONCE(session->state)) {
 	case SMB2_SESSION_VALID:
 		return "valid";
 	case SMB2_SESSION_IN_PROGRESS:
@@ -248,7 +248,6 @@ static int show_proc_sessions(struct seq_file *m, void *v)
 	hash_for_each(sessions_table, i, session, hlist) {
 		down_read(&session->chann_lock);
 		xa_for_each(&session->ksmbd_chann_list, id, chan) {
-			down_read(&chan->conn->session_lock);
 			ksmbd_user_session_get(session);
 
 #if IS_ENABLED(CONFIG_IPV6)
@@ -263,7 +262,6 @@ static int show_proc_sessions(struct seq_file *m, void *v)
 				   session_state_string(session));
 
 			ksmbd_user_session_put(session);
-			up_read(&chan->conn->session_lock);
 		}
 		up_read(&session->chann_lock);
 	}
-- 
2.53.0

