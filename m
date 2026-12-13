Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180151;
	b=fuXIsiVlmaTxNnYvrEZ8nrTQzXF/GTu2QYsNISh+CFtmC8ehsBb+jlT38kh+PN6BE6Ti
	 i+MiGe+I3JII4Pc7AHFLAv1CDrX+RVq2CESKQaFqBSWaVoj8pw4wpd4n/ABy+1crMPcdA
	 AQZzyETDie05br4D1VbskiXc8acwznHvlep57YHFpOamoV4huwuj4Ge9hOxhLJnB6F80t
	 9hQlUriHdGvHfcby/aZygnWbTYpAWy/MHmv7HFZ8Vgv8GXYgGK8ke69meobwRgEt62jlw
	 O40C3bjeCuUEX5M+2UXFU6MN3JrFQLbiMZlgH6VMLUis7xtbG12smBAM1XNF2tZD3+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180151;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VM3X0ioXYi7sKEnYhk3HWZ60mE+vSAt8RbIj5c1M6pw=;
	b=QejLW1xUL+YAlCTfkggkQBNU0ItcxqUk6zEk+wDegAKJx47G7hYtMdxmL6KJ75/JOP0T
	 kgUwtAxVz4nFKy6vjqivU+YreYYXG0dHnmp4esee/3ZA6PUeTaiAxTQdpkW/syIBhHWT3
	 R9exOllGosXtgCxpscfEk7h0SPzOvbnq6j9CwJnfvxE2xZiZmOKCtFssuPOhvq3OW5Ag4
	 voLsB9Z8r5jKxfMEt3NVdMReiBo0VzcqYQsOej68DURC38US4r0oFv3gfZKP9SEXyITDX
	 CnumwHYcFDdjr/zJlOCamxwbZXblpB9yiwZXs+J8EG+kG49e5EOVvWdC3PVsyKlK/1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UV5RQGvX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4237606A329
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 16:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UV5RQGvX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B6AB1F01566;
	Sun, 13 Dec 2026 16:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180151;
	bh=VM3X0ioXYi7sKEnYhk3HWZ60mE+vSAt8RbIj5c1M6pw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UV5RQGvX58MQktRu82MoK0blJiGVvEr+zUlsVzOkzLr6Xv3cSoNMUGltUAS8wnAsS
	 bJNCR8ljCSOS3Llj8kJKNR//O72ECG1PmBEzeXRk/b2MyRbpgleVaO5fVn7Cb0iR4H
	 rCdMWQoamL4G48XahiJ16wImfblNYJmLczquQboNuXRZP5yTT/JFe8sD8jluLitCJB
	 zsdBxW7KLf6ZbynEPdMz1vr6WXhTyP+RhHNdDOJnb9jPm5rqB+thamSFH6jg37Hg3V
	 x77iIff7OFEoXwN2/DRGECBLvIvcEHij2pBwBSsGbuk7MpvUhs5OIhEv4FOQ+sfT+e
	 BwBqJa9zV6axw==
Message-ID: <sashiko-outbox-266980@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 10/12] smb: client: add byte-range locks to the list
 before sending them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261213161520.1603884-11-pc@manguebit.org>
References: <20261213161520.1603884-1-pc@manguebit.org>
 <20261213161520.1603884-11-pc@manguebit.org>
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
Date: Sun, 13 Dec 2026 16:42:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] smb: client: cifs_lock_add_if() polls instead of waiting on
  pending lock
- [Medium] smb: client: -EPERM sentinel leaks from smb2_lockv() and
  masks real -EPERM
- [Low] smb: client: unreachable wait paths left in CIFSSMBLock() and
  SMB2_lock()
--

commit 09894c94e941855a6f0e8bbcd7d9bd2bc72f870f
Author: Paulo Alcantara <pc@manguebit.org>

smb: client: add byte-range locks to the list before sending them

This commit inserts mandatory byte-range locks onto the open file's lock li=
st
marked as pending before sending them to the server, and replaces server-si=
de
blocking lock waits with non-blocking retries using exponential backoff.  It
also inspects SMB1 and SMB2 error responses to avoid retrying non-conflict
-EACCES failures.

[ ... ]

> diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
> index c97fc1400c680..e70adab9416fa 100644
> --- a/fs/smb/client/cifssmb.c
> +++ b/fs/smb/client/cifssmb.c

[ ... ]

> @@ -2281,12 +2299,20 @@ CIFSSMBLock(const unsigned int xid, struct cifs_t=
con *tcon,
>  	in_len +=3D count;
>  	pSMB->ByteCount =3D cpu_to_le16(count);
> =20
> -	if (waitFlag)
> +	if (waitFlag) {
>  		rc =3D SendReceive(xid, tcon->ses, (struct smb_hdr *) pSMB, in_len,
>  				 (struct smb_hdr *) pSMB, &bytes_returned,
>  				 flags);
> -	else
> -		rc =3D SendReceiveNoRsp(xid, tcon->ses, (char *)pSMB, in_len, flags);
> +	} else {
> +		iov.iov_base =3D pSMB;
> +		iov.iov_len =3D in_len;
> +		rc =3D SendReceive2(xid, tcon->ses, &iov, 1, &resp_buf_type,
> +				  flags, &rsp_iov);
> +		if (rc =3D=3D -EACCES && numLock &&
> +		    !smb1_lock_conflict(rsp_iov.iov_base))
> +			rc =3D -EPERM;
> +		free_rsp_buf(resp_buf_type, rsp_iov.iov_base);
> +	}
>  	cifs_small_buf_release(pSMB);
>  	cifs_stats_inc(&tcon->stats.cifs_stats.num_locks);
>  	if (rc)

[Severity: Low]
Can waitFlag ever be true now that cifs_lock_send() unconditionally passes
false to server->ops->mand_lock()?

Every remaining caller of CIFSSMBLock() and server->ops->mand_lock() passes
false, leaving the waitFlag branches and bytes_returned in CIFSSMBLock(),
the !wait check in SMB2_lock(), and the wait parameter of mand_lock() as
unreachable dead code.  The waitFlag branch here also bypasses the new
smb1_lock_conflict() check.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index cbedad77415af..14e1ece936148 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c

[ ... ]

> @@ -2370,11 +2387,19 @@ cifs_lock_add_if(struct cifsFileInfo *cfile, stru=
ct cifsLockInfo *lock,
>  		return rc;
>  	}
> =20
> -	if (!exist)
> +	if (!exist) {
> +		lock->pending =3D true;
> +		list_add_tail(&lock->llist, &cfile->llist->locks);
>  		rc =3D 1;
> -	else if (!wait)
> +	} else if (!wait) {
>  		rc =3D -EACCES;
> -	else {
> +	} else if (conf_lock->pending) {
> +		up_write(&cinode->lock_sem);
> +		if (msleep_interruptible(delay))
> +			return -ERESTARTSYS;
> +		delay =3D umin(delay * 2, CIFS_LOCK_RETRY_MAX_MS);
> +		goto try_again;
> +	} else {
>  		list_add_tail(&lock->blist, &conf_lock->blist);
>  		up_write(&cinode->lock_sem);
>  		rc =3D wait_event_interruptible(lock->block_q,

[Severity: Medium]
Why does cifs_lock_add_if() poll with msleep_interruptible() when
conf_lock->pending is set instead of waiting on conf_lock->blist?

Because cifs_find_fid_lock_conflict() treats any overlapping pending lock on
the same handle (including compatible same-owner FL_OFDLCK and stackable
shared locks) as conflicting, concurrent blocking lock requests on a shared
handle now incur 10 ms to 1000 ms sleeps even when the in-flight RPC finish=
es
in under a millisecond.  In addition, delay is never reset across try_again
iterations when conf_lock changes, so sustained contention can push waits up
to 1000 ms.

conf_lock already initializes blist and block_q in cifs_lock_init(), so
queueing onto conf_lock->blist and calling cifs_del_lock_waiters() in
cifs_lock_settle() and cifs_lock_wait() would wake waiters immediately.

[ ... ]

> diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
> index 3fad7fef88ceb..a95de70d1e5f1 100644
> --- a/fs/smb/client/smb2pdu.c
> +++ b/fs/smb/client/smb2pdu.c

[ ... ]

> @@ -6556,6 +6567,9 @@ smb2_lockv(const unsigned int xid, struct cifs_tcon=
 *tcon,
>  			    &rqst, &resp_buf_type, flags,
>  			    &rsp_iov);
>  	cifs_small_buf_release(req);
> +	if (rc =3D=3D -EACCES && !smb2_lock_conflict(rsp_iov.iov_base, buf))
> +		rc =3D -EPERM;
> +	free_rsp_buf(resp_buf_type, rsp_iov.iov_base);
>  	if (rc) {
>  		cifs_dbg(FYI, "Send error in smb2_lockv =3D %d\n", rc);
>  		cifs_stats_fail_inc(tcon, SMB2_LOCK_HE);

[Severity: Medium]
Does rewriting -EACCES to -EPERM here leak -EPERM to other callers and
corrupt genuine -EPERM errors?

smb2_push_mand_fdlocks() also calls smb2_lockv() without SMB2_LOCKFLAG_UNLO=
CK
(during oplock breaks via cifs_push_locks() and reconnects via
cifs_relock_file()) and never translates -EPERM back to -EACCES, so
non-conflict access errors propagate out as -EPERM.  Rewriting rc before
cifs_dbg() and trace_smb3_lock_err() (and before cifs_dbg() in CIFSSMBLock(=
))
also records -EPERM instead of -EACCES in debug logs and tracepoints.

Conversely, cifs_setlk() unconditionally maps -EPERM back to -EACCES, which
silently turns genuine server -EPERM errors (from STATUS_PRIVILEGE_NOT_HELD
or NT_STATUS_PRIVILEGE_NOT_HELD) into -EACCES.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213161520.1603=
884-1-pc@manguebit.org?part=3D10
