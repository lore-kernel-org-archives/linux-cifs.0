Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364320;
	b=ERwaC74gPQoT6X3pEJar39g0qIu80S/C9Co2K8QfJHAMkFZwYQaBPwjgdnxW2JfCV8AK
	 CmFDvMzDC3WUIg6C1yZuDi0PN13G+StJ2Qm/Vyf/q9jPLl534aP2XhRGY/okyK43mpNF8
	 6+fma4KOIcyo175jsrsWxidEtNKIlXs6/U6RojbHpJhp50Ne6zSiztKe89yOYb2MGj/jR
	 m60EsWkkUIh4weNE2CA+DhuUJ2J72ki7YBl5+Me4gejUzjax3yJbLSpn89UbraUL0o1iX
	 L1w3WwdQXje9bm3X64PHSO+xR5UCjmVNCm1yRBZrdVulRvJ5KkXEGnMQuLtwbkExEyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364320;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0OhBEWuTZYHmVbJ+196RRM6xerXirGHqXiFd2wjrnzs=;
	b=RTnQzBVT+y3kECa7Utt8QNUppRFrisZgA+epqhS9XHzeXVh4f8F6ipk3gC+LoeT3uTX/
	 HnaDqYsJhBhc9scUnB7hC2n9SiTEVM2J8zu4URvyfHFPIaVVKABQhEgYJAWcu2K5/xTc7
	 BXcrqUo6MwrA3NRgCHYzj08DMeRqlj3Ebae2YXCVfAWKD6XFxnoJuE9fGB8X7JciBJ7b8
	 ZuwqO0OJFqppkJ7bCN/XmhNYRF6omfrZaYmwC0bnRBniTgrt5xVuSZ2L6fgCQnofeJpfu
	 4O/koDrDKjmsmu+fjU5qxIEHaZh+lTflWiME3mjDhTK/srL3X8KgJGv3ePszdb21kgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTuEKFgp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A292A606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 19:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTuEKFgp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F5651F00936;
	Tue, 15 Dec 2026 19:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364320;
	bh=0OhBEWuTZYHmVbJ+196RRM6xerXirGHqXiFd2wjrnzs=;
	h=From:To:Cc:Subject:Date;
	b=CTuEKFgpczfBsjW6RgsSG301WsrEHP36EvaCPlLq1Uzc4j7KXda9kZtqCYqFaLbDi
	 OkzpVqdaidFVvAKZaEzTOfpXJox5CPludzQ9Tj8Z06eSvXRO72uNaTMXyaNTi07H48
	 /P4PAjwswOqbQFvJnAkQ3ypdMRE2H5TkPRBobUj+Mrd5XNXMvydUgwPC0SSzhNDgGI
	 wNRYURJcHK6GzAuG+d+fOW9ucOTB8UQmroE/h6cjRcLOtk/5TN6ckvKG1QPK66ibhA
	 nIoTFpi3MN9Hq19ISd+99+HZWE7KtNfV7OBgFfmzYm1u51Fvny9+iglGF8bN1wJmaf
	 qO3PzdRAKBvvA==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Bahubali B Gumaji <bahubali.bg@samsung.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Sang-Soo Lee <constant.lee@samsung.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH] ksmbd: create the files procfs entry after the global file table
Date: Tue, 15 Dec 2026 14:51:58 -0500
Message-ID: <20261215195158.1757554-1-sashal@kernel.org>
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

/proc/fs/ksmbd/files can be read while the global file table it walks
is not set up or already freed, during module load and on its failure
paths. proc_show_files() then takes an uninitialised global_ft.lock and
walks a NULL global_ft.idr, which oopses, or a freed one, which is a
use-after-free.

ksmbd_init_global_file_table() creates the entry before it allocates
global_ft.idr and initialises global_ft.lock. If that allocation fails,
the entry stays readable with a NULL idr until ksmbd_server_init()
reaches ksmbd_proc_cleanup(). If a later step of ksmbd_server_init()
fails, the unwind frees global_ft.idr with
ksmbd_free_global_file_table() and only then removes the proc tree, so
a read in between uses the freed idr.

Reading the file in a loop while ksmbd.ko is loaded and unloaded hits
the first window within a few hundred loads:

  BUG: rwlock bad magic on CPU#2, reader/271, ffffffffc007a240
  Oops: general protection fault, probably for non-canonical address 0xdffffc000000000a: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000050-0x0000000000000057]
  RIP: 0010:idr_get_next_ul+0x8f/0x340
  Call Trace:
   <TASK>
   idr_get_next+0x90/0x140
   proc_show_files+0x447/0x910 [ksmbd]
   seq_read_iter+0x2e4/0x1280
   proc_reg_read_iter+0x1ba/0x330
   vfs_read+0x6e9/0xb20
   ksys_read+0x111/0x250
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

With a later init step made to fail by fault injection, the same reader
gets:

  BUG: KASAN: slab-use-after-free in idr_get_next_ul+0x244/0x340
  Read of size 4 at addr ffff888107a3a6d0 by task reader/1900
  Call Trace:
   idr_get_next_ul+0x244/0x340
   idr_get_next+0x90/0x140
   proc_show_files+0x447/0x910 [ksmbd]
  [...]
  Freed by task 1914:
   kfree+0x1d8/0x5b0
   ksmbd_free_global_file_table+0x145/0x1a0 [ksmbd]
   ksmbd_server_init+0x17b/0xf50 [ksmbd]
   do_init_module+0x2b6/0x800

Create the entry at the end of ksmbd_server_init(), once every step
has succeeded. No failure path then runs while it exists, and module
exit already removes the proc tree before it frees the table.

Found while reading the code around a lockdep report from slockdep.

Fixes: b38f99c1217a ("ksmbd: add procfs interface for runtime monitoring and statistics")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
This applies on top of "ksmbd: give global_ft.lock its own lockdep class"
(https://lore.kernel.org/r/20261215184623.1475736-1-sashal@kernel.org),
which changes the same function.

 fs/smb/server/server.c    | 3 +++
 fs/smb/server/vfs_cache.c | 6 ++----
 fs/smb/server/vfs_cache.h | 1 +
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 064f99427ca6f..7db8ac011b179 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -733,6 +733,9 @@ static int __init ksmbd_server_init(void)
 	if (ret)
 		goto err_workqueue_destroy;
 
+	if (create_proc_files())
+		pr_warn("Unable to create files procfs entry\n");
+
 	return 0;
 
 err_workqueue_destroy:
diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index 257098d99c273..ed0f4678a0de9 100644
--- a/fs/smb/server/vfs_cache.c
+++ b/fs/smb/server/vfs_cache.c
@@ -254,14 +254,14 @@ static int proc_show_files(struct seq_file *m, void *v)
 	return 0;
 }
 
-static int create_proc_files(void)
+int create_proc_files(void)
 {
 	if (!ksmbd_proc_create("files", proc_show_files, NULL))
 		return -ENOMEM;
 	return 0;
 }
 #else
-static int create_proc_files(void) { return 0; }
+int create_proc_files(void) { return 0; }
 #endif
 
 static bool durable_scavenger_running;
@@ -2116,8 +2116,6 @@ int ksmbd_init_global_file_table(void)
 
 	INIT_DELAYED_WORK(&oplock_break_timer_work, ksmbd_oplock_break_timer);
 	oplock_break_timer_pending = false;
-	if (create_proc_files())
-		pr_warn("Unable to create files procfs entry\n");
 	ret = ksmbd_init_file_table(&global_ft);
 	if (ret)
 		return ret;
diff --git a/fs/smb/server/vfs_cache.h b/fs/smb/server/vfs_cache.h
index 57c81287efe63..5fd04d6f30424 100644
--- a/fs/smb/server/vfs_cache.h
+++ b/fs/smb/server/vfs_cache.h
@@ -247,6 +247,7 @@ void ksmbd_wake_session_blocked_works(struct ksmbd_session *sess);
 int ksmbd_close_inode_fds(struct ksmbd_work *work, struct inode *inode);
 int ksmbd_init_global_file_table(void);
 void ksmbd_free_global_file_table(void);
+int create_proc_files(void);
 void ksmbd_schedule_oplock_break_timer(unsigned long timeout);
 void ksmbd_set_fd_limit(unsigned long limit);
 int ksmbd_update_fstate(struct ksmbd_file_table *ft, struct ksmbd_file *fp,
-- 
2.53.0

