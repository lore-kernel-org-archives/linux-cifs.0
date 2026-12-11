Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978866;
	b=WD3QayEBm9f7Sel9rCLF1zrM3yrU48tTUfQZpu/QO/uncsAMJJFt313VToVlo5iKZBN6
	 zUItitogNwB1Hbv34S1bSxhRmzsDHoBxbYNfCkj+trwXrLQroTaqvNYwF1FgItorYAX1w
	 rZnwGM89x9G69kjwn+I5Ih7iTY7ueHSP7KUSaeWOnjGjoKqbOipJJ5t/xTHlhByq6neBw
	 NpDU9Nqo/bv7C52O2xIkCHftZAoaZ+LhvACO4pr4342f4o4zm/b7IoeKi4ajEF4DpvLNj
	 eyMOkoJIyDPIkFGEgfVhrZOBocsU0lQn+IlvVZPMWPO56IrIARJSoohaCAl+QpeZ+9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978866;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dVvXfkRA4MkgeObrqEbemcDAP7am0P5uSVYPQa8ndpk=;
	b=mKJlpQpbGM0UjA9v2Y2u+fxPevWCUI3BWcZamuPeneiUoQoJNaShG8WM5c0X3tafy1F2
	 tYVzRfkHz6mU4kGYTOw9a2amK6b6EhmCFhBY9CpgjOwiFcGfP+ib8YjPftCPm0Cp7JEOh
	 bWnbjCKnUtRdP9A0MZNh7BIJ35HjvuSr46P54fMRcaheq9JRBweYJigxFAmmQ+yi8yNu8
	 y1qT1pTd8oCLv62YkLe/UUDk25A3fDRKNHa2ai8sEy6a7G58VHdGvQlyt4FcoqDWm03vG
	 NuB4BHdhpklzA7at4IJ+gNqXmtwpRu46xTXmRXO8wWvio/4GG1yzPpKSffnfhaYYVbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P94Vn2DK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797D6606A691
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P94Vn2DK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1781D1F0093B;
	Fri, 11 Dec 2026 08:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978866;
	bh=dVvXfkRA4MkgeObrqEbemcDAP7am0P5uSVYPQa8ndpk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P94Vn2DKKRVYmvI6w8Rjzj6Z/K5NBGocXoz8I7FnPhEdiu1jS583ehw7SvyVz0yZk
	 SMj6lYesBAn8Lg6iGmL62irvX4CnN2pBvLiBf/BmItdwPrRhDGpCw/PZ/IWT367eSy
	 R5Ysu9D9K4tbwl134nQToEhFPl0nYi9c0kjooJCPwEG0KqR9z3T2xLvcfx7kpiO3Z+
	 tcQZNiySNeFKRCVT9zNa8gcSn+f2sPCdn1R+Wq0cyjNl2M89XaY/4FajjxUwMTLSNt
	 zNt/UVgFZd1f9S5O6g0052M25iBki9UhqwrAn4pCcmnt5gvFVxAEgo79F0cxRacA3z
	 43emB8y/JC/zQ==
Message-ID: <sashiko-outbox-262905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/7] ksmbd: require signing on sessions that
 negotiated encryption
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <73ed3d7267132df24b53a57ee9cda8ec18c94c38.1796976892.git.research@rootsys.at>
References: <cover.1796976892.git.research@rootsys.at>
 <73ed3d7267132df24b53a57ee9cda8ec18c94c38.1796976892.git.research@rootsys.at>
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
Date: Fri, 11 Dec 2026 08:47:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ksmbd: corporate group identity used in Author and
  Signed-off-by
- [Low] ksmbd: stale compound_sid misclassifies related ECHO after
  SESSION_SETUP
--

commit 9177df7bc1c834276fd9cc6e9367168c9cad39d8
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
> ECHO with SessionId 0 names no session (MS-SMB2 3.3.5.17), and neither
> does a related ECHO after it, which has the SessionId of the command
> before it: leave them out of the check, as when they come first, and do
> not sign their responses with the key of the compound's session. Refuse
> a later ECHO that names another session, as any other command later in a
> compound. An unsigned plaintext ECHO that names a session which requires
> signing is still refused, as 3.3.5.17 and 3.3.5.2.4 require.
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
Author and Signed-off-by name a corporate entity and research group with a
shared mailbox rather than an individual natural person.

Documentation/process/submitting-patches.rst requires DCO certification und=
er
an individual author's identity (with optional affiliation, such as
"Patch Author (Company) <author@example.com>"), and
Documentation/process/coding-assistants.rst requires a human submitter to a=
dd
their own personal Signed-off-by tag for AI-assisted contributions.

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index fe85dc5e7fd63..4c79daae0dd09 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c
> @@ -170,6 +170,44 @@ static int ksmbd_set_failed_rsp_credits(struct ksmbd=
_work *work)
>  #define SERVER_HANDLER_CONTINUE		0
>  #define SERVER_HANDLER_ABORT		1
>
> +/*
> + * An ECHO with SessionId 0 names no session (MS-SMB2 3.3.5.17). A relat=
ed
> + * one in a compound has the SessionId of the command before it, which is
> + * work->compound_sid. smb2_check_user_session() refuses a later ECHO in=
 a
> + * compound that names another session than work->sess.
> + */
> +static bool ksmbd_echo_without_sess(struct ksmbd_work *work)
> +{
> +	struct smb2_hdr *hdr =3D ksmbd_req_buf_next(work);
> +
> +	if (hdr->Command !=3D SMB2_ECHO)
> +		return false;
> +	if (work->next_smb2_rcv_hdr_off &&
> +	    (hdr->Flags & SMB2_FLAGS_RELATED_OPERATIONS))
> +		return !work->compound_sid;
> +	return !hdr->SessionId;
> +}

[Severity: Low]
Can work->compound_sid be stale here when a related SMB2_ECHO follows a
related SMB2_SESSION_SETUP?

If a compound starts with an unsigned SMB2_ECHO with SessionId 0,
init_chained_smb2_rsp() sets work->compound_sid to 0.  If the next command =
is
a related SMB2_SESSION_SETUP that establishes or reauthenticates a
signing-required session in work->sess, init_chained_smb2_rsp() skips
updating work->compound_sid because SMB2_FLAGS_RELATED_OPERATIONS is set:

fs/smb/server/smb2pdu.c:init_chained_smb2_rsp() {
    ...
	if (!work->next_smb2_rcv_hdr_off ||
	    !(req->Flags & SMB2_FLAGS_RELATED_OPERATIONS))
		work->compound_sid =3D le64_to_cpu(rsp->SessionId);
    ...
}

A following related SMB2_ECHO then makes ksmbd_echo_without_sess() return
true even though work->sess is set.  As a result, an unsigned plaintext ECHO
bypasses the signing check in __process_request() instead of failing with
STATUS_ACCESS_DENIED, and a validly signed ECHO receives an unsigned respon=
se
from __handle_ksmbd_work().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796976892.gi=
t.research@rootsys.at?part=3D4
