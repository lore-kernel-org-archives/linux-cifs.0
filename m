Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090010;
	b=R4gn/eii1PriwglfvehL0fAmvqDGhVwmsVqidm4bV4iDV4NEjA1/GvrLr0DgdrzguUMA
	 Nk6sD8Xypz/nsXocrW39NhKWUK6AfGrjx0wzz8mrAxEOKGbBdvQ7wauYoxwS7o/GYd2TJ
	 DXeB+z2dlk/44DIF3aLWvzna3ItU+Byt5WSJVYqoeuMnE5LoUeQdvzG8QJmDNJdzh4jzQ
	 NL/QQLryVSZ1ZtpzVR8HLa0k4iKkyY6zlfQ0yDgFD8AUjddmz4P7haIASzmJqs1ibIqJB
	 nEUMFZ/qCvNQJmm3zPRttxR8+FAUnmiIn5nnySQ26buMX+v8+ZCaLv07hyLMZwfxlIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090010;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=GSwA3KguW/VX+fYCLM2Y6gl2xTZyty1oXBOzOnTKPHQ=;
	b=uKwQKbsPMWNGHgQH3em2hHuKcm02hVGvU/g8FN6bLnPzQUO8rj4BwbigozbbUC+8LdOf
	 pBzd3FjkZE63EgzL65l0I5pgPuH/VtvQs66w78uIz582Z2VNu0glYrd/A3r8HkVLnKqjo
	 /nU+sPwJarkUwGyd6RWalcuY49wYD6FvfiMfL3eIlkRk50TGEDMwGiO5NLk9+DmH4JsX6
	 s+s96Rrg0ix4TVENdjIV8Uk+kCJ/csPf7cb9YWxkYlr6RiPp0OBeDqLQHygcmgD2ZUbtN
	 MViBFgYdogLWKlPXl1hknqTGV0GbGNgMhl7yFAd0a3Fvcs8IkUHfWLneGPiN3kzLyiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.193
Received: from mail-oi2-f1.google.com (mail-oi2-f1.google.com [74.125.231.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756A1606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 05:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 756A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f1.google.com with SMTP id 5614622812f47-539d2baa897so779081b6e.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 21:26:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798090009; x=1798694809;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GSwA3KguW/VX+fYCLM2Y6gl2xTZyty1oXBOzOnTKPHQ=;
        b=YwLRdgkYTNKltpoWk5yvwP/dxHNamUdUVJIpu8wbEgZ446ISrGZEvh3lpFPyL9zx1R
         2YlKTAfHCSjgCjTkj9YXFaWj2WNyQ1wJ/WdxQIuZkMrlrvcS4U1Pm5tTxyOIlTyzEeUX
         PEsu/M2eTwCxwgE16aLOI7jbti9S45HmA9MWRp7lA+bO0rey3KVP4mltPN/cMwHEzsla
         acZBqtGZ6eIfuUDHTZjfS4RYyn7A7/eZEUzx9oFNstKFZY06jCU33hqQ/9t5w5dJKIG/
         MmAlmsrGc4KX77gGmY044nqhat18RzEOTbydHxI7CgOJ1ZeYtWFTxGVDnK4qccgRFjD/
         EG/Q==
X-Forwarded-Encrypted: i=1; AL+hErGA6mvakvqZggH55EnbKnKjdOa+HKFMjdD+Ad0YcqP4P1XtGaIjlj5QtWjTk4MAimkYtyMDWi+lWZXx@vger.kernel.org
X-Gm-Message-State: AB4q+uHt5XBS6qxi1OeGDf4cw4danVVMedbHMJQW7+YzFUIZRuJzkzMl
	hqULMYmOqU4xav0bEamQlGRyGQsgTR1naKi8leTVhy19DSDiND1fDL9XkoyWd9+/4yyzxe5v1Cj
	jHQHvh9OJgOyRYA/9vedUDjpLFClmHEIyXOLNyoHrNMLe333vDGWx7hobnLQ=
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2203:b0:573:b76a:32c8 with SMTP id
 5614622812f47-5899d0ab20fmr7694120b6e.42.1798090009455; Wed, 23 Dec 2026
 21:26:49 -0800 (PST)
Date: Wed, 23 Dec 2026 21:26:49 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2cad19.eb87b31e.378437.0018.GAE@google.com>
Subject: [syzbot] [cifs?] KMSAN: uninit-value in SMB2_negotiate
From: syzbot <syzbot+ee68e8ce9c27df02a299@syzkaller.appspotmail.com>
To: bharathsm@microsoft.com, linkinjeon@kernel.org, linux-cifs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pc@manguebit.org, pshilov@microsoft.com, 
	ronniesahlberg@gmail.com, samba-technical@lists.samba.org, 
	sprasad@microsoft.com, syzkaller-bugs@googlegroups.com, tom@talpey.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

syzbot found the following issue on:

HEAD commit:    c912c0c963de Merge tag 'for-linus' of git://git.kernel.org.=
.
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=3D16b527b5580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3D44dcc26838d949d=
8
dashboard link: https://syzkaller.appspot.com/bug?extid=3Dee68e8ce9c27df02a=
299
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/d1bb38f5f2a5/disk-=
c912c0c9.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/1807e5164e4d/vmlinux-=
c912c0c9.xz
kernel image: https://storage.googleapis.com/syzbot-assets/628bc3314b60/bzI=
mage-c912c0c9.xz

The issue was bisected by AI to:

commit da502f7df03d2d0b416775f92ae022f3f82bedd5
Author: Pavel Shilovsky <pshilov@microsoft.com>
Date:   Tue Oct 25 18:38:47 2016 +0000

    CIFS: Make SendReceive2() takes resp iov

reasoning:      https://syzkaller.appspot.com/ai_job?id=3D8fad310e-7de8-40f=
a-8702-871bb754f741

AI-generated root cause summary:
In SMB2_negotiate() (fs/smb/client/smb2pdu.c), the local variable `rsp_iov`
(line 1154) is declared without initialization. On error paths where
`cifs_send_recv()` / `compound_send_recv()` returns non-zero with `num_proc=
essed
=3D=3D 0` (leaving `resp_iov[0]` untouched while setting `resp_buf_type[0] =
=3D
CIFS_NO_BUFFER`), SMB2_negotiate() still unconditionally reads
`rsp_iov.iov_base` into `rsp` (line 1235) before checking `rc`, jumps to
`neg_exit` (lines 1242/1244), and passes the uninitialized `rsp` argument t=
o the
non-inlined `free_rsp_buf(resp_buftype, rsp)` (line 1394). With
`CONFIG_KMSAN_CHECK_PARAM_RETVAL=3Dy`, passing this uninitialized value tri=
ggers
the KMSAN uninit-value report.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3Dee68e8ce9=
c27df02a299

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+ee68e8ce9c27df02a299@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: da502f7df03d ("CIFS: Make SendReceive2() takes resp iov")

CIFS: No dialect specified on mount. Default has changed to a more secure d=
ialect, SMB2.1 or later (e.g. SMB3.1.1), from CIFS (SMB1). To use the less =
secure SMB1 dialect to access old servers which do not support SMB3.1.1 (or=
 even SMB3 or SMB2.1) specify vers=3D1.0 on mount.
CIFS: Attempting to mount //127.0.0.1/share
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
BUG: KMSAN: uninit-value in SMB2_negotiate+0x3811/0x3d00 fs/smb/client/smb2=
pdu.c:1394
 SMB2_negotiate+0x3811/0x3d00 fs/smb/client/smb2pdu.c:1394
 smb2_negotiate+0x76/0x90 fs/smb/client/smb2ops.c:483
 cifs_negotiate_protocol+0x33e/0x840 fs/smb/client/connect.c:4129
 cifs_get_smb_ses+0x1771/0x3800 fs/smb/client/connect.c:2541
 cifs_mount_get_session+0x187/0x7f0 fs/smb/client/connect.c:3668
 get_session fs/smb/client/dfs.c:71 [inline]
 dfs_mount_share+0x339/0xfc0 fs/smb/client/dfs.c:352
 cifs_mount+0xa0/0x1420 fs/smb/client/connect.c:3950
 cifs_smb3_do_mount+0x542/0xd90 fs/smb/client/cifsfs.c:1133
 smb3_get_tree_common fs/smb/client/fs_context.c:897 [inline]
 smb3_get_tree+0x6dd/0x890 fs/smb/client/fs_context.c:917
 vfs_get_tree+0xae/0x5d0 fs/super.c:2168
 fc_mount fs/namespace.c:1306 [inline]
 do_new_mount_fc fs/namespace.c:4084 [inline]
 do_new_mount+0x88a/0x1a60 fs/namespace.c:4160
 path_mount+0x7a2/0x2150 fs/namespace.c:4511
 do_mount fs/namespace.c:4524 [inline]
 __do_sys_mount fs/namespace.c:4751 [inline]
 __se_sys_mount+0x704/0x7f0 fs/namespace.c:4728
 __x64_sys_mount+0xed/0x180 fs/namespace.c:4728
 x64_sys_call+0xe65/0x3350 arch/x86/include/generated/asm/syscalls_64.h:166
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x12b/0x360 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Local variable rsp_iov created at:
 SMB2_negotiate+0x96/0x3d00 fs/smb/client/smb2pdu.c:1154
 smb2_negotiate+0x76/0x90 fs/smb/client/smb2ops.c:483

CPU: 1 UID: 0 PID: 7259 Comm: syz.0.125 Not tainted syzkaller #0 PREEMPT(la=
zy)=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 11/06/2026
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisec=
tion

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
