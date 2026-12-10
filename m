Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887743;
	b=OSmd/6A7nxx2IgIQq5JYdlGC55q+FZLE7zMbnIOLdgoOknkLTr1nhkv/9y8mHjzQztU4
	 Eq2T36UNqy+8JxkozSQxyWJ3OmgfiTmnRINdBewEa5/iNZSwQA5eXc7CkzIL9sfyak7AS
	 H1o5CxkLeCAMZXbAgxE0dkwuMN9zK8MJA+u8z54W8GIKg0Sc2yWd5u8RTmzj35vwn0ciV
	 c6TV4AnO+AlaeI6OfpIHBZ0Y17rQ+MSBlBQ2fJusUVIMwCosKPpiDVOOgP3du+NOnkSZj
	 44p6ytLsp0O6PkkxWmSLtQFMj3KlhhUyYkVv2uBcdMy7/5kVNDsQQloH/tJRp7fLYeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lN0Q19m2Gdgu4T7sBVCpZrXpvXVt6fWXziayfDRCD1M=;
	b=qZJdWVZStGw/4ZLfsq9ldg3CZExVbMu3aXYQUNVQHECztgptQzEUHn83ZZDtpEd/kvyG
	 Eev7P93XCVGfdVNFFUUkkCoNTvoXW/2hBaoft4kuJ/K+ud1sMLCVnKF4plFsGvo3f6FtZ
	 p30EdW54xDC61NFCVz/w2C01u3qhTB2xrih0BKKmS7ILt7tZUtWeg+coo8iEjV+Ot67vz
	 TbbXjtpSVWQ5vCROpvFd9t5/vuut2KxCoRfZ3bbYRtOyaPrxuV4Q4nmVyjl+zsgkc6GZl
	 dDJ6A4oc3WV7X8ylm2AmxncHjES0UU0aR1jA0Y4hUJmAIeIL3my50b0n7AraIfP+a/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mu0lSd1j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B59E606A323
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 07:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mu0lSd1j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009651F0092B;
	Thu, 10 Dec 2026 07:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887743;
	bh=lN0Q19m2Gdgu4T7sBVCpZrXpvXVt6fWXziayfDRCD1M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mu0lSd1jeF5g6DSFfSp0FXgMgNPNDthFc+q45bWJbfD6Es94p5KVxHVkcd1yXUO+N
	 kBSDhmCav1/y4W2JgNHNY9+vBuGfjRpg0blj5rM/Zv1EDJleaqQMU/I6139v+L3cKm
	 AvriD8KDXDdYgligclggYTIkdHf3LYmgesmV0lVz6lnsTKjF1+4II0lenyWMYlUd3/
	 YRrO4X6pG99VoHfBLSYwTWzgWuMkyVOOm60+p6IuC9bZd/YPHmK5QHZgD9lWzlA+XD
	 Wrgwu9InVKkLw5SEMronAEPTKy+2fqYm0/+yzBFHfKFGNfB3y0a+KugOFD0b9N8Lqa
	 jOFs/ENYElK+Q==
Message-ID: <sashiko-outbox-260404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 7/7] ksmbd: reject plaintext requests on sessions
 that must be encrypted
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <fa57cadbe10264d9a2ee43f4a7cc87adb3293f1f.1796885680.git.research@rootsys.at>
References: <cover.1796885680.git.research@rootsys.at>
 <fa57cadbe10264d9a2ee43f4a7cc87adb3293f1f.1796885680.git.research@rootsys.at>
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
Date: Thu, 10 Dec 2026 07:29:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ksmbd: ksmbd_plaintext_refused() fails to exempt chained
  SMB2_NEGOTIATE
--

commit 2ca433fc188270538deb04886d0d01968cece74b
Author: RootSys GmbH Research <research@rootsys.at>

ksmbd: reject plaintext requests on sessions that must be encrypted

This commit records in struct ksmbd_session when encryption is required
and rejects unencrypted requests on those sessions with
STATUS_ACCESS_DENIED before tree connect lookup, while also setting
SMB2_SESSION_FLAG_ENCRYPT_DATA in reauthentication responses.

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index 25a8c051de0ce..9ce12a7b2a4a2 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c
> @@ -263,6 +263,29 @@ static int __process_request(struct ksmbd_work *work=
, struct ksmbd_conn *conn,
>  	return SERVER_HANDLER_CONTINUE;
>  }
> =20
> +/*
> + * MS-SMB2 3.3.5.2.9: a session that must encrypt takes no request that =
was
> + * not encrypted with its key. SESSION_SETUP checks its own session in
> + * smb2_sess_setup(), a CANCEL is not verified unless it is signed
> + * (3.3.5.16), and an ECHO only if it names the session.
> + */
> +static bool ksmbd_plaintext_refused(struct ksmbd_work *work, u16 cmd)
> +{
> +	if (!work->sess || !work->sess->enc_required ||
> +	    smb2_sess_encrypted_req(work, work->sess))
> +		return false;
> +
> +	switch (cmd) {
> +	case SMB2_SESSION_SETUP_HE:
> +	case SMB2_CANCEL_HE:
> +		return false;
> +	case SMB2_ECHO_HE:
> +		return ksmbd_echo_names_sess(work);
> +	default:
> +		return true;
> +	}
> +}

[Severity: Low]
Should ksmbd_plaintext_refused() also exempt SMB2_NEGOTIATE_HE?

If a plaintext compound establishes an enc_required session in an earlier
SMB2_SESSION_SETUP_HE and chains an SMB2_NEGOTIATE_HE after it,
smb2_check_user_session() returns 0 without clearing work->sess.
ksmbd_plaintext_refused() then falls into default and returns true.

That causes __handle_ksmbd_work() to reply with STATUS_ACCESS_DENIED and
leave the connection open, bypassing ksmbd_smb_negotiate_common(), which
sets work->send_no_response and calls ksmbd_conn_set_exiting() to drop
the connection on a second negotiate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796885680.gi=
t.research@rootsys.at?part=3D7
