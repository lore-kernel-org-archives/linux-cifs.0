Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893191;
	b=isoDgnliAFsk0lGa9phrwdgBlzS13tDN3YYEWbXJkPoEOwcttheNIEhrZR9lJZwkl2jF
	 Jm029k/GNzKKRo1vcLSOvLzmFLV7eG7MkxTWiZ8b77Y1UwKwqqIykThRLURYEk+k3ZNxF
	 Zpb8Qo3YqEWd0UPgGrAyBbwQQSPAsCU0mJGqepSbcciHyaEjMyovCTyO4kX4N/BlRK1Zu
	 /FtCsuHFh+Q3P3f1aEgm4QqudfyWMligYnrTGjnwngH3iS9O3ZR9TZygaXkdD/XuRXfl3
	 jSrjO2laqSKfriMRz8SAeJjyr19N6/bTaifuPDklACEiybWA9h7sWDYSolZAGRBRXIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893191;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HGp4TLQywsB+6Mr/7xD36nZMko2iGEOCmBhVj73aXdY=;
	b=xHdcgm1eEkoio8OA7lv/UK2C6GX8Ms6jGWKXN34gfITj6CS2Ad2S5D0degpjr9Ab1atl
	 pt7aYopZqf1Cqheg+4yH81gQYImPmmsQzFt/D+T8pyjM65rYgvTIdV3E2poGvg1cxpPCO
	 6YnjeAKOvzLPIouHRXxsOuPf9T3oF0EgoaaiqU2ijt48IIvCgaS1uC530ktBENQ7b3Ref
	 7dUNuwJmWOH+IgEcuL81Fkz8D93m2+jfRqngkcRMPqHiB/kM9P2weFuDKSu+l7EBr7Dnk
	 1jjeo7EmxXsrWYUyiOCEYqiTI2Ph11WJOWdsDmsyCBTonogG+LnT5bDtPGGpfmpLZGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLSHFj14;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42B9606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLSHFj14
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B05191F0092B;
	Thu, 10 Dec 2026 08:59:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893190;
	bh=HGp4TLQywsB+6Mr/7xD36nZMko2iGEOCmBhVj73aXdY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iLSHFj14xUQ/s1a4iR7Lt9ekwWb6+kWrDotrP5irrHah+1/g46QVaCkdN+eULJApr
	 W5MxTAWbRpjWAY58K+If/ITXwoZPdXu+YvKMujAuXKodttDETYYoLpqxzFY52Fx8iP
	 5KbGQvtKLBXDjWnkjZE2g5mbZSSCebi2ES2C1c6ZBO8KZQoG5zE61ja+CM/9f1R834
	 o0tKRvFYvcUzll9bs2a3WY2ZymnOvF1sULbrF0LEMcxl5HptABk6+gMWic+X4ktAu9
	 BSkXu3HxOAnbaH30XkhOBrlpwZHiBil7MWmsphIL3mvYvufSE7NP79LcnhbZySpIO0
	 aAijK0GQjSJbg==
Message-ID: <sashiko-outbox-260605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 7/7] ksmbd: reject plaintext requests on sessions
 that must be encrypted
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <c8c165ba700b3528618545a884dd591b676c0a34.1796889999.git.research@rootsys.at>
References: <cover.1796889999.git.research@rootsys.at>
 <c8c165ba700b3528618545a884dd591b676c0a34.1796889999.git.research@rootsys.at>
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
Date: Thu, 10 Dec 2026 08:59:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ksmbd: unlocked read of sess->enc_required in
  ksmbd_plaintext_refused()
--

commit 0c2475663d6a1019e7d08c35d132333ea64aa52c
Author: RootSys GmbH Research <research@rootsys.at>

ksmbd: reject plaintext requests on sessions that must be encrypted

This commit records in ksmbd_session when a session is told to encrypt
and rejects unencrypted requests on that session with
STATUS_ACCESS_DENIED before tree connect lookup.  It also sets
SMB2_SESSION_FLAG_ENCRYPT_DATA in reauthentication responses.

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index 08604ddcef5ed..b97e54a09d6b8 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c
> @@ -264,6 +264,18 @@ static int __process_request(struct ksmbd_work *work=
, struct ksmbd_conn *conn,
>  	return SERVER_HANDLER_CONTINUE;
>  }
> =20
> +/*
> + * MS-SMB2 3.3.5.2.9: a session that must encrypt takes no request that =
was
> + * not encrypted with its key. ksmbd_req_in_sess() leaves out the reques=
ts
> + * that work->sess does not stand for.
> + */
> +static bool ksmbd_plaintext_refused(struct ksmbd_work *work, u16 cmd)
> +{
> +	return work->sess && work->sess->enc_required &&
> +	       !smb2_sess_encrypted_req(work, work->sess) &&
> +	       ksmbd_req_in_sess(cmd);
> +}
> +

[Severity: Low]
Can ksmbd_plaintext_refused() race on work->sess->enc_required with
ntlm_authenticate()?

When a compound starts with an NTLM Negotiate SESSION_SETUP followed by a
chained SESSION_SETUP or NEGOTIATE, the first command leaves the new
SMB2_SESSION_IN_PROGRESS session in work->sess.  For the second command,
smb2_check_user_session() returns 0 without clearing work->sess.

If a concurrent NTLM Authenticate for the same session runs on another
worker, ntlm_authenticate() writes sess->enc_required =3D true before
publishing SMB2_SESSION_VALID, while ksmbd_plaintext_refused() reads
work->sess->enc_required before checking ksmbd_req_in_sess(cmd):

CPU0                              CPU1
__handle_ksmbd_work() [compound]
  cmd 1: SMB2_SESSION_SETUP
    smb2_sess_setup()
      work->sess =3D sess
      ksmbd_conn_unlock(conn)
  is_chained_smb2_message()
  cmd 2: SMB2_SESSION_SETUP
    smb2_check_user_session()
      returns 0
                                  __handle_ksmbd_work() [auth]
                                    smb2_sess_setup()
                                      ksmbd_conn_lock(conn)
                                      ntlm_authenticate()
                                        sess->enc_required =3D true
    ksmbd_plaintext_refused()
      work->sess->enc_required    <-- data race

Because ksmbd_req_in_sess(cmd) is false for those commands, there is no
functional misbehavior, but KCSAN can report a data race.  Checking
ksmbd_req_in_sess(cmd) first avoids the unlocked read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796889999.gi=
t.research@rootsys.at?part=3D7
