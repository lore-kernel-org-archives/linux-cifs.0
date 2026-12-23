Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991923;
	b=XNWXpKuF8CPkSsQu0GAtVyeb8qVykF9ITyAzFbdeVsukhdAbmz/GTvJodt8tKACKfRXK
	 kqMaQBA0/m1AipJr8wXAsohCPiJc6RWKgiXTtSFOoPuSXtU5aTGv4/MTvCd3pSLM3SOdV
	 eZ4cwqtCmQxIu6TOj+GbgBDAU8D5PaQpVwWVFOX+nb2e7ZXrGS3py1Wv5Jmxw1m7Xb3Qd
	 W5j4ROToBAFQGwZC+iZQ5MVyfb3HgoUXqDvr6rCAdKXyU2RpkWw4u1DdNohxnybOV7Kso
	 45RkcnktL5vli1BT4wd4vbZTOU2iNKP4wDiMsuAMjm7Vud1omd7AwRLMXeN1bzYR6dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991923;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lHKlcsnq/QMbf00Iv5QnJ8D/6C5HNyczyeFdyiH8kjw=;
	b=kz4XVUSjzglKhzBPZT1iPfIvyj4CtUxXC6OMT8c3W8xGxNtFsceoP5/0hXJxFYSb0QWv
	 ZSAXqtruk2AYGY1AVVAne3L6uOU5k1Zb1RHPt+/nclrhGeVnoz/1hXSts+KPe2c7pZXS9
	 BWFG7y7jh0Aoirm8ttJYEUm1HfnpAHYxC8N3IuhKU7NQJaAMkE+Q7z5sfA33329IqLDJO
	 KrKV8W1eQxCAbcpxIptKOXZxTSr4J7SOfz4wYSMMFp26PIy1EwRorbqYpXhdPGg9HvH5V
	 +CvareKLzdjccb89+0zmaHK7F7voMKwi7GjtQ0YzlmvcHbS2ARkNsyCiF87BkjwzY8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrCTLdmQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE74606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 02:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrCTLdmQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1438A1F000D9;
	Wed, 23 Dec 2026 02:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991923;
	bh=lHKlcsnq/QMbf00Iv5QnJ8D/6C5HNyczyeFdyiH8kjw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TrCTLdmQ08pK4iQgtyuoyPxCitZmYo6Axtquv7pCcUinjPSp+5JxefWKjudY/gtZ8
	 fGWmn2IF+WaIuCDOcMYWvVuNVp0h3AUxlK4gGC3ZzKhG2z8YLStswj7UHy/quiK8vn
	 bUfJIgXViSO5iaqTQSGM30FNmFNqiltIwpdExJyrHOjwu4pt4vtZQwdwQJoU49WH9i
	 7CiTHGT9QVQEcmBNklerIv6UWDZKSN3OyIGL0pUWEkNohlvz7E2eDb27ymGeOIBM1v
	 3lU98VbZzf3b7IL6ngz2IW5RM6iOFHOWh49XKnMp2QKCU0ASCmJZLNeTzJwRfMKzVC
	 zPVc1U12XBp9A==
Message-ID: <sashiko-outbox-285256@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: bound request buffers queued behind busy workers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223015829.18319-1-choam2426@78researchlab.com>
References: <20261223015829.18319-1-choam2426@78researchlab.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 02:12:02 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] ksmbd: global req_backlog causes cross-CPU starvation and
  protocol deadlock
- [High] ksmbd: compressed PDUs bypass req_backlog_max() and miss shrink
  wakeups
- [High] ksmbd: reserving req_backlog before read enables remote
  slow-read DoS
- [Medium] ksmbd: 32-bit signed overflow in ksmbd_conn_backlog_reserve()
  bypasses cap
- [Medium] ksmbd: ksmbd_conn_backlog_reserve() stalls teardown up to HZ
  on exit
- [Medium] ksmbd: global req_backlog atomic and smp_mb() regress
  hot-path scaling
- [Medium] ksmbd: wake_up_all() and speculative rollback cause O(N^2)
  wakeup storms
- [Medium] ksmbd: releasing req_backlog on worker start leaves active
  buffers unbounded
--

commit 8c8a3a036873597c185d85bd33ca0668ec7eff22
Author: Yonghun Shin <choam2426@78researchlab.com>

ksmbd: bound request buffers queued behind busy workers

This commit adds a global req_backlog counter to cap the total bytes of
queued ksmbd request buffers at 1/16 of RAM.  Connection threads reserve
space before allocating request_buf and wait on req_backlog_wq when the
limit is reached, and workers release the charge when handle_ksmbd_work()
starts.

> diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
> index 0535019d9f4e1..a6dc346702c88 100644
> --- a/fs/smb/server/connection.c
> +++ b/fs/smb/server/connection.c
> @@ -750,6 +750,49 @@ static void ksmbd_session_expiration_worker(struct w=
ork_struct *work)
>  #define SMB2_TRANSFORM_MIN_SUPPORTED_PDU_SIZE	\
>  	(sizeof(struct smb2_transform_hdr) + sizeof(struct smb2_hdr))
> =20
> +/*
> + * Bytes of request buffers that have been read but whose work has not
> + * started yet, summed over all connections.  When the workers are busy
> + * these buffers pile up in the queue, so readers stop reading new PDUs
> + * once the total reaches a share of RAM.
> + */
> +static atomic_long_t req_backlog =3D ATOMIC_LONG_INIT(0);
> +static DECLARE_WAIT_QUEUE_HEAD(req_backlog_wq);

[Severity: Medium]
Will updating a single global req_backlog and querying req_backlog_wq on
every request hurt multi-core scaling?

Every incoming PDU runs a global atomic_long_add_return() in
ksmbd_conn_backlog_reserve() on the reader CPU, then atomic_long_sub() and
wq_has_sleeper(&req_backlog_wq) (with an unconditional smp_mb()) in
handle_ksmbd_work() on the worker CPU, bouncing the cacheline across CPUs
even well below the limit.  Being unaligned in .bss in the same file as
read-mostly default_conn_ops also risks false sharing.

Using a percpu_counter and checking the waitqueue only near the limit
would avoid global contention on the common path.

> +
> +static long req_backlog_max(void)
> +{
> +	return min_t(unsigned long, totalram_pages() / 16,
> +		     LONG_MAX >> PAGE_SHIFT) << PAGE_SHIFT;
> +}
> +
> +void ksmbd_conn_backlog_release(long size)
> +{
> +	if (!size)
> +		return;
> +	atomic_long_sub(size, &req_backlog);
> +	if (wq_has_sleeper(&req_backlog_wq))
> +		wake_up_all(&req_backlog_wq);
> +}
> +
> +/* Always admit a request when nothing is queued, so a large PDU can pas=
s. */
> +static bool ksmbd_conn_backlog_reserve(struct ksmbd_conn *conn, long siz=
e)
> +{
> +	while (ksmbd_conn_alive(conn)) {
> +		long cur =3D atomic_long_add_return(size, &req_backlog);
> +
> +		if (cur =3D=3D size || cur <=3D req_backlog_max()) {
> +			conn->req_backlog =3D size;
> +			return true;
> +		}

[Severity: Medium]
Can req_backlog overflow signed long on 32-bit systems and bypass the cap?

With 4 KiB pages on 32-bit kernels (>=3D 32 GiB PAE/LPAE RAM),
req_backlog_max() clamps to LONG_MAX - 4095 (0x7ffff000), leaving less
headroom than a single 4 KiB+ PDU.  The speculative
atomic_long_add_return(size, &req_backlog) then wraps cur negative, so
cur <=3D req_backlog_max() evaluates true, admits the request, and leaves
req_backlog negative so later requests bypass throttling.  The same
unchecked addition in wait_event_freezable_timeout() wraps negative and
spuriously wakes waiters.

Using atomic64_t with a try_cmpxchg reservation avoids both signed
overflow and speculative over-counting.

> +		ksmbd_conn_backlog_release(size);

[Severity: Medium]
Can calling ksmbd_conn_backlog_release() on failed speculative
reservations trigger an O(N^2) wakeup storm?

When space opens for one request while N connections sleep on
req_backlog_wq, wake_up_all() wakes all N threads and they race into
atomic_long_add_return().  Up to N - 1 overshoot req_backlog_max() and
call ksmbd_conn_backlog_release(), which calls wake_up_all() again and
re-wakes threads that already went back to sleep.  Speculative additions
also transiently push req_backlog over req_backlog_max(), causing
concurrent smaller requests to fail and broadcast more wakeups.

Reserving with try_cmpxchg and using bounded or exclusive wakeups would
avoid both rollback wakeups and thundering herds.

> +		wait_event_freezable_timeout(req_backlog_wq,
> +					     atomic_long_read(&req_backlog) + size <=3D
> +					     req_backlog_max() ||
> +					     !atomic_long_read(&req_backlog), HZ);

[Severity: Medium]
Does wait_event_freezable_timeout() stall connection abort and server
shutdown for up to HZ?

The wait condition omits !ksmbd_conn_alive(conn), and neither
ksmbd_conn_abort() nor stop_sessions() wakes req_backlog_wq.  During
server reset or shutdown, stop_sessions() holds init_lock and ctrl_lock
while waiting for connection threads to exit, so throttled connections
delay teardown until the HZ timeout expires.

> +	}
> +	return false;
> +}

[Severity: High]
Can a single global req_backlog cap deadlock ksmbd across all connections
and CPUs?

ksmbd_workqueue_init() creates ksmbd-io with WQ_PERCPU (max_active =3D 0,
so 1024 active workers per CPU).  Active workers can block indefinitely in
smb2_lock() or smb2_notify() waiting for a subsequent unlock, close, or
cancel PDU.  Because ksmbd_conn_backlog_reserve() runs before reading the
PDU body and has no per-connection quota or control-PDU exemption, filling
one CPU's pool and global req_backlog wedges every connection thread
server-wide, even on idle CPUs:

CPU0 (ksmbd-io workers + conn A)     CPU1 (conn B, idle workers)
--------------------------------     ---------------------------
smb2_lock() / smb2_notify()
  1024 workers block waiting for
  unlock, close, or cancel PDU
conn A queues large PDUs
  req_backlog reaches max
                                     ksmbd_conn_handler_loop()
                                       ksmbd_conn_backlog_reserve()
                                         blocks before reading
                                         unlock / cancel PDU  <-- deadlock

Because ksmbd_conn_alive() returns true whenever open_files_count > 0,
connections holding locked or watched files never hit deadtime and the
deadlock persists until external disconnect or server teardown.

Separately, on small-RAM systems where a single PDU exceeds
req_backlog_max(), that PDU can only pass when req_backlog =3D=3D 0, so a
steady stream of smaller requests on other connections can starve it
indefinitely.

[ ... ]

> @@ -814,6 +859,8 @@ int ksmbd_conn_handler_loop(void *p)
>  		/* 4 for rfc1002 length field */
>  		/* 1 for implied bcc[0] */
>  		size =3D pdu_size + 4 + 1;
> +		if (!ksmbd_conn_backlog_reserve(conn, size))
> +			break;
>  		conn->request_buf =3D kvmalloc(size, KSMBD_DEFAULT_GFP);
>  		if (!conn->request_buf)
>  			break;

[Severity: High]
Does reserving req_backlog before t->ops->read() allow a remote slow-read
denial of service against all other connections?

ksmbd_tcp_readv() only decrements max_retries on -EAGAIN timeouts, so a
client that advertises a ~4 MiB PDU and trickles 1 byte every 6 seconds
keeps its reservation pinned indefinitely.  With default server settings,
roughly 16 slow-read connections per GiB of RAM fill req_backlog_max()
while workers are idle, blocking every other connection on the server (a
regression relative to before this patch, when slow readers did not stall
unrelated clients).

[ ... ]

> @@ -846,6 +893,10 @@ int ksmbd_conn_handler_loop(void *p)
>  			if (ksmbd_decompress_request(conn))
>  				break;
>  			pdu_size =3D get_rfc1002_len(conn->request_buf);
> +			/* Account for the decompressed buffer. */
> +			atomic_long_add(pdu_size + 5 - conn->req_backlog,
> +					&req_backlog);
> +			conn->req_backlog =3D pdu_size + 5;
>  		}

[Severity: High]
Can compressed SMB 3.1.1 requests bypass req_backlog_max() and defeat the
memory cap?

ksmbd_conn_backlog_reserve() only charges the compressed wire size (which
can be under 100 bytes), and __ksmbd_decompress_request() then
unconditionally allocates up to max_allowed_pdu_size + 5 bytes (~4 MiB by
default, up to 16 MiB) while the compressed buffer is still live.  The
subsequent atomic_long_add() accounts the delta without checking
req_backlog_max(), so concurrent connections pausing in t->ops->read() on
tiny compressed PDUs can simultaneously expand past the 1/16 RAM cap.

Also, when the decompressed PDU is smaller than the compressed wire PDU
plus header, atomic_long_add() decreases req_backlog without waking
req_backlog_wq, leaving waiters asleep until another release or HZ.

[ ... ]

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index f1e15ce803462..d8298d7662289 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c
> @@ -509,6 +509,8 @@ static void handle_ksmbd_work(struct work_struct *wk)
>  	struct ksmbd_conn *conn =3D work->conn;
> =20
>  	atomic64_inc(&conn->stats.request_served);
> +	ksmbd_conn_backlog_release(work->req_backlog);
> +	work->req_backlog =3D 0;
> =20
>  	__handle_ksmbd_work(work, conn);

[Severity: Medium]
Does releasing work->req_backlog before __handle_ksmbd_work() leave active
request buffers unbounded?

work->request_buf stays allocated until ksmbd_free_work_struct() runs
after __handle_ksmbd_work().  Both ksmbd-io (WQ_PERCPU) and
ksmbd-io-unbound (WQ_UNBOUND) pass max_active =3D 0 to alloc_workqueue(),
which resolves to WQ_DFL_ACTIVE (1024, per CPU for WQ_PERCPU).  Active
workers blocked in smb2_lock() or smb2_notify() on ~4 MiB PDUs can pin up
to 4 GiB per CPU while req_backlog stays at 0, still exhausting memory
despite the cap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223015829.1831=
9-1-choam2426@78researchlab.com?part=3D1
