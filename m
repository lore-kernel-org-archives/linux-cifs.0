Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807481;
	b=fXA75ng1aowT1eQahiNfKoyikHZQQFdsKhzZ+fHTVeNrM8nsI9LT94B+lMBpcbeVgnAs
	 /2KtLxXkj9iVL2WfkEWlRuRBvpj5UuZKCdr6U48wrNp3pn44zh/wG0/9YHyesOusN0DcS
	 5zX9csj1aKegBA0KrqYGsw+ycq0Y3yhDKYzi2jJH6NwRB++T/YJZgNefLa7H/XyBTUROt
	 dLgXbmF5UzEti6Gw2xQ25byl6SdQ2mLMvR8Z8ycI83DZrrdKT0pPmRi+rOhcJbfy24zZo
	 7CMkDch7TievBFPA8J8u1OFBcPxVIsANB3LbeN0ZCqCJgoUjPTvAxIkJ3K8mbCmVctA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807481;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jviG/3C50hSIaUc4Pqg5kdBBSEbKSOmQH0xhuQqsIsg=;
	b=0UJaEW7ce4aH4GJqseeOu7LcrLzGmbnXZ0F/8JHN0zMAoknDlI61+lnR0WYUDAF80dyK
	 69S0hozsJG1UqF8oW1u1N4rN7IwvGfV34zil+ewnzTvvQ6TMr1xYOAQhKUoP2LTQmUAr/
	 F9NcMxf0YPFWosavhlW5S8f4l8T65XB6r8j6C0JbXM0N2cpf9Jx+Voo4aFF6f/sMQe/zv
	 KjK47jQvzoxvBw0DWI8cvbSxLZ2HngtSzI1mnupBzduTkExothkLIN5EK0MrYePa8wCI7
	 p7FiadTPMSd2tGcxIHl2rJS9JPTNymIfpsyT7H/8frhRSCpbU4hOoOwfQ18F30Jz0Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bYtYl5RH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2950606A334
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 09:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bYtYl5RH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 944F41F00936;
	Wed,  9 Dec 2026 09:11:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807480;
	bh=jviG/3C50hSIaUc4Pqg5kdBBSEbKSOmQH0xhuQqsIsg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bYtYl5RHOd4N8jXO/k46VWoC31yPcmLa2t0bETUffgkaIWtiSWSgh/qaRHmaRXOyf
	 0zduvHnF9zxMVOwI0cNQcFzPw6EPU1z4MfQzSLBMczoDjk8FWkEWV/zKVUUOPGXpKE
	 A1aEzeMnTMqX/MrshSjrtcTyPmJpQavGMOVNf9LPTsq9BRjgsCIcJtSPQtfks8m+qL
	 2ynob8Dhm0xoLWlU8DRwgHSw66GF2TITdmkaskp99F3snZeYqCnE5jixWRvqeYSdG7
	 vsyfTHcEqDNxZ+A/onDoiWm+mt3hw47oPkHATVvfRALEcorHJ5LSOxrrtX/KEIfKtg
	 Yesg3PRaIP1Bg==
Message-ID: <sashiko-outbox-258353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/7] ksmbd: require signing on sessions that
 negotiated encryption
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <e7df3b4e2940149cc9a6713e83c906b91346b0c6.1796796235.git.research@rootsys.at>
References: <cover.1796796235.git.research@rootsys.at>
 <e7df3b4e2940149cc9a6713e83c906b91346b0c6.1796796235.git.research@rootsys.at>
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
Date: Wed, 09 Dec 2026 09:11:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ksmbd: corporate group identity used in Signed-off-by trailer
- [High] ksmbd: SMB3 guest and anonymous sessions rejected by
  sign_required gate
- [Medium] ksmbd: __process_request() rejects unsigned SMB2_ECHO
  requests
--

commit 767eb9df5b53eac43b0012fefd28c1bcdd4ec135
Author: RootSys GmbH Research <research@rootsys.at>

> ksmbd: require signing on sessions that negotiated encryption
>
> ntlm_authenticate() and krb5_authenticate() clear sess->sign whenever
> smb3_encryption_negotiated() is true, that is whenever the client
> offered a cipher in NEGOTIATE. Offering a cipher does not mean the
> client will encrypt: unless the server sets
> SMB2_SESSION_FLAG_ENCRYPT_DATA, the client keeps sending plaintext
> requests and signs them because signing is required.
>
> __process_request() only refuses an unsigned plaintext request when
> sess->sign is set, so on a server with "server signing =3D mandatory",
> or for a client that sent SMB2_NEGOTIATE_SIGNING_REQUIRED, unsigned
> plaintext requests are executed as soon as the client offered a
> cipher. The Linux client always offers one, and so do current Windows
> clients. An attacker on the path between client and server can then
> inject requests that run with the victim's session and tree
> connections, which mandatory signing is meant to prevent; commit
> 2bebf2470af1 ("ksmbd: enforce signing required by the session") closed
> this only for sessions that did not negotiate encryption.
>
> sess->sign_required already records that signing was required when
> the session was set up. Use it in the request gate too.
>
> Leave an unsigned SMB2 CANCEL to smb2_cancel(): MS-SMB2 3.3.5.16
> verifies the session of a CANCEL only when it is signed, and a CANCEL
> is never answered, so refusing it would send a response that the
> client does not expect and leave the request it cancels pending. This
> also applies to sessions that keep sess->sign, which so far refused an
> unsigned CANCEL as well.
>
> Found with AI-assisted code review and testing.
>
> Fixes: 2bebf2470af1 ("ksmbd: enforce signing required by the session")
> Cc: stable@vger.kernel.org # 7.2.x: e1b357794105: ksmbd: verify the signa=
ture of session binding requests
> Cc: stable@vger.kernel.org # 7.2.x: 9834c8c44feb: ksmbd: sign with the ne=
gotiated SMB 3.1.1 signing algorithm
> Cc: stable@vger.kernel.org # 7.2.x: 4e23a40e3e69: ksmbd: use the channel =
signing key for session setup on a bound channel
> Cc: stable@vger.kernel.org # 7.2.x
> Signed-off-by: RootSys GmbH Research <research@rootsys.at>

[Severity: High]
Should the Signed-off-by tag identify an individual human contributor rather
than a corporate group and shared role address?

Documentation/process/submitting-patches.rst requires the DCO sign-off to
use a single author's known identity, with company affiliation added
alongside the personal name if needed (for example, "Patch Author (Company)
<author@example.com>").

Documentation/process/coding-assistants.rst also requires a human submitter
to provide their own Signed-off-by tag for AI-assisted contributions.

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index f3eb275b38f6d..776880597cf32 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c
> @@ -203,7 +203,13 @@ static int __process_request(struct ksmbd_work *work=
, struct ksmbd_conn *conn,
>  	}
> =20
>  	signed_req =3D conn->ops->is_sign_req && conn->ops->is_sign_req(work, c=
ommand);
> -	if (work->sess && work->sess->sign &&
> +	/*
> +	 * sess->sign is cleared once encryption is negotiated, even when the
> +	 * client does not encrypt, so check sess->sign_required as well. A
> +	 * CANCEL is not verified unless it is signed (MS-SMB2 3.3.5.16).
> +	 */
> +	if (work->sess && (work->sess->sign || work->sess->sign_required) &&
> +	    command !=3D SMB2_CANCEL_HE &&
>  	    !smb2_sess_encrypted_req(work, work->sess) && !signed_req) {
>  		conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
>  		return SERVER_HANDLER_ABORT;

[Severity: High]
Does checking work->sess->sign_required here reject unsigned requests on SM=
B3
guest and anonymous sessions?

In ntlm_authenticate() and krb5_authenticate(), the
SMB2_NEGOTIATE_SIGNING_REQUIRED check sits outside the guest guard, and
anonymous sessions are not excluded:

fs/smb/server/smb2pdu.c:ntlm_authenticate() {
    ...
	if ((rsp->SessionFlags !=3D SMB2_SESSION_FLAG_IS_GUEST_LE &&
	     (conn->sign || server_conf.enforced_signing)) ||
	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
		sess->sign =3D true;
		sess->sign_required =3D true;
	}
    ...
}

Previously, clearing sess->sign when encryption was negotiated masked this =
on
SMB3.  The Linux SMB client sets SMB2_NEGOTIATE_SIGNING_REQUIRED in
SESSION_SETUP when the server advertises mandatory signing, including for
guest mounts, and does not sign later requests on guest or anonymous sessio=
ns.

Those requests now fail with STATUS_ACCESS_DENIED.  Excluding guest and
anonymous sessions here (as smb2_sess_setup() does) or fixing the
sess->sign_required assignment in ntlm_authenticate() and krb5_authenticate=
()
would avoid this regression.

[Severity: Medium]
Can this gate also reject valid unsigned SMB2_ECHO requests with
STATUS_ACCESS_DENIED?

In a plaintext compound where a signed command on a sign_required session is
followed by an unrelated unsigned SMB2_ECHO with SessionId =3D=3D 0,
init_chained_smb2_rsp() leaves work->sess set to the earlier session, so
__process_request() fails the sessionless ECHO and aborts the compound.

Standalone unsigned SMB2_ECHO requests carrying a valid non-zero SessionId
hit the same check because smb2_check_user_session() attaches work->sess
whenever SessionId is non-zero even when SMB2_FLAGS_SIGNED is clear, whereas
MS-SMB2 3.3.5.17 only verifies signing on ECHO when SMB2_FLAGS_SIGNED is se=
t.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796796235.gi=
t.research@rootsys.at?part=3D4
