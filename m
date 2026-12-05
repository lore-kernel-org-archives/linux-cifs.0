Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796445045;
	b=0JFeCRHoGpuFH8m/0JMdEEQHEehgOWhe/2mjffJt8Hbu89jaE2/eAwOZ/dVyfOo4/eyH
	 pcycXlarVKpLwGpIw2qazqfUb+TsQKhn2+l13lJgh5ZjsVZySIUQ/VYlrmMitBSh6Hiqp
	 CeVrWbF2Q1CndxgHYCOiGtMPqQ/uxYLZ0n+Ar7fP+KiiMr4xQaeefTYeGArtJ1K8IbhLO
	 nNCysUXZoM5jDKYHw0doy1u6KZ4wShHRedhKh8EY1ylTsHi9MrBnxNFKPqVQi+Ch0G7Br
	 SzWsY/HQQkfYOZ6X7R89hhUVDOGu69K5e+IxWprYL+I6rR16BWba6GmqoeKeMshyNFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796445045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=//a0z1y11MnKOWwIlZl8ECjaww3r70X7Tq8/7tu/6EI=;
	b=CRKauymqxMpzDGA183jdXzFcut3/4Jykn/qXzggjUsflPPrbwdRo0PgxyHThVMVRyx7W
	 vYPa9wP6+JW80WpCHj4VWfy4auMp7e5XwFQ4CdCHyw86Ws9Q51MTN8zCshdtdAKouizwd
	 vrRH/hYMxwZxhW7+aVNFd/xJNbhqV6tvV/jOTAN1KIOIuETG0MQ6mtCIebT9Mmp4qn0BS
	 OqeTYKt/F+tvg6ZWW2X55fbaQSZWk3TCzfrj49hX/URqTymcO36A7t8TxhOmnmVr199Tc
	 LxDrYFi4+PwNrWJE0PujqAUo5IIS3EdlsxX0lFPUVWoL5HxHnjefGOdrqrIpLtEyAtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=PEMV31Sk;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F63F606A322
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 04:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F63F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=PEMV31Sk
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso865889a91.2
        for <linux-cifs@vger.kernel.org>; Fri, 04 Dec 2026 20:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796445045; x=1797049845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=//a0z1y11MnKOWwIlZl8ECjaww3r70X7Tq8/7tu/6EI=;
        b=PEMV31SkcFhAVvyejFV3u7yUYyEOQY6KvevebiG12SGKBH4kVKxDmIFGiZg0PLD2kX
         UWTh05cxKCVvizguItoOgTJ7Fb3l9dfKBwE6bAJuxqUN9VG7e5fRrLKaB3TBXP1ONr8+
         ppvhwBsy0r/Vt/LuAPsGo3G6NBp6PCxeqUOEw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796445045; x=1797049845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=//a0z1y11MnKOWwIlZl8ECjaww3r70X7Tq8/7tu/6EI=;
        b=qVo3G37u8U40o3bCdikU5f8obLYwejTSm7TpWbcCqeR0imU5HMO2jjewjFjHWzcK68
         NoAS13KHq1oRE4ENJiZjbX6ApGiYnf8ENcJIxFUOk9/QRJCha19hlzJd74cW81o4gsYc
         N1LfNfQx6Jj2e0mDY4TtjPHKKmaMdnaXTs36a0SsC/nHVXoZsOZ4lz2UZJefnIDMOQii
         7R3MI7SmGB02YokaaOiCd7OuCpDYXjhS/Jp2jTgSaiXQsEsXX3iH+WQrWDceiNg3yI5Q
         kU8At+9UVZcOWwGySBxyCLlZ5sTqbHnImgPd+UXw9v1/Yi/y0gM6MIZDgVfrPSrDwwCm
         AA+Q==
X-Forwarded-Encrypted: i=1; AL+hErG/PetonWRBywda2XsiZy0c6ioItK8Ahp42bIt9kIg2da1OvnSjafQ8Kxa3wNONc+z2KFcVVrGrjXFs@vger.kernel.org
X-Gm-Message-State: AB4q+uFEztoCjEELs01afkchdQQXyjMwZ9vw+Oqe5++KICo6GmAMNHqs
	21z37XVkJgeEa46qQwU5Lri2+p+pdUS/3+zXxETYDWFPR3Oe9mDhFbrzIL4NmQUysVE=
X-Gm-Gg: AZFdTZdeHtgZbgusaa6rIlt2NXfVC6xJgs3qmVMEedt6pwJDfEGJy86w3O/vyHCj/E7
	ZTg0Q2x58YvZ83GhtFdMi+i8xsPQRZD2YpIcw8GYOMAI0DbFSYvbIGGXC42Sz6s9M2O3txk7I0h
	h3eFRIvlgwHQM9z9hf+QFNktatiRi9o2FSP5xvTETbhdqFPN2uJneY8VPseEmDb4Q1PJzrfg6Sn
	pxEauGEXjCucvg2kNNF79MFmYASOtzRzI2/FGbH6YhfhfdTGxtOqvOKrWxsiwBs2qKeSaNQEBTT
	igkZay6Nw6UCgGyYddtLI+anTQ7DHBxBnIOWAizXoGTE60CuaGqwZXWUHsAkzquIXUZGiDQg7re
	KlIMe4GmmmuWqRxt/ub3wqO6RT+YN0SkZetwb1YfcvCVEpnBPcdaP+z64iuT2/oFaum6p9bMcWY
	MHPz+/Shaz+m5SGlKHYdEGw7gqnFAs5C4IFLfq6ZbQ0JhejWbhgBBAWnpwc8ZFQmjSPr1H8lwwf
	qnDXkPVZa8sKvZlAkWkqIHKk50aMiD7uB4tFK89lTemRqbQoNhE8MX1V8Lzb3vRTmaeoU9Mq+ES
	nzdexMIdW6p3gZyYiO1cbOYIhOLk4E/ylUSfWFYXS84TAgLI58NGoIbWg7E3pxecXMADx6QHYOV
	KZUZFy/Jw6p2eAshc1I5BaBexkoU8pAI3QMaTe/gspYuDNp4/Q9g1V+/cO0mPOe1g
X-Received: by 2002:a17:90a:d607:b0:3b4:1220:36fa with SMTP id 98e67ed59e1d1-3b5e0567aa6mr3697197a91.5.1796445044667;
        Fri, 04 Dec 2026 20:30:44 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61650cae2sm1027134a91.0.2026.12.04.20.30.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 20:30:44 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] ksmbd: unblock a deferred byte-range lock before freeing it
Date: Sat,  5 Dec 2026 10:00:38 +0530
Message-Id: <20261205043038.4003485-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ksmbd-lock-cancel-unblock.20261205@iiitd.ac.in>
References: <ksmbd-lock-cancel-unblock.20261205@iiitd.ac.in>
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

When smb2_lock() has to wait for a byte-range lock, its file_lock is on
the posix blocker tree while the work sleeps in
ksmbd_vfs_posix_lock_wait(), and a later request that conflicts with it
is queued under it, on its flc_blocked_requests list.  The holder's
unlock wakes the waiter but leaves those requests queued on it.  If the
work is then no longer KSMBD_WORK_ACTIVE, smb2_lock() frees the
file_lock without unblocking it:

  kernel BUG at fs/locks.c:312!
  Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
  Workqueue: ksmbd-io handle_ksmbd_work
  RIP: 0010:locks_release_private+0x19a/0x1b0 fs/locks.c:312
   locks_free_lock+0x15/0x30 fs/locks.c:362
   smb2_lock+0x2809/0x2f40 fs/smb/server/smb2pdu.c:11486
   handle_ksmbd_work+0x4d7/0x13d0 fs/smb/server/server.c:223
   process_one_work+0x6f7/0x11a0 kernel/workqueue.c:3497
   worker_thread+0x417/0x7b0 kernel/workqueue.c:3580
   kthread+0x23c/0x290 kernel/kthread.c:436

The work's cancel_fn, smb2_remove_blocked_lock(), does unblock it, but
a CANCEL can set KSMBD_WORK_CANCELLED while no cancel_fn is installed.
smb2_cancel() matches a synchronous CANCEL by MessageId on
conn->requests and calls cancel_fn only if one is set, and smb2_lock()
clears it in release_async_work() after every wake-up, before it tests
work->state for the retry; it is not set yet either between a deferring
vfs_lock_file() and setup_async_work().  A CLOSE after such a CANCEL
does not call cancel_fn, since set_close_state_blocked_works() calls it
only for an ACTIVE work.  A retry that fails, with -EDEADLK for
instance, frees the woken file_lock the same way.

Unblock it on each exit that frees it, as do_lock_file_wait() does with
locks_delete_block() after its wait loop.  That wakes the requests
queued on it, which retry against the locks that remain.  For a request
that never waited, which can take the error exit too, the call finds
nothing to do.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Closes: https://lore.kernel.org/linux-cifs/ksmbd-lock-cancel-unblock.20261205@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003) with KASAN, the same config and
image before and after.  The reproducer plays the user-space daemon and
opens three connections to one file: A locks a byte, B's lock on it is
deferred under A's, C's is queued under B's, A unlocks and B sends a
synchronous CANCEL for its LOCK 0-40 us later, every round on a new
byte.  A test-only hook (not part of this patch, off unless a boot
parameter sets it) sleeps after the release_async_work() above, to make
the CANCEL land in the window every time:

  before   four vCPUs: kernel BUG at fs/locks.c:312 in 2 of 2 runs,
           within about two seconds; with the hook: 2 of 2
  after    four vCPUs: 8 runs and at least 97 rounds in which the
           CANCEL landed in the window (B's lock answered
           STATUS_RANGE_NOT_LOCKED), C's lock granted after each, no
           report; one vCPU: 20,000 rounds; with the hook: no report

Two problems that are not this one ended those four-vCPU runs early
(the report has the details): ksmbd tears a connection down after a few
hundred cancelled requests, and ksmbd_vfs_posix_lock_wait() can miss a
wake-up.  With the second worked around as well, two runs completed
20,000 rounds each, 795 of them in the window, with no report.

 fs/smb/server/smb2pdu.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index a7bf61a6fd6a..2b10ceeada68 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -11455,6 +11455,14 @@ int smb2_lock(struct ksmbd_work *work)
 							STATUS_CANCELLED);
 					release_async_work(work);
 					work->send_no_response = 1;
+					/*
+					 * flock may have waited above, and requests that
+					 * conflict with it may be queued on it; a cancel
+					 * that found no cancel_fn installed did not
+					 * unblock it.  Unblock it before it is freed, as
+					 * do_lock_file_wait() does.
+					 */
+					ksmbd_vfs_posix_lock_unblock(flock);
 					if (!smb_lock->virtual_lock) {
 						kfree(smb_lock);
 						locks_free_lock(flock);
@@ -11469,6 +11477,7 @@ int smb2_lock(struct ksmbd_work *work)
 
 				rsp->hdr.Status =
 					STATUS_RANGE_NOT_LOCKED;
+				ksmbd_vfs_posix_lock_unblock(flock);
 				if (!smb_lock->virtual_lock) {
 					locks_free_lock(flock);
 					kfree(smb_lock);
@@ -11482,6 +11491,7 @@ int smb2_lock(struct ksmbd_work *work)
 				ksmbd_debug(SMB, "successful in taking lock\n");
 			} else {
 				err = rc;
+				ksmbd_vfs_posix_lock_unblock(flock);
 				if (!smb_lock->virtual_lock) {
 					locks_free_lock(flock);
 					kfree(smb_lock);
-- 
2.34.1

