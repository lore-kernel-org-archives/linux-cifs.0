Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183947;
	b=BsXGPRn9YC4x8igoQTkN1c+jmgo36wmUJwZANPUjmmdp0XFeg2H9rgY8UafXilu9cRjE
	 41SozKK4vnRgphQJG2mMlg3jRKGaKCSfk0oGg0Dk/sBWkv6UmnEpVYbBPAyJnMsg04OhZ
	 q0ehnyQacmkhhO8e7/evhkERdh1WNnq6WTIQriMhNkl3gh/lagOMLKM1jxbvfYgwmydo5
	 EjJq7l5LT8BJJ8qr1FYdXMzKONIG9f6gjAwcQDyYy6fr7ONFfFyWKrRi55noEZeslw57v
	 URtfgJuS0rNHJJWOSrEIoARbtY6WKYRqcj3dyB88PKjpA5tgPCIccCIOtc7GQV2jSAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183947;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hVvq6d/jMF7ApP9HJEUnSpFJX6TQCY6mP6qlEirtqAY=;
	b=hdRZvR+EFLrLG/ZwQh5WuNVjiD0IDiBryHKptE9y8l3TyVBwPzqyLjrcF0dtVjAeYOO5
	 wsj0p7lTD3kICTWnWn8x/i1sNIqCkI+xLdVl4X508Lrp0ZWeGqLzi05UYdPRgYrhUtxQC
	 HjEXudkCoxVVSSTooZqVW1WxaToCixccIXJFil2C9hJuNfsTQbTFBl6bMOcfhyVZ91/Gp
	 w06TXBrPQRVEoI6YraCV5Sic8J7/YbqjZYsicwH5/M7UJ/yGonJ44nmml4GsBIl6McjnH
	 YjOgbzpJkIidb0w0H0EVCItJZDQTs0x0lwSMU8TCRwd2YxobCmFnGYykYHc6kJcYckg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mBGp+0C/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3586D606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 07:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mBGp+0C/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2D5A1F000D9;
	Fri, 25 Dec 2026 07:32:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183947;
	bh=hVvq6d/jMF7ApP9HJEUnSpFJX6TQCY6mP6qlEirtqAY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mBGp+0C/IXLxUJsP6CMujLurpaWHUz2zAwIUiPKWE60C2WM7MgtIPJ2CcWJMmK4NI
	 uupeNMcdh87miBrwamnHotfBmQ7ADgut8r+ipvdr/hgpWpgl40aRlz93HFD+4dqaFN
	 S05fqe0vxksc+Fp3iSzqfpp/NwaStFeJ7YU6XMvHqNhW03lkVAWe95+FBZ3S7Znbkw
	 AiQlbtpBC1+mNys7CtHs1AcsIakof8B4eplYuEtPsSos7NoXAbQuDsExxwqBufmITL
	 zgL9w4XtaSJJ4VCo5Zl1JUsNSEwYyt093Lzgh5JKmc0zNff5L1KjFnyxxG9H8aXppc
	 P0UqnDtpQMbAg==
Message-ID: <sashiko-outbox-287996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10] ksmbd: build a response when the connection state
 stops a request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Claesson" <andreas@aclaesson.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261225-ksmbd-conn-state-rsp-v10-1-51149676b7b7@aclaesson.com>
References: <20261225-ksmbd-conn-state-rsp-v10-1-51149676b7b7@aclaesson.com>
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
Date: Fri, 25 Dec 2026 07:32:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: read of sess->enc before smp_load_acquire() in
  ksmbd_conn_state_rsp()
--

commit f71e6d7c9f4f01f51dea691237b5bd8ee1f1f296
Author: Andreas Claesson <andreas@aclaesson.com>

ksmbd: build a response when the connection state stops a request

This commit replaces check_conn_state()'s direct SMB1 status write with
ksmbd_conn_state_rsp() to validate signed or encrypted requests, update
credits, and pin a STATUS_CONNECTION_DISCONNECTED response before aborting.
It also extracts smb2_end_compound_rsp() from is_chained_smb2_message().

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index f1e15ce803462..7ffdffca45f82 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c

[ ... ]

> @@ -177,6 +170,128 @@ static int ksmbd_set_failed_rsp_credits(struct ksmb=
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
> +	if (sess && sess->enc && !work->encrypted &&
> +	    (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)) {
> +		work->send_no_response =3D 1;
> +		return;
> +	}
> +
> +	if (conn->ops->is_sign_req)
> +		signed_req =3D conn->ops->is_sign_req(work,
> +						    conn->ops->get_cmd_val(work));
> +
> +	/*
> +	 * Pairs with smp_store_release() in smb2_sess_setup(): the keys are
> +	 * set before the session becomes valid.
> +	 */
> +	if (sess && smp_load_acquire(&sess->state) =3D=3D SMB2_SESSION_VALID &&
> +	    (work->encrypted ? sess->enc : signed_req)) {

[Severity: Medium]
Can this read of sess->enc observe a stale false value before
smp_load_acquire(&sess->state)?

ntlm_authenticate() and krb5_authenticate() set sess->enc =3D true before
smb2_sess_setup() publishes SMB2_SESSION_VALID with smp_store_release().
Because smb2_check_user_session() checks work->sess->state with a plain
load, a request can reach ksmbd_conn_state_rsp() without an acquire:

CPU0 (smb2_sess_setup)            CPU1 (ksmbd_conn_state_rsp)
ntlm_authenticate()
  sess->enc =3D true
smp_store_release(&sess->state,
                  SMB2_SESSION_VALID)
                                  smb2_check_user_session()
                                    if (sess->state !=3D SMB2_SESSION_VALID)
                                  ksmbd_conn_state_rsp()
                                    if (sess && sess->enc && ...)
                                      <-- stale false, bypasses drop
                                    smp_load_acquire(&sess->state)
                                      =3D=3D SMB2_SESSION_VALID
                                    set_sign_rsp()  <-- plaintext reply

On weakly-ordered architectures, the encryption check can see stale
sess->enc =3D=3D false, and the later smp_load_acquire() path does not
re-check sess->enc for signed requests, sending a plaintext
STATUS_CONNECTION_DISCONNECTED response despite mandatory encryption.

Reading sess->enc without checking that sess->state is no longer
SMB2_SESSION_IN_PROGRESS is also a data race with ntlm_authenticate()
when a chained command inherits an in-progress work->sess.

Loading sess->state once with smp_load_acquire() before checking
sess->enc, and skipping it while the session is still in progress, would
fix both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-ksmbd-conn=
-state-rsp-v10-1-51149676b7b7@aclaesson.com?part=3D1
