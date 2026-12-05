Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796445040;
	b=RJBDpK123thYRfSnYF4fXdcQryAphTGfhB2auQHQ1tm1Iisw+xu7nWE3sndUYVofQX2D
	 J1byN6Z94YFPB9ffU9euKa6akzmA3lbpmPCYwZmUGZxKbXtzw9zdvUAMBH7vsAZ+BJsMN
	 9Q+HEgS2/aiSj2z74gYwGWlT6Bp627TzJJ6xh7QvhsKOkNVR7Eer/I/QqsonRWOLXGJVH
	 DSd7o92M1NI468D60S6h8va6uJYqeDaqvEg53pDiUzQe6Ku7WQiyN4kq96AZ/d2ZyB7/9
	 WBums+qe2Y8BbBNklRbkobvwsJWI3aqo/jcEL0SKEBqNS6nCRzLg+WBbZmDzu9JJWtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796445040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gUv3DE/M63wKGSYxdCKp3Wr2VHx6OMMc6LimfHr+nS8=;
	b=rsb6OaCd+c2gxe0AyeePZ2WpfwuZ6Id8VHffeiHXizRlmIOoUp5+hMSbTESHPXYFRcWt
	 tPu/rp0MmCzjxwslitGBi3FePU98QctdNK8iCAYu4150N/qIiail1GsM4jjq7ddGk26AI
	 EqJerWKKRG743uX/gaygJxb1LQPDB7Bjpf6h51z01uqLWcJ3KqWT9fQ8geVVWJF/xo/cZ
	 b90ZkdYeBMS2FUmSNQp8q27mVlawNF62aIkUpBd3eCyvc84lI0VZ+Vr9gtCAokJ8MG7UY
	 /gqvMYgRIUIxxK2kydc0qU4pFRv4J2HeozMKecwsJaUXOo8nBle2zSSPWlGI8SE5FPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=FixdM3JE;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BF6606A32D
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 04:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BF6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=FixdM3JE
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so860691b3a.0
        for <linux-cifs@vger.kernel.org>; Fri, 04 Dec 2026 20:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796445038; x=1797049838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gUv3DE/M63wKGSYxdCKp3Wr2VHx6OMMc6LimfHr+nS8=;
        b=FixdM3JE9FuIkiiQgbJUpY3lREak7FP5pSUVfhVWiRzB8CmqsvcQ0ukDaiWOwaFPlA
         3Ut6NFkYd5Q8cHhVxmu6vwBmUcos5Q3HLfoAzuscZCHCXw2/rF3H3OQL/9bXoogRTm1M
         ejaeRmCew126Xva/jy61SaMIcAAP0Tri1AqK0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796445038; x=1797049838;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gUv3DE/M63wKGSYxdCKp3Wr2VHx6OMMc6LimfHr+nS8=;
        b=M4Qh/awRLpS9wVtCZfPFDRpZjftdbCSEDCC4+ntygknf9v4KvlHW7UCsLQvWqnc/lW
         H07SypGL+NYIqvaugmrjfbSP0b0OsatSNxHRO6VesvGZf7BvzQkeg6L7kOc/WRKGTpwj
         CFru1GmN2O205QfkG3brPD+Tf2Ce4GnJcrSmRbt2XWNT7ISSgEftWNKCFU2vEZ29mMu3
         Wl56PGQZtTivn1xfAcK9DY1y+T4bZ7ygmByagiqOY1L4ut3nADP3Vt7hibvxaTWLLunI
         VUw5Cjd0SX1ruF/BbEjXRR0j2LEqBGW0DGSCzvSC/Q0ss4iBopnVUcvsukq48HIEk4Uy
         GDKA==
X-Forwarded-Encrypted: i=1; AL+hErFDfXRKowD2ycn7hOEYHlES9k4utdcnIBsT8+A4pkVtawja2ifTg86k3OwB+I8V3/IfWmbaRVZA6Dgt@vger.kernel.org
X-Gm-Message-State: APuU4Z/xniWl1dOBKESpqTrxgarvdM1pOOTx//Wwt5ucxWhnNqrZVT4l
	QI4GgK3wrL3Mtx60FYrcRaXgr28GtoERWnYg/86FXc2BDbgGHS+vvq/ymYyLjgGW/tA=
X-Gm-Gg: AZFdTZeRqDHrEwJNsO9PNAzGnVJWXFpaH8V4clve7AY7b2YFj7yNgYWSbnYoxE7QhH3
	3np4E573wQDCZWCEc5z9DumQJ/fngCdk6Eccog23OEyYH4P3Odn30TKHV3n3tfXzvIdNoLRFxP8
	N+iUeUSWJRBWBHYqIjczE1B23tZPetMC4aKkBnRbtxZBNj4beOPVnvDQS4kqoiDZisHUNPvb1FI
	l2Lyb2kBZS3Lt0z8kCFAMBAVqN0+FBJ7RSYu2+CgjOuV60XJvXky3hYZoG9F9Y4Ymc1ZdcQioRG
	jyvp8GaR2lbU5FeNwX8fSUTJGrI+17GKsr0AUNRmtL7oeKxLdzWdHO8PPwT/MBDh+FiT8Fbk5tQ
	Es5AT8QI+1a3HtFY6f7Wee1mKn2X5OgJq6sJswuFIMYdeABLGfjr3kHgw/bPOTEcKdlVJl/9YfY
	mCyTtRpbskDEUp6OaRi2a/LwmWNt9+P2+uY1r6FBVM9jGKGTTVz8e8x4kBrCvTCcJwC1gzIwCSS
	j6b1xLw2ymP8wk10vtu/Wn0jhsaaPyU9uN9VT/DzkYUZ9a1wZd3Ila3TMVz0ZGW3eq8AMCmilpU
	Pfs5LZpiZyqaXr5pOQzugy5lkUB5YiRYPak+pTHKthAC+qFqp5YPDjJ4L7XvUZnh72MrQe2GMTY
	TF4VMichYKG4kNz9WmY2KPX2X3aOTCYE5bKnb5KGUQA7zg85ezTUB+qSfym/YDiMa5fmtXPAp17
	46vWKFdMXPbA==
X-Received: by 2002:a05:6a00:1996:b0:89f:e1e7:e7e8 with SMTP id d2e1a72fcca58-8de2cb4d83dmr3644897b3a.18.1796445037797;
        Fri, 04 Dec 2026 20:30:37 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8dfb3cc7b48sm380362b3a.46.2026.12.04.20.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 20:30:37 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [BUG] ksmbd: kernel BUG in locks_release_private() when a woken blocking lock is cancelled
Date: Sat,  5 Dec 2026 10:00:31 +0530
Message-Id: <ksmbd-lock-cancel-unblock.20261205@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

Hi,

smb2_lock() can free a deferred byte-range lock that other lock
requests are still queued on, which trips the BUG_ON in
locks_release_private():

  fs/locks.c:312
      BUG_ON(!list_empty(&flc->flc_blocked_requests));

On ksmbd-for-next, with KASAN and nothing else changed:

  kernel BUG at fs/locks.c:312!
  Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
  CPU: 2 UID: 0 PID: 9306 Comm: kworker/2:3 7.4.0-rc4-01180-gd70570cf8003 #3
  Workqueue: ksmbd-io handle_ksmbd_work
  RIP: 0010:locks_release_private+0x19a/0x1b0 fs/locks.c:312
   locks_free_lock+0x15/0x30 fs/locks.c:362
   smb2_lock+0x2809/0x2f40 fs/smb/server/smb2pdu.c:11486
   handle_ksmbd_work+0x4d7/0x13d0 fs/smb/server/server.c:223
   process_one_work+0x6f7/0x11a0 kernel/workqueue.c:3497
   worker_thread+0x417/0x7b0 kernel/workqueue.c:3580
   kthread+0x23c/0x290 kernel/kthread.c:436

(smb2pdu.c:11486 is the one locks_free_lock() call the compiler kept
for both the STATUS_RANGE_NOT_LOCKED exit, 11473 on ksmbd-for-next, and
the error exit after it; on 7.4.0-rc5, built differently, the same BUG
decoded to the STATUS_RANGE_NOT_LOCKED exit, which is smb2pdu.c:11144
in mainline.)

While a blocking SMB2 LOCK waits in ksmbd_vfs_posix_lock_wait(), its
file_lock is on the posix blocker tree, and a later request that
conflicts with it is queued under it, on its flc_blocked_requests.  The
holder's unlock wakes the waiter but leaves those requests queued on
it.  After the wait, smb2_lock() retries only while the work is
KSMBD_WORK_ACTIVE; otherwise it takes one of two exits, CANCELLED
(smb2pdu.c:11131 in mainline) or STATUS_RANGE_NOT_LOCKED
(smb2pdu.c:11144), and both free the file_lock without unblocking it.
So does the error exit after them (smb2pdu.c:11157), which a retry that
fails, with -EDEADLK for instance, takes.  do_lock_file_wait() in
fs/locks.c calls locks_delete_block() after its wait loop for exactly
this reason.

The work's cancel_fn, smb2_remove_blocked_lock(), does unblock it, but
a CANCEL can change the state while no cancel_fn is installed.
smb2_cancel() matches a synchronous CANCEL by MessageId on
conn->requests, sets KSMBD_WORK_CANCELLED and calls cancel_fn only if
one is set, and smb2_lock() clears it in release_async_work() after
every wake-up:

	release_async_work(work);	/* cancel_fn = NULL */

	if (work->state == KSMBD_WORK_ACTIVE)
		goto retry;

A CANCEL processed between those two lines sends the woken lock to the
STATUS_RANGE_NOT_LOCKED exit with the requests queued on it, and that
is the trace above.  The same holds for a CANCEL between a deferring
vfs_lock_file() and setup_async_work() (the CANCELLED exit, after the
next unlock), and a CLOSE after such a CANCEL does not call cancel_fn
either, since set_close_state_blocked_works() calls it only for an
ACTIVE work.  The fuzzer hit both exits.

How it is reached.  Three connections on one share open the same file:
A locks byte r exclusively, B asks for the same byte and is deferred
under A's lock, C asks for it too and, conflicting with B's request, is
queued under B's.  A unlocks, which wakes B's request, and B sends a
synchronous SMB2 CANCEL for its own LOCK by MessageId.  If the CANCEL
lands in the window above, B's file_lock is freed with C's request on
it.  The window is a few instructions wide, so this is a race:
on ksmbd-for-next with KASAN and four vCPUs it hit the BUG in both of
our runs, within about two seconds of starting; on one vCPU, 13,653
rounds did not hit it.

To confirm the mechanism, and to test the fix against it, we also ran
the same program on a kernel with a test-only 500 ms sleep after that
release_async_work() (not part of the patch).  There the CANCEL lands
in the window every time: the BUG in both runs.  On the patched kernel
with the same delay, B's lock is answered STATUS_RANGE_NOT_LOCKED - the
CANCEL did land in the window - C's queued lock is granted, and nothing
is reported.

Impact - who can trigger it:

  - Any SMB client that can open a file on a share and take a
    byte-range lock on it: an authenticated user, or anyone where
    guest access is enabled (our runs used a guest session).  It needs
    only ordinary LOCK and CANCEL requests over three connections, so
    it can be done remotely.  It is a race, but on four vCPUs our
    program won it within about two seconds (above).

  - A local unprivileged user can do the same over loopback with
    whatever SMB access the server gives them.  Our reproducer also
    plays the ksmbd user-space daemon, which needs CAP_NET_ADMIN with
    the default CONFIG_SMB_SERVER_CHECK_CAP_NET_ADMIN=y, but that is a
    convenience of the reproducer: against a running ksmbd.mountd the
    trigger is SMB traffic alone.

  - What happens: BUG_ON, so an invalid-opcode oops in a ksmbd-io
    worker; on a system with panic_on_oops set the machine panics.
    Otherwise the worker is killed in the middle of the request; we
    have not tested what ksmbd does after that.  The BUG fires before
    the free, so the file_lock is not freed with requests on it.

The code is the same in mainline (c3500c5ef648, 2026-12-04) and
ksmbd-for-next (d70570cf8003, 2026-12-04).  These exits have freed
the file_lock without unblocking it since the deferred-lock wait was
added in e2f34481b24d ("cifsd: add server-side procedures for SMB3"),
v5.15; the release_async_work() before the state test came with
7b461610882c ("ksmbd: fix AsyncId zeroed before use in smb2_lock()
cancel response").

A patch follows in reply to this mail.  It unblocks the file_lock on
all three exits before freeing it, as do_lock_file_wait() does.

On ksmbd-for-next with KASAN, same config and image; besides the
patch, the only change to fs/smb/server is the test hook above, off
unless its boot parameter is set:

  before  four vCPUs: kernel BUG in 2 of 2 runs, within about two
          seconds; with the delay: kernel BUG in 2 of 2 runs
  after   four vCPUs: 8 runs with at least 97 rounds in which the
          CANCEL landed in the window (B's lock answered
          STATUS_RANGE_NOT_LOCKED), C's lock granted after each, no
          report; one vCPU: 20,000 rounds, no report; with the delay:
          no report

Those four-vCPU runs ended after 280 to 4,600 rounds on two other
problems that we also see without the patch, and that we will follow
up on separately:

  - A connection is torn down after a few hundred cancelled requests:
    ksmbd grants no credit for a request it cancels, so the client's
    MessageId window shrinks by one each time.  We see it on unpatched
    ksmbd-for-next when B is cancelled only while it still waits, so
    that smb2_lock() never reaches the window above.

  - Now and then a woken lock request never resumes.
    ksmbd_vfs_posix_lock_wait() waits for !flc_blocker, which
    __locks_wake_up_blocks() clears only after the wake-up, while
    do_lock_file_wait() waits for flc_blocked_member to be empty,
    which is cleared before it.  We saw it in a round with no cancel
    at all: B took the lock and released it, and C's request, woken
    by that unlock, never completed.

With the reproducer reconnecting B every 300 rounds and the wait in
ksmbd_vfs_posix_lock_wait() changed to list_empty(&flc_blocked_member)
as well as this patch, two four-vCPU runs completed all 20,000 rounds:
795 rounds in which the CANCEL landed in the window, no report and no
stuck request.

This was found by AI-driven fuzzing built on top of syzkaller; its
analysis was then checked by hand against the code and every claim
above was reproduced.  The reproducer is derived from the fuzzer's
program, runs the daemon and the three clients in one program over
loopback, and we are happy to send it on request.

Kapil Vaswani
Piyus Kedia
