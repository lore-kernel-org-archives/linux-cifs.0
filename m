Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710482;
	b=zFQqVBy7RBLMMPUD6A4FYfp04gMYy8QUoxL+vGh8x7h+BVVAor6Y86zvOojMncdzUE8m
	 NH8r3uBW3vkfHmlC66Mr49MclJLZkB3w5bnmMfINGCmuM4O3pTm98yFjb2SateKzm/eu8
	 LUJZVVEr+wY3OBkzbg1mFWxMauvIWLloPK+SUnPj31k92Sj2tvzvuCnPMSep5uRyex9lt
	 yd1w2JXHanpVovqBVWZ+xhczxr0Nst9uAZY+JkqMOHffE5Eb1uibiiSWZ1b2zX0Vz4oJI
	 azq9kSlrQDSv79RhLfgs/KfjKS5YVeM8Hfh6vIZiRSH0ROQmFyz7LHkaum6iiKLQxLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710482;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=73oy/sAQtBtIEOQq2ZM3BDmEUxI3UVX4xdJjOKPdn4s=;
	b=RJTorQy+7qm2hYOc5zEAzZPGPaFglCcoByPeXVjjS+k8lJK+D4VIyv1D93ZQpM/vkgbU
	 7y6WHO5Nq0Gvyt2cyR3sKMyHPWkk+7cwUC4Sd/L34JlXYjprRGswLRZEqYXkp5edgOHTU
	 3WmlZDeQZvzV5bXHZJ9PhE2YibxP6+wHve967lmyu9kGQEy6wp8Dzw6QKe9peooeTXkDV
	 royrqN8Y9bPviYLivWxoPHM8gkMiM+QW3vbnD2O843QEGLYCbc4SSsrbpqPYwGGLSd64i
	 hUZr4DB2+q9H0Ka96u5nJdpLpbc524uw5OhsrRD+u1R7mtgRLRBWMitfdTUvzQngbDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300D0606A32D
	for <linux-cifs@vger.kernel.org>; Tue,  8 Dec 2026 06:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300D0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-862a5ac28e9so1889033a34.1
        for <linux-cifs@vger.kernel.org>; Mon, 07 Dec 2026 22:14:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710481; x=1797315281;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=73oy/sAQtBtIEOQq2ZM3BDmEUxI3UVX4xdJjOKPdn4s=;
        b=vf2MSzRmyr3SW8RyBZmZZuqdEgRGzFzyVIFhc4eOoneH5L3GbGCqNrDLd0dvAECUMI
         NgTF2k2xDOtZ12JW+7aE5xVZlC4PtZNI1SUvS35R4Uj1CBMadsVGefHHuU+vxxzoAXFh
         DyOcCMY8E3KmRIfPfyPjmNasXp6v1SXacfHbg6gsZ5hbg4qMMvXmpJad61pR+zzxukbx
         AjbvSkIGyT46+Z3Nx4GD8FKnayZbpmz9jfZGp84vBoLKrylLn4a9LGCKSk5cCTERoyn8
         hh7hZJJS4W21mcy5sLt/TXeyTGlaFFOZQn1iovbBNslj7xqj5QX7F1UOUNjGrkRp+8+A
         22RQ==
X-Forwarded-Encrypted: i=1; AL+hErEJBZv3yRBUUYOcKlRu9J6HJMYE+OJ5zPLBJi0AXS4rlXRuY5UB5tkBfk5zlkLX+B+rtvLBmhu1Fob5@vger.kernel.org
X-Gm-Message-State: APuU4Z8f7YLnmcjVk9krq9Ozn3F1XliWrcEnZvLM/d9eGNvsnRsbvKbv
	QzujTqrrywH65JLs3dEMBgM/W9fY364pItyF8gXfU0f9VxAx9k3zYVUIIqwt3xF4hlVbGAjn+G4
	jUqAAjIw9DWOvQVHEh/zJ0oLcFFcRGn6pZyZb4KjkW/zTfSahxJde5JilcqY=
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1391:b0:71b:8958:1373 with SMTP id
 006d021491bc7-71bf18d2a8fmr11070078eaf.0.1796710481145; Mon, 07 Dec 2026
 22:14:41 -0800 (PST)
Date: Mon, 07 Dec 2026 22:14:41 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b17a051.8e7d6985.3a952.01b4.GAE@google.com>
Subject: [syzbot] [cifs?] WARNING in smbdirect_connect_resolve_route
From: syzbot <syzbot+a4f08c77efbfa0013690@syzkaller.appspotmail.com>
To: linkinjeon@kernel.org, linux-cifs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, metze@samba.org, pc@manguebit.org, 
	samba-technical@lists.samba.org, stfrench@microsoft.com, 
	syzkaller-bugs@googlegroups.com, tom@talpey.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    530b1298053f Merge tag 'trace-v7.4-rc5' of git://git.kerne..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
console output: https://syzkaller.appspot.com/x/log.txt?x=12d2eeb5580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=8979a1c07b42ca5b
dashboard link: https://syzkaller.appspot.com/bug?extid=a4f08c77efbfa0013690
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-530b1298.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/c871d970ee4d/vmlinux-530b1298.xz
kernel image: https://storage.googleapis.com/syzbot-assets/c5fc67776b2a/bzImage-530b1298.xz

The issue was bisected by AI to:

commit 1adb2dab9727c5beaaf253f67bf4fc2c54ae70e7
Author: Stefan Metzmacher <metze@samba.org>
Date:   Tue Nov 25 08:55:55 2025 +0000

    smb: smbdirect: introduce SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}()

reasoning:      https://syzkaller.appspot.com/ai_job?id=ec44776d-6ec7-44c8-af3e-9757261c05b6

AI-generated root cause summary:
An unsynchronized race between RDMA CM event handling in
smbdirect_connect_rdma_event_handler() and concurrent socket cleanup/teardown in
__smbdirect_socket_schedule_cleanup() and smbdirect_socket_cleanup_work()
corrupts status checks on struct smbdirect_socket. When a waiting thread is
interrupted by a signal (-ERESTARTSYS) in
smbdirect_connection_wait_for_connected(), cleanup sets sc->first_error and
transitions sc->status to SMBDIRECT_SOCKET_DISCONNECTED without holding
rdma_lock_handler(sc->rdma.cm_id). Concurrently,
__SMBDIRECT_CHECK_STATUS_FAILED() in smbdirect_connect_resolve_route() reads
sc->first_error as 0 and then observes sc->status ==
SMBDIRECT_SOCKET_DISCONNECTED, triggering the unexpected-status WARN_ONCE.
Moreover, smbdirect_socket_destroy() disables sc->idle.timer_work before taking
rdma_lock_handler(), allowing concurrent smbdirect_connect_rdma_connect() to
re-arm idle.timer_work via INIT_DELAYED_WORK() before sc is freed.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=a4f08c77efbfa0013690

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+a4f08c77efbfa0013690@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 1adb2dab9727 ("smb: smbdirect: introduce SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}()")

------------[ cut here ]------------
expected[RESOLVE_ROUTE_NEEDED] != DISCONNECTED first_error=-ERESTARTSYS local=127.0.0.1:41035 remote=127.0.0.1:5445
WARNING: fs/smb/smbdirect/connect.c:113 at smbdirect_connect_resolve_route+0x842/0xc60 fs/smb/smbdirect/connect.c:113, CPU#0: kworker/u4:4/60
Modules linked in:
CPU: 0 UID: 0 PID: 60 Comm: kworker/u4:4 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Workqueue: rdma_cm cma_work_handler
RIP: 0010:smbdirect_connect_resolve_route+0xa9b/0xc60 fs/smb/smbdirect/connect.c:113
Code: 6c 5f 8c 48 8b 7c 24 08 43 0f b6 04 2e 84 c0 0f 85 37 01 00 00 49 63 4c 24 58 48 c7 c6 40 69 5f 8c 4c 8b 44 24 10 4c 8b 0c 24 <67> 48 0f b9 3a 4c 89 e7 48 c7 c6 00 58 5f 8c 31 d2 48 c7 c1 8e 8b
RSP: 0018:ffffc90000b579b0 EFLAGS: 00010246
RAX: 0000000000000000 RBX: 1ffff11008738000 RCX: fffffffffffffe00
RDX: ffffffff8c5f6be0 RSI: ffffffff8c5f6940 RDI: ffffffff91c60880
RBP: 0000000000000011 R08: ffff888041f4f020 R09: ffff888041f4f0a0
R10: 0000000000000012 R11: 0000000000000000 R12: ffff8880439c0000
R13: dffffc0000000000 R14: 1ffff1100873800b R15: ffff8880439c0058
FS:  0000000000000000(0000) GS:ffff88808a9e0000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 0000200000008000 CR3: 00000000141f1000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 smbdirect_connect_rdma_event_handler+0xa0d/0x27a0 fs/smb/smbdirect/connect.c:311
 cma_cm_event_handler+0xac/0x2c0 drivers/infiniband/core/cma.c:2181
 cma_work_handler+0x274/0x520 drivers/infiniband/core/cma.c:3040
 process_one_work kernel/workqueue.c:3507 [inline]
 process_scheduled_works+0xc5d/0x1650 kernel/workqueue.c:3590
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3671
 kthread+0x38b/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
----------------
Code disassembly (best guess):
   0:	6c                   	insb   (%dx),%es:(%rdi)
   1:	5f                   	pop    %rdi
   2:	8c 48 8b             	mov    %cs,-0x75(%rax)
   5:	7c 24                	jl     0x2b
   7:	08 43 0f             	or     %al,0xf(%rbx)
   a:	b6 04                	mov    $0x4,%dh
   c:	2e 84 c0             	cs test %al,%al
   f:	0f 85 37 01 00 00    	jne    0x14c
  15:	49 63 4c 24 58       	movslq 0x58(%r12),%rcx
  1a:	48 c7 c6 40 69 5f 8c 	mov    $0xffffffff8c5f6940,%rsi
  21:	4c 8b 44 24 10       	mov    0x10(%rsp),%r8
  26:	4c 8b 0c 24          	mov    (%rsp),%r9
* 2a:	67 48 0f b9 3a       	ud1    (%edx),%rdi <-- trapping instruction
  2f:	4c 89 e7             	mov    %r12,%rdi
  32:	48 c7 c6 00 58 5f 8c 	mov    $0xffffffff8c5f5800,%rsi
  39:	31 d2                	xor    %edx,%edx
  3b:	48                   	rex.W
  3c:	c7                   	.byte 0xc7
  3d:	c1                   	.byte 0xc1
  3e:	8e                   	.byte 0x8e
  3f:	8b                   	.byte 0x8b


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
