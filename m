Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032638;
	b=1zxXSq/OS3ra0g53qffjbdh2mc2+2Ayy/z5IIbnarrJ9OUp8BEt9h/bPwbdoUYegXD1q
	 y/VmMEGYX67LgjQ16WEyXFOtWoFTqFTUHLCUdhvNEfa96CoYpWJ++SdglXLRAgLqsrlM/
	 4WABtdnMdWu5CJiG2Io5nVu4lNRXYcRXywc1uGWQAacarS9fMRwvxPqRq7YLnlWTRanxv
	 A0uqNlLhQ7DXaGOYBmu5F54DUWqb8f8A94Wwvz41bdDQ10AElOyA6NpD1zJKomAIv8A/A
	 VKmStGytszFDA6UYDNP02/MezgB3y/TAxMBVYeTATD2T49/nhB/lcEn3x67OuLjjmbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032638;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HiYA16Gt8b4PDSs+oPAoUoPwSSE7Oy4yMUni60csZYk=;
	b=O/0Av5b/PkPZpqVhNwaue4BJDLxWkUoJZ0rX1hj5R2QKtF/drs70+QqZMtuUsK7WmR8e
	 Rv5fz4yXcR7VQByF9/0f8cScVBXchhgyG+zShr0RuqZHw9mulBE10GDZnu+ar4F9v66gx
	 jM0uNS2AtT53SQCtSQcSPWCc7T/rGpsCgs+VY0kY1q06yHfnlSmNxOPsxzkvf28MGd5qF
	 dKON8JELQAL+3U9zhuaV5Bb0EhsWWzgIA4Jh1CiqG+mDVOYByy6Q8jwsXi+1brvlj6nvz
	 vuDnxeps+bHzCJS/T14z9VNMCUPlzUBkfywabkvgMQtpaYxFPpgxi3CIzxNAo7xY9FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g1/BIwj5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABE4606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 13:30:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1/BIwj5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93DEE1F000D9;
	Wed, 23 Dec 2026 13:30:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798032637;
	bh=HiYA16Gt8b4PDSs+oPAoUoPwSSE7Oy4yMUni60csZYk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g1/BIwj5aV3ZLNmB8d/CUzHouXvMDPQGef7WL4mzZdtCBuOjZY2nt37SkFCEy4O8d
	 6AOBHE8KIb8EnMLwxwMu3f1leV4EGHxWwm5lJ+3ktMpfxmyk/42cPJzMML8eJf31jP
	 teRpBHOhHKeEjGIGE2UivKfa2syEki81CeXgy5o/NF1zicWfq4EhwDod5QNRrpSKF5
	 pPCo2xfBG0rRf4ueprw+73JESzxfwWQuQlkOVppfqRbqtWcHDhaPxM9OeiG+bxCrvv
	 4gOx2zVAgIWqIKRLq87TjxTTCI3dW125No7S+2iRCwi9hKv1LwMJrNG/Xf0rrXoihi
	 Bc7GrI3lfHupA==
Message-ID: <sashiko-outbox-286227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9] ksmbd: build a response when the connection state
 stops a request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Claesson" <andreas@aclaesson.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223-ksmbd-conn-state-rsp-v9-1-002e0b57f128@aclaesson.com>
References: <20261223-ksmbd-conn-state-rsp-v9-1-002e0b57f128@aclaesson.com>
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
Date: Wed, 23 Dec 2026 13:30:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: ksmbd_conn_state_rsp() skips signing checks when
  sess->enc is set
- [Medium] ksmbd: ksmbd_conn_state_rsp() sends plaintext error for
  chained commands
--

commit 254bafa9c04569497b13f9513cef879859f81629
Author: Andreas Claesson <andreas@aclaesson.com>

ksmbd: build a response when the connection state stops a request

This commit replaces the SMB1-layout status write in check_conn_state()
with ksmbd_conn_state_rsp() to build and pin an SMB2 error response when
the connection is exiting or needs to reconnect.  It also moves compound
response finalization into smb2_end_compound_rsp() and exposes
smb2_sess_needs_protection().

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index f1e15ce803462..a9d767c911536 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c

[ ... ]

> +static void ksmbd_conn_state_rsp(struct ksmbd_work *work)
> +{
> +	struct ksmbd_conn *conn =3D work->conn;
> +	struct ksmbd_session *sess =3D work->sess;
> +	bool signed_req =3D false, charged =3D false, verified =3D false;
> +	struct smb2_hdr *hdr;

[ ... ]

> +	/*
> +	 * Pairs with smp_store_release() in smb2_sess_setup(): the keys are
> +	 * set before the session becomes valid.
> +	 */
> +	if (sess && smp_load_acquire(&sess->state) =3D=3D SMB2_SESSION_VALID &&
> +	    (work->encrypted ? sess->enc : (signed_req && !sess->enc))) {
> +		u64 sess_id;
> +
> +		hdr =3D ksmbd_req_buf_next(work);
> +		sess_id =3D le64_to_cpu(hdr->SessionId);
> +		if ((sess_id =3D=3D sess->id || sess_id =3D=3D ULLONG_MAX) &&
> +		    !ksmbd_verify_smb_message(work)) {
> +			charged =3D true;
> +			verified =3D work->encrypted ||
> +				   conn->ops->check_sign_req(work);
> +		}
> +	}

[Severity: Medium]
Does checking !sess->enc skip signature validation on normal SMB 3.x
sessions that use signing without mandatory encryption?

ntlm_authenticate() and krb5_authenticate() set sess->enc whenever
encryption is negotiated (the default for SMB 3.x clients such as Linux
cifs.ko), whereas Session.EncryptData is only enabled when
KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION is set.

On an optional-encryption SMB 3.x signed session, verified stays false
when the connection is exiting or reconnecting.  Single signed requests
are silently dropped, and chained signed requests get an unsigned
STATUS_CONNECTION_DISCONNECTED response with their MessageId unconsumed.

Checking (sess->enc && (server_conf.flags &
KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)) instead of sess->enc would restrict
this rejection to mandatory-encryption sessions.

> +
> +	if (!verified && !work->next_smb2_rcv_hdr_off &&
> +	    (signed_req || work->encrypted ||
> +	     (sess && smb2_sess_needs_protection(sess))))
> +		work->send_no_response =3D 1;
> +	else
> +		conn->ops->set_rsp_status(work, STATUS_CONNECTION_DISCONNECTED);

[Severity: Medium]
As reported by Namjae Jeon on v8 [1], can a chained unencrypted command
on a mandatory-encryption session still send a plaintext error response
here?

When KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION is set, a chained unencrypted
SMB2_ECHO (for example after a blocked SMB2_LOCK) still reaches
ksmbd_conn_state_rsp(), because smb2_check_user_session() exempts
SMB2_ECHO from the connection state check.

With work->next_smb2_rcv_hdr_off non-zero, this falls into the else
branch and pins a new STATUS_CONNECTION_DISCONNECTED response.  Because
__handle_ksmbd_work() only encrypts replies when work->encrypted is set,
the new error response goes out in plaintext and unsigned.

[1] https://lore.kernel.org/r/CAKYAXd9pxrX7AeBpu74=3DY+k+GfOabHZZ72UzeiCjVx=
naPQojHA@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-ksmbd-conn=
-state-rsp-v9-1-002e0b57f128@aclaesson.com?part=3D1
