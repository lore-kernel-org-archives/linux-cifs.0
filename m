Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419530;
	b=fpPwBc/Zg6S7KVPBxulkd8GvKvflVEmncOcrplT/Mvc7pwLUxxo2Iy1CNtES2HKxn7+K
	 z8I1z+8FAHWRUECBffOxt0HGUTzDvKnDJwSy58FSJ2vmFEyepjdChpVm5MbxDLFmMzdMO
	 zPa9uoW0nGXjGCn4EYJKyb5oAf5H0pRsgZsOQ01TEiSHAyB1ZRcK4vmLXC0AjsZ7zDI4m
	 QFGy9pslWUZcM8ofYq8Jn76ra8lrQ9kBx7RhFKL2BanFwE++Ix44UfCpsgPul2tIG4Ugn
	 tM1FsFCGnW3gb+hn81hpsBqxEwOyvgN88PvGvSf2WeGaeuEvAolFQ88rBwv+seRlxBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419530;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HBAVKZz8iumQO0yvBQwN772S4f5i1PewlM3T+2s+vP8=;
	b=at40UhoG+VeAkc0l/bQANPwfGBlRGUp+rIl4b9j/BLh1l8Alte19lnsA53tOOBfgxElW
	 LfiGf3hVW5xaLL2WjCYeUiajfvpt7Cl+6jCmiECTS1vPzQxR3Rfm/K82E1zz4JkNx/IUU
	 oG7TLj1UxZPrfKLBEi1KLCxUNtTmeZOGXODOidZAkFWoOyXlb9L1YiBX9nbzSvoiHY/V2
	 7vcJk4ahVpQh7+9pTzDLp+jOz1YP7CthShD9W2l3BdR9u1fbq/PlUD0eyFRu0rnupqaNg
	 u4dHmXuSr1mz9ZmazXyzKrypFYv/d4hNnDWKCsZkyPGABHs4p5LlmTOt7jcV+JYvC2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKipU1yj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE38C606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 11:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKipU1yj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A6841F00936;
	Wed, 16 Dec 2026 11:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419530;
	bh=HBAVKZz8iumQO0yvBQwN772S4f5i1PewlM3T+2s+vP8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lKipU1yjhpCjaqL7CaHdU+j4vtKUbbQ0aCF2q6lhQlSZwHjw01/GWw3Ph8mM+QIsd
	 ZoesqwPC4Co7uLc0tFyDQ1kjxIenkvPqtmNzWnm4p5jWatAcVxhEUQVrLbWyYUXrlH
	 tN3ihlpsiJz+Tq9tMp+pTOYLoaGByPPdihQ63DvOvDFLAPeM//HyZzPUUWwA0wHMAZ
	 EHrrVzLVFZS9SpGMcisVbhCqNwDfAoBNAPS0D9GdrVja5LUPBk82eC2ZI75pxhB2OU
	 phDp0DVztDounW4iHJyEzGc8LSfVj61UN1UxrGLRZ/O+zE2YJAinSWFEuOiP1oEFHc
	 47mAL85GrYc0w==
Message-ID: <sashiko-outbox-272860@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 20/23] smb: client: don't let compound_send_recv()
 clean up after a response
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <f9d17d6681e7f3e4900e54f9c4320ca86cff55cd.1797416283.git.metze@samba.org>
References: <cover.1797416283.git.metze@samba.org>
 <f9d17d6681e7f3e4900e54f9c4320ca86cff55cd.1797416283.git.metze@samba.org>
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
Date: Wed, 16 Dec 2026 11:12:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] smb: client: hang in __compound_send_recv() on SMB1 exit mid
  dequeue race
--

commit 3fc20be12ece7a65a9c35e51670b36ddc375a678
Author: Stefan Metzmacher <metze@samba.org>

smb: client: don't let compound_send_recv() clean up after a response

This commit changes __compound_send_recv() to check whether any mid has
already been handed over after a failed send or a CIFS_NO_SRV_RSP request
before deleting the mids and returning credits.  When a mid was handed over,
it signals a reconnect on send failure and waits for the response callbacks.

> diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
> index 157b8caa46967..f6ed7bdbd55a5 100644
> --- a/fs/smb/client/transport.c
> +++ b/fs/smb/client/transport.c

[ ... ]

> @@ -1185,23 +1186,66 @@ __compound_send_recv(const unsigned int xid, stru=
ct cifs_ses *ses,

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

[Severity: High]
Can this hang forever in wait_for_response() when an SMB1 request races with
clean_demultiplex_info()?

CPU0 (sender)                     cifsd
__compound_send_recv()            clean_demultiplex_info()
  ...                               tcpStatus =3D CifsExiting
                                    cifs_server_lock()
                                    close ssocket, ssocket =3D NULL
                                    cifs_server_unlock()
  cifs_server_lock()
  cifs_setup_request()
    allocate_mid()
      list_add_tail(pending_mid_q)
                                    lock(&mid_queue_lock)
                                    mid->mid_state =3D MID_SHUTDOWN
                                    mid->deleted_from_q =3D true
                                    list_move(mid, dispose_list)
                                    unlock(&mid_queue_lock)
                                    mid_execute_callback()
                                    cifsd exits
  mid->mid_state =3D
    MID_REQUEST_SUBMITTED
  smb_send_rqst() -> -EAGAIN
  cifs_mid_handed_over_locked()
    -> true (deleted_from_q)
  rc =3D 0
  wait_for_response()               <-- blocks forever

Unlike smb2_get_mid_entry(), SMB1's allocate_mid() does not check
server->tcpStatus =3D=3D CifsExiting and queues the mid onto pending_mid_q =
before
__compound_send_recv() sets mid_state and callback.

Because clean_demultiplex_info() drops cifs_server_lock() before draining
pending_mid_q, it can dequeue the mid, set MID_SHUTDOWN, and run the default
callback before __compound_send_recv() overwrites mid_state back to
MID_REQUEST_SUBMITTED.

smb_send_rqst() then returns -EAGAIN on the NULL socket,
cifs_mid_handed_over_locked() sees deleted_from_q, and set_need_reco()
ignores CifsExiting.  Setting rc =3D 0 falls through to wait_for_response()
with the mid already dequeued and cifsd exited.

When triggered by an SMB1 oplock release from cifs_oplock_break() on
cifsiod_wq, the kworker cannot receive SIGKILL, permanently wedging the
workqueue and blocking unmount while leaking the mid, server reference, and
credit.

Checking CifsExiting in SMB1's allocate_mid() and initializing mid_state and
callback before queueing onto pending_mid_q (as __cifs_call_async() does)
would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797416283.gi=
t.metze@samba.org?part=3D20
