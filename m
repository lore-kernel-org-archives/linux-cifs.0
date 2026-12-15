Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367134;
	b=jGRB+dvaaZ3gIbo4b2lX5BOcEu2RXstOOl/5PgDmnyvwPWZCBz54rJRGSMTmRyDIKLqV
	 OkNW6P9L62tvJX2ySp9VyyN00EBjCICgEE+6a6JZoZtPmBXh5kkoj1Ek2PU7gQvZWogu9
	 r5Bwa7PYRRL8zMUP33UeOKxAlGUvyRLWLv7oWpk1pJ1KzWyApiXqL90lfQTce62fR09vM
	 JED+42933EmdcqlJwKq4vg8FtGpn5K1Z3FG0MS2gnByfKYB6zHf1buMv94LAz0YwMWQbl
	 wQ3cepo1fdXqYtsU8yenj+cr5xOOysA1K5NzmTPbfRw+NGdPGSCQud8zsnlpfoOH5uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367134;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pjcjZimrg6LzYlfGAguP7IooBTfgQryNTSgr7dKvE8M=;
	b=1ivCXdb2hD/1MuaefL2e8/meyv9TxgaCb93htC2lznJuAiy22ea2gtY3npvJ7bVvh2qN
	 gW7QwZfJCm8dI34PY4Bl2oUmxX7aBFAmu8Y/phQmLu7MU8IW+6uteKKCSg7RJanlh1nE2
	 3DZ6naiYn+G7K1xOMD/bFYJJJz4oIiuEASwG0uKb4F9T2kQrjWygkKM1OvulQnC2EuDEl
	 1Bn9Rj8cNwcNo4iuRsAK44STNtKOiDrOAxbqs0IQoOycSMSRW8uJc2Y0S4hZFMW77ttJm
	 iPl7h5Rk+c60aEBPc4Ien5xljifDkaxAw3sg+Jg463NqdbwjRr9BY1KiXXZZipDFSnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YHp/xzy2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6F4606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 20:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHp/xzy2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8A2E1F00936;
	Tue, 15 Dec 2026 20:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367134;
	bh=pjcjZimrg6LzYlfGAguP7IooBTfgQryNTSgr7dKvE8M=;
	h=From:To:Cc:Subject:Date;
	b=YHp/xzy2jEgmzMetQis3kirzUMdamocfP2nhDQavActMLDAwQJXGohk+XAZ5Vzpwn
	 EcLLaLa//+kNaMCb6GTPIYBHyuukKJjLTFulObIKnjyLm9mLIbgugN/55aLn3LBSEM
	 xRrbUOka3VaIIhEllRp9Yxsz51wiaXSnH2lpmpEtMuh0xjLzYigMdqMSzFznKJYXPQ
	 IuMV8ZNB8WwDHztqB1J2Q0tT1jDScx7pf/bu4M3iZ9gKsQvgpJyh4uQDkhU8fvOtGi
	 8/F4fpYoNz2mApPuMk7COdPiuchPGOzJ+XiCHKbiT2TTmxrX6ruvYhaN85RTAZbb3U
	 J4hHscy85P4yw==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Ronnie Sahlberg <lsahlber@redhat.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH] ksmbd: register the netlink family last in module init
Date: Tue, 15 Dec 2026 15:38:52 -0500
Message-ID: <20261215203852.2196119-1-sashal@kernel.org>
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

ksmbd_server_init() registers the generic netlink family before it sets
up the global file table, the inode hash, the crypto contexts and the
request and connection release workqueues. A ksmbd.mountd started
before the module keeps retrying until the family shows up, and its
startup event can arrive while module init is still running, which
queues the work that starts the TCP listener.

If a later init step then fails, the unwind unregisters the family but
neither waits for that work nor stops the listener, and the module is
freed. The queued work, or the listener thread once a client connects,
then runs code of the freed module. With a later init step made to fail
by fault injection and a startup event sent during the load, the first
connection gives:

  Oops: int3: 0000 [#1] SMP KASAN NOPTI
  CPU: 1 UID: 0 PID: 2182 Comm: ksmbd-lo Not tainted 7.4.0-rc7-00014-g741be8d29b7e #1 PREEMPT(full)
  RIP: 0010:0xffffffffc0259147
  [...]
  Modules linked in: nls_ucs2_utils smb_compress [last unloaded: ksmbd]

A client that connects before init has finished can also have work
queued to the request or the connection release workqueue before it
exists.

Sending the startup event needs CAP_NET_ADMIN, or no privilege at all
when CONFIG_SMB_SERVER_CHECK_CAP_NET_ADMIN is disabled, and it has to
arrive while the module is being loaded. A built-in ksmbd is not
affected, as no daemon can run before the initcalls are done.

Register the family as the last step of init that can fail. The daemon
then cannot start the server before everything it uses is set up, and a
failed init has no running server to undo. The files procfs entry stays
last, as its creation does not fail init.

Found while reading the code around a lockdep report from slockdep.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
This applies on top of "ksmbd: create the files procfs entry after the
global file table"
(https://lore.kernel.org/r/20261215195158.1757554-1-sashal@kernel.org),
which changes the end of the same function.

 fs/smb/server/server.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 7db8ac011b179..67b5503654feb 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -709,13 +709,9 @@ static int __init ksmbd_server_init(void)
 	if (ret)
 		goto err_destroy_work_pools;
 
-	ret = ksmbd_ipc_init();
-	if (ret)
-		goto err_exit_file_cache;
-
 	ret = ksmbd_init_global_file_table();
 	if (ret)
-		goto err_ipc_release;
+		goto err_exit_file_cache;
 
 	ret = ksmbd_inode_hash_init();
 	if (ret)
@@ -733,11 +729,17 @@ static int __init ksmbd_server_init(void)
 	if (ret)
 		goto err_workqueue_destroy;
 
+	ret = ksmbd_ipc_init();
+	if (ret)
+		goto err_conn_wq_destroy;
+
 	if (create_proc_files())
 		pr_warn("Unable to create files procfs entry\n");
 
 	return 0;
 
+err_conn_wq_destroy:
+	ksmbd_conn_wq_destroy();
 err_workqueue_destroy:
 	ksmbd_workqueue_destroy();
 err_crypto_destroy:
@@ -746,8 +748,6 @@ static int __init ksmbd_server_init(void)
 	ksmbd_release_inode_hash();
 err_destroy_file_table:
 	ksmbd_free_global_file_table();
-err_ipc_release:
-	ksmbd_ipc_release();
 err_exit_file_cache:
 	ksmbd_exit_file_cache();
 err_destroy_work_pools:
-- 
2.53.0

