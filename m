Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534125;
	b=LPYdJHku4OMTUGTMkmAVS15iUuHur8Ren+9joZZoc2x7DWO/RzDZzmpYMFWWpGyN1TbC
	 9NDJzvsReBComrPJMApyH4ytpp7RULDQWX+iRBUwVCeqdpiPESVMRzzv5KqQkc6Tdu56Y
	 8Swyoo79sfRnTqF29x62lNipu1RENHesOThO5ttuknN3rVXCiKddXulfj8wvr8+NgFzcy
	 ivc/vhX6RxNrpiFSmjr7fKeQnBCSr6KX2X+VoOTOS6LENQC0YF39e4Fg63nZApCSn/uki
	 C0iwOG2YHSUgdG4SMFJ+BvXbouD88DZ5I90bMX0HQ77fKi3ShfLGQidc1xnfl6E6tNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=xgLPfQ1bXpDHUHEr3M0pWYi4t4pEVgtKGVSQHyMYTgE=;
	b=mRsB7NVQ8lw2q0V7Ch9Io9fH0w1/9OJvm1I0c242aCyDwX0+kDAgl+q7lEpIHdVgOnFf
	 7jcb5JN7v7BaZTZvNYYQf4x5oVJah48NMCkjMx763Hs3yPT/pEYl1LSTdT/wo+Wnz/lj+
	 G8jdNRuQifbkLcX8YzMtkzJbEhbtL6eqa9C5TaKuKVG5nJndmBSkdSGOiWO0uQycfoImo
	 VZ1Hv69q3BbVgoNUlyTaK/nE2A+l9qMDzspS4Qlg+z+ut99wBWbrofM39kjPfJA9LYPlW
	 O3bFLAE7yxSN98IqjKsksRexqtBl2w4fLLZyvGYZVELhYjGnRofv4vlweMcCvdonv3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5DR7rzY;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCA37606A329
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 19:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCA37606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5DR7rzY
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04bea9a93so9129095ad.3
        for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 11:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534124; x=1798138924; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xgLPfQ1bXpDHUHEr3M0pWYi4t4pEVgtKGVSQHyMYTgE=;
        b=c5DR7rzY3PfBd7pqPdBjhF2me/Yvba6RhfVn/T74yaCrUzVybArkT9bvKgmvTPZ/Z/
         6Qo4kG5yTWv9uTEZg9NDv+bd602nzX2SJ+JSSf3rQ9+T+BIafvwB3OvL+i+7Y+S8FTx9
         FM/8T4jq/+GGjGGgOuYQ418PLnhecqaXCqwItQCQyR0OAAAuSIduSXzSH+6HEKrivXVG
         IeqPqGoO3JcDyBDfZ324ie1l4oObA3F9JOfnb0UwtnQdAbXsJ42/npJJefXq6ENbVQYz
         MeJEeRRP6PFqn2SGlHXaYagQF2yOgqc3No1yOz4TiMEHpay97DPGXWqLOeaSJ3miHslu
         G+Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534124; x=1798138924;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xgLPfQ1bXpDHUHEr3M0pWYi4t4pEVgtKGVSQHyMYTgE=;
        b=ZvUtVS3xPSymga3Y9h4ygGFWhH1PFe/Ngb0oNPSwat76hWLSJM8TWS7GcypdB3Qg+m
         lJKkBRzLeB0KHRBW4/un3FF6RTUUv70wSijzYkRrALyPwlTuoq1Uc+SAwUC38ycJZnaj
         P6IbMkwE42X/HztZSVQliHTr5eJwQWc1MY32LSU4w4SPC2JFRa9iYuY68Nwne5NO5vXS
         AtCuofIyMZfuYvS69yNFashM3SrWgJ24mtTTT8410AUV1fH04IaOL/FEjeau57V6xe/O
         23WJO+0LmhfJhLSNQtiEfgXk3CShbaKngBiJEIUQ3Mlp3Rcy3kSl+W2on2aHs7UsqMU/
         4fGA==
X-Gm-Message-State: AB4q+uEDmtuMD48fCPvcvCd0WDN+Fa/T3KKGewmwL43D3G44pCqiLEH5
	8Oj+yjIGbtRZmgszUhEuYCDK5Wkfcbzg5oTurfJMX96c8O1kuenM3+nNQrVkyw==
X-Gm-Gg: AZFdTZfAZXojLYBzVzQVfrMU+Nf0fQmRF1CX5fIXBdtMT0Mdyb2LqTVkNpWNoR2Eads
	YYfEQEJoP106gMkP8DwrjqU5kCALKDUZF04W4SHE7pNgMcnY92SjJ7wwqJ3MielQdx6xzqtN68J
	j90zVlAcA6FJ8uTg4Qc7w48k68u3fwUdSu3jDyLyjWe7IuXjwc7bf1ZuG95pk2FQUxmJOVyVbBU
	RoaRuOBN3ZrON8xCAacXAaTEnZ7hGB+vZKcnPfZe8dhXKybtlW6QDPVRr7iTF+C7e5Zxk7oBqGt
	ASnT31bbCPTLOfivdk+hT0cNEuyKFHxAv+7OdvmMWHuDQQJD+huJqh0p+ThnfQQCiiWRmcqJgtc
	40YyU3cJOk/XmsjXGB81g1dTGqONqsGRNbPsVQ+zQjcAylCp//o5eM5mJIn/IQYYDwDKcZxo0OR
	FOZn39B3bOWlUnHBBtJcmtCgt1KcZtSNt/IZh4JWRoc90Ex/P9hUk4pzODAN/AjOPSSe9U06Qem
	mb0TZQYExWCeI+/i/Orf6Pw70VcmZrfXxug8jfBwRXHsEZ8aV9NAZRm4O/9+FNn8oYzcq6SwB+Z
	sM63uEu+Q1KxZR8dwB3GlEY2lp2fvnv+2muDSTijWbMeg9rqk/CfiVfYJEveM96FD27+ug==
X-Received: by 2002:a17:902:fc48:b0:2ef:e28e:8f15 with SMTP id d9443c01a7336-2f548feee36mr27415715ad.53.1797534123826;
        Thu, 17 Dec 2026 11:02:03 -0800 (PST)
Received: from [127.0.1.1] ([2605:59c1:24d:4d00:f2d4:e2ff:feeb:feb0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b20sm84630615ad.20.2026.12.17.11.02.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:02:03 -0800 (PST)
From: Fredric Cover <fredric.cover.lkernel@gmail.com>
Date: Thu, 17 Dec 2026 19:01:45 +0000
Subject: [PATCH] smb: client: release master_tlink last in cifs_umount()
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-smb-umount-master-tlink-v1-1-316435693d18@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqEMAxA0atI1hOwrSjOVWQWGY0anFZp6iCId
 7e4fIv/T1COwgrv4oTIf1FZQ4Z5FdDPFCZGGbLBlrY21jSo/ou7X/eQ0JMmjph+EhYkotGVVet
 a10Out8ijHM+5+1zXDdh4/p1pAAAA
X-Change-ID: 20261217-smb-umount-master-tlink-aaaf3049393c
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>, 
 Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
 Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
 Bharath SM <bharathsm@microsoft.com>, Steve French <stfrench@microsoft.com>
Cc: linux-cifs@vger.kernel.org, samba-technical@lists.samba.org, 
 stable@vger.kernel.org, Fredric Cover <fredric.cover.lkernel@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797534123; l=4633;
 i=fredric.cover.lkernel@gmail.com; s=20261217; h=from:subject:message-id;
 bh=1xe1LjwzruhzbAMJEWm4WBnDdlpxjUJzlNgVoKQ+fDo=;
 b=qZvMtNipBmfpHPX/xE+09Y/HuEim9bBrGUnCOLgNbHOXg9SbJatrn6f73qGbQsFi5p7fLUfUY
 n9xnxfabykTDSlcvW7uqDvDsuy3xqvHVlE5lEbi87A+UeXM6KZnXcj3
X-Developer-Key: i=fredric.cover.lkernel@gmail.com; a=ed25519;
 pk=ZaOSvRT6fMSujr7Ur4hrZb97gKtw1EiJZSUANrESqrQ=

On multiuser DFS mounts, master_tcon holds the active references to the
DFS root SMB sessions in master_tcon->dfs_ses_list, while
master_tcon->ses->dfs_root_ses points to the root session without taking
an extra reference. When another user accesses the mount,
cifs_construct_tcon() creates a secondary session and tcon that inherit
dfs_root_ses (likewise without taking a reference), keep dfs_ses_list
empty, and queue tcon->dfs_cache_work.

cifs_umount() drains cifs_sb->tlink_tree starting from rb_first(), which
is ordered by tl_uid. When master_tlink->tl_uid is smaller than a
secondary user's tl_uid (e.g. uid=0 vs uid=1000), master_tlink is put
first. cifs_put_tcon(master_tcon) drops the last reference to the DFS
root session via dfs_put_root_smb_sessions() and frees it while the
secondary tcon and session are still active.

This leaves a window where:
- Reading /proc/fs/cifs/DebugData dereferences the freed
  ses->dfs_root_ses->Suid before the secondary session is marked
  SES_EXITING.
- dfs_cache_refresh() -> refresh_tcon_referral() on the secondary tcon
  can access the freed CIFS_DFS_ROOT_SES(ses) before cifs_put_tcon()
  calls cancel_delayed_work_sync(&tcon->dfs_cache_work).

On a KASAN-enabled kernel, polling /proc/fs/cifs/DebugData during umount
of a multiuser DFS mount triggers:

  BUG: KASAN: slab-use-after-free in cifs_debug_data_proc_show+0xc0c/0x2180
  Read of size 8 at addr ffff888105d77090 by task a.out/31206
  CPU: 2 UID: 1000 PID: 31206 Comm: a.out Tainted: G            E       7.4.0-rc7+ #33 PREEMPT(lazy)
  Call Trace:
   <TASK>
   dump_stack_lvl+0x5e/0x80
   print_address_description+0x77/0x200
   print_report+0x58/0x70
   kasan_report+0x117/0x150
   cifs_debug_data_proc_show+0xc0c/0x2180
   seq_read_iter+0x4cb/0xb90
   proc_reg_read_iter+0x11c/0x200
   vfs_read+0x5c7/0x770
   ksys_read+0xbc/0x180
   do_syscall_64+0xed/0x370
   entry_SYSCALL_64_after_hwframe+0x76/0x7e
   </TASK>

  Allocated by task 31264:
   kasan_save_track+0x3f/0x90
   __kasan_kmalloc+0x93/0xb0
   __kmalloc_cache_noprof+0x1c6/0x430
   sesInfoAlloc+0x4c/0x280
   cifs_get_smb_ses+0x2d4/0x1ba0
   cifs_mount_get_session+0xc4/0x4b0
   dfs_mount_share+0x1034/0x1960
   cifs_mount+0x5c/0x9d0
   cifs_smb3_do_mount+0x281/0x690
   smb3_get_tree+0x177/0x310
   vfs_get_tree+0x89/0x250
   do_new_mount+0x1f4/0x590
   __se_sys_mount+0x1d6/0x240

  Freed by task 31312:
   kasan_save_track+0x3f/0x90
   kasan_save_free_info+0x46/0x50
   __kasan_slab_free+0x70/0x90
   kfree+0x181/0x410
   __cifs_put_smb_ses+0x5ab/0xa30
   cifs_put_tcon+0x413/0x8f0
   cifs_umount+0x2d8/0x3b0
   cifs_kill_sb+0x340/0x5d0
   deactivate_locked_super+0xa1/0x150
   cleanup_mnt+0x207/0x290

  The buggy address is located 144 bytes inside of
  freed 2048-byte region [ffff888105d77000, ffff888105d77800)

Hold an extra reference to cifs_sb->master_tlink across the tlink_tree
teardown loop in cifs_umount() and drop it afterward so master_tcon (and
its dfs_ses_list) outlives all non-master tlinks/tcons.

Fixes: 4f42a8b54b5c ("smb: client: fix DFS interlink failover")
Cc: stable@vger.kernel.org
Signed-off-by: Fredric Cover <fredric.cover.lkernel@gmail.com>
---
 fs/smb/client/connect.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 064b70bf1fdf..4348b8ed1d93 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -4067,10 +4067,20 @@ cifs_umount(struct cifs_sb_info *cifs_sb)
 	struct rb_root *root = &cifs_sb->tlink_tree;
 	struct rb_node *node;
 	struct tcon_link *tlink;
+	struct tcon_link *master_tlink;
 	struct cifs_tcon *tcon = NULL;
 
 	cancel_delayed_work_sync(&cifs_sb->prune_tlinks);
 
+	/*
+	 * Pin master_tlink across the loop so master_tcon is put last.
+	 * On multiuser DFS mounts, secondary sessions reference
+	 * master_tcon->ses->dfs_root_ses without a refcount while
+	 * master_tcon->dfs_ses_list holds the references to those root
+	 * sessions.
+	 */
+	master_tlink = cifs_get_tlink(cifs_sb->master_tlink);
+
 	if (cifs_sb->master_tlink) {
 		tcon = cifs_sb->master_tlink->tl_tcon;
 		if (tcon) {
@@ -4092,6 +4102,8 @@ cifs_umount(struct cifs_sb_info *cifs_sb)
 	}
 	spin_unlock(&cifs_sb->tlink_tree_lock);
 
+	cifs_put_tlink(master_tlink);
+
 	kfree(cifs_sb->prepath);
 	call_rcu(&cifs_sb->rcu, delayed_free);
 }

---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261217-smb-umount-master-tlink-aaaf3049393c

Best regards,
-- 
Fredric Cover <fredric.cover.lkernel@gmail.com>

