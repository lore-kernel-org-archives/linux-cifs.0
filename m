Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079692;
	b=VAHJxaRrf1CLYCTRUNEPKXlX2zphnfTaxEY7OvnxUeGwRBwNwm4KxH4LIsoFasnRSkDd
	 dkWlGUm0imBpd7wPBYMafNBohgApEhRDJ6NttvL8CY2iBP9slZsaX6PHSOkegh3ZZByc0
	 /NbAz/fu9qJtF07sN2DoSi9X2R0djg7QMTO6F+V3Vxog2TsoL8eG7qU3e3Qqmm3MOkLtA
	 VP6RoXlEQd9V/P4S/REPG+QmfvPmF+qVIlP6lguzWSwswslio0TL8ZqeKODR35Pbv/Wcl
	 MiQ3jJEfsngYwhzAaEBbZbJrt1YODLz0ycJEMa47VFFWvWa5Y91/0uIRgQ9ZeOKUgjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079692;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AkgTu6G+7VKI+cSpQkEOqm9ud+EI9MF8WXo+GROn9tA=;
	b=vvZVan2cyIUeyzgr3yix+2C8YH3TcXjkXe+IcF0e3B3293GoB+Gt4KatuwqnuVDGESaj
	 TIShKQNJTorI9U0LUbuMWp59iXcKEJfLeApMl2/2n6msSve23hrYzTO7aHoR+wHwH9Wqg
	 vQ1DKCVAunK7HosWjdQfGqmKchOUJaarlPSkDJzzb/acWnM+/Zmtc0PonlyQIrZ4MCzik
	 +esjjQQrJvh2KFYnOL6r5Rxexj3Hd+2B1xxcl0aENnDCDg2+cGuUlz2E6Vqn9F5UfaWZe
	 /I3uO7tt6q3kYUR2TpfdJy7u0HaJ53pNyx747qsupnEhKzooRAlwE3XuzAw5/Eyyqdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2wysMlR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4292606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2wysMlR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B23B1F000D9;
	Thu, 24 Dec 2026 02:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079692;
	bh=AkgTu6G+7VKI+cSpQkEOqm9ud+EI9MF8WXo+GROn9tA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=N2wysMlRfQNEoWMhD7ZyBkjNdi38Aq8XfubJ5p4gIAn4ix/rrTwwrHg7NjIYCRt5w
	 ANHpqVdicYibFLjXT7A27moCDEsaQd05DXLpII6LnFZpqreLjs4psuOnxpOc56t7cu
	 x+iIqwS0FfnJXEyeyqLMjX+nRCqMH319WuCQ5H5LMIqfROosroLgp+okTjINHPn0D+
	 lSoBJ6xdags8+11VH4LTy4pqPU7gPlrWOE0R+u5McWQW8b/0CLpO2OXHVPgdMTTD2r
	 uoFVoMuEifF9KRnzdZVeunYrovEqv/fA3k2IAxHbX6F4L/xp2tp8D1Ec9V/1zji3zr
	 ZolmU5KC9EhEw==
Message-ID: <sashiko-outbox-286769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] cifs: reject large encrypted READ response for sync
 mids
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-cifs@vger.kernel.org
In-Reply-To: <20261224021317.57129-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224021317.57129-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 02:34:52 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] cifs: receive_encrypted_read() wakes sync waiter before mid
  callback
- [Medium] cifs: smb2_add_credits_from_hdr() on sync READ mid bypasses
  65000 credit cap
- [Low] cifs: missing when_received timestamp in smb2_decrypt_offload()
- [Low] cifs: unnecessary wake_up_all() on response_q for malformed sync
  read
--

commit 8056339ece7daab881d8ec57b886ca695a4cf127
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

cifs: reject large encrypted READ response for sync mids

This commit rejects oversized encrypted SMB2_READ responses that match a
synchronous mid (mid->receive =3D=3D NULL) in both receive_encrypted_read()
and smb2_decrypt_offload(), completing the mid as malformed instead of
passing mid->callback_data to handle_read_data().

> diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
> index 54f6d5433653f..c5390d7a5e734 100644
> --- a/fs/smb/client/smb2ops.c
> +++ b/fs/smb/client/smb2ops.c
> @@ -5389,6 +5389,18 @@ static void smb2_decrypt_offload(struct work_struc=
t *work)
>  	if (mid =3D=3D NULL) {
>  		cifs_dbg(FYI, "mid not found\n");
>  		smb2_add_credits_from_hdr(dw->buf, dw->server);
> +	} else if (!mid->receive &&
> +		   ((struct smb2_hdr *)dw->buf)->Command =3D=3D SMB2_READ) {
> +		cifs_dbg(VFS,
> +			"Unexpected large encrypted read for sync mid %llu\n",
> +			mid->mid);
> +		smb2_add_credits_from_hdr(dw->buf, dw->server);

[Severity: Medium]
Can calling smb2_add_credits_from_hdr() here (and in
receive_encrypted_read()) let server->credits transiently exceed the
65000 cap before smb2_add_credits() clamps it?

Unlike smb2_add_credits(), smb2_add_credits_from_hdr() adds
CreditRequest directly to server->credits without clamping and wakes
server->request_q immediately.  If a concurrent async read or write
enters smb2_wait_mtu_credits() while server->credits is at least 65544,
scredits * SMB2_MAX_BUFFER_SIZE overflows 32-bit unsigned int to 0,
producing zero-length netfs subrequests and leaking server->in_flight.

Storing mid->credits_received via smb2_get_credits_from_hdr(), as
handle_mid() does, would let cifs_compound_callback() clamp credits and
decrement server->in_flight together under server->req_lock.

> +		spin_lock(&dw->server->mid_queue_lock);
> +		mid->mid_state =3D MID_RESPONSE_MALFORMED;
> +		spin_unlock(&dw->server->mid_queue_lock);
> +		mid_execute_callback(dw->server, mid);

[Severity: Low]
Should this branch record mid->when_received =3D jiffies under
CONFIG_CIFS_STATS2?

Both dequeue_mid() in receive_encrypted_read() and the sibling
completion path in smb2_decrypt_offload() set it; omitting it leaves
when_received at 0 and produces a bogus elapsed time in __release_mid()
slow-response diagnostics.

> +		wake_up_all(&dw->server->response_q);
> +		release_mid(dw->server, mid);

[Severity: Low]
Is wake_up_all() on response_q necessary here and in
receive_encrypted_read() for a single malformed sync READ mid?

Every synchronous waiter on the connection sleeps on server->response_q,
so wake_up_all() spuriously wakes unrelated tasks (and is redundant for
standalone SMB2_read(), whose callback already wakes the waiter).
Calling cifs_wake_up_task() instead wakes only mid->callback_data while
leaving MID_RESPONSE_MALFORMED intact.

[ ... ]

> @@ -5522,6 +5534,16 @@ receive_encrypted_read(struct TCP_Server_Info *ser=
ver, struct mid_q_entry **mid,
>  		cifs_dbg(FYI, "mid not found\n");
>  		smb2_add_credits_from_hdr(buf, server);
>  		rc =3D -1;
> +	} else if (!(*mid)->receive &&
> +		   ((struct smb2_hdr *)buf)->Command =3D=3D SMB2_READ) {
> +		cifs_server_dbg(VFS,
> +			"Unexpected large encrypted read for sync mid %llu\n",
> +			(*mid)->mid);
> +		smb2_add_credits_from_hdr(buf, server);
> +		dequeue_mid(server, *mid, true);
> +		wake_up_all(&server->response_q);
> +		rc =3D 0;
> +		goto free_pages;

[Severity: Medium]
Does waking the waiter here before mid_execute_callback() runs leave
server->in_flight inflated while cifs_demultiplex_thread() is still
cleaning up?

Unlike smb2_decrypt_offload(), receive_encrypted_read() wakes the waiter
before freeing dw->buffer and returning to cifs_demultiplex_thread(),
where mid_execute_callback() decrements server->in_flight:

cifs_demultiplex_thread           waiter
receive_encrypted_read()
  dequeue_mid(server, *mid, true)
  wake_up_all(&server->response_q)
                                  wait_for_response() returns -EIO
                                  wait_for_compound_request()
                                    in_flight !=3D 0  <-- skips -EDEADLK
                                    wait_for_free_credits() (60s stall)
  bvecq_put(dw->buffer)
  return 0
mid_execute_callback()
  add_credits() -> in_flight--

If the woken task starts a follow-up compound request needing more
credits than available while this was the only in-flight request,
wait_for_compound_request() sees stale server->in_flight =3D=3D 1 and stalls
in wait_for_free_credits() for 60 seconds instead of returning -EDEADLK.
Invoking mid_execute_callback() before waking the waiter and returning
-1 (after updating server->lstrp =3D jiffies) would keep the completion
order consistent with smb2_decrypt_offload().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224021317.5712=
9-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
