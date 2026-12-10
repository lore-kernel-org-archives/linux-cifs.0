Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891772;
	b=nL7V+2e/pbPupCfG+EfVwEFVrMWNeLMGRo1k75OaKYkVNSrlFXykrCFlr/6lsPM5Gt66
	 swYIGWZxEXayI3KLeTWUVBQ+NJJP6pgHJN4mIJjdbaqpSgxnjFoLCvrQTjBtuQlDtsp7n
	 qWSrCL8xyd8WTzC1kJAkBbIMJZzVsFtAcNVDnYJtg0/BneI8cVt7MTUKoIsTtM37RShW4
	 K9+HBD+JKDWDGt+2DDc+sTz3PAqgQlp5jnZv2rSymzbPrHoYRdJSIcQrXS2YeBk/OrwAN
	 f8NBfBuGIQwWGBRLgw6o0t/YtbIKSwNVZtfCleKxiePf+WCqodSznI2TEotH6HhMl3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891772;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9XzhhiEUHNF6xqa89gyHkma2ycer8VaNmiEpZfYLHps=;
	b=5YX4lOdcD04UdAps9MWqcTns6n/PRCPP68K6FqRbSN9uk64ZnuA8ZoNPcrESu61f9glD
	 On7TWS6HUpubqBTQBx0yJysH5mgZ+VxljESUmI10hQn3AjAnpUeIryGcJkt8Oc5FYezeU
	 2VSOUWiwhim6ITitFO2sYgueXHuiaNdEJI5SWWB1Zn/8omcwotLI0nYnA/w6MqXjNZrNp
	 0XYeIEfbznWY4B1NddqJWODUyVqbB9aqUL8+QzrxfaWKeY7NLGOWQxw0AA+eqAcN6O+H4
	 IGhZ43lwFDO9N998ZVT/8X1286hPJuNdh5DV0cWak7W+pyTLjXO2BMaCeT56Lf+zgUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbYK0bpN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0ACA606A6AB
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbYK0bpN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ED351F00A11;
	Thu, 10 Dec 2026 08:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891771;
	bh=9XzhhiEUHNF6xqa89gyHkma2ycer8VaNmiEpZfYLHps=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UbYK0bpN0UlzcO+43o/6g4s/pu9lj3w3K8hqQYR0V/3RKMJru0fOoI80sIi5/W09D
	 L0peH2WiETbmuJ5zXPfdAAsHFEjAxReaxx4ibR/yDCbIDLJXTaLT01D0VDXIganrTj
	 juXOuQP9rP+B3twop077dLyPAla9QqiI3LsqJZ2vg8ycfpBfSH/uaLqsYQ54t6jeZw
	 GKULeyE1KwaxOL1Vl5DJTasYOwy7zmsPN9Me3WX2rK2HZlBaZQwxW5T1xk0MIYXF6Z
	 nxPln2kTJulP/yjWQ0pF6yX7Hw2HCRcz7fwAzbFyWQBWHk5z24Skh4wrbN710wXTG8
	 4i3naai1J7InA==
Message-ID: <sashiko-outbox-260540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/7] ksmbd: treat a request as encrypted only for the
 session that encrypted it
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <a590bf33e4d0bbf814ef89d99b4bc8f9c4267bfc.1796889999.git.research@rootsys.at>
References: <cover.1796889999.git.research@rootsys.at>
 <a590bf33e4d0bbf814ef89d99b4bc8f9c4267bfc.1796889999.git.research@rootsys.at>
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
Date: Thu, 10 Dec 2026 08:36:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: deferred put of work->tr_sess delays slot release past
  LOGOFF write
--

commit 30c4758a54c18bb4e3cd825918469d46e302c8d9
Author: RootSys GmbH Research <research@rootsys.at>

ksmbd: treat a request as encrypted only for the session that encrypted it

This commit keeps a reference to the session that decrypted a transform
request in work->tr_sess until handle_ksmbd_work() finishes, and checks
smb2_sess_encrypted_req() in __process_request() and __handle_ksmbd_work()
so an encrypted request only satisfies signing and share-encryption
requirements for that session.

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index a376e2bed59b7..9ebb1202e0c79 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c

[ ... ]

> @@ -501,6 +501,8 @@ static void handle_ksmbd_work(struct work_struct *wk)
>  	atomic64_inc(&conn->stats.request_served);
> =20
>  	__handle_ksmbd_work(work, conn);
> +	if (work->tr_sess)
> +		ksmbd_user_session_put(work->tr_sess);
> =20
>  	ksmbd_conn_try_dequeue_request(work);
>  	ksmbd_free_work_struct(work);

[Severity: Medium]
Does putting work->tr_sess after __handle_ksmbd_work() delay session
teardown past sending an encrypted SMB2_LOGOFF response?

Previously, ksmbd_get_encryption_key() dropped its reference immediately,
so ksmbd_user_session_put(work->sess) destroyed the logged-off session
before ksmbd_conn_write(work).  Now work->tr_sess keeps sess->refcnt at 1
across the write:

kworker0 (encrypted logoff)          kworker1 (new session setup)
__handle_ksmbd_work()
  smb2_session_logoff()
    ksmbd_session_unregister()
  ksmbd_user_session_put(work->sess)
  /* tr_sess still holds refcnt =3D=3D 1 */
  ksmbd_conn_write(work)
                                     smb2_sess_setup()
                                       ksmbd_smb2_session_create()
                                         ksmbd_session_reserve_slot()
                                           <-- -ENOSPC
handle_ksmbd_work()
  ksmbd_user_session_put(work->tr_sess)
    ksmbd_session_destroy()
      ksmbd_session_release_slot()

On a connection at server_conf.max_sessions_per_connection, a client that
sends a new SMB2_SESSION_SETUP right after receiving the logoff reply can
fail with STATUS_INSUFFICIENT_RESOURCES until the logoff worker finishes
ksmbd_conn_write() and drops work->tr_sess.

Putting and clearing work->tr_sess alongside work->sess before
ksmbd_conn_write() in __handle_ksmbd_work(), while keeping the cleanup
here for early returns, would restore the previous teardown ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796889999.gi=
t.research@rootsys.at?part=3D3
