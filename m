Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458696;
	b=PWCM9Mye7ZKYeaS0EHKDDgX8gh57/yBSS9BDL/ZcajGhfRJQxjeK+bAMncIS7lO4gap0
	 9sZ24bHsazbKNlXn9Y+ZWou/VdhwiG+rOdVMWDHbyqI3bnE5GwtKTSPdvUyqbq2ymufF3
	 GyeBZT52/+7XJQpz/5vfbdq5KRE/CYq9hnzQuo4Yb4iaCQbRo5iZz29Bkdy6co1DuoLXD
	 6LkR0Ob8HXas8rV+07hYU4TuULuiGR6dwbm0N6ugEQMFRQjigEwwGu4PLtA6OrXYcTK6P
	 079wBFmeNudGBSDNJ3g6PlMMRNn2eGf8PE8gE11xrmjVjExcmrUmj4poUOOgHN9l8YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cZIkyLvWI0VIXhaOKRbJF1lNHT2SITZSSDX3iOFmFoM=;
	b=z0fyxvrPcIJPjlZEo9fwPd8ns1L89hFhxaPoPrhh/DL9S/k5i4WLs0Y0379cnHHmUx/u
	 tDOFahNBY9hPyydlo5NUkxf2dnIr1NOvz5MpihaPkq9V6OBx3oIr7evO60PMymmkV0wN6
	 uAey8d8+1BUr6zDWcz6RFVbCpSQccUM0wgLBLMn2phTPhNiGeXdcJdUdzLMlwWAPxjwkP
	 mPBNP/yl4sB4wTW/YFU34J9CpD/m5KzHwNl+0UEO9MzFextDxuuw5ROUbCVEmwCUiNHcX
	 i8jw1NZ3eZdi66bttdk22LU6AzILj0S7/yMzl4NqKJxuq796skQHjPJ2f9Jy3XQV6JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HtlVdbO/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF41A606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 22:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtlVdbO/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CAE31F00936;
	Wed, 16 Dec 2026 22:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458695;
	bh=cZIkyLvWI0VIXhaOKRbJF1lNHT2SITZSSDX3iOFmFoM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=HtlVdbO/KvrYhYKBGdEe9zuMv00P9I4Vlg8MggqQS0m022CJO+mjPmtfl6MjV24nk
	 AuEVawUONiYzvLBSdTaHaxIH4CVn66bn6OfiiaGg41DTx60Hzokd01LL3so6zLHvwn
	 +6uLEBFwl9CGGh3J+Kab5P8+IIm/uqdJSQQ1rojVYNNEFDqTr75OGRPoglI6ABfk4k
	 7ry/PepjakEmW/qCTx5G61UDE2nxNu1MeOrX7DeQKBNkqmxktZ7l6p7PYGTCYCBPMY
	 LCtVBG5zXxY/EWUtZPBbMDhQpEtEci9XFwxhb4ZEb9c/Wf3zlw4bDSG0gVn2IphWPY
	 /h/3jwWoTJw8Q==
Message-ID: <sashiko-outbox-274081@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 21/24] smb: client: don't let compound_send_recv()
 clean up after a response
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <ef21cc3b8e8dae20fb161e280bcd955b65ea4a6c.1797453368.git.metze@samba.org>
References: <cover.1797453367.git.metze@samba.org>
 <ef21cc3b8e8dae20fb161e280bcd955b65ea4a6c.1797453368.git.metze@samba.org>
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
Date: Wed, 16 Dec 2026 22:04:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: client: hang in wait_for_response() on split or
  reordered compounds
--

commit f5f9601c08b77df45700b1e7f45c63c18344f52b
Author: Stefan Metzmacher <metze@samba.org>

smb: client: don't let compound_send_recv() clean up after a response

This commit prevents __compound_send_recv() from removing mids and
returning credits after a failed send or CIFS_NO_SRV_RSP request if any
mid has already been handed over to cifsd, waiting for the callbacks
instead.  It also synchronizes mid_state and callback updates under
mid_lock with is_smb_response() and checks for CifsExiting in SMB1's
allocate_mid().

> diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
> index 744e26d552861..50dfaa915a3a6 100644
> --- a/fs/smb/client/transport.c
> +++ b/fs/smb/client/transport.c

[ ... ]

> @@ -1178,40 +1183,110 @@ __compound_send_recv(const unsigned int xid, str=
uct cifs_ses *ses,

[ ... ]

> +			if (i < num_rqst - 1)
> +				mid[i]->callback =3D cifs_compound_callback;
> +			else
> +				mid[i]->callback =3D cifs_compound_last_callback;
> +		}
> +		spin_unlock(&mid[i]->mid_lock);
>  	}
>  	rc =3D smb_send_rqst(server, num_rqst, rqst, flags);

[ ... ]

> +		spin_lock(&server->mid_queue_lock);
>  		for (i =3D 0; i < num_rqst; i++) {
> -			delete_mid(server, mid[i]);
> -			cancelled_mid[i] =3D true;
> +			/* only the reference of the request */
> +			if (cifs_mid_handed_over_locked(server, mid[i], 1))
> +				handed_over =3D true;
>  		}
> -		cond_sock_shutdown(server);
> +		if (!handed_over) {
> +			for (i =3D 0; i < num_rqst; i++)
> +				__delete_mid_locked(server, mid[i]);
> +		}
> +		spin_unlock(&server->mid_queue_lock);
> +
> +		if (handed_over) {
> +			cifs_server_dbg(FYI, "send returned %d, but a mid was already handed =
over\n",
> +					rc);
> +			if (send_failed)
> +				cifs_signal_cifsd_for_reconnect(server, false);
> +			rc =3D 0;

[Severity: Medium]
Can wait_for_response() hang indefinitely on mid[0] if mid[num_rqst - 1]
completes before mid[0]?

Only mid[num_rqst - 1] gets the waking cifs_compound_last_callback(),
while earlier mids get cifs_compound_callback(), which never wakes the
waiter.

On the new handed_over path after a failed send, if mid[num_rqst - 1]
was already processed out of order while mid[0] is still
MID_REQUEST_SUBMITTED, __compound_send_recv() clears rc, signals
reconnect, and sleeps in wait_for_response(server, mid[0]):

CPU0                              cifsd
__compound_send_recv()
  smb_send_rqst()
                                  find_mid(mid[1])
                                  cifs_compound_last_callback(mid[1])
                                    cifs_wake_up_task()
  returns error (-EAGAIN)
  handed_over =3D true; rc =3D 0
  cifs_signal_cifsd_for_reconnect()
  cifs_server_unlock()
  wait_for_response(mid[0])       clean_demultiplex_info()
    sleeps on server->response_q    wake_up_all(&server->response_q)
                                    mid[0]->mid_state =3D MID_SHUTDOWN
                                    cifs_compound_callback(mid[0])
                                    exits  <-- waiter hangs forever

Neither cifs_abort_connection() nor post-MID_SHUTDOWN
clean_demultiplex_info() wakes server->response_q after running the
callbacks, so the caller stays stuck in wait_for_response() holding any
VFS or inode locks until killed.

The same lost wakeup happens during CifsInNegotiate if is_smb_response()
dequeues mid[0] without cifs_server_lock() before mid[1] is queued:
cifs_reconnect_once() runs mid[1]'s waking callback before
is_smb_response() sets MID_RC and runs cifs_compound_callback(mid[0]).

Waking server->response_q after completing mids in is_smb_response(),
cifs_abort_connection(), and clean_demultiplex_info() (or waking from
cifs_compound_callback() on non-normal completion) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797453367.gi=
t.metze@samba.org?part=3D21
