Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076059;
	b=dW7iCK+Zwyd2fkJX14ZpMsQAp4hKB1Zat/MdQiY0xd2jskbUTe9XnruBKrGVYFXONT0B
	 BaM+jsquG24OMIgkkBF5So9bGELj0Z7qVQ0pNvsKbYI+KEhL+0MsoYLdrMnBNF9V6/NeZ
	 406I/Qtb8GlF7cvH+j/lXMWwm0YrZQ3OE/pUOCuNr/JN9JzO35DPVirvsabQyvbsMsCD7
	 nUVjPnCFvlnJtmkwVqnyWsfgHzJoXyXGeY5QihgQ4vraC+wwfLoUtygF7hVmJO86FHg9A
	 BCjvp+PfPHIQpEMo3Z4HaJRYA3zn94E5RC54I1OY2zuirZCmSP7JfoaDZYQGv1RcyFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I4dyAEjcWICXwDdIw6AoEMg10X1SQ1GS+3QSpk1qSLU=;
	b=OvBGg+bNo2RAc3jKYxDM4iVClcef/yu2dwWBOf4NqW5vHoZ3jfUnbLhoxzAumpj6lp1B
	 9Ni0+VYbysoZx1xhfN+dizbmT2VNkNkw8d9b1mO7ocyyIxh8J5hf6a9p/06A+v9Jwduwr
	 beHnZ8GfMmgu1VHwZZsZnWUEXimt2uE8p8UnCiIxJoxDH3QsU6Pl330ddseTVoSP2qJZz
	 12Zzy2v+29kaDD/tjqvOmvJzzXE7eaCCgTpAIj1brplBObMF1Q6FSf2kabql0CH1Csx9M
	 S2olSX7n5N6rnzWwx2QV4znhPZKKi95XOhUD87LdYHO8jiuogWQHo8lLpLsRKgXU7cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+c0B4Hl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF2C5606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+c0B4Hl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43C3A1F000DA;
	Thu, 24 Dec 2026 01:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798076059;
	bh=I4dyAEjcWICXwDdIw6AoEMg10X1SQ1GS+3QSpk1qSLU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T+c0B4Hl10tj2kqYrbAXqDuz/6CWRaYlz5o6iw+7ogCVCnouhGy7IGmP33vLYZcYA
	 YuS+Xib0h20UodSYXXavLBzDDJ0zCrjOAIu9VtSEYBM9Ne/ISboAT5JZXajHqxdXR/
	 lsIQLXujnUu2vIjird7xOBYk51li7TN86EKMRfhJGStsPi1r/EOZoQIx3j5RqHtV0f
	 kABArprdvLhY0IyjYx5UxVvBCCU0NeKTCibOd691fKLuR5ZkroOKD8tqfL3keBZKJJ
	 9+wf1oqpf1XkQTQ7XVy1bCjJxNpB4YzMhaMOExgnv6EcxaDjtaYojiT6zlCOB6/F5f
	 tWSVOqtlTStAQ==
Message-ID: <sashiko-outbox-286716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: bound the request buffers held per connection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224012006.772-1-choam2426@78researchlab.com>
References: <20261224012006.772-1-choam2426@78researchlab.com>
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
Date: Thu, 24 Dec 2026 01:34:18 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ksmbd: halting socket reads on req_bytes full causes protocol
  self-deadlocks
- [Medium] ksmbd: 1x max PDU req_bytes cap collapses concurrent write
  queue depth
- [Medium] ksmbd: unconditional wake_up() in ksmbd_conn_charge_request()
  adds contention
- [Medium] ksmbd: ksmbd_request_charge() serializes encrypted reads with
  compression
- [Medium] ksmbd: ksmbd_tcp_peer_closed() misses zero-window peer close
  until keepalive
--

commit e40767ecf86ba53b5c0e76e012c9921a8f7c2160
Author: Yonghun Shin <choam2426@78researchlab.com>

ksmbd: bound the request buffers held per connection

This commit tracks the request buffer bytes held by active works on each
connection and pauses reading from a connection once its charged bytes reach
ksmbd_max_allowed_pdu_size().  It also adds a peer_closed transport op to
poll for disconnects while paused and wakes waiting handlers in
stop_sessions().

> diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
> index 0535019d9f4e1..6ad02d90fcf57 100644
> --- a/fs/smb/server/connection.c
> +++ b/fs/smb/server/connection.c

[ ... ]

> @@ -421,6 +422,41 @@ void ksmbd_conn_try_dequeue_request(struct ksmbd_wor=
k *work)
>  	wake_up_all(&conn->req_running_q);
>  }
> =20
> +/*
> + * Charge the request buffer of @work to its connection as @size bytes, =
in
> + * place of what was charged for it before.  The charge stays until the =
work
> + * frees the buffer, also while the work waits for a lock or a change
> + * notification.
> + */
> +void ksmbd_conn_charge_request(struct ksmbd_work *work, unsigned int siz=
e)
> +{
> +	struct ksmbd_conn *conn;
> +	long delta =3D (long)size - (long)work->req_charge;
> +
> +	if (!delta)
> +		return;
> +
> +	conn =3D work->conn;
> +	work->req_charge =3D size;
> +	atomic_long_add(delta, &conn->req_bytes);
> +	if (delta < 0)
> +		wake_up(&conn->req_running_q);
> +}

[Severity: Medium]
Can this unconditional wake_up() add hot-path lock contention and spurious
wakeups on conn->req_running_q?

wake_up() acquires spin_lock_irqsave(&wq_head->lock) even when the waitqueue
is empty, so calling it whenever delta < 0 doubles the per-request waitqueue
lock acquisitions right after ksmbd_conn_try_dequeue_request().

Because handle_ksmbd_work() calls ksmbd_conn_try_dequeue_request() before
ksmbd_free_work_struct() releases the req_bytes charge, a throttled handler
is also woken prematurely and sleeps again until this uncharge wakes it.  In
addition, ksmbd_tcp_writev() sleeps non-exclusively on conn->req_running_q,
so request uncharges spuriously wake blocked TX writers to contend on
tt->tx_lock, and TX drains wake a throttled handler.

Checking for a threshold crossing with atomic_long_add_return() plus
smp_mb__after_atomic() and waitqueue_active(), or using a dedicated waitque=
ue,
would avoid both the lock traffic and the cross-waiter wakeups.

> +
> +/* The requests of @conn hold a maximum-size request worth of buffers */
> +static bool ksmbd_conn_req_bytes_full(struct ksmbd_conn *conn)
> +{
> +	return atomic_long_read(&conn->req_bytes) >=3D
> +		ksmbd_max_allowed_pdu_size(conn);
> +}

[Severity: Medium]
Does capping req_bytes at 1x ksmbd_max_allowed_pdu_size() collapse concurre=
nt
write queue depth on a connection?

ksmbd_max_allowed_pdu_size() is SMB3_MAX_MSGSIZE (16 KiB) plus max_write_si=
ze,
so a single 4 MiB SMB2_WRITE leaves under 16 KiB of headroom.  A second
concurrent max-size write (or any >16 KiB request alongside the first) hits
the limit and stops reading until ksmbd_free_work_struct() frees the buffer
after the VFS write and reply complete.

That limits a connection to at most two in-flight max-size writes (2 MiB to=
tal
on SMB 2.1), which can cap single-connection throughput on fast or high-BDP
networks and multi-core storage backends.

[ ... ]

> @@ -786,6 +822,27 @@ int ksmbd_conn_handler_loop(void *p)
>  			goto recheck;
>  		}
> =20
> +		/*
> +		 * Likewise stop reading from this connection while its requests,
> +		 * including those that wait in a worker, hold a maximum-size
> +		 * request worth of buffers.  The client then waits in TCP flow
> +		 * control, and the other connections are not affected.
> +		 *
> +		 * Waiting requests are only cancelled when the connection ends,
> +		 * so check every second whether the client has closed it, and
> +		 * then end it without reading the rest: a compressed request
> +		 * can take far more memory than it takes on the wire.
> +		 */
> +		if (ksmbd_conn_req_bytes_full(conn)) {
> +			if (ksmbd_conn_peer_closed(conn))
> +				break;
> +			wait_event_interruptible_timeout(conn->req_running_q,
> +							 !ksmbd_conn_req_bytes_full(conn) ||
> +							 !ksmbd_conn_alive(conn),
> +							 HZ);
> +			continue;
> +		}

[Severity: High]
Can halting all reads on the multiplexed connection here cause protocol
self-deadlocks?

While ksmbd_conn_req_bytes_full() is true, ksmbd_conn_handler_loop() never
calls t->ops->read(), so control PDUs on the same connection cannot be
received:

handler                             kworker
ksmbd_conn_handler_loop()           smb2_notify() / smb2_lock()
                                      /* holds full request_buf charge */
                                      wait_event_interruptible(...)
  ksmbd_conn_req_bytes_full() =3D=3D true
  wait_event_interruptible_timeout(...)  <-- never reads CANCEL/CLOSE/unlock

Once waiting requests fill req_bytes (e.g., compounded WRITE +
SMB2_CHANGE_NOTIFY, or ~600 waiting requests with a 64 KiB max_write_size),
the client's SMB2_CANCEL, SMB2_CLOSE, or unlock is never read.

Because open handles keep conn->stats.open_files_count > 0, ksmbd_conn_aliv=
e()
bypasses server_conf.deadtime and the connection hangs until disconnect.

A similar stall hits oplock and lease breaks: if a client pipelines requests
reaching the cap, workers in smb2_break_notify_with_interim() ->
smb2_break_wait() cannot receive the SMB2_OPLOCK_BREAK ACK until
OPLOCK_WAIT_TIME (35 s) expires and calls ksmbd_invalidate_durable_fd().

[ ... ]

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index f1e15ce803462..5d7cb474ab5f1 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c

[ ... ]

> @@ -517,6 +521,22 @@ static void handle_ksmbd_work(struct work_struct *wk)
>  	ksmbd_conn_r_count_dec(conn);
>  }
> =20
> +/*
> + * Bytes to charge for the request buffer of a new work.  An encrypted
> + * request can turn out to be compressed once its work has decrypted it,=
 so
> + * until then charge it as the largest request it can be decompressed to.
> + */
> +static unsigned int ksmbd_request_charge(struct ksmbd_conn *conn, void *=
buf)
> +{
> +	/* 4 for rfc1002 length field, 1 for implied bcc[0] */
> +	unsigned int size =3D get_rfc1002_len(buf) + 5;
> +
> +	if (conn->compress_algorithm !=3D SMB3_COMPRESS_NONE &&
> +	    conn->ops->is_transform_hdr && conn->ops->is_transform_hdr(buf))
> +		size =3D max(size, ksmbd_max_allowed_pdu_size(conn) + 5);
> +	return size;
> +}

[Severity: Medium]
Won't charging every encrypted PDU at least ksmbd_max_allowed_pdu_size() + 5
serialize receives on encrypted SMB 3.1.1 connections that negotiated
compression?

decode_compress_ctxt() sets conn->compress_algorithm whenever a client
advertises LZ77 at NEGOTIATE time, even when requests are uncompressed.  A
single encrypted request of any size (including small metadata or READ
requests) then makes ksmbd_conn_req_bytes_full() true immediately.

ksmbd_conn_handler_loop() must sleep until a worker is scheduled, runs
decrypt_req(), and lowers the charge in __handle_ksmbd_work(), collapsing
pipelined receives and parallel multi-core decryption into one-at-a-time
lockstep.

[ ... ]

> diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
> index 09ec711996259..fcc6cde851b3b 100644
> --- a/fs/smb/server/transport_tcp.c
> +++ b/fs/smb/server/transport_tcp.c
> @@ -496,6 +496,12 @@ static int ksmbd_tcp_read(struct ksmbd_transport *t,=
 char *buf,
>  	return ksmbd_tcp_readv(TCP_TRANS(t), &iov, 1, to_read, max_retries);
>  }
> =20
> +/* Set once a FIN or a reset has been received */
> +static bool ksmbd_tcp_peer_closed(struct ksmbd_transport *t)
> +{
> +	return READ_ONCE(TCP_TRANS(t)->sock->sk->sk_shutdown) & RCV_SHUTDOWN;
> +}

[Severity: Medium]
Can ksmbd_tcp_peer_closed() miss a peer close under TCP zero-window flow
control and leave the dead connection pinned until keepalive expires?

When ksmbd_conn_handler_loop() stops reading and the server advertises a ze=
ro
window while the client has unsent data, a client close() queues its FIN
behind that data.  Once tcp_probe_timer() exhausts tcp_orphan_retries, it
aborts via tcp_write_err() -> tcp_done_with_error() without sending a RST.

On the server, sk->sk_shutdown & RCV_SHUTDOWN stays 0, so
ksmbd_tcp_peer_closed() keeps returning false.  With open files bypassing
server_conf.deadtime in ksmbd_conn_alive(), the dead connection, its buffer=
s,
and open handles stay pinned until SO_KEEPALIVE expires (2 hours by default=
).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224012006.772-=
1-choam2426@78researchlab.com?part=3D1
