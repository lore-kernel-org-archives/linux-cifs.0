Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998377;
	b=GRKeoyaJiB9McryJ9AixNkmFsj7Gr6qhqJaIgenMAgXcBMmqxeXrpui0t9vyc1OxdM/V
	 i0082DevNZRNu4MQBndyF5fGMDEJql3QO7Ap9KRVrSiJtN4lrX7nlIB1iBloj8nPPmZbi
	 eydVgIoHrKkX48SWYkweNzc9uJNi3MZmG1a+KgNuGl/p0bQO+x5xcbz+PRuehntsBBOX3
	 k5zZ594cLoFUx9sDoVJBpa3h928MMwtfXdbuUiFwrJYAYF7QIX8uyRW2mOfZIhc6+5Zcy
	 I8q0+pIYvml5swZBAQu4fYH9IjHkH+reZpmQ1CS/T8HGDT3C8RFJwiMN6jBY+ScfBqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998377;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AoMeP/bNxciprvZbrN+Tp6AerXo4OsErHzopAd916v8=;
	b=IYULBryzt/SQ0w8yeXhPhSdahT9gqaaNllUuZz+Z3mjUl/3zxlphOfxmsMmvXGL/YhBA
	 uaiU524Bp8D3a5oJJ9DZX/ie6GDl55kPdpiuKW24hnpQWF50qEimHJ11EVAVdETUbcUgv
	 0nWolN51ExJ+RAzbUyPBvJ1QyxzUCNqygEmgZo3HcH0iaBLseGyP7PRi2Vk8lRWMWYx6m
	 JRt9h/5CUaUAAa2+9Q9IRalqFSSF4tZsZicfJS4NjHAzDNwxagAb3sMIQjT390SXDT8ER
	 9QgG8wPaRCqufsddHNoLs/RJeSd0YWxoT6GlyGoLGACHdpPBtWxnQehT6dly2esGxvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkVpfsQH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8532D606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 14:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkVpfsQH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166021F0092B;
	Fri, 11 Dec 2026 14:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998377;
	bh=AoMeP/bNxciprvZbrN+Tp6AerXo4OsErHzopAd916v8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MkVpfsQHaV04LVp39swhYG9zUM39jaNf8UQbaYQ+iPz7wO949mUg+wD7xf83f4CTd
	 5S7xIEQkAqHaZ8Bv+gqlHCMdYqHMmo/3sQXGnPEhmlM62v7cGq2/qCLoNBfiHW06CF
	 dluFFqcwI+cQyfWlYSg1BcuQCUZ7KrT+Z10mWuMEIYYV08+kx8oD8Kq/fk1lzwCiQe
	 kFIl5DzJaAHFyRaJ8B2sJnGBRcmek9t0/2jhfr2T35ezuXsfSCrvAk8UFAaesgwrHY
	 dgL9vRSJcbGkOphAMTq4muqHoZhKLnpvaOvS9pVDXViIf+ri/7B3BzhngW2lSeQm2J
	 JcmhPHt04ijgA==
Message-ID: <sashiko-outbox-263633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 16/18] smb: client: don't release the transport under
 a sending request on exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <2684e5345512fd4a15d789f294dfb2c91c1c0952.1796995435.git.metze@samba.org>
References: <cover.1796995434.git.metze@samba.org>
 <2684e5345512fd4a15d789f294dfb2c91c1c0952.1796995435.git.metze@samba.org>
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
Date: Fri, 11 Dec 2026 14:12:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] smb: client: smb_send_kvec() skips fast-fail on CifsExiting
  during exit
- [Low] smb: client: missing Fixes trailer for dc96f01d54cc in
  cifs_check_receive()
--

commit b2cbcd2d7c6ed4d112e88ae747f648844310c551
Author: Stefan Metzmacher <metze@samba.org>

> smb: client: don't release the transport under a sending request on exit
>
> clean_demultiplex_info() releases server->ssocket and destroys the
> SMB Direct connection without cifs_server_lock(), after just giving the
> requests 125 ms to exit. But the senders use the transport under that
> lock: __smb_send_rqst() and cond_sock_shutdown() use server->ssocket,
> smbd_send() relies on server->smbd_conn not being destroyed while the
> lock is held. A request that already passed the status checks can still
> be sending, e.g. blocked in sock_sendmsg() for up to the send timeout,
> when the server goes away, e.g. on umount or when a channel is removed:
>
> CPU0                              cifsd
> compound_send_recv()
>   cifs_server_lock(server)
>   __smb_send_rqst()
>     smb_send_kvec()
>       sock_sendmsg(ssocket)
>                                   clean_demultiplex_info()
>                                     msleep(125)
>                                     sock_release(server->ssocket)
>                                     server->ssocket =3D NULL
>     tcp_sock_set_cork(ssocket->sk)  <-- use-after-free
>
> The same happens with smbd_send() and smbd_destroy().
>
> Release the transport under cifs_server_lock(), like
> cifs_abort_connection() does, which waits for a request that is still
> sending. But such a request may wait until the connection breaks: an
> SMB Direct send for send credits, which can take minutes, as cifsd no
> longer processes the received messages that would grant them, a TCP
> send for up to the send timeout, again after each partial progress.
> So disconnect the transport first with the new
> cifs_shutdown_transport(), which wakes up such a sender, before waiting
> for the lock.
>
> For SMB Direct it uses the new smbd_shutdown(), which holds the
> smbdirect socket via a reference. For TCP it calls
> kernel_sock_shutdown() on server->ssocket, which is safe, as only cifsd
> changes it once the server is visible (see below), under
> cifs_server_lock(), and the other callers hold that lock.
>
> The reconnect has the same problem: cifs_abort_connection() took
> cifs_server_lock() before the transport was shut down or destroyed, so
> it shuts it down first now as well, the extra shutdown in
> cifs_tcp_ses_needs_reconnect() right before isn't needed anymore.
> cond_sock_shutdown() only shut down a TCP socket, so a failed
> smbd_send() that left the connection up didn't trigger the reconnect,
> it uses cifs_shutdown_transport() now as well.
>
> A send that fails as the transport was shut down on purpose isn't
> logged as an error anymore, if the reconnect or the exit was started by
> the time the send failed.
>
> SMB1 reconnected from cifs_check_receive() after a failed signature
> check, mostly in the context of a request, which could replace or
> release server->ssocket while cifsd still used it without a lock, or
> create a new socket after clean_demultiplex_info() released the old one,
> which nobody would release. Let cifsd do the reconnect instead, like for
> all other errors, by marking the server for a reconnect and shutting the
> transport down with cond_sock_shutdown(), which doesn't shut down a new
> socket, if cifsd already reconnected meanwhile, so that only cifsd
> changes the transport.
>
> The 125 ms sleep, which only gave the requests time to stop using the
> transport, is not needed anymore. cifsd now waits for every holder of
> cifs_server_lock() before it releases the transport, also e.g. for a
> DNS upcall of the DFS target matching, which is bounded by its timeout.
>
> An iWARP connection is only disconnected gracefully, so a send that
> already waits for its send completions still waits until the
> connection breaks, e.g. the provider timeout if the peer is gone. An
> abortive disconnect needs support in smbdirect, that's left for a later
> change.
>
> With multichannel the channel server of a request can also go away
> while it's still sending, when the channel is removed. Together with
> "smb: client: let in-flight requests hold a TCP_Server_Info reference"
> and "smb: client: let cifs_pick_channel() return the channel server
> with a reference", which keep the struct of the server alive, the
> request no longer uses freed memory then.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Fixes: 050b8c374019 ("smbd: Make upper layer decide when to destroy the t=
ransport")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-b2a5f33e-1077-4269-bc27-c519be418=
784
> Cc: stable@vger.kernel.org
> Cc: Paulo Alcantara <pc@manguebit.org>
> Cc: Namjae Jeon <linkinjeon@kernel.org>
> Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
> Cc: Shyam Prasad N <sprasad@microsoft.com>
> Cc: Tom Talpey <tom@talpey.com>
> Cc: Bharath SM <bharathsm@microsoft.com>
> Cc: linux-cifs@vger.kernel.org
> Cc: samba-technical@lists.samba.org
> Cc: linux-kernel@vger.kernel.org
> Signed-off-by: Stefan Metzmacher <metze@samba.org>

[Severity: Low]
This also fixes cifs_check_receive() calling cifs_reconnect() directly in
request context.  Should this include:

  Fixes: dc96f01d54cc ("smb: client: terminate session upon failed client r=
equired signing")

[ ... ]

> diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
> index 7f5826ad8bb09..b00ba8857585e 100644
> --- a/fs/smb/client/transport.c
> +++ b/fs/smb/client/transport.c
> @@ -232,9 +232,14 @@ smb_send_kvec(struct TCP_Server_Info *server, struct=
 msghdr *smb_msg,
> =20
>  		/*
>  		 * If need to reconnect, blame it for any non-interrupt error
> -		 * and bail out early, even if -EAGAIN;  reconnect will never
> -		 * happen in parallel as cifs_reconnect() needs server mutex
> -		 * (which we're already holding), so it's pointless to retry.
> +		 * and bail out early, even if -EAGAIN; the transport may have
> +		 * been shut down for the reconnect on purpose, which doesn't
> +		 * need the server mutex, while releasing and replacing it
> +		 * does, which we're holding, so it's pointless to retry.
> +		 * The exception is ip_rfc1001_connect(), which cifsd calls
> +		 * during the reconnect on a new socket, which isn't shut
> +		 * down, there an -EAGAIN isn't retried either, e.g. with
> +		 * noblockcnt it fails while the connect is in progress.
>  		 */
>  		if (unlikely(rc <=3D 0 && !is_interrupt_error(rc) &&
>  			     READ_ONCE(server->tcpStatus) =3D=3D CifsNeedReconnect))

[Severity: Medium]
Should this fast-fail check also test for CifsExiting, like
__smb_send_rqst() does?

Once cifs_put_tcp_session() sets server->tcpStatus to CifsExiting, there is
a window before cifsd reaches cifs_shutdown_transport().  If a sender
holding cifs_server_lock(server) gets -EAGAIN during that window (for
example with noblocksnd or after the 5-second send timeout), it skips this
check and enters uninterruptible msleep(1 << retries):

CPU0 (sender)                         CPU1 / cifsd
cifs_server_lock(server)
smb_send_kvec()
  sock_sendmsg() -> -EAGAIN
                                      cifs_put_tcp_session()
                                        tcpStatus =3D CifsExiting
  tcpStatus !=3D CifsNeedReconnect
  msleep(1 << retries)
                                      clean_demultiplex_info()
                                        cifs_shutdown_transport()
                                        cifs_server_lock(server)
                                          <-- stalls on msleep()

Because msleep() does not wake on kernel_sock_shutdown(),
clean_demultiplex_info() now stalls waiting for cifs_server_lock(server)
(up to ~15 seconds across retries) and the sender can log a spurious
stuck-send error.

The same happens if tcpStatus flips from CifsNeedReconnect to CifsExiting
while cifsd is in ip_rfc1001_connect() -> smb_send_kvec() with noblocksnd,
preventing cifsd from exiting until the retry sleeps finish.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796995434.gi=
t.metze@samba.org?part=3D16
