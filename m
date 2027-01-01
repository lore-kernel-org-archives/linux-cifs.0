Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795306;
	b=f+Kz/8MCpsVjI2IiGYx/ZKvKhaxmqBFdHM/MH30b6u/qkwpdxiXcENF1IPreCjOcZzk5
	 m034WLiOF49Oxdd7Xkk/cERyDBf1BpWd30IZP0Q+jRHPmdVfrdpwnprBtry3Lctkw6v0f
	 GIEXkz0fe1dJYMNDXHFsVDjtfLC3nI3QuMZG/SMi7WMAV1Olr1JognAOozMoBeHGON9Ij
	 I4Kjy7Yi2wTbNhR+1lHbjnEqGuvaOaSzTxVUY0dMAWaiTNfIhsdkQ0TZTbFJ6+9L6sF9K
	 TOTgInmO/f06X+1svAd+4vZYHSXKRFAzIoMSQOuS0sT2USIyBPr6exN8TzsdvqS/a4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795306;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m5pPWmz6mGsRXQmHWKWDAzwmNpXLbIQ6XNhsS9HBPKI=;
	b=I0FAXLCxJ4rzFEOezQ1+6P+JL9Y/5sWyDMTfEyNpgLgw5XaEuOhUNWL+miXNuuYS5TW+
	 w3cZPxDHUxVQuQNbZL+2DIpboDj4kGUzObmzoj/mxXKwmgtIu5QhH7KlnevvaSiqW3bAT
	 2FqfSTa7srv25VIJ5ieswK+Ces02f+Ej25ysZg3hMzKgoIzgxYoKA3ILPUYq3Ml151zLK
	 B1aDQVCU6lWtFmiIvL4MRzFMzBi0UPMEum0+ZRcOyGqUhsCsGYEuYY8vE39xlBjaklIz7
	 x+Y5BvqSATMvJbBD/i4QF7NYt8qOP6MvlfdHAvyu5hFqny4wslW3uCt60MyVn1zzUew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyTO4G8K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67217606A31F
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 09:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyTO4G8K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5F571F000C4;
	Fri,  1 Jan 2027 09:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798795306;
	bh=m5pPWmz6mGsRXQmHWKWDAzwmNpXLbIQ6XNhsS9HBPKI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eyTO4G8KDlCC1n6kQNVNQ+0eldbBDhH/RmQpzkz0XSzctUMihhSZcE+5AQwx120cg
	 kCE1cAVFGed+HbJ//+fav6Skn5cA2pbdYz665oEiS/QcP750xPFxB+dRcdnzEP63F6
	 H3isL5hofNOe08iMvDctN/Y7JhT2PSXPfyHmB57GPdJeVZPWlCdOFOENGeqI5NgjB0
	 HFthFnB+bygGfyCpTTHPaZX3LVEbjhWvAFw3YhWCehbWcMDXkAaJh67cA9mQyHFsYh
	 L2wQhHNMpdFndvNJyF+Vns2M/feqOjoETahSfeNkrna0zY7WK8C/BNzTTooHdeqq6c
	 c/xtg4viHU7lA==
Message-ID: <sashiko-outbox-294624@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.1.y] ksmbd: refuse encrypted messages that are not
 SMB2 requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taylor Phuong" <macncheesetay@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270101085917.24795-4-macncheesetay@gmail.com>
References: <20270101085917.24795-4-macncheesetay@gmail.com>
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
Date: Fri, 01 Jan 2027 09:21:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] ksmbd: ksmbd_conn_set_exiting() overwrites RELEASING
  causing transport UAF
- [Medium] ksmbd: missing transport shutdown in __handle_ksmbd_work()
  hangs RDMA
- [Medium] ksmbd: concurrent sess setup or logoff overwrites
  KSMBD_SESS_EXITING
--

commit b0fab630abfa8131fafdedc0a29a45a35034ee97
Author: Taylor Phuong <macncheesetay@gmail.com>

ksmbd: refuse encrypted messages that are not SMB2 requests

This partial backport adds a check in __handle_ksmbd_work() after
decryption to drop payloads that do not start with an SMB2 header or are
shorter than an SMB2 PDU, and marks the connection as exiting via
ksmbd_conn_set_exiting().

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index 3ca7fa8f6096b..46e25952025ff 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c
> @@ -184,6 +184,14 @@ static void __handle_ksmbd_work(struct ksmbd_work *w=
ork,
>  			return;
>  		work->encrypted =3D true;
> =20
> +		/* The decrypted payload must now be a complete SMB2 request. */
> +		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
=3D
> +			SMB2_PROTO_NUMBER ||
> +		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu)) {
> +			ksmbd_conn_set_exiting(conn);
> +			return;
> +		}

[Severity: Critical]
Can ksmbd_conn_set_exiting() overwrite KSMBD_SESS_RELEASING and cause a
use-after-free of conn->transport?

ksmbd_conn_set_exiting() unconditionally writes KSMBD_SESS_EXITING to
conn->status.  If the peer closes the connection right after sending the
malformed encrypted PDU, ksmbd_conn_handler_loop() can set
KSMBD_SESS_RELEASING and wait for active workers before this worker runs:

kworker                  conn_handler             oplock_breaker
__handle_ksmbd_work()    ksmbd_conn_handler_loop()
  decrypt_req()            ksmbd_conn_set_releasing()
                           wait_event(r_count =3D=3D 0)
  ksmbd_conn_set_exiting()
  ksmbd_conn_r_count_dec()
                                                  opinfo_get_list()
                                                    ksmbd_conn_releasing()
                                                    -> false (EXITING)
                           free_transport()
                             kfree(t)
                                                  __smb2_lease_break_noti()
                                                    ksmbd_conn_write()
                                                    <-- use-after-free

Because conn->status is reverted to KSMBD_SESS_EXITING, the
ksmbd_conn_releasing() check in opinfo_get_list() is bypassed.  A
concurrent lease or oplock break can then call ksmbd_conn_write() after
free_transport() frees conn->transport and nulls t->sock.

Transitioning conn->status to KSMBD_SESS_EXITING should not overwrite
KSMBD_SESS_RELEASING.

[Severity: Medium]
Does calling ksmbd_conn_set_exiting() without shutting down the transport
hang RDMA connections indefinitely?

Unlike TCP's ksmbd_tcp_readv(), which wakes after its 7-second receive
timeout, smb_direct_read() blocks in wait_event_interruptible() without a
timeout and never checks ksmbd_conn_alive().

Because ksmbd_conn_set_exiting() only updates conn->status and leaves
st->status as SMB_DIRECT_CS_CONNECTED, an idle RDMA connection stays hung
until the peer disconnects or ksmbd stops.  If the peer sends another PDU,
one more request is still queued before ksmbd_conn_handler_loop() exits.

RDMA already provides smb_direct_shutdown() as its .shutdown callback to
disconnect cm_id and wake wait_reassembly_queue, so calling
conn->transport->ops->shutdown() when present would avoid the hang.

[Severity: Medium]
Can a concurrent smb2_session_logoff() or smb2_sess_setup() overwrite
KSMBD_SESS_EXITING and keep the connection alive?

Because this backport relies solely on conn->status =3D=3D KSMBD_SESS_EXITI=
NG
to terminate ksmbd_conn_handler_loop(), a client can pipeline SMB2_LOGOFF
alongside the malformed encrypted PDU on the same connection:

kworker 0                        kworker 1
__handle_ksmbd_work()            smb2_session_logoff()
  decrypt_req()                    ksmbd_conn_set_need_reconnect()
                                   ksmbd_conn_wait_idle()
  ksmbd_conn_set_exiting()
  (work completes)
                                   ksmbd_all_conn_set_status(
                                     sess_id, KSMBD_SESS_NEED_SETUP)
                                     <-- overwrites KSMBD_SESS_EXITING

ksmbd_conn_alive() returns true for KSMBD_SESS_NEED_SETUP (and for
KSMBD_SESS_GOOD, which a concurrent smb2_sess_setup() can similarly write
when !ksmbd_conn_need_reconnect(conn)), so ksmbd_conn_handler_loop() never
closes the connection despite the protocol error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101085917.2479=
5-4-macncheesetay@gmail.com?part=3D1
