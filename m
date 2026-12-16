Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397648;
	b=42J5TH1gzMMibRCBBpMepeTo8x2vGzHxM8hmzzIcnevbrnkW9agnCTHe234Am8rpz6sg
	 Spxk9wARCtSKENuKWKXtTiqE08XvQ6AsD7asIXA1xGUEdGdMkx49u/nYy0JL/nIGebyxC
	 kkc11VK2Nbmp9LiTbwiIETz73nPZAv3MBUrW7bgosTkOUwDUYDK5fvk0JaveSQV6cHF2V
	 6H4nntPLRnzR+K7WyfNX7GU3FvzUwsmB3ABtbbjw3wiui2oZVV9OFUNvSQmW0XDj4V0v0
	 R2DlQ4WxuF/rhfR6jp/K/k5l2CTZodjQm4q4Ctk9kxoOHmDXbsm+F5h62pz+pGQiw3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397648;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QCNEOYe4yJNykoee9ZbScC3EK+Ot/5/ORHfWgPxW8Lw=;
	b=kmQ3VSvjPMs4wQ3O4Jvj3OYRLukXUeY/XtCek0b598QH4BhyVZ3uzH7JgoLjtUKwWQiu
	 SBsUR4SSEv7dk0T7VA/RatnRNSN7bQLfoqLrts4ztKjY+1DFJr+/Y9x/2rB5eEnSS39hP
	 VYLCEzwaR+cGkzbxpJgebx4p8fhjxVtfLknzJFx+mafXDZWxieKIKCTHukuYd2uQPAK+t
	 ILIuzq86Rn8dziXOKKGTj/Yay4Qc13+DfuYQvMGuxeYQ2ypTPxmiWIK2h4+av/95pTMC4
	 HO1QaiShkN/Xxjb6LZN1M1Laz6YhFglqrd+I5MaQEuGUTw63V9kicBt+WtvoFgYcPog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWjIUd0w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E669606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 05:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWjIUd0w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C44031F00936;
	Wed, 16 Dec 2026 05:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397647;
	bh=QCNEOYe4yJNykoee9ZbScC3EK+Ot/5/ORHfWgPxW8Lw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XWjIUd0wqvfhfuKPFQAbzTjYyv78u35ag6xyHTvNDpRZowhqtZUX2n09koU3FyRWx
	 kn66pa+x1tX3Ft6JLreHk9gh885VpHgfFtaP+ioXY3mp7V1PSrbWiEzgwVItHKr/b7
	 QWERqGFFfCONzVKe6Ks78G6afGIRRu0vawHrst8kG1QT5XxaqLR9c6BjbNycEhTPNt
	 W0U7cLlYu8MT22/E5E9akqMXulkQNfo1NOpssBHuFBmWFLoKlKDoyhPe5HuCEuWb7Q
	 KeB4/qaCAtGTvZrs18bEHywN0Z18AeYU4c+DDmDWWQKGtEbpFrTknUO9JiwJ8V9SJK
	 3MMRwn98DZUpA==
Message-ID: <sashiko-outbox-272134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 22/29] smb: client: negotiate POSIX extension
 versions
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044027.JfWRX1ssNyj8A2HzaLLWQCOuvI8bTnzVYcxI5Y4rpUw@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044027.JfWRX1ssNyj8A2HzaLLWQCOuvI8bTnzVYcxI5Y4rpUw@z>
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
Date: Wed, 16 Dec 2026 05:07:27 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] smb: client: dual-tag POSIX neg context overflows cifs_small_rq
  buffer
- [Medium] smb: client: cifs_tcp_ses_needs_reconnect() in negotiate
  races reconnect
- [Medium] smb: client: POSIX v1 retry stalls on RDMA in
  cifs_negotiate_protocol()
- [Medium] smb: client: shared in_retry breaks POSIX v1 fallback after
  -EAGAIN
- [Medium] smb: client: local posix_v1_only races concurrent sessions
  and nowait
- [Medium] smb: client: posix_ext_version 0 allows silent POSIX upgrade
  on reconnect
- [Medium] smb: client: POSIX mismatch -EOPNOTSUPP loops
  smb2_reconnect() on socket
- [Medium] smb: client: unauthenticated POSIX v2 to v1 downgrade in
  SMB2_negotiate()
- [Low] smb: client: plain reads of posix_ext_version race with
  WRITE_ONCE()
- [Low] smb: client: cifs_negotiate_protocol() clobbers DFS
  server->nr_targets
--

commit 9de3b5e0c5e3728a8923363e89c7f9d186861ef4
Author: Ze Tan <tanze@kylinos.cn>

smb: client: negotiate POSIX extension versions

This commit adds SMB3.1.1 POSIX v1/v2 version negotiation, retrying once
with v1 only over a fresh transport when a server rejects the dual-tag
offer with STATUS_INVALID_PARAMETER.  It also checks that secondary
channels and reconnects keep the negotiated POSIX version.

> diff --git a/fs/smb/client/cifs_debug.c b/fs/smb/client/cifs_debug.c
> index 577f0ddede90e..36e53c773eeff 100644
> --- a/fs/smb/client/cifs_debug.c
> +++ b/fs/smb/client/cifs_debug.c
> @@ -521,8 +521,8 @@ static int cifs_debug_data_proc_show(struct seq_file =
*m, void *v)
>  			server->dialect);
>  		if (server->sign)
>  			seq_printf(m, " signed");
> -		if (server->posix_ext_supported)
> -			seq_printf(m, " posix");
> +		if (server->posix_ext_version)
> +			seq_printf(m, " posix=3D%u", server->posix_ext_version);
>  		if (server->nosharesock)
>  			seq_printf(m, " nosharesock");
> =20

[Severity: Low]
Should server->posix_ext_version be snapshotted once with READ_ONCE()
here and read with READ_ONCE() in cifs_get_tcon()?

SMB2_negotiate() updates server->posix_ext_version with WRITE_ONCE()
without holding cifs_tcp_ses_lock or server->srv_lock, so these plain
reads cause a KCSAN data race when /proc/fs/cifs/DebugData or
cifs_get_tcon() runs concurrently with negotiation on mount or reconnect.

[ ... ]

> diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
> index 064b70bf1fdfb..327b1a4e6f7ea 100644
> --- a/fs/smb/client/connect.c
> +++ b/fs/smb/client/connect.c

[ ... ]

> @@ -4100,7 +4100,7 @@ int
>  cifs_negotiate_protocol(const unsigned int xid, struct cifs_ses *ses,
>  			struct TCP_Server_Info *server)
>  {
> -	bool in_retry =3D false;
> +	bool in_retry =3D false, posix_v1_only =3D false;
>  	int rc =3D 0;
> =20
>  	if (!server->ops->need_neg || !server->ops->negotiate)
> @@ -4126,7 +4126,19 @@ cifs_negotiate_protocol(const unsigned int xid, st=
ruct cifs_ses *ses,
>  	server->neg_start =3D jiffies;
>  	spin_unlock(&server->srv_lock);
> =20
> -	rc =3D server->ops->negotiate(xid, ses, server);
> +	rc =3D server->ops->negotiate(xid, ses, server, &posix_v1_only);
> +	if (rc =3D=3D -EAGAIN && posix_v1_only && !in_retry) {
> +		/* Let the demultiplex thread reconnect before repeating NEGOTIATE. */
> +		if (!cifs_tcp_ses_needs_reconnect(server, 1))
> +			return -EHOSTDOWN;

[Severity: Medium]
Can calling cifs_tcp_ses_needs_reconnect() here race with
cifs_demultiplex_thread() in __cifs_reconnect() when the server closes
the socket after returning STATUS_INVALID_PARAMETER?

cifs_negotiate_protocol()          cifs_demultiplex_thread()
SMB2_negotiate() -> -EAGAIN
                                   reads EOF -> __cifs_reconnect()
                                     cifs_abort_connection()
                                     generic_ip_connect() [new ssocket]
                                     tcpStatus =3D CifsNeedNegotiate
                                     cifs_server_unlock(server)
cifs_tcp_ses_needs_reconnect()
  tcpStatus =3D CifsNeedReconnect
  kernel_sock_shutdown(ssocket)
                                   while (tcpStatus =3D=3D CifsNeedReconnec=
t)
                                     generic_ip_connect()  <-- reuses ssock=
et

Because __cifs_reconnect() re-enters its loop without calling
cifs_abort_connection(), server->ssocket stays non-NULL and points to
the already-bound, shut-down socket.  With -o srcaddr=3D, bind_socket()
fails with -EINVAL without releasing server->ssocket, wedging
cifs_demultiplex_thread() in an infinite retry loop while
cifs_negotiate_protocol() times out with -EHOSTDOWN.  Checking that
server->tcpStatus is still CifsInNegotiate (and reconnect_instance has
not changed) before triggering reconnect would avoid tearing down a
freshly reconnected socket.

[Severity: Low]
Does passing a hardcoded 1 to cifs_tcp_ses_needs_reconnect() clobber
server->nr_targets on multi-target DFS mounts?

cifs_tcp_ses_needs_reconnect() unconditionally sets server->nr_targets
under server->srv_lock.  On a soft multi-target DFS mount whose
posix_ext_version is 0, concurrent callers entering
cifs_wait_for_server_reconnect() either before reconnect_dfs_server()
sets the real target count or after it has done so (if the server closed
the socket on STATUS_INVALID_PARAMETER) snapshot nr_targets =3D=3D 1 and
time out after 10 seconds with -EHOSTDOWN instead of 10 * num_targets
seconds.

> +		rc =3D wait_event_killable_timeout(server->response_q,
> +			READ_ONCE(server->tcpStatus) !=3D CifsNeedReconnect, 10 * HZ);
> +		if (rc <=3D 0)
> +			return rc ?: -EHOSTDOWN;
> +
> +		in_retry =3D true;
> +		goto retry;
> +	}

[Severity: Medium]
Does this fallback stall for 10 seconds and fail on SMB Direct (RDMA)
connections?

On RDMA mounts, server->ssocket is NULL and cifs_demultiplex_thread()
blocks in smbd_recv() -> smbdirect_connection_recvmsg() without a
timeout.  If the server replies STATUS_INVALID_PARAMETER without closing
the RDMA transport, cifs_tcp_ses_needs_reconnect() does nothing for
server->smbd_conn, so cifs_demultiplex_thread() never wakes to reconnect
and wait_event_killable_timeout() times out with -EHOSTDOWN, leaving
server->tcpStatus stuck at CifsNeedReconnect.

[Severity: Medium]
Can keeping posix_v1_only local to cifs_negotiate_protocol() race with
concurrent sessions sharing server, and can wait_event_killable_timeout()
block nowait reconnects?

Multiple cifs_ses instances can share a TCP_Server_Info while only
serializing on their own ses->session_mutex.  Because __cifs_reconnect()
sets tcpStatus =3D CifsNeedNegotiate and queues smb2_reconnect_server()
before calling wake_up(&server->response_q), a second session can claim
negotiation first:

Session 1                          Session 2
SMB2_negotiate() -> -EAGAIN
cifs_tcp_ses_needs_reconnect()
wait_event_killable_timeout()
[cifsd sets CifsNeedNegotiate]
                                   cifs_negotiate_protocol()
                                     tcpStatus =3D CifsInNegotiate
                                     SMB2_negotiate() [dual-tag again]
wakes up, goto retry
sees CifsInNegotiate -> -EHOSTDOWN

Session 1 then fails with -EHOSTDOWN while Session 2 repeats the
dual-tag rejection and reconnect because posix_v1_only is not stored on
server.

In addition, smb2_reconnect_server() (running on cifsiod_wq while
holding pserver->reconnect_mutex and ses->session_mutex) calls
smb2_reconnect() with nowait =3D true, which calls cifs_negotiate_protocol()
and can now sleep up to 10 seconds here.

>  	if (rc =3D=3D -EAGAIN) {
>  		/* Allow one retry attempt */
>  		if (!in_retry) {

[Severity: Medium]
Does sharing in_retry between the POSIX v1 fallback and generic -EAGAIN
retries break fallback when a transport -EAGAIN happens first?

server->ops->negotiate() can return -EAGAIN with posix_v1_only still
false, for example via is_smb_response() on port 139 RFC1002 fallback or
a reconnect_instance mismatch in compound_send_recv().  That consumes
in_retry, so a subsequent dual-tag STATUS_INVALID_PARAMETER skips the
v1-only branch and fails with -EHOSTDOWN.  Conversely, running the v1
fallback consumes in_retry and turns any transient transport -EAGAIN on
the new connection directly into -EHOSTDOWN.  Using a separate flag for
the v1 fallback avoids both cases.

[ ... ]

> diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
> index 8d6c11099f6a1..78e3796d0a5e5 100644
> --- a/fs/smb/client/smb2pdu.c
> +++ b/fs/smb/client/smb2pdu.c
> @@ -750,43 +750,41 @@ build_netname_ctxt(struct smb2_netname_neg_context =
*pneg_ctxt, char *hostname)
>  	return ALIGN(le16_to_cpu(pneg_ctxt->DataLength) + sizeof(struct smb2_ne=
g_context), 8);
>  }
> =20
> -static void
> -build_posix_ctxt(struct smb2_posix_neg_context *pneg_ctxt)
> +static unsigned int
> +build_posix_ctxt(struct smb2_neg_context *pneg_ctxt, u8 version)
>  {
> +	u8 *tags =3D (u8 *)(pneg_ctxt + 1);
> +	unsigned int len =3D SMB2_POSIX_TAG_LEN;
> +
>  	pneg_ctxt->ContextType =3D SMB2_POSIX_EXTENSIONS_AVAILABLE;
> -	pneg_ctxt->DataLength =3D cpu_to_le16(POSIX_CTXT_DATA_LEN);
> -	/* SMB2_CREATE_TAG_POSIX is "0x93AD25509CB411E7B42383DE968BCD7C" */
> -	pneg_ctxt->Name[0] =3D 0x93;
> -	pneg_ctxt->Name[1] =3D 0xAD;
> -	pneg_ctxt->Name[2] =3D 0x25;
> -	pneg_ctxt->Name[3] =3D 0x50;
> -	pneg_ctxt->Name[4] =3D 0x9C;
> -	pneg_ctxt->Name[5] =3D 0xB4;
> -	pneg_ctxt->Name[6] =3D 0x11;
> -	pneg_ctxt->Name[7] =3D 0xE7;
> -	pneg_ctxt->Name[8] =3D 0xB4;
> -	pneg_ctxt->Name[9] =3D 0x23;
> -	pneg_ctxt->Name[10] =3D 0x83;
> -	pneg_ctxt->Name[11] =3D 0xDE;
> -	pneg_ctxt->Name[12] =3D 0x96;
> -	pneg_ctxt->Name[13] =3D 0x8B;
> -	pneg_ctxt->Name[14] =3D 0xCD;
> -	pneg_ctxt->Name[15] =3D 0x7C;
> +	pneg_ctxt->Reserved =3D 0;
> +	memcpy(tags, version =3D=3D SMB2_POSIX_VERSION_2 ? SMB2_POSIX_TAG_V2 :
> +	       SMB2_POSIX_TAG_V1, SMB2_POSIX_TAG_LEN);
> +	if (!version) {
> +		memcpy(tags + SMB2_POSIX_TAG_LEN, SMB2_POSIX_TAG_V2,
> +		       SMB2_POSIX_TAG_LEN);
> +		len +=3D SMB2_POSIX_TAG_LEN;
> +	}
> +	pneg_ctxt->DataLength =3D cpu_to_le16(len);
> +	return sizeof(*pneg_ctxt) + len;
>  }

[ ... ]

> @@ -825,10 +823,16 @@ assemble_neg_contexts(struct smb2_negotiate_req *re=
q,
>  		neg_context_count =3D 2;
>  	cifs_server_unlock(pserver);
> =20
> -	build_posix_ctxt((struct smb2_posix_neg_context *)pneg_ctxt);
> -	*total_len +=3D sizeof(struct smb2_posix_neg_context);
> -	pneg_ctxt +=3D sizeof(struct smb2_posix_neg_context);
> -	neg_context_count++;
> +	posix_version =3D READ_ONCE(pserver->posix_ext_version);
> +	offer_posix =3D !SERVER_IS_CHAN(server) || posix_version;
> +	if (posix_v1_only)
> +		posix_version =3D SMB2_POSIX_VERSION_1;
> +	if (offer_posix) {
> +		ctxt_len =3D build_posix_ctxt((void *)pneg_ctxt, posix_version);
> +		*total_len +=3D ctxt_len;
> +		pneg_ctxt +=3D ctxt_len;
> +		neg_context_count++;
> +	}

[Severity: High]
Can the extra 16 bytes in the dual-tag POSIX context overflow the
cifs_small_rq slab object?

SMB2_negotiate() allocates req from cifs_sm_req_cachep via
cifs_small_buf_get(), which is sized to MAX_CIFS_SMALL_BUFFER_SIZE
(448 bytes).  Previously, the worst-case negotiate request with a long
hostname, -o compress, and cifs.enable_negotiate_signing=3D1 reached
exactly 448 bytes: aligned header (112) + preauth (48) + encrypt (16) +
netname (208) + POSIX (24) + compression (24) + signing (16).

Expanding build_posix_ctxt() to 40 bytes pushes the total to 456 to 464
bytes whenever the hostname is at least 93 bytes (including via a DFS
referral target) with -o compress and cifs.enable_negotiate_signing=3D1.
Without a capacity check in assemble_neg_contexts(), build_signing_ctxt()
writes 4 to 12 bytes past the slab object, and cifs_send_recv() and
smb311_update_preauth_hash() then read 8 to 16 bytes out of bounds and
send adjacent slab memory on the wire.

[ ... ]

> @@ -1240,8 +1275,16 @@ SMB2_negotiate(const unsigned int xid,
>  	if (rc =3D=3D -EOPNOTSUPP) {
>  		cifs_server_dbg(VFS, "Dialect not supported by server. Consider  speci=
fying vers=3D1.0 or vers=3D2.0 on mount for accessing older servers\n");
>  		goto neg_exit;
> -	} else if (rc !=3D 0)
> +	} else if (rc) {
> +		if (rc =3D=3D -EINVAL && offered_two_tags &&
> +		    rsp_iov.iov_len >=3D sizeof(rsp->hdr) &&
> +		    rsp->hdr.Command =3D=3D SMB2_NEGOTIATE &&
> +		    rsp->hdr.Status =3D=3D STATUS_INVALID_PARAMETER) {
> +			*posix_v1_only =3D true;
> +			rc =3D -EAGAIN;
> +		}
>  		goto neg_exit;
> +	}

[Severity: Medium]
Can an on-path attacker silently downgrade a fresh POSIX v2 mount to v1
here?

If an active peer injects an unauthenticated SMB2_NEGOTIATE reply with
STATUS_INVALID_PARAMETER, cifs_negotiate_protocol() opens a fresh
transport and retries with only SMB2_POSIX_TAG_V1.  Because
SMB2_negotiate() resets server->preauth_sha_hash and
ses->preauth_sha_hash on the new connection, the v1 negotiation and
SESSION_SETUP pass SMB3.1.1 preauth integrity checks with no warning,
silently reverting extended attribute handling to v1 semantics even when
signing or encryption is required.

[ ... ]

> @@ -1380,16 +1423,26 @@ SMB2_negotiate(const unsigned int xid,
>  			rc =3D smb_EIO1(smb_eio_trace_neg_decode_token, rc);
>  	}
> =20
> -	if (server->dialect =3D=3D SMB311_PROT_ID) {
> +	if (!rc && server->dialect =3D=3D SMB311_PROT_ID) {
>  		if (rsp->NegotiateContextCount)
>  			rc =3D smb311_decode_neg_context(rsp, server,
> -						       rsp_iov.iov_len);
> +						       rsp_iov.iov_len,
> +						       &posix_version);
>  		else
>  			cifs_server_dbg(VFS, "Missing expected negotiate contexts\n");
>  	}
> =20
> +	if (!rc &&
> +	    ((SERVER_IS_CHAN(server) &&
> +	      posix_version !=3D READ_ONCE(server->primary_server->posix_ext_ve=
rsion)) ||
> +	     (server->posix_ext_version && posix_version !=3D server->posix_ext=
_version) ||
> +	     (*posix_v1_only && posix_version =3D=3D SMB2_POSIX_VERSION_2)))
> +		rc =3D -EOPNOTSUPP;
> +
>  	if (server->cipher_type && !rc)
>  		rc =3D smb3_crypto_aead_allocate(server);
> +	if (!rc)
> +		WRITE_ONCE(server->posix_ext_version, posix_version);
>  neg_exit:
>  	free_rsp_buf(resp_buftype, rsp);
>  	return rc;

[Severity: Medium]
Does overloading server->posix_ext_version =3D=3D 0 for both unnegotiated
and non-POSIX connections allow a silent POSIX upgrade on reconnect?

After negotiating without POSIX, server->posix_ext_version stays 0 and
secondary channels also negotiate without POSIX.  On a later primary
reconnect (for example during DFS failover), assemble_neg_contexts()
re-offers both POSIX tags because !SERVER_IS_CHAN(server) is true, and
the check (server->posix_ext_version && posix_version !=3D
server->posix_ext_version) is skipped when posix_ext_version is 0.

WRITE_ONCE() then upgrades the primary channel from 0 to 1 or 2 while
existing secondary channels remain at 0, letting later mounts sharing
the session enable tcon->posix_extensions in cifs_get_tcon() over
non-POSIX secondary channels and changing EA wire format across
reconnects.  It also forces every reconnect to a non-POSIX server that
rejects dual-tag offers to repeat the rejection and transport teardown.
Tracking whether negotiation has already run would preserve version 0
across reconnects.

[Severity: Medium]
Can returning -EOPNOTSUPP here leave smb2_reconnect() spinning on an
already-negotiated socket?

This check rejects the response after the server has already completed
SMB2_NEGOTIATE without marking the transport CifsNeedReconnect, so
cifs_negotiate_protocol() resets server->tcpStatus to CifsNeedNegotiate.
On a hard mount, smb2_reconnect() jumps back to again: and calls
cifs_wait_for_server_reconnect(), which returns 0 immediately without
sleeping or checking signals when tcpStatus !=3D CifsNeedReconnect.
smb2_reconnect() then immediately re-sends SMB2_NEGOTIATE on the same
socket in a tight loop and, for a mismatched secondary channel, never
reaches smb3_update_ses_channels() to disable the channel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D22
