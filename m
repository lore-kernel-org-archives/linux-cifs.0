Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892270;
	b=QBIYxK411hSz4a9FiLUeNgytqi8bUib/lKYBMLNkqqci3tzbUxhl1Fq6kYZOJMgY17d0
	 EEFmjeYAnJDR4TnJp0raPLGh8uAC4e2djEIW5SxEtTueNFs6ZGi2111Ow/AgRto3VWJ8z
	 PgSssy5Kk42vhyAzeRUocrFzEVBymYdUkvWzcbztF4eb3XkPK1oNiulxJx+9MRHUE1A85
	 LYhZIPFHqeC1YYuRJRTUuP0cy7Jy8EmD5skUiiin4F4Q+uztuHKIeYO761Isag8pmj8Op
	 LIY1QxalUMk0ZGOUPgOmk+wAU9Kk22tyUMUtvbSD34CsLkstDko1JohdRBPQeBwXhLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hEegN1jLb+EaD11SiO3Up3dt9sTPcRQbVB1oV7ELC+0=;
	b=DWTQ1clo1V3udUAViRX17ZwD19Q5aOWvaHEdqnbmGjjbzPl80RNPHERLGA7mGIFpFrAh
	 I4rgLRSA83HruqspcXOeg4nWEWfuLFoDpdxEa+pBEr/Ictkj+CRNGbWWe01PhS/4+ONck
	 5uDljTt1EqpEUhufDIKGFnheBlyWO9nKGXyy5wgNpT/Y/S8lnEitCfGYFDO/dqlh6I3/b
	 4tgRP8z0hcM73RlM8KoAi7yBR0vy9cppHdy2VUe5D2ngydxhaqSJUe1TNyV8cIlm/jBhS
	 3nlignwEA1ABpl4/MW3vEhbq6CmKhC6EjfPUKA/jGfFAUSK9JtmhuwCAAXCqSE4gpsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPU70jIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4144460A2621
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPU70jIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECF6B1F0092B;
	Thu, 10 Dec 2026 08:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892270;
	bh=hEegN1jLb+EaD11SiO3Up3dt9sTPcRQbVB1oV7ELC+0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nPU70jItZh0GYQyvhAlFj8cErXEu6gMFdo/HlTIE/qw1XKzyfBzlyeYF03QKhYKHO
	 rg/Oaf0Mzu5QOpF6l4HUvhSQXul5w0gMKUQOFiWZIPUKmAf2YDXQQdQ39HD3S6vwgv
	 SffE3HNff+H00NlGMnkVLJWNec06m3N3j6Xd8vlJkMx/8Zk+N+vlq3X1aYrKZd0zq6
	 0VrgGzje8KnPVP7QjBENobHV6oAoPbtyRzjP9JbNBSxjz4ghC/odI04JOiqX5eL34g
	 Y70p1fQl8llpcmGDlXT2aeimHLaNWbvPXL1I1VZkv9YokYd/gH+/UgfrgZGrgBejLd
	 E/8i+H04/fwEg==
Message-ID: <sashiko-outbox-260558@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/7] ksmbd: require signing on sessions that
 negotiated encryption
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <183ba3f2d512a724c11eba9b7d3c66faaa2676ed.1796889999.git.research@rootsys.at>
References: <cover.1796889999.git.research@rootsys.at>
 <183ba3f2d512a724c11eba9b7d3c66faaa2676ed.1796889999.git.research@rootsys.at>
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
Date: Thu, 10 Dec 2026 08:44:29 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ksmbd: corporate group identity used in Signed-off-by trailer
- [High] ksmbd: unrelated chained ECHO switches work->sess without
  clearing work->tcon
- [Medium] ksmbd: unrelated chained ECHO clobbers work->sess for later
  compound commands
- [Medium] ksmbd: early smb2_sess_setup() error leaves work->sess and
  signs wrong key
--

commit e1d9b0686111b0ee33d18cb7911a02eb475d174b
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
>
> Nor did it look up the session of an ECHO later in a compound, which
> then ran in the session of the operation before it: an unrelated ECHO
> with SessionId 0 after a signed request was refused under that session.
> Unless such an ECHO is related, look up the session it names, as for
> one that comes first (MS-SMB2 3.3.5.17). An unsigned plaintext ECHO
> that names a session which requires signing is still refused, as
> 3.3.5.17 and 3.3.5.2.4 require.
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
Should the Author and Signed-off-by tags name an individual human
contributor rather than a corporate research group and shared mailbox?

Documentation/process/submitting-patches.rst requires DCO 1.1
certification under a known personal identity for a single primary author
(recording organizational affiliation alongside the name, such as
"Patch Author (Company) <author@example.com>").  Since this patch was
found with AI-assisted review and testing,
Documentation/process/coding-assistants.rst also requires the human
submitter to sign it off personally.

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index 9ebb1202e0c79..08604ddcef5ed 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c
> @@ -170,6 +170,24 @@ static int ksmbd_set_failed_rsp_credits(struct ksmbd=
_work *work)
>  #define SERVER_HANDLER_CONTINUE		0
>  #define SERVER_HANDLER_ABORT		1
> =20
> +/*
> + * smb2_check_user_session() does not look up the session of a NEGOTIATE
> + * or a SESSION_SETUP, so one later in a compound still has the session =
of
> + * the operation before it; smb2_sess_setup() checks the session it sets=
 up
> + * itself. A CANCEL is not verified unless it is signed (MS-SMB2 3.3.5.1=
6).
> + */
> +static bool ksmbd_req_in_sess(u16 cmd)
> +{
> +	switch (cmd) {
> +	case SMB2_NEGOTIATE_HE:
> +	case SMB2_SESSION_SETUP_HE:
> +	case SMB2_CANCEL_HE:
> +		return false;
> +	default:
> +		return true;
> +	}
> +}
> +
>  static int __process_request(struct ksmbd_work *work, struct ksmbd_conn =
*conn,
>  			     u16 *cmd)
>  {
> @@ -203,7 +221,12 @@ static int __process_request(struct ksmbd_work *work=
, struct ksmbd_conn *conn,
>  	}
> =20
>  	signed_req =3D conn->ops->is_sign_req && conn->ops->is_sign_req(work, c=
ommand);
> -	if (work->sess && work->sess->sign &&
> +	/*
> +	 * sess->sign is cleared once encryption is negotiated, even when the
> +	 * client does not encrypt, so check sess->sign_required as well.
> +	 */
> +	if (work->sess && (work->sess->sign || work->sess->sign_required) &&
> +	    ksmbd_req_in_sess(command) &&
>  	    !smb2_sess_encrypted_req(work, work->sess) && !signed_req) {
>  		conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
>  		return SERVER_HANDLER_ABORT;

[Severity: Medium]
Can allowing an unsigned chained SMB2_SESSION_SETUP through
ksmbd_req_in_sess() cause smb2_sess_setup() to sign an error response
with the preceding session's key?

When a chained SMB2_SESSION_SETUP follows a command on a session S1 that
has S1->sign set, work->sess still points to S1 because
smb2_check_user_session() returns 0 early.  If smb2_sess_setup() fails
before allocating or looking up sess (for example returning -ENOENT on an
unknown SessionId), out_err only clears work->sess inside if (sess) and
skips prev_sess cleanup when work->sess is still set.

Because __process_request() returns SERVER_HANDLER_CONTINUE on a negative
return from cmds->proc(), __handle_ksmbd_work() then signs the failed
SESSION_SETUP response with S1's key even though the response carries the
SESSION_SETUP's own SessionId.  An on-path attacker who replaces a
trailing command in a signed compound on S1 with an unsigned
SMB2_SESSION_SETUP can also use this as a limited signing oracle over the
error-response header fields.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 5b2bdab10983d..ed303529116cd 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -1101,12 +1101,21 @@ int smb2_check_user_session(struct ksmbd_work *wo=
rk)
> =20
>  	sess_id =3D le64_to_cpu(req_hdr->SessionId);
>  	if (cmd =3D=3D SMB2_ECHO_HE) {
> +		bool related =3D work->next_smb2_rcv_hdr_off &&
> +			       (req_hdr->Flags & SMB2_FLAGS_RELATED_OPERATIONS);
> +
>  		/*
>  		 * ECHO remains valid without a live session, including after
>  		 * LOGOFF. Attach an existing session only to authenticate a signed
>  		 * ECHO and sign its response; a stale SessionId is not an error.
> +		 * Unless it is related, an ECHO later in a compound names its own
> +		 * session, not the one of the operation before it.
>  		 */
> -		if (!work->next_smb2_rcv_hdr_off && sess_id)
> +		if (!related && work->sess && work->sess->id !=3D sess_id) {
> +			ksmbd_user_session_put(work->sess);
> +			work->sess =3D NULL;
> +		}
> +		if (!related && !work->sess && sess_id)
>  			work->sess =3D ksmbd_session_lookup_all_states(conn, sess_id);
>  		if (work->sess && !smb2_session_kerberos_expired(work->sess)) {
>  			/* Pairs with smp_store_release() in smb2_sess_setup(). */

[Severity: High]
Does switching work->sess on an unrelated chained SMB2_ECHO without
releasing and clearing work->tcon allow a later command in the compound
to hijack the previous session's tree connection?

In a 3-command compound [Cmd1(S1, T1), unrelated ECHO(S2), Cmd3(S2,
TreeId=3DT1->id or UINT_MAX)], smb2_check_user_session() replaces
work->sess with S2 and returns 0, so __handle_ksmbd_work() skips
get_ksmbd_tcon() and leaves work->tcon pointing to S1's T1.  On Cmd3,
smb2_get_ksmbd_tcon() checks that S2->tree_conns is non-empty and that
work->tcon->id matches, without verifying that work->tcon belongs to S2,
so Cmd3 runs under S2 against T1's share_conf and flags and bypasses
per-user share access checks.

This also creates a data race in ksmbd_open_fd(), which checks
T1->t_state under S2->tree_conns_lock while ksmbd_tree_conn_disconnect()
updates T1->t_state under S1->tree_conns_lock.  In addition,
ksmbd_open_fd() inserts the opened ksmbd_file holding a reference to T1
into S2->file_table, so logging off S1 never closes it and leaves the
non-refcounted T1->user pointer dangling after S1 is destroyed.

Putting and clearing work->tcon whenever smb2_check_user_session() drops
work->sess would prevent this cross-session reuse.

[Severity: Medium]
Does clearing or replacing work->sess on an unrelated mid-compound
SMB2_ECHO also break later unrelated commands on the original session?

For a compound [Op1(Session A), unrelated ECHO(SessionId 0), unrelated
Op3(Session A)], ECHO drops Session A and leaves work->sess NULL (or set
to another session B).  On Op3, smb2_check_user_session() takes the
work->next_smb2_rcv_hdr_off branch, which does not look up
req_hdr->SessionId for non-ECHO commands, so Op3 is now rejected with
STATUS_INVALID_PARAMETER (-EINVAL) instead of succeeding on Session A.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796889999.gi=
t.research@rootsys.at?part=3D4
