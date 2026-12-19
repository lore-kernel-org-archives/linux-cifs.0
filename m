Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724246;
	b=saT8xcvlEPSIWBcM19Zun8KbHyjqKTzjArVfs+CytOT5puxurPFNaOUFgI7OdIY4iimD
	 7BWCaGKeCDzj/JY93CmiESUcvMiwjZ/snPkOeSqNeYIji3lVvmgcwLZ6oj4QeQWNe4JGp
	 xM3ZBzavWYmcdnORZEXLSx9mGz3IvTYCPWOUDmnKhnJawfFW4V217xM53uBRXsV3n24oy
	 4jwWiwIUHsswe/Nh+1T9Y3QQOjzppCohSOAOOr5M5IFB2QxPoCoJ5tmcfAZKhoEmTA82O
	 7xFV7je6QPsFYwwABwjJHdeWED4FHW2z4ja+/bLn1BhHmrkQke2oTJ7G1KTjcGWXAEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3QqbMPAnSQoaWOBM+JsOvtoyZMoblvrswVDy7OAoO8Y=;
	b=SUWocwLGJyV/VXiBsjrg4tuIHSHb5hrqn+EjdCQ4n9RLydt6KBy0i4KTPtatjWKrlSO9
	 AjX2ZjVWbzacbxPzbBUctgj8Ll6+dUUGYTTMaABLln77I/t9PKYbAOmDnsQIny304u513
	 FTQSEzsuONvY5m8uRVoz8/YrskeX2M0eK9RhY4Ycrza9uH5jqodQe0nV9/4Uiy9jztURa
	 sBKBlHDoGoBMFaTVM0pI5OMfDYL/EHUb6dbNkXbWs9sJWtKpTqb2Ae5ylf1vPpznl6Ow4
	 CVvWoK3WC/EmhEZ/ripaGs69Ya3H3x2ThwjSQ+KxyKIwnYUarjU+Gs2YhhzrHbvmBnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QE9ewX5o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B81606A339
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 23:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QE9ewX5o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E2C01F000DA;
	Sat, 19 Dec 2026 23:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797724246;
	bh=3QqbMPAnSQoaWOBM+JsOvtoyZMoblvrswVDy7OAoO8Y=;
	h=From:To:Cc:Subject:Date;
	b=QE9ewX5oop+HPJK9c1iHZz9Olt+LEqNi5CT2Qk1DF38nppwBdv+UBIMLAX3laiJg5
	 +nAMRg+nWnKtl5u50jfinJPuF5u8DDdXGgvmUzqe4iYRAQv+B6V8CjyONGbKcM0Y3D
	 TX89XJK4/Drk13SINHcnklmZFOHgxfXmsAkNbF0PjRDhRmzbO3GQWRahsfz3nZtQGY
	 SERyEFGwIfS/xghW3GUtzWl+7kmTR9hxoKzqHM0nRTG/I9ZkCOmzyKAqhSfbzdYhPm
	 MDfwpIuJZP/ZEna296+TOc5M0NNbPLlRxKTuCSWxO/g1qe4+TYHk67E7hfdQA5043v
	 DlEJHJon3/njQ==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH] ksmbd: use WRITE_ONCE() for the remaining sess->state stores
Date: Sat, 19 Dec 2026 18:50:44 -0500
Message-ID: <20261219235044.3709461-1-sashal@kernel.org>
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

smb2_session_logoff(), the error path of smb2_sess_setup() and
destroy_previous_session() store SMB2_SESSION_EXPIRED to sess->state with
plain stores. The procfs files read it with READ_ONCE():
show_proc_session() reads it without a lock, and show_proc_sessions()
holds none of the locks taken at the logoff and session setup stores. The
other writers of a published session already use WRITE_ONCE(), cmpxchg()
or smp_store_release(). KCSAN with KCSAN_ASSUME_PLAIN_WRITES_ATOMIC and
KCSAN_REPORT_VALUE_CHANGE_ONLY off reports show_proc_sessions() racing
smb2_session_logoff() and smb2_sess_setup():

  read (marked) to 0xff364fa6ca1e683c of 4 bytes by task 520 on cpu 5:
   show_proc_sessions+0x201/0x2d0 [ksmbd]
   seq_read_iter+0x187/0x410

  write to 0xff364fa6ca1e683c of 4 bytes by task 93 on cpu 0:
   smb2_session_logoff+0x44e/0x530 [ksmbd]
   handle_ksmbd_work+0x66a/0xc20 [ksmbd]

Use WRITE_ONCE() for the three stores.

Found while reviewing a fix for a report from slockdep.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Applies on ksmbd-for-next, a3413f0bec55 ("ksmbd: keep the server state at
shutting down for the rest of the unload").

 fs/smb/server/mgmt/user_session.c | 2 +-
 fs/smb/server/smb2pdu.c           | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/mgmt/user_session.c b/fs/smb/server/mgmt/user_session.c
index 033a1da3aaf46..7d24f2c5d8314 100644
--- a/fs/smb/server/mgmt/user_session.c
+++ b/fs/smb/server/mgmt/user_session.c
@@ -985,7 +985,7 @@ void destroy_previous_session(struct ksmbd_conn *conn,
 
 	ksmbd_destroy_file_table(prev_sess);
 	prev_sess->kerberos_expiry = 0;
-	prev_sess->state = SMB2_SESSION_EXPIRED;
+	WRITE_ONCE(prev_sess->state, SMB2_SESSION_EXPIRED);
 	ksmbd_all_conn_set_status(prev_sess, KSMBD_SESS_NEED_SETUP);
 	ksmbd_launch_ksmbd_durable_scavenger();
 out:
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index da42fab68feb1..ab53dc38e678f 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3163,7 +3163,7 @@ int smb2_sess_setup(struct ksmbd_work *work)
 			    !setup_in_progress) {
 				sess->last_active = jiffies;
 				sess->kerberos_expiry = 0;
-				sess->state = SMB2_SESSION_EXPIRED;
+				WRITE_ONCE(sess->state, SMB2_SESSION_EXPIRED);
 			}
 			/*
 			 * Keep the binding session reference until the response is
@@ -3584,7 +3584,7 @@ int smb2_session_logoff(struct ksmbd_work *work)
 
 	down_write(&conn->session_lock);
 	sess->kerberos_expiry = 0;
-	sess->state = SMB2_SESSION_EXPIRED;
+	WRITE_ONCE(sess->state, SMB2_SESSION_EXPIRED);
 	up_write(&conn->session_lock);
 
 	ksmbd_all_conn_set_status(sess, KSMBD_SESS_NEED_SETUP);
-- 
2.53.0

