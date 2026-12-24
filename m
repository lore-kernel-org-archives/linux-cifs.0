Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085131;
	b=R82vmTaFqeFeAQA707O2I4ABQRs+pd4ZW6XduXsheeVzRJwf+86i4jVFgt87BUm7aK6s
	 wqVRbYLTJQmZclYj4yGvd4wEbatUkeiYUISOgl334AZbRDASFuTYeuZVHLXop5FF1Bv5q
	 3hjWkJ6ytZIpjPyDCfAfMJdmYskOYQUvIl0ShBKmnXc6MzIexl3grNC2G9tizzoFVjE3I
	 0L11l/BaFn98TLeCWzEm6R9mtQDeZbg+1X+CgPqEggXRcYQ2C/yBGXP810aDMsOfpRDpw
	 U2eqmYoii8eEiSTUzCFyPxFZElp/eeDO/PzyseCMl3QZ45jf43Hpu1Mf0r/jNUs/YQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085131;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x+pVF6WSFhVCZyDU9jpFBeNNGTG3ioNZ5Z4RKqAaTI0=;
	b=T3MCXJFTF6KbaGdEiBSda7c/mQ7rNhdS+OjTG0lCsomGVm//ioXv+uegaDeroZpCsjBZ
	 ETqVT3WougyErMUCWu1ofzabPWmqck/8CuzjqZ1l68UVm3W8KaIdULf6mA2jN9UZOiwVg
	 6QhRjB+H6WyjT+xBsDdYU+2jjzn05uhqUHm/wT7XY0WL3tX/GE/VUN4JZZQ3YIoOprohT
	 dqmwWvIRfzdGdoOkv+wYsdgNAvLestaLjsUZmJ61nDApMTy8AqSuWWJFO60hm8mZCuDH7
	 svu3sliuI+CQXFQI9th9Gpnk/OlerDHLzO9tqs1u1EO4MFyBPB/Z5+o1Fw9GjRKfHdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODHYK4SS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1C3606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 04:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODHYK4SS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55651F000D9;
	Thu, 24 Dec 2026 04:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798085130;
	bh=x+pVF6WSFhVCZyDU9jpFBeNNGTG3ioNZ5Z4RKqAaTI0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ODHYK4SS5j20vZsWA637sgW0LwP68e0jZ2yRrtT6gEwgTk2quCGpfvJJvFmZ5lEEb
	 1vuGJU7s7WH+qUa52H2i8aUFcDbmkayarn9CtJ+m0DqYTcsXVfLZSQ1/MeD0/yxRPs
	 zMwwpQKL6jvFXVaSBzcil8SK/uCpyBoug2IUeR3wclRpzi+3iHQZlcQVfK4VYww8PU
	 46Srd+Ivn4fMVhDwDusIEyx82hARGYlhIn0J/agnmzQ0FbrzvszPb2XBcFytH1wpX8
	 EKjNkXAJMxswYS4MBStSINsZMpDlhQVPjtKW2dpe+ysKONm8E3c/r73dFCPXi/rVZy
	 WEJa1TfApucyw==
Message-ID: <sashiko-outbox-286840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] cifs: reject large encrypted READ response for sync
 mids
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-cifs@vger.kernel.org
In-Reply-To: <20261224034642.98437-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224034642.98437-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 04:05:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] cifs: receive_encrypted_read() double-dequeues and strands
  async READ mids
- [Medium] cifs: sync READ completion race between decrypt offload and
  demux lookups
- [Low] cifs: duplicate sync READ rejection logic in smb2ops.c
--

commit b78ec9c167c10608c983063eee24baddb1100473
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

cifs: reject large encrypted READ response for sync mids

This commit rejects large encrypted SMB2_READ responses that match
synchronous mids in smb2_decrypt_offload() and receive_encrypted_read(),
marking them malformed instead of passing them to handle_read_data().

> diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
> index 54f6d5433653f..027a2fb1f6dc6 100644
> --- a/fs/smb/client/smb2ops.c
> +++ b/fs/smb/client/smb2ops.c
> @@ -5389,6 +5389,22 @@ static void smb2_decrypt_offload(struct work_struc=
t *work)
>  	if (mid =3D=3D NULL) {
>  		cifs_dbg(FYI, "mid not found\n");
>  		smb2_add_credits_from_hdr(dw->buf, dw->server);
> +	} else if (!mid->receive &&
> +		   ((struct smb2_hdr *)dw->buf)->Command =3D=3D SMB2_READ) {
> +		cifs_dbg(VFS,
> +			 "Unexpected large encrypted read for sync mid %llu\n",
> +			mid->mid);
> +		mid->credits_received =3D
> +			smb2_get_credits_from_hdr(dw->buf, dw->server);
> +#ifdef CONFIG_CIFS_STATS2
> +		mid->when_received =3D jiffies;
> +#endif
> +		spin_lock(&dw->server->mid_queue_lock);
> +		mid->mid_state =3D MID_RESPONSE_MALFORMED;
> +		spin_unlock(&dw->server->mid_queue_lock);
> +		mid_execute_callback(dw->server, mid);
> +		cifs_wake_up_task(dw->server, mid);
> +		release_mid(dw->server, mid);
>  	} else {

[Severity: Medium]
Can smb2_decrypt_offload() still race with cifs_demultiplex_thread() on a
synchronous SMB2_READ mid?

If a malicious server sends a large encrypted SMB2_READ (offloaded to
decrypt_wq when server->min_offload > 0 and server->in_flight > 1) followed
by a standard-sized response with the same MessageId,
receive_encrypted_standard() (and cifs_demultiplex_thread() via find_mid)
looks up the mid with non-dequeuing smb2_find_mid(), leaving it on
pending_mid_q for smb2_decrypt_offload() to claim concurrently:

cifs_demultiplex_thread           decrypt_wq
receive_encrypted_read()
  queue_work(decrypt_wq, ...)
receive_encrypted_standard()
  mid =3D smb2_find_mid()
                                  smb2_decrypt_offload()
                                    mid =3D smb2_find_dequeue_mid()
                                    mid->credits_received =3D ...
                                    mid->mid_state =3D MID_RESPONSE_MALFORM=
ED
                                    mid_execute_callback()
                                    cifs_wake_up_task()
handle_mid()
  mid->credits_received =3D ...     <-- data race
  mid->resp_buf =3D buf
  dequeue_mid()                   <-- overwrites mid_state, warns

This causes data races on mid->credits_received, mid->when_received,
mid->resp_buf, and mid->mid_state, triggers pr_warn_once("trying to dequeue
a deleted mid\n"), and can corrupt credit accounting, overwrite
MID_RESPONSE_MALFORMED with MID_RESPONSE_RECEIVED, or leak mid->resp_buf.

[ ... ]

> @@ -5517,11 +5533,33 @@ receive_encrypted_read(struct TCP_Server_Info *se=
rver, struct mid_q_entry **mid,
>  	if (rc)
>  		goto free_pages;
> =20
> -	*mid =3D smb2_find_mid(server, buf);
> +	if (((struct smb2_hdr *)buf)->Command =3D=3D SMB2_READ)
> +		*mid =3D smb2_find_dequeue_mid(server, buf);
> +	else
> +		*mid =3D smb2_find_mid(server, buf);

[Severity: High]
Does calling smb2_find_dequeue_mid() for all SMB2_READ responses
double-dequeue and strand async READ mids?

Async READ mids (where (*mid)->receive is set) are removed from
server->pending_mid_q with mid->deleted_from_q =3D true here, then fall into
the else branch and call handle_read_data() with is_offloaded =3D false.  On
every normal non-offloaded large encrypted async READ, handle_read_data()
calls dequeue_mid(), which sees mid->deleted_from_q =3D=3D true and triggers
pr_warn_once("trying to dequeue a deleted mid\n").

When handle_read_data() returns negative (for example -1 on STATUS_PENDING
or STATUS_NETWORK_SESSION_EXPIRED), receive_encrypted_read() does not
re-queue *mid onto pending_mid_q or run its callback on reconnect, and
cifs_demultiplex_thread() only drops its lookup reference via
release_mid().  Because *mid is already off pending_mid_q, cifs_reconnect()
misses it and later responses fail lookup, so smb2_readv_callback() never
runs, permanently hanging the async netfs read (holding locked folios) and
leaking the mid and its references.

>  	if (*mid =3D=3D NULL) {
>  		cifs_dbg(FYI, "mid not found\n");
>  		smb2_add_credits_from_hdr(buf, server);
>  		rc =3D -1;
> +	} else if (!(*mid)->receive &&
> +		   ((struct smb2_hdr *)buf)->Command =3D=3D SMB2_READ) {
> +		cifs_server_dbg(VFS,
> +				"Unexpected large encrypted read for sync mid %llu\n",
> +			(*mid)->mid);
> +		(*mid)->credits_received =3D smb2_get_credits_from_hdr(buf, server);
> +#ifdef CONFIG_CIFS_STATS2
> +		(*mid)->when_received =3D jiffies;
> +#endif
> +		spin_lock(&server->mid_queue_lock);
> +		(*mid)->mid_state =3D MID_RESPONSE_MALFORMED;
> +		spin_unlock(&server->mid_queue_lock);
> +		mid_execute_callback(server, *mid);
> +		cifs_wake_up_task(server, *mid);
> +		server->lstrp =3D jiffies;
> +		release_mid(server, *mid);
> +		*mid =3D NULL;
> +		*num_mids =3D 0;
> +		rc =3D 0;

[Severity: Low]
This isn't a bug, but the synchronous SMB2_READ rejection sequence here
duplicates the block in smb2_decrypt_offload() and already diverges in
logging (cifs_server_dbg() vs cifs_dbg()).  Extracting a shared static
helper taking struct TCP_Server_Info *server would avoid duplication and
keep both paths consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224034642.9843=
7-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
