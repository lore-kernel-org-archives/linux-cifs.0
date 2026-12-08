Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716518;
	b=mtS02i7qBHtV/9dbHP7MoRJWet5bvSFt0qcv4VhAvzKeSij8yHThK8N7/GOjSJDL+PEj
	 ++fpVL2t6vgmU0iweN0o6/J0ZW9RpfG367ctkF530sGliZim+4Z9KpYyQaFyXbJSR+kfL
	 i6+3Bz0Ajmgxcf4QpXeSSxxB6ocvtwMMpO0+zXbW5i4KKPAbwBCOKr1G140rSiJkpI2tA
	 Drx4AbEi5TVktK4/uPhi66am7bTA6fbyv0Og8TiCCsaewlxwySRoTRa0A7krj8PZOaYte
	 yeWzahAdTdCnHcQm/ryx8NwQ8y+6YTx35WdHjgqpRJCvU8DYKPplnuHlMjMSmGGeOlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716518;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=q5h/lM8tbHDmJqA11mpy7gfatnd4JHcVsiCo2vH9D4M=;
	b=aUBevharsvGZwZGQVaQt/StS/JUGxRjfhcJ2rqnIClLCb28+TsIzCb0cJZIjAYaVo9dI
	 OAJJAtHryyiLDBvlQdEUcovTkv2xxQTW+0KDfU4XDwqBwFF3R7UlMVYgZTZewM8r+ygIL
	 W9WHHQ5+cH85Pc8nh9yqNn5pCeTGjDyzFePl45vadvoCTsyHlTwt2vA51PsnB4k2aQC5T
	 Ug1YGHFDj71Sn/XbnkLW5jnjbj1uqZE/1YPYUQXMetkL45I2Grz/NIy7065d8Q4NI9Vqr
	 fOWoyDBZJePPTkP/+pIymbYP77y3yh9KsQ9MyqOT351pYMGrPhNlN/7+Uip5wq2GMXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=uZ5Y585z;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983EA606A31D;
	Tue,  8 Dec 2026 07:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 983EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=uZ5Y585z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=From:To:Date:Message-ID:CC;
	bh=q5h/lM8tbHDmJqA11mpy7gfatnd4JHcVsiCo2vH9D4M=; b=uZ5Y585zaMiPIaF8xulxH3nulM
	3ftHSsFS60LACcKQUs8lHTXnBDSof66L+xY+WwvGZk9lh2AV2j+RUmqSHJCS0cYrjlvzVGDjvRjD2
	HJPZ3gGN5sZvd4DIlB+QyTFlG9u3Qy8RykaWFHOJap5FS2lAt8LSN1TiMXzF7tRAgYeYJ2HUfMGz1
	bP45Asy9qCFfRdiKWgyn+Ba6J4BdxCvETTZUnWSY6Sf0L42AP9ZNcLrmJEGUfItmGKSNdKaE4113l
	Fx2Pz2GdMw9QWDHmEutYNNBEQjUaZaYAtmMJVjLa9JlUeEB0IS0UPxkSkCLiy8X0Rqg2Vg6r5dH3L
	pxyDwRWJfJka7tP2WcA1xTYyQSXI9UAFM5mfbqYzS/yGP+igphHHdRA1Y8DUsB+SIFYcaptcIXN1J
	a9X3az28LLRQHkECHGuoPxDAuIO6/LUuGNUM6DzyMzgktS4FtiwG0hli8tJ/l7VjdWy2s8uoT3Ydi
	JfW/ln+pHBuI4QQgIUvldvlj;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xaq2X-00000001Fex-2vIH;
	Tue, 08 Dec 2026 07:55:09 +0000
Message-ID: <22378fae-f7a9-4d02-95e2-caaffa19cf22@samba.org>
Date: Tue, 8 Dec 2026 08:55:09 +0100
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [syzbot] [cifs?] WARNING in smbdirect_connect_resolve_route
To: syzbot <syzbot+a4f08c77efbfa0013690@syzkaller.appspotmail.com>,
 linkinjeon@kernel.org, linux-cifs@vger.kernel.org,
 linux-kernel@vger.kernel.org, pc@manguebit.org,
 samba-technical@lists.samba.org, stfrench@microsoft.com,
 syzkaller-bugs@googlegroups.com, tom@talpey.com
References: <6b17a051.8e7d6985.3a952.01b4.GAE@google.com>
Content-Language: en-US
From: Stefan Metzmacher <metze@samba.org>
In-Reply-To: <6b17a051.8e7d6985.3a952.01b4.GAE@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

This is the same race as in
https://syzkaller.appspot.com/bug?extid=a989758ffc6f93223eb6
only the status check in smbdirect_connect_resolve_route() instead of
smbdirect_connect_rdma_event_handler() hit it.

It's fixed in ksmbd-for-next (and linux-next) by:

   28dc336f71fd ("smb: smbdirect: don't warn about a status changed by a concurrent teardown")

which orders the first_error written by the teardown before the
status change and lets __SMBDIRECT_CHECK_STATUS_FAILED() check
first_error again, if the status isn't the expected one, and the
re-armed idle timer from the analysis is fixed by:

   269dfb8b4eb0 ("smb: smbdirect: don't let INIT_[DELAYED_]WORK() undo a disable from the teardown")

#syz fix: smb: smbdirect: don't warn about a status changed by a concurrent teardown

Am 08.12.26 um 07:14 schrieb syzbot:
> Hello,
> 
> syzbot found the following issue on:
> 
> HEAD commit:    530b1298053f Merge tag 'trace-v7.4-rc5' of git://git.kerne..
> git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> console output: https://syzkaller.appspot.com/x/log.txt?x=12d2eeb5580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=8979a1c07b42ca5b
> dashboard link: https://syzkaller.appspot.com/bug?extid=a4f08c77efbfa0013690
> compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> 
> Unfortunately, I don't have any reproducer for this issue yet.
> 
> Downloadable assets:
> disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-530b1298.raw.xz
> vmlinux: https://storage.googleapis.com/syzbot-assets/c871d970ee4d/vmlinux-530b1298.xz
> kernel image: https://storage.googleapis.com/syzbot-assets/c5fc67776b2a/bzImage-530b1298.xz
> 
> The issue was bisected by AI to:
> 
> commit 1adb2dab9727c5beaaf253f67bf4fc2c54ae70e7
> Author: Stefan Metzmacher <metze@samba.org>
> Date:   Tue Nov 25 08:55:55 2025 +0000
> 
>      smb: smbdirect: introduce SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}()
> 
> reasoning:      https://syzkaller.appspot.com/ai_job?id=ec44776d-6ec7-44c8-af3e-9757261c05b6
> 
> AI-generated root cause summary:
> An unsynchronized race between RDMA CM event handling in
> smbdirect_connect_rdma_event_handler() and concurrent socket cleanup/teardown in
> __smbdirect_socket_schedule_cleanup() and smbdirect_socket_cleanup_work()
> corrupts status checks on struct smbdirect_socket. When a waiting thread is
> interrupted by a signal (-ERESTARTSYS) in
> smbdirect_connection_wait_for_connected(), cleanup sets sc->first_error and
> transitions sc->status to SMBDIRECT_SOCKET_DISCONNECTED without holding
> rdma_lock_handler(sc->rdma.cm_id). Concurrently,
> __SMBDIRECT_CHECK_STATUS_FAILED() in smbdirect_connect_resolve_route() reads
> sc->first_error as 0 and then observes sc->status ==
> SMBDIRECT_SOCKET_DISCONNECTED, triggering the unexpected-status WARN_ONCE.
> Moreover, smbdirect_socket_destroy() disables sc->idle.timer_work before taking
> rdma_lock_handler(), allowing concurrent smbdirect_connect_rdma_connect() to
> re-arm idle.timer_work via INIT_DELAYED_WORK() before sc is freed.
> 
> full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=a4f08c77efbfa0013690
> 
> IMPORTANT: if you fix the issue, please add the following tag to the commit:
> Reported-by: syzbot+a4f08c77efbfa0013690@syzkaller.appspotmail.com
> 
> The bisection result may be wrong.
> If you agree with it, please also add:
> Fixes: 1adb2dab9727 ("smb: smbdirect: introduce SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}()")
> 
> ------------[ cut here ]------------
> expected[RESOLVE_ROUTE_NEEDED] != DISCONNECTED first_error=-ERESTARTSYS local=127.0.0.1:41035 remote=127.0.0.1:5445
> WARNING: fs/smb/smbdirect/connect.c:113 at smbdirect_connect_resolve_route+0x842/0xc60 fs/smb/smbdirect/connect.c:113, CPU#0: kworker/u4:4/60
> Modules linked in:
> CPU: 0 UID: 0 PID: 60 Comm: kworker/u4:4 Not tainted syzkaller #0 PREEMPT(full)
> Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> Workqueue: rdma_cm cma_work_handler
> RIP: 0010:smbdirect_connect_resolve_route+0xa9b/0xc60 fs/smb/smbdirect/connect.c:113
> Code: 6c 5f 8c 48 8b 7c 24 08 43 0f b6 04 2e 84 c0 0f 85 37 01 00 00 49 63 4c 24 58 48 c7 c6 40 69 5f 8c 4c 8b 44 24 10 4c 8b 0c 24 <67> 48 0f b9 3a 4c 89 e7 48 c7 c6 00 58 5f 8c 31 d2 48 c7 c1 8e 8b
> RSP: 0018:ffffc90000b579b0 EFLAGS: 00010246
> RAX: 0000000000000000 RBX: 1ffff11008738000 RCX: fffffffffffffe00
> RDX: ffffffff8c5f6be0 RSI: ffffffff8c5f6940 RDI: ffffffff91c60880
> RBP: 0000000000000011 R08: ffff888041f4f020 R09: ffff888041f4f0a0
> R10: 0000000000000012 R11: 0000000000000000 R12: ffff8880439c0000
> R13: dffffc0000000000 R14: 1ffff1100873800b R15: ffff8880439c0058
> FS:  0000000000000000(0000) GS:ffff88808a9e0000(0000) knlGS:0000000000000000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 0000200000008000 CR3: 00000000141f1000 CR4: 0000000000352ef0
> Call Trace:
>   <TASK>
>   smbdirect_connect_rdma_event_handler+0xa0d/0x27a0 fs/smb/smbdirect/connect.c:311
>   cma_cm_event_handler+0xac/0x2c0 drivers/infiniband/core/cma.c:2181
>   cma_work_handler+0x274/0x520 drivers/infiniband/core/cma.c:3040
>   process_one_work kernel/workqueue.c:3507 [inline]
>   process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3590
>   worker_thread+0xa47/0xfb0 kernel/workqueue.c:3671
>   kthread+0x38b/0x480 kernel/kthread.c:436
>   ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
>   ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
>   </TASK>
> ----------------
> Code disassembly (best guess):
>     0:	6c                   	insb   (%dx),%es:(%rdi)
>     1:	5f                   	pop    %rdi
>     2:	8c 48 8b             	mov    %cs,-0x75(%rax)
>     5:	7c 24                	jl     0x2b
>     7:	08 43 0f             	or     %al,0xf(%rbx)
>     a:	b6 04                	mov    $0x4,%dh
>     c:	2e 84 c0             	cs test %al,%al
>     f:	0f 85 37 01 00 00    	jne    0x14c
>    15:	49 63 4c 24 58       	movslq 0x58(%r12),%rcx
>    1a:	48 c7 c6 40 69 5f 8c 	mov    $0xffffffff8c5f6940,%rsi
>    21:	4c 8b 44 24 10       	mov    0x10(%rsp),%r8
>    26:	4c 8b 0c 24          	mov    (%rsp),%r9
> * 2a:	67 48 0f b9 3a       	ud1    (%edx),%rdi <-- trapping instruction
>    2f:	4c 89 e7             	mov    %r12,%rdi
>    32:	48 c7 c6 00 58 5f 8c 	mov    $0xffffffff8c5f5800,%rsi
>    39:	31 d2                	xor    %edx,%edx
>    3b:	48                   	rex.W
>    3c:	c7                   	.byte 0xc7
>    3d:	c1                   	.byte 0xc1
>    3e:	8e                   	.byte 0x8e
>    3f:	8b                   	.byte 0x8b
> 
> 
> ---
> This report is generated by a bot. It may contain errors.
> See https://goo.gl/tpsmEJ for more information about syzbot.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
> 
> syzbot will keep track of this issue. See:
> https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
> For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection
> 
> If the report is already addressed, let syzbot know by replying with:
> #syz fix: exact-commit-title
> 
> If you want to overwrite report's subsystems, reply with:
> #syz set subsystems: new-subsystem
> (See the list of subsystem names on the web dashboard)
> 
> If the report is a duplicate of another one, reply with:
> #syz dup: exact-subject-of-another-report
> 
> If you want to undo deduplication, reply with:
> #syz undup

