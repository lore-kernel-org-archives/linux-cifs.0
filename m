Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887211;
	b=z8GVJJuX8KmVdznjKwcQFZoTZgSM/O3WqkX4unz6xmsLxK/9nxTgJXqtYMsS3JPUkWRw
	 Sa0TCGTIpz/o9oLmY7eIdQoTP7UD3gFON5A0FtMXDAytIvwqxS2baHdmpRPKh7YWVpd1N
	 +oEsXckj+ECwyDfsbhXtipH5X3vwdjCcirHT/ZVg3FfGxVItIaCDm/Z0Wvhb29PtSkpjr
	 8550u3lCyZmKRwnZQB3+Q0suG4vBzpnxVGN5ZX4Fhe/odIfvGyhBr+Id9T7vvL56wBsVj
	 G5ZP0U26GRUDntoUISGpX6eYypQbLyNZ8++jgLPuAATvs01UeJPYDO4vKxlb/W6Ok+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EA7GAuuKynEcpjjGyocO8GRNERvG2ITTodmdr5SwYLw=;
	b=LhQQcb6IR9zcwE2hBsKocEscJmtsjoBLK/ybEOczCKOhJm2HiSzKSEiv3Y19/UbA8xCw
	 f0ztKplSp27fsZhy4y+oGA49zU4wQWTyz2vmT1mc6afmq/U1DoPH0vI2K+ntqXsIYLIb2
	 GWwk/5zQDPmZwxXRJVG5emtledVStghtZ2XcVQqRtSP1M8DPNuBIK+ySoMl4SqIe0lYTX
	 10mPbEIcMBwjwOfc1lv9yZePuRwadX4Aa8JmD2b0iN6CDXO4pMpauB4EfKHbN4gGfVvkb
	 PU/+rq1rxUYP5+SEY30VbsHoK9ppF9aDxKxkneWtvlJF2hhgFgz5qXvfck+kzK7FtYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewwXc+Xt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C39606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 07:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewwXc+Xt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1D1A1F0092B;
	Thu, 10 Dec 2026 07:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887210;
	bh=EA7GAuuKynEcpjjGyocO8GRNERvG2ITTodmdr5SwYLw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ewwXc+XtxLovI5e0NAHjo+7kPHMnPqdQDn2VX4rPdm+yW/QGGyzYaPvGgeTv0zvxI
	 DZmiH3nLYinXMNkYeRVjO5q/4C/Agls2TCa55xmjyP06kaWTcN3PHDzF6iiyW6lU0z
	 ZGYRrWxVFVRYnDY3uplRspiFwQifT1gMr5Hb6g2vK+5jZxsdowP/pRw64Ibxic4e0z
	 LiL7USUnQ6f/8iOX4hgUeot4tHl2WatxqQUhz+9SprMYURjCGMqFPewqz9nvo0loK9
	 GD6BdDd2OIZsk49fWy9xeQ82OV02laijjxY1cvze7cXWUq5gLLJhFyBlrO2eNTdfbh
	 CltM/lrQuYqJA==
Message-ID: <sashiko-outbox-260392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/7] ksmbd: require signing on sessions that
 negotiated encryption
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <5648566675151aed62151deebb6472b733095204.1796885680.git.research@rootsys.at>
References: <cover.1796885680.git.research@rootsys.at>
 <5648566675151aed62151deebb6472b733095204.1796885680.git.research@rootsys.at>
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
Date: Thu, 10 Dec 2026 07:20:10 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ksmbd: corporate group identity used in Signed-off-by trailer
- [Medium] ksmbd: unrelated chained ECHO response signed with previous
  session key
- [Medium] ksmbd: ksmbd_echo_names_sess() misses unsigned ECHO naming
  another session
- [Medium] ksmbd: chained unsigned SESSION_SETUP rejected under previous
  session
- [Low] ksmbd: ksmbd_echo_names_sess() ignores cleared
  work->compound_sid
--

commit f19d4c911aa1ee6742dd1823a6393c0a925f096e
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
> Check an ECHO only against a session it names, in its own SessionId or
> as a related operation (MS-SMB2 3.3.5.17): smb2_check_user_session()
> does not look up the session of an ECHO later in a compound, so an
> unrelated ECHO with SessionId 0 after a signed request was refused
> under the session of that request. An unsigned plaintext ECHO that
> names a session which requires signing is still refused, as 3.3.5.17
> and 3.3.5.2.4 require.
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
Does this Signed-off-by trailer satisfy the Developer's Certificate of
Origin?  It names a corporate research group with a shared role mailbox
rather than an individual human contributor.

Documentation/process/submitting-patches.rst requires the primary
Signed-off-by entry to identify a single individual author (organizational
affiliation can be noted alongside a personal identity, such as
"Patch Author (Company) <author@example.com>"), and
Documentation/process/coding-assistants.rst requires a human submitter to
add their own Signed-off-by tag for AI-assisted contributions.

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index 9ebb1202e0c79..25a8c051de0ce 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c
> @@ -170,6 +170,20 @@ static int ksmbd_set_failed_rsp_credits(struct ksmbd=
_work *work)
>  #define SERVER_HANDLER_CONTINUE		0
>  #define SERVER_HANDLER_ABORT		1
> =20
> +/*
> + * An ECHO is verified only against a session it names, in its own
> + * SessionId or, when it is related, as the previous operation's (MS-SMB2
> + * 3.3.5.17, 3.3.5.2.7.2): smb2_check_user_session() does not look up the
> + * session of a later ECHO in a compound, so work->sess may be another o=
ne.
> + */
> +static bool ksmbd_echo_names_sess(struct ksmbd_work *work)
> +{
> +	struct smb2_hdr *hdr =3D ksmbd_req_buf_next(work);
> +
> +	return (hdr->Flags & SMB2_FLAGS_RELATED_OPERATIONS) ||
> +	       le64_to_cpu(hdr->SessionId) =3D=3D work->sess->id;
> +}

[Severity: Medium]
Can an unrelated unsigned SMB2_ECHO later in a compound bypass signing
enforcement by naming a different signing-required session S2?

smb2_check_user_session() skips session lookup for a chained SMB2_ECHO, so
work->sess still points to the earlier command's session S1 (or NULL if the
first command was a SessionId 0 ECHO).  ksmbd_echo_names_sess() then compar=
es
hdr->SessionId against work->sess->id, returns false when they differ, and
lets the unsigned ECHO execute instead of returning STATUS_ACCESS_DENIED.

[Severity: Low]
Can ksmbd_echo_names_sess() return true for a related SMB2_ECHO that no
longer inherits work->sess?

In a three-command compound where command 1 runs on a signing-required
session S1, command 2 is an unrelated SessionId 0 SMB2_ECHO, and command 3
is a related unsigned SMB2_ECHO, init_chained_smb2_rsp() resets
work->compound_sid to 0 after command 2 while work->sess still points to S1.
Checking SMB2_FLAGS_RELATED_OPERATIONS without verifying
work->compound_sid =3D=3D work->sess->id then wrongly rejects command 3 with
STATUS_ACCESS_DENIED.

> @@ -203,7 +217,15 @@ static int __process_request(struct ksmbd_work *work=
, struct ksmbd_conn *conn,
>  	}
> =20
>  	signed_req =3D conn->ops->is_sign_req && conn->ops->is_sign_req(work, c=
ommand);
> -	if (work->sess && work->sess->sign &&
> +	/*
> +	 * sess->sign is cleared once encryption is negotiated, even when the
> +	 * client does not encrypt, so check sess->sign_required as well. A
> +	 * CANCEL is not verified unless it is signed (MS-SMB2 3.3.5.16), nor
> +	 * an ECHO that names no session.
> +	 */
> +	if (work->sess && (work->sess->sign || work->sess->sign_required) &&
> +	    command !=3D SMB2_CANCEL_HE &&
> +	    (command !=3D SMB2_ECHO_HE || ksmbd_echo_names_sess(work)) &&
>  	    !smb2_sess_encrypted_req(work, work->sess) && !signed_req) {
>  		conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
>  		return SERVER_HANDLER_ABORT;

[Severity: Medium]
When an unrelated unsigned chained SMB2_ECHO with SessionId 0 is allowed to
proceed here, does __handle_ksmbd_work() sign its response with the earlier
command's session key?

Because smb2_check_user_session() leaves work->sess pointing to the earlier
session S1 while init_chained_smb2_rsp() copies SessionId 0 into the ECHO
response header, __handle_ksmbd_work() still sees work->sess->sign set:

fs/smb/server/server.c:__handle_ksmbd_work() {
	...
		sign_rsp =3D work->sess &&
			   (work->sess->sign ||
			    smb3_11_final_sess_setup_resp(work) ||
			    conn->ops->is_sign_req(work, command));
	...
}

When S1->sign is true, the server returns a SessionId 0 ECHO response with
SMB2_FLAGS_SIGNED set and an unverifiable signature, violating MS-SMB2.  An
on-path attacker can also replace a trailing command in a signed compound
with an unsigned unrelated ECHO to obtain an S1-signed response over
attacker-chosen header fields.

[Severity: Medium]
Does checking work->sess->sign_required without exempting
SMB2_SESSION_SETUP_HE reject a valid unsigned chained SMB2_SESSION_SETUP?

Non-binding SMB2_SESSION_SETUP requests are permitted in compounds, and
smb2_check_user_session() returns early for SMB2_SESSION_SETUP_HE without
clearing work->sess from the earlier command.  An unsigned chained
SMB2_SESSION_SETUP (such as a SessionId 0 request starting a new session)
after a command on a signing-required session is therefore aborted with
STATUS_ACCESS_DENIED before smb2_sess_setup() can run its own per-session
protection checks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796885680.gi=
t.research@rootsys.at?part=3D4
