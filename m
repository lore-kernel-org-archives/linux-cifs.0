Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974866;
	b=b5bxSA5F+DWO0GIBjpWJ/JkT1XkgrdTE4sxc1dAdjmE3hL1uPS55nF/v1xHp7vL5LQS6
	 jxTPuPHNQEjS6oB8vDfXSNbFrHD7OpC3FQUNPvBaIOXSxay9rv102tj3c5wVS0XfS3sGO
	 CQGrbJQD9HwjCcblZUg1FlI7PxFKS35JiL8HJjaOzOMSwmuGGvYg3yFpJnHMN//gnYWlS
	 QL6CueRZuVDvrlvwZWXWm8gxTG4CcZwTXVPtEGJrVWNP8Ud+mfkXfB4LH9DA/1AbTgWkE
	 Q7UyFQzdRkFnyTP9lEv7LX5nF0+4qOxQPBM6zYL9CyU3D2fdw3yztBKTTC8S05/xNxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974866;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4FRSCHb2FoWScBTJp6c7rF4ss6pPo1P2a7lnjh8eP84=;
	b=dEe7BO4wZeMZhQbfuihR/5CcXmgTYA5yPcS0sHvEpzax8TvAUZVl5KGnaCAudk4ayfmb
	 ZxC3V8UC0fPCq0a0n/+5eNGFNQiXvEwvYEI/2+FlwGdsWVJsDJBogNswr4Va0cQyuI7Jh
	 LLX8LFCWux/y8+HYH63T/2qQA4pgb5ise26uAY5itosQTrGuZZwDMmz+rwXw2EE9+Ppuv
	 Wj7ZfNpYr1chU7Am6m4I9A5QrBollaynvNzokhPhH6llycQtQelRSXJes+fMtLWXcg33c
	 zZhsiKknyEbf9IFbSqv8rfmN/JXGsxxfFtyqo/WAMxr4/WuYZYooAhWX7+kj02i6Bqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jA6autRF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9632606A31D
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jA6autRF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E1A61F0093B;
	Fri, 11 Dec 2026 07:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796974866;
	bh=4FRSCHb2FoWScBTJp6c7rF4ss6pPo1P2a7lnjh8eP84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jA6autRFzt2w5SxiiExpmtMtRczvAtEBCWnqKDeHw20Kx6UIo1s22ETk6t7QAiYZi
	 rJTvoOqlK53haOjKa4BimDEt5Jsm4kydBVtM12e3eb19oZYXoDkBmF01HgNOu+sBI9
	 f5EvHL13Bx3uiHgjA/GkRo0J9Sxue2L1m9TdgblNl/jeVx0/moz01h3kfMtMU0kx85
	 UH293LioaGoBLTb5SRtQ/TwL8mxrsmpNM8S7trxAqHmEro5k+TNJTHOkQS0gBf0efc
	 f6BZ3goiyCeAKB2UfQZKVyU3qGBfglvM+8jcBHlPxT/XK5Ii9fLMnTZiTcbYyDI2TG
	 5kA9mYEd5xqFA==
Message-ID: <sashiko-outbox-262805@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 4/7] ksmbd: require signing on sessions that
 negotiated encryption
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <5b85b2cef2b30926fd5cb2f89c64cbad3c13dd19.1796893705.git.research@rootsys.at>
References: <cover.1796893705.git.research@rootsys.at>
 <5b85b2cef2b30926fd5cb2f89c64cbad3c13dd19.1796893705.git.research@rootsys.at>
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
Date: Fri, 11 Dec 2026 07:41:05 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ksmbd: corporate group identity used in Signed-off-by trailer
- [Medium] ksmbd: clearing work->sess in smb2_sess_setup() skips
  compound encryption
- [Low] ksmbd: ksmbd_echo_without_sess() ignores cleared
  work->compound_sid
--

commit 57bf60de3e629f9264d0a49afb6509c2cf11bf7d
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
> A guest or anonymous session got sess->sign and sess->sign_required
> whenever the client sent SMB2_NEGOTIATE_SIGNING_REQUIRED, although it
> has no key the client could sign with; the Linux client sends the bit
> for a guest mount when the server requires signing, and does not sign
> on a guest session. On SMB 3.x this was hidden by the cleared
> sess->sign and would now refuse every request of such a guest session.
> Set neither for a guest or anonymous session, whatever the client
> sends, as Samba does. A guest then gets an unsigned session under
> "server signing =3D mandatory", as before, whether or not it sent the
> bit.
>
> Leave an unsigned SMB2 CANCEL to smb2_cancel(): MS-SMB2 3.3.5.16
> verifies the session of a CANCEL only when it is signed, and a CANCEL
> is never answered, so refusing it would send a response that the
> client does not expect and leave the request it cancels pending. This
> also applies to sessions that keep sess->sign, which so far refused an
> unsigned CANCEL as well.
>
> smb2_check_user_session() does not look up the session of a NEGOTIATE
> or a SESSION_SETUP, so one later in a compound still has the session of
> the operation before it; leave them out of the check, as when they come
> first. smb2_sess_setup() checks the session it reauthenticates itself.
> Make it also drop the session of the operation before it, unless it
> names that session, so that a SESSION_SETUP that fails later in a
> compound is not answered with a response signed with another session's
> key, and drop the tree connect of that operation along with it: until
> now, after a SESSION_SETUP that named a second session of the
> connection, the next command of the compound ran in that session on the
> first session's tree connect, on a share the second session's user may
> not be allowed to connect to.
>
> Nor does smb2_check_user_session() look up the session of an ECHO later
> in a compound, which runs in the session of the compound. An unrelated
> ECHO with SessionId 0 names no session (MS-SMB2 3.3.5.17): leave it out
> of the check, as when it comes first, and do not sign its response with
> the key of the compound's session. Refuse a later ECHO that names
> another session, as any other command later in a compound. An unsigned
> plaintext ECHO that names a session which requires signing is still
> refused, as 3.3.5.17 and 3.3.5.2.4 require.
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
The Author and Signed-off-by lines name a corporate research group with a
shared mailbox rather than an individual human contributor.

Documentation/process/submitting-patches.rst requires the primary
Signed-off-by to identify a single natural person certifying the DCO
(with optional affiliation noted as "Patch Author (Company) <email>"),
and Documentation/process/coding-assistants.rst requires a human
submitter to add their own personal Signed-off-by for AI-assisted
contributions.

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index 659d7f00fdf4f..975cad65a1c93 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c
> @@ -170,6 +170,41 @@ static int ksmbd_set_failed_rsp_credits(struct ksmbd=
_work *work)
>  #define SERVER_HANDLER_CONTINUE		0
>  #define SERVER_HANDLER_ABORT		1
> =20
> +/*
> + * An ECHO with SessionId 0 names no session (MS-SMB2 3.3.5.17), unless =
it
> + * is related to the command before it in a compound, whose session
> + * work->sess then is. smb2_check_user_session() refuses a later ECHO in=
 a
> + * compound that names another session.
> + */
> +static bool ksmbd_echo_without_sess(struct ksmbd_work *work)
> +{
> +	struct smb2_hdr *hdr =3D ksmbd_req_buf_next(work);
> +
> +	return hdr->Command =3D=3D SMB2_ECHO && !hdr->SessionId &&
> +	       !(work->next_smb2_rcv_hdr_off &&
> +		 (hdr->Flags & SMB2_FLAGS_RELATED_OPERATIONS));
> +}

[Severity: Low]
Can ksmbd_echo_without_sess() mistakenly treat a related SessionId-0 ECHO
as belonging to work->sess after an intervening unrelated SessionId-0
ECHO?

In a compound [Op1(S1), unrelated unsigned ECHO(SessionId 0), related
unsigned ECHO(SessionId 0)] where S1 requires signing, Op2 clears
work->compound_sid to 0 in init_chained_smb2_rsp() while leaving
work->sess pointing to S1.  Op3 inherits Op2's SessionId 0, so it has no
session, yet ksmbd_echo_without_sess() returns false and
__process_request() rejects Op3 with STATUS_ACCESS_DENIED.

Checking work->compound_sid alongside SMB2_FLAGS_RELATED_OPERATIONS would
avoid attributing Op3 to S1.

[ ... ]

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 5b2bdab10983d..a35f68d9361e0 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -3114,11 +3130,20 @@ int smb2_sess_setup(struct ksmbd_work *work)
> =20
>  	/*
>  	 * Later in a compound, work->sess holds the reference that an
> -	 * earlier command took. Drop it once this request has installed
> -	 * its own session there or cleared it.
> +	 * earlier command took, and work->tcon its tree connect. Unless this
> +	 * request names that session, it does not run in it: a failed request
> +	 * must not leave it to sign the response, and the commands after it
> +	 * must not use the tree connect of another session.
>  	 */
> -	if (prev_sess && (installed || !work->sess))
> +	if (prev_sess) {
> +		if (work->sess =3D=3D prev_sess && !installed && sess !=3D prev_sess)
> +			work->sess =3D NULL;
> +		if (work->sess !=3D prev_sess && work->tcon) {
> +			ksmbd_tree_connect_put(work->tcon);
> +			work->tcon =3D NULL;
> +		}
>  		ksmbd_user_session_put(prev_sess);
> +	}
>  	return rc;
>  }

[Severity: Medium]
Does clearing work->sess to NULL here skip response encryption for an
entire encrypted compound?

In an encrypted SMB3 compound where command 1 runs on encrypted session
S1 (such as SMB2_READ on an encrypted share) and command 2 is a related
SMB2_SESSION_SETUP that fails before installing work->sess (for example
with an unknown SessionId), smb2_sess_setup() now clears work->sess to
NULL while work->encrypted and work->tr_sess remain set.  At send: in
__handle_ksmbd_work(), response encryption still gates on work->sess
rather than work->tr_sess:

fs/smb/server/server.c:__handle_ksmbd_work() {
    ...
	if (work->sess && work->sess->enc && work->encrypted &&
	    conn->ops->encrypt_resp) {
		rc =3D conn->ops->encrypt_resp(work);
		if (rc < 0)
			conn->ops->set_rsp_status(work, STATUS_DATA_ERROR);
	}
    ...
}

As a result, conn->ops->encrypt_resp() is skipped and the entire compound
response, including command 1's encrypted-share data, is sent in
plaintext over the wire.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796893705.gi=
t.research@rootsys.at?part=3D4
