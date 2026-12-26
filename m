Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798266636;
	b=Al9mh9+YDk6jz9Il8qUO7YpiIqlvNU30+o7+JiFW9pBTALKRXeGLiPXvsJ/jEvYMB/9r
	 gnc6DMHZssZ3Ex1bh8iXh50PfO7WPvEuNT3DnBQTmJ80eJ0hlFW5DVfZAiltuIxo6pXKp
	 8hQgUNn0VbHVkqezRpnURps/wVqTblpgetQZfredfu4hrkg3zpxYxSu1DcKPVYAViLyC4
	 9TMlX9kNH6XJPQMI4iUGglvH40P5aiowavjL8BKIvp/0q2XJe1VzcEglRXu6vFo9XoSFF
	 832q5mIQdXYK5bzBfbGID87rKxSxnyjcXmwa/OznYxUn6tyRCNu11d8xNsCFihG8zjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798266636;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QDC3XbxC/Zwnb67rd5BHkwJKRl5PcP7U7fLDxZvLIs8=;
	b=1ERpVNRSNHOvU1wbWl3nbmCXssfVt9xEOI+YDo9CdqTlecdlbRfxtjfMWh0tzE7pqyi9
	 8Gv94TKvrb20IpggipTXAQ6FDZw1YBQL//PgHrzab130h0fXbYQ1Zu5paDmZFBQFj2+qi
	 NM4lXaeM3duQvbdgl1+YG0h+dM/g98f/tS7aZXKC7vsSaMTDAsU4LuJhteF+MXR5vJp2y
	 zHYpwOb/9lNXQ3EbVUMz0AY6r2ptX6Ul3jIEilOk7PVpCLcdtNzs7PSFKfYnBDRFf4kex
	 Y7MEAF9goJXrUB81FNBYL1f8a2elQQ3OXvVrI048nTVeXvyvN3sN9U33RNbA6f/pv9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hxHvz/sA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3FB606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 06:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxHvz/sA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1C3D1F000D9;
	Sat, 26 Dec 2026 06:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798266635;
	bh=QDC3XbxC/Zwnb67rd5BHkwJKRl5PcP7U7fLDxZvLIs8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hxHvz/sAHJovI15lMJUyTWZ0SLbyyBjtHTuK7lzq64Ak2iSumiKvTkrWclHQndaWX
	 1PGUFJZL71BRv1DisdrwGrFwmttrj20VyI0CD1+bpCBGsuQqDLJ3roN60utef+ZEur
	 7LQOebCu2BwZr3pJjCkMgTLq8t/SAslmYKSiF4Vnf+1FsLBx+MEproW85fIYEhOo4l
	 ig08PlwbUalfCQi5UnKzwqJO4edBbvq/8r3E+0Ly1ObH4fCuSR38o+YYN5PXlE/2h5
	 /jRd5wYRZDz15KSqhjUgwTSqFv9nABbuISBUBDY5dolorXCYjXbMR0QMwPbJaCMrqo
	 Q5/ZZOfrHDJ2A==
Message-ID: <sashiko-outbox-288701@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11] ksmbd: build a response when the connection state
 stops a request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Claesson" <andreas@aclaesson.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261226-ksmbd-conn-state-rsp-v11-1-bb2f61fc3d60@aclaesson.com>
References: <20261226-ksmbd-conn-state-rsp-v11-1-bb2f61fc3d60@aclaesson.com>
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
Date: Sat, 26 Dec 2026 06:30:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: ksmbd_conn_state_rsp() leaks encrypted compound in
  plaintext
--

commit f38aeec6de62cacd7c613efa983aed04d8e90308
Author: Andreas Claesson <andreas@aclaesson.com>

ksmbd: build a response when the connection state stops a request

This commit replaces the SMB1 status write in check_conn_state() with
ksmbd_conn_state_rsp(), which pins an SMB2 error response, handles credits
and signing or encryption checks, and aborts further request processing when
the connection is exiting or needs to reconnect.

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index f1e15ce803462..7692403cb3011 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c

[ ... ]

> @@ -177,6 +170,132 @@ static int ksmbd_set_failed_rsp_credits(struct ksmb=
d_work *work)

[ ... ]

> +static void ksmbd_conn_state_rsp(struct ksmbd_work *work)
> +{
> +	struct ksmbd_conn *conn =3D work->conn;
> +	struct ksmbd_session *sess =3D work->sess;
> +	bool signed_req =3D false, charged =3D false, verified =3D false;
> +	struct smb2_hdr *hdr;
> +
> +	if (!work->next_smb2_rcv_hdr_off &&
> +	    conn->ops->get_cmd_val(work) =3D=3D SMB2_CANCEL_HE) {
> +		work->send_no_response =3D 1;
> +		return;
> +	}
> +
> +	if (sess && !work->encrypted && smb3_encryption_negotiated(conn) &&
> +	    (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)) {
> +		work->send_no_response =3D 1;
> +		return;
> +	}

[ ... ]

> +	if (!verified && !work->next_smb2_rcv_hdr_off &&
> +	    (signed_req || work->encrypted ||
> +	     (sess && smb2_sess_needs_protection(sess))))
> +		work->send_no_response =3D 1;
> +	else
> +		conn->ops->set_rsp_status(work, STATUS_CONNECTION_DISCONNECTED);

[Severity: Medium]
Can a later command of an encrypted compound send the whole compound
response in plaintext if work->sess is NULL or lacks encryption keys?

In ksmbd_conn_state_rsp(), the encryption check only handles !work->encrypt=
ed
and the fallback only suppresses single commands.  For a later command of an
encrypted compound with !sess || !sess->enc, verified stays false and the
error response is still pinned with work->send_no_response left 0.

For example, in an encrypted SMB2_READ, blocking SMB2_LOCK, SMB2_ECHO
compound, concurrent reauthentication can move the session out of
SMB2_SESSION_VALID while a disconnect wakes the lock.  For SMB2_ECHO,
smb2_check_user_session() then clears work->sess before this check.

When __handle_ksmbd_work() reaches the send path:

fs/smb/server/server.c:__handle_ksmbd_work() {
	...
	if (work->sess && work->sess->enc && work->encrypted &&
	    conn->ops->encrypt_resp) {
		rc =3D conn->ops->encrypt_resp(work);
	...
	ksmbd_conn_write(work);
}

encrypt_resp() is skipped because work->sess is NULL, so ksmbd_conn_write()
sends the earlier SMB2_READ payload and the STATUS_CONNECTION_DISCONNECTED
response in plaintext.

Setting work->send_no_response =3D 1 and returning early whenever
work->encrypted && (!sess || !sess->enc) would prevent the plaintext leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-ksmbd-conn=
-state-rsp-v11-1-bb2f61fc3d60@aclaesson.com?part=3D1
