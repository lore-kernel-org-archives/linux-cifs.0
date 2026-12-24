Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132052;
	b=X47Pd4INybYq1iQwdNpVq6l8BGLAIlWC6TKW1v9ktNM4WohHzm6KPIpk46ITwajQRBXX
	 IzClX2MtqaCG+VcMvu95z1wBfowxbV4aZNQExHWZrxQPB0MhCYaQM0lqwz/ZbX5EwWdV3
	 GCR7ycH5pfOj0tutIIkaZhIKp+ZksyiDcpGpaeQ0R9AS0Ny48UUobL1UlabBxi/L23Qy8
	 AaoJ49hdM2GcxliaqHrR7rSYtDtchrL2nZDRJNH2jB+EMydYqliBerQh4H0KKM03PwjFt
	 DCXfvutUI+vOLI2EnV+Diy323/eTn2dbVCBJr7KXRv4qfjWre7Rz/0H4+qXbljDO82A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132052;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hOD1zjsXMjyCNTzgoRuhIOLQ8X//wp4sFOCzfDKo4PA=;
	b=OAr9KVw0vZkKFUCBe4ZIY+1lBpM81OwxFZCzpLNjryZ3G4sLPQA2M90hEunvme7jWt3Z
	 j7JQJSvgyeUB7P5qP/NIPcYsG9IhzY23/OthEOrCY/pTD/3QHXvDmq8vKfzBZNOSvtbLL
	 g1qmySYn09ETkcSQcKXzuL2PQCjYyjCY43fu/bEcqAJMdaa9hmdKSLuUaEeJL/OX2Gro4
	 Dn2zTDyJESnsFjtyhq3YZSYJuKvYuI8tS+t/fZX9by/V4AAZnyNS4XesOG6bpgOa0AoZt
	 FjB/zevVc0sv7tbqCx300eLR0UuItKFBeIaD//qAOkmo2fJ8sTvrd568BpOr3W8Afng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K86ZSeTr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C07606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 17:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K86ZSeTr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B58861F000D9;
	Thu, 24 Dec 2026 17:07:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798132051;
	bh=hOD1zjsXMjyCNTzgoRuhIOLQ8X//wp4sFOCzfDKo4PA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K86ZSeTrPCZRUT++6lFhJYZb8Q567gWyGZz2ZH6nngK1PYqS8CM0FU7uh2HcDOqqz
	 34KPFYjC1oEhVMeQp54LdmvVAhtIKrDX5SUWhOfKZr2ipg6myIaZJD26Zv0zO6kA0v
	 FpazEYpzyxRKpMd74flcX8Rncw4ssme1raRQaB9Qk262EebLrBcuWFkYauekqeoSv6
	 lW+3zRK5i3oCxxlPTTxaFCl/Gr4oCgaZdFKxhiz+kAD47jfSis5Gs1Ok8Er6qXjsD3
	 7yBCAvSSyj9VBZakvEUOopT9yztdqz1m0yFhzYGOp0zu41UDCHSfEwHhgc2zcinxgv
	 5zYQj5yVzcyUQ==
Message-ID: <sashiko-outbox-287550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: drop inherited tcon on compound SESSION_SETUP
 switch
Reply-To: sashiko-reviews@lists.linux.dev
To: "Inanna Malick" <inanna@recursion.wtf>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <60bca7de-af32-441e-bb35-4618e650b888@slotpi10m24>
References: <60bca7de-af32-441e-bb35-4618e650b888@slotpi10m24>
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
Date: Thu, 24 Dec 2026 17:07:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: smb2_get_ksmbd_tcon() adds tree_conns_lock on compound
  hot path
- [Low] ksmbd: smb2_sess_setup() skips work->tcon cleanup when prev_sess
  is NULL
--

commit 091da9cd05ec292edf49e282e06c60ae1ceb68b7
Author: Inanna Malick <inanna@recursion.wtf>

ksmbd: drop inherited tcon on compound SESSION_SETUP switch

This commit releases and clears work->tcon in smb2_sess_setup() when a
compound SESSION_SETUP replaces work->sess with a different session or
clears it.  It also checks in smb2_get_ksmbd_tcon() that an inherited
work->tcon is present in work->sess->tree_conns and remains in state
TREE_CONNECTED.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 0888639227ee9..f838c9a9141b1 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -175,12 +175,19 @@ int smb2_get_ksmbd_tcon(struct ksmbd_work *work)
>  	 * Just validate tree id in header with work->tcon->id.
>  	 */
>  	if (work->next_smb2_rcv_hdr_off) {
> +		struct ksmbd_tree_connect *tcon;
> +
>  		if (!work->tcon) {
>  			pr_err("The first operation in the compound does not have tcon\n");
>  			return -EINVAL;
>  		}
> -		if (work->tcon->t_state !=3D TREE_CONNECTED)
> +		down_read(&work->sess->tree_conns_lock);
> +		tcon =3D xa_load(&work->sess->tree_conns, work->tcon->id);
> +		if (tcon !=3D work->tcon || tcon->t_state !=3D TREE_CONNECTED) {
> +			up_read(&work->sess->tree_conns_lock);
>  			return -ENOENT;
> +		}
> +		up_read(&work->sess->tree_conns_lock);

[Severity: Medium]
Can taking work->sess->tree_conns_lock on every chained command cause
contention on the compound hot path?

__handle_ksmbd_work() calls smb2_get_ksmbd_tcon() for each command in a
compound PDU (such as create, query, and close sequences).  Acquiring and
releasing this per-session rw_semaphore on every chained command adds
cacheline bouncing on adjacent hot fields in struct ksmbd_session
(file_table, last_active, refcnt) across concurrent worker threads, and
stalls chained commands behind down_write(&sess->tree_conns_lock) holders
like ksmbd_tree_conn_session_logoff() during blocking Netlink IPC.

Since work->tcon is already refcounted and immutably owned by one session,
could session ownership be checked via a session pointer or ID on struct
ksmbd_tree_connect alongside READ_ONCE(work->tcon->t_state), or by doing
the xa_load() under rcu_read_lock()?

[ ... ]

> @@ -3218,12 +3225,18 @@ int smb2_sess_setup(struct ksmbd_work *work)
>  	ksmbd_conn_unlock(conn);
> =20
>  	/*
> -	 * Later in a compound, work->sess holds the reference that an
> -	 * earlier command took. Drop it once this request has installed
> -	 * its own session there or cleared it.
> +	 * Later in a compound, work->sess and work->tcon hold references
> +	 * taken by an earlier command. Drop prev_sess once this request
> +	 * installs its own session or clears work->sess, and drop any
> +	 * inherited tree connection when the active session changes.
>  	 */
> -	if (prev_sess && (installed || !work->sess))
> +	if (prev_sess && (installed || !work->sess)) {
> +		if (work->tcon && work->sess !=3D prev_sess) {
> +			ksmbd_tree_connect_put(work->tcon);
> +			work->tcon =3D NULL;
> +		}
>  		ksmbd_user_session_put(prev_sess);
> +	}
>  	return rc;
>  }

[Severity: Low]
Does gating the work->tcon cleanup on prev_sess miss clearing a stale
work->tcon when prev_sess is already NULL?

In a compound containing a tree-scoped command on sess1, SMB2_LOGOFF,
SMB2_ECHO, and a non-binding SMB2_SESSION_SETUP installing sess2,
smb2_check_user_session() drops and clears work->sess during SMB2_ECHO
while leaving work->tcon set to sess1's tcon.  smb2_sess_setup() then sees
prev_sess =3D=3D NULL and skips releasing work->tcon.

A subsequent tree-scoped command on sess2 bypasses the !work->tcon check in
smb2_get_ksmbd_tcon() and fails the xa_load() check with -ENOENT
(STATUS_NETWORK_NAME_DELETED) instead of -EINVAL
(STATUS_INVALID_PARAMETER).  Moving the work->tcon release outside the
prev_sess check when (installed || !work->sess) && work->sess !=3D prev_sess
would keep the cleanup consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/60bca7de-af32-441e-=
bb35-4618e650b888@slotpi10m24?part=3D1
