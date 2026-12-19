Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650044;
	b=QN0gGn+5/TIythQFSnk1YLl9KDJppk74td4wRxEXX/5Lxj2azkb5E6doviWohK8MSq3v
	 wc6Mx7Xxr+5ZeEMkaO7nWnGSdzkRpjTrPo72sGkYmgSatcngDzIgCuLzLHar0mDeyVTXc
	 w0Yy7rfaCqjVbK6YM4ADwoK4jXRVYADrYanNzi5V8Nu+Ga0gOFDxKKUr/IiR5GFdl1/dM
	 RYVJa8fJQuu3CiBdn2kD0OK25MjzvfuQ/jCo8VeaCgoOUsR5/w7PkogWwRX0JXTVB00RD
	 jZOu6hXMYQswYgmwvFAEiqtuUtQ5a9NZyg5zqth2EhYDel97odXKXiZDDldQ6Xs8l6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650044;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=fJhtrpkV8zm+f3B5baiGDIRRdSGalVxl7azu8Hoxrns=;
	b=YOfEqidcyuXRf8w9nl+JXycv6zg5j1xw9bauMOnbLDGZ9busODTLrTdj2wS+osuiJjom
	 laYavQm1SW4TQioeNWKB9Nor0VlQjBnx/y1aDqBuD5ZJZZ9ZKfknjiwhOPhngDxQHut5c
	 nLbCDNeteoZJVKp3YusfTzuJSI6jXFxsTbeiTJR5lrMrj1bHEJn1BH+te+FSJoCytWdor
	 lGiYsZ+dxZx/NYiQjQM4tAtKSaZ5yxW5CofDzP8XYDvHBWUwUvrCe8SYFglFKcE2Ls7xw
	 gtzX3tlOKmK0BH6MWJBwm19RDOrEGLiYqlXNEB7NC3KfuBTGR73mu302rgC7eLaQ7ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b="4+b/MskE";
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE44606A32D;
	Sat, 19 Dec 2026 03:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE44606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=4+b/MskE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=fJhtrpkV8zm+f3B5baiGDIRRdSGalVxl7azu8Hoxrns=; b=4+b/MskExMG8VBAQN2oXro5LZw
	pcPSm1LrZKxyfaWAMfmzgQ8YgRtm25lQeOH/obeMCwUbdMXprE/tOLzOYWjc6wXyeyU/Fi9jde+zM
	2lcjvcjJL+77pcmS32ApBzC5i95dQjObnJOqxmuMBISx53ukRe1Q8LqHaMjqtGL9IOt1wDLFrNl71
	VQXmXJctec3KWQsYKb8M1e3n3E5fM6SlOAl2WNqyxshomtrBUkPJg4HFS7z8WCTb9pQsF3dkbefIs
	5djBHXhyjwbDvjkIgCRxGV+JBA2KLB7t8VArZRMMpUKXglwvVwXG00LAIW/nHsN/UHEhUhIw9Ku8d
	QfUBX3Cw==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xektV-00000000x7o-3NSh;
	Sat, 19 Dec 2026 00:14:01 -0300
Message-ID: <2cc2d73f546aca78c6be0d29f642d10d@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Fredric Cover <fredric.cover.lkernel@gmail.com>, Namjae Jeon
 <linkinjeon@kernel.org>, Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam
 Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, Bharath SM
 <bharathsm@microsoft.com>, Steve French <stfrench@microsoft.com>
Cc: linux-cifs@vger.kernel.org, samba-technical@lists.samba.org,
 stable@vger.kernel.org, Fredric Cover <fredric.cover.lkernel@gmail.com>
Subject: Re: [PATCH] smb: client: release master_tlink last in cifs_umount()
In-Reply-To: <20261217-smb-umount-master-tlink-v1-1-316435693d18@gmail.com>
References: <20261217-smb-umount-master-tlink-v1-1-316435693d18@gmail.com>
Date: Sat, 19 Dec 2026 00:14:01 -0300
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Fredric Cover <fredric.cover.lkernel@gmail.com> writes:

> On multiuser DFS mounts, master_tcon holds the active references to the
> DFS root SMB sessions in master_tcon->dfs_ses_list, while
> master_tcon->ses->dfs_root_ses points to the root session without taking
> an extra reference. When another user accesses the mount,
> cifs_construct_tcon() creates a secondary session and tcon that inherit
> dfs_root_ses (likewise without taking a reference), keep dfs_ses_list
> empty, and queue tcon->dfs_cache_work.
>
> cifs_umount() drains cifs_sb->tlink_tree starting from rb_first(), which
> is ordered by tl_uid. When master_tlink->tl_uid is smaller than a
> secondary user's tl_uid (e.g. uid=0 vs uid=1000), master_tlink is put
> first. cifs_put_tcon(master_tcon) drops the last reference to the DFS
> root session via dfs_put_root_smb_sessions() and frees it while the
> secondary tcon and session are still active.
>
> This leaves a window where:
> - Reading /proc/fs/cifs/DebugData dereferences the freed
>   ses->dfs_root_ses->Suid before the secondary session is marked
>   SES_EXITING.
> - dfs_cache_refresh() -> refresh_tcon_referral() on the secondary tcon
>   can access the freed CIFS_DFS_ROOT_SES(ses) before cifs_put_tcon()
>   calls cancel_delayed_work_sync(&tcon->dfs_cache_work).
>
> On a KASAN-enabled kernel, polling /proc/fs/cifs/DebugData during umount
> of a multiuser DFS mount triggers:
>
>   BUG: KASAN: slab-use-after-free in cifs_debug_data_proc_show+0xc0c/0x2180
>   Read of size 8 at addr ffff888105d77090 by task a.out/31206
>   CPU: 2 UID: 1000 PID: 31206 Comm: a.out Tainted: G            E       7.4.0-rc7+ #33 PREEMPT(lazy)
>   Call Trace:
>    <TASK>
>    dump_stack_lvl+0x5e/0x80
>    print_address_description+0x77/0x200
>    print_report+0x58/0x70
>    kasan_report+0x117/0x150
>    cifs_debug_data_proc_show+0xc0c/0x2180
>    seq_read_iter+0x4cb/0xb90
>    proc_reg_read_iter+0x11c/0x200
>    vfs_read+0x5c7/0x770
>    ksys_read+0xbc/0x180
>    do_syscall_64+0xed/0x370
>    entry_SYSCALL_64_after_hwframe+0x76/0x7e
>    </TASK>
>
>   Allocated by task 31264:
>    kasan_save_track+0x3f/0x90
>    __kasan_kmalloc+0x93/0xb0
>    __kmalloc_cache_noprof+0x1c6/0x430
>    sesInfoAlloc+0x4c/0x280
>    cifs_get_smb_ses+0x2d4/0x1ba0
>    cifs_mount_get_session+0xc4/0x4b0
>    dfs_mount_share+0x1034/0x1960
>    cifs_mount+0x5c/0x9d0
>    cifs_smb3_do_mount+0x281/0x690
>    smb3_get_tree+0x177/0x310
>    vfs_get_tree+0x89/0x250
>    do_new_mount+0x1f4/0x590
>    __se_sys_mount+0x1d6/0x240
>
>   Freed by task 31312:
>    kasan_save_track+0x3f/0x90
>    kasan_save_free_info+0x46/0x50
>    __kasan_slab_free+0x70/0x90
>    kfree+0x181/0x410
>    __cifs_put_smb_ses+0x5ab/0xa30
>    cifs_put_tcon+0x413/0x8f0
>    cifs_umount+0x2d8/0x3b0
>    cifs_kill_sb+0x340/0x5d0
>    deactivate_locked_super+0xa1/0x150
>    cleanup_mnt+0x207/0x290
>
>   The buggy address is located 144 bytes inside of
>   freed 2048-byte region [ffff888105d77000, ffff888105d77800)
>
> Hold an extra reference to cifs_sb->master_tlink across the tlink_tree
> teardown loop in cifs_umount() and drop it afterward so master_tcon (and
> its dfs_ses_list) outlives all non-master tlinks/tcons.
> ...

Applied.
