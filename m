Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998610;
	b=FBy3b43FmiWE5ON65ceuOgt6xb+PgONYKHiU1AlJE8pPVwoIysFnyawpoL5/LXwUxyPg
	 Ea+H/xzNoXRpEMFRClgYmsMFxGq229dsa7xEkb+uReAbxWQHfef3rwXGyjapz3q4WKeSH
	 DuNGIosXIhf0LVm0s3Po8iMqJJFvPAd4T8lDZDrE7wK7hmMMqFJZfvJLX2lsPPsFquO2N
	 EObksniT0OevOxrr7gOBogfKU1DIYgjx+lMRg2n9xU9mgb+IJrJJWPmLb62XdT5ZCZBOq
	 Svab9ub08kazeEmfITn3xdjuSDMKGpdVw3l5WIM8iCkLAzELleI2SNInG1Mnb3PbuOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998610;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M0zUV6J4QnNI7qRThug8/Szsdr91VMqlVyr0uqv3Yu4=;
	b=iVUwgS7w41pCi2VyLErOgLwx+NlQZwGPqW8Po1tq2CHXJ4ygO6EGW8ZbewCRuJzOTUzB
	 TMAOIOCamhd+z+6fT4OB1NKujSnubnS2qQAA98XDFFXC0rvDF6yflXpuh0I0/5sdo5Kz6
	 2kcWIFPDqygwMLYxV5iRfD+d/wPbTXaem7JVK2CSfEDAsK1XB9YYWLJCFCNzEi3HJM0FH
	 tLFRs8oRKCsHigTDw9r58tkg7p4JzflOqtraxRoJ+wC3OCtN+HVhlwcHNSDEFeFbang2o
	 UhtwGtRarlz9hMUm7fcenuD5kCrigOhsKa5x591JNN7wcyV8ahzs0fG/63PZKZp9nJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdxseTjo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FB5606A330
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 14:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdxseTjo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634531F00A10;
	Fri, 11 Dec 2026 14:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998610;
	bh=M0zUV6J4QnNI7qRThug8/Szsdr91VMqlVyr0uqv3Yu4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YdxseTjoXW76zEOzkejPY3uMk6xGsz+QZHl7/bu9Qmh6+BfPtIu0LbPmhi7B0Znjb
	 d4jZk+23C4zKNw9wz1A5HMJ4C650kbP0gVFP4+k03OF+M/4f8B1g4HHu2OGkmfOR+o
	 HEimVm7Mx8CYAxQgA5R7UPGQDDvppokNs+u0ZlRRb7H1Fi2Zv6s9mdZsEINyFY4Z81
	 Oo3Cq4GylHfbT2BJsDVs1b+Apqj/T9HtYdESOmHUM8873MIdmV3MPsTPhZpyY661Vb
	 5JIMMj3gEtY3AIxNz2UYq6961QHr9TbyTzXfg8sqsIXan1Kg9XB2iwoWjaYvNqDm+l
	 thzuJfrOC/RTw==
Message-ID: <sashiko-outbox-263643@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 17/18] smb: client: don't let compound_send_recv()
 clean up after a response
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <6835f5eb463474b4312d2c1b372dac9fe86992c1.1796995435.git.metze@samba.org>
References: <cover.1796995434.git.metze@samba.org>
 <6835f5eb463474b4312d2c1b372dac9fe86992c1.1796995435.git.metze@samba.org>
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
Date: Fri, 11 Dec 2026 14:16:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] smb: client: CIFS_NO_SRV_RSP handed-over error path leaks
  in_flight and warns
- [Medium] smb: __compound_send_recv() clears rc on handed_over mid
  without reconnect
--

commit 551074ccabb74b2b4d7c84f6bb9ccc1ad04bcebd
Author: Stefan Metzmacher <metze@samba.org>

smb: client: don't let compound_send_recv() clean up after a response

This commit checks under mid_queue_lock whether any mid in
__compound_send_recv() was already found or dequeued after smb_send_rqst()
fails.  If so, it skips removing the mids and returning their credits,
clearing rc to 0 so the caller waits for the responses or reconnect.

> diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
> index b00ba8857585e..cc7cdc86ba584 100644
> --- a/fs/smb/client/transport.c
> +++ b/fs/smb/client/transport.c

[ ... ]

> @@ -1161,11 +1162,40 @@ __compound_send_recv(const unsigned int xid, stru=
ct cifs_ses *ses,
>  		cifs_save_when_sent(mid[i]);
> =20
>  	if (rc < 0) {
> -		revert_current_mid(server, num_rqst);
> -		server->sequence_number -=3D 2;
> +		/*
> +		 * Like in __cifs_call_async(), the send may fail after
> +		 * the requests reached the server, then the demultiplex
> +		 * thread may already have found or dequeued a mid and
> +		 * called its callback, which returns the credits of the
> +		 * response. Only if that didn't happen for any of them,
> +		 * we remove them and return the credits below. Otherwise
> +		 * we wait for the responses like after a successful send,
> +		 * the reconnect that follows the failed send completes
> +		 * the remaining mids.
> +		 */
> +		spin_lock(&server->mid_queue_lock);
>  		for (i =3D 0; i < num_rqst; i++) {
> -			delete_mid(server, mid[i]);
> -			cancelled_mid[i] =3D true;
> +			/* only the reference of the request */
> +			if (cifs_mid_handed_over_locked(server, mid[i], 1))
> +				handed_over =3D true;
> +		}
> +		if (!handed_over) {
> +			for (i =3D 0; i < num_rqst; i++)
> +				__delete_mid_locked(server, mid[i]);
> +		}
> +		spin_unlock(&server->mid_queue_lock);
> +
> +		if (handed_over) {
> +			cifs_server_dbg(FYI, "send failed with %d, but a mid was already hand=
ed over\n",
> +					rc);
> +			rc =3D 0;
> +		} else {
> +			revert_current_mid(server, num_rqst);
> +			server->sequence_number -=3D 2;
> +			for (i =3D 0; i < num_rqst; i++) {
> +				release_mid(server, mid[i]);
> +				cancelled_mid[i] =3D true;
> +			}
>  		}
>  		cond_sock_shutdown(server);
>  	}

[Severity: Medium]
Does clearing rc to 0 here assume that smb_send_rqst() always triggered a
reconnect?

Several failure paths in smb_send_rqst() return an error without calling
cifs_signal_cifsd_for_reconnect(), such as smb_send_kvec() returning -EAGAIN
with total_len =3D=3D 0 on the 4-byte rfc1002_marker, leaving need_sock_shu=
tdown
false so cond_sock_shutdown() is a no-op.  If a peer sends an unsolicited
response matching mid[0] of a compound while the send fails, handed_over
becomes true even though no reconnect will follow.

The unsent mids then stay in MID_REQUEST_SUBMITTED and wait_for_response()
blocks with no timeout as long as the server answers echo requests; if
interrupted, those mids remain on pending_mid_q and leak credits and
server->in_flight until a later reconnect.

Calling cifs_signal_cifsd_for_reconnect(server, false) before
cond_sock_shutdown() when handed_over is true would ensure the remaining
mids are completed.

> @@ -1177,8 +1207,11 @@ __compound_send_recv(const unsigned int xid, struc=
t cifs_ses *ses,
>  	 * will not receive a response to - return credits back
>  	 */
>  	if (rc < 0 || (flags & CIFS_NO_SRV_RSP)) {
> -		for (i =3D 0; i < num_rqst; i++)
> -			add_credits(server, &credits[i], optype);
> +		/* the callbacks of handed over mids already returned them */
> +		if (!handed_over) {
> +			for (i =3D 0; i < num_rqst; i++)
> +				add_credits(server, &credits[i], optype);
> +		}
>  		goto out;
>  	}

[Severity: Medium]
Can taking the goto out path when handed_over is true leak server->in_flight
for CIFS_NO_SRV_RSP requests?

For an SMB1 oplock break release (CIFSSMBLock() -> SendReceiveNoRsp()),
CIFS_NO_SRV_RSP is set, so this branch still jumps to out without calling
add_credits().  At out, cancelled_mid[0] is false, so delete_mid() removes
mid[0] from pending_mid_q while cifs_demultiplex_thread() still holds a
reference:

CPU0                              cifsd
__compound_send_recv()
  smb_send_rqst() -> error
    (sets CifsNeedReconnect)
                                  cifs_find_mid() -> refcount =3D 2
  handed_over =3D true, rc =3D 0
  cond_sock_shutdown()
  goto out (skips add_credits)
  delete_mid() (dequeues mid)
                                  standard_receive3() -> -ECONNABORTED
                                    cifs_abort_connection()
                                      (mid already gone, no callback)
                                  release_mid()  <-- in_flight leaked

Because smb_send_rqst() already initiated reconnect and socket shutdown,
standard_receive3() can abort before calling mid_execute_callback(), leaving
server->in_flight permanently incremented by 1.  If standard_receive3()
instead completes before teardown, handle_mid() -> dequeue_mid() hits
pr_warn_once("trying to dequeue a deleted mid").

Gating the early exit on !handed_over, i.e.
if (rc < 0 || (!handed_over && (flags & CIFS_NO_SRV_RSP))), would let
wait_for_response() wait for the callback or reconnect instead of
prematurely calling delete_mid().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796995434.gi=
t.metze@samba.org?part=3D17
