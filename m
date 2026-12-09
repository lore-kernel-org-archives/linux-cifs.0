Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807338;
	b=YfdZOLgdCdCSdlwTMvmLm8l8VfQW397NGBFfaEVUs/XYFdYhaIQNMpwuOlNBu4xxtAvl
	 mLqba5IMXRUP56SCx0v9xHnWfWGxoabfUVFj4CtR/hBA93VEJZvnEWPEXJBjvFYeVjTnE
	 lpLVkHCzk4mg803HOe4lysZiEMQNZ+N2VO1aLvhN1jswZl8tAzCTOI7ZgCqeacM65+xBm
	 WerZUSSC0Dv1vCnAukpaQiZEDZYOFaif0Y7vHS9IK3wOaR3rDiqHulWwg+rRTWM4p6V8h
	 OvVHf6PaIQu6ca3fLAF0mzfXq+gK9ntPLlrOiaUzdQmGfxlfSLcXPG2vJxmoTYRRBHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807338;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NtdibT+y3pExxRn4p10Ih0eSNBW+bEs3lBrc9jSAn1M=;
	b=pAD7D0+REgTIL7imN0gX0ghSTr7m5MmIQDAy1kr3GZXxicr/kigjsQAxm9iiwo3l2l+C
	 XajR+hkOjhhGid6zHmU/DgQMIg6M7Wz405uCM4b0xDGByEP1hHzCYW/LQUh7jzRBMglzd
	 uB3XpEyfOY/Ja03BW0s7V2IwT9BJTV1lQxT5QY1d6aqokRDpS2AmE/v5EL4I3vwRpRFxO
	 WXVgYRY+ibz47My3wmpPgBofDaZ2MNpKuWQihX0qMVEeoKcQ1yOQkVN031jnt95/2ZBav
	 0dV33fUT5UaYVV/WoV4jnLZ6muZIsVe9hrKYf5lbNIiZY337Ffy9xxmFPUnmOxm+ylQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFha1YkK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3D9606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 09:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFha1YkK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B82D51F0092B;
	Wed,  9 Dec 2026 09:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807337;
	bh=NtdibT+y3pExxRn4p10Ih0eSNBW+bEs3lBrc9jSAn1M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dFha1YkKS0q06yg+JbF/yPyXbKhrGKhSJpR7bdhrxIUJoWNEhFQLi/7n/KXBZobV0
	 cscVwPsR/L19DmDFBGwPm8I9+VmlfdyHHkKzodWmFQFfiy4YCFQyTo7+FqbFFBWj1N
	 GdEndxgHAXFbkeRNVNwfNZjZ2muu9FoL//VFLybif8YFOrGrigkCbm6RJwXVo14JDv
	 hJH/W+pP1O96EXSEAoNZJFRJW6GLlJRuuW1rbFO1a3jEJj6++sx+X3o2WSZPbyvdBx
	 dNo/ANVhJJ7Agl8h9vlcgHTVggb48nD6Q62LoVBzvGtMILICXlHo+HT7+w1bAauaUy
	 owTGu/TY99Y4w==
Message-ID: <sashiko-outbox-258348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/7] ksmbd: treat a request as encrypted only for the
 session that encrypted it
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <32adcf3e617ac1023bde1846256f0c42bb59a9df.1796796235.git.research@rootsys.at>
References: <cover.1796796235.git.research@rootsys.at>
 <32adcf3e617ac1023bde1846256f0c42bb59a9df.1796796235.git.research@rootsys.at>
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
Date: Wed, 09 Dec 2026 09:08:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: smb2_sess_encrypted_req() compares reusable IDA
  SessionId
--

commit 57c2e61e1a63b95821334cd825ed9182c8dc18a9
Author: RootSys GmbH Research <research@rootsys.at>

ksmbd: treat a request as encrypted only for the session that encrypted it

This commit exports smb2_sess_encrypted_req() and uses it in
__process_request() and __handle_ksmbd_work() so that signing and
per-share encryption checks accept an encrypted request only when it
belongs to the session that encrypted it.

[ ... ]

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 38ef980fcfe8e..14cf17385afd3 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -2654,10 +2654,11 @@ static bool smb2_sess_needs_protection(struct ksm=
bd_session *sess)
>   * Was the request encrypted with this session's key? It was decrypted
>   * with the key of the session in the transform header, which
>   * ksmbd_check_transform_session() matched with the first header. A
> - * related operation later in the compound may name another session.
> + * related operation later in the compound may name another session, such
> + * as one that a SESSION_SETUP earlier in the compound has authenticated.
>   */
> -static bool smb2_sess_encrypted_req(struct ksmbd_work *work,
> -				    struct ksmbd_session *sess)
> +bool smb2_sess_encrypted_req(struct ksmbd_work *work,
> +			     struct ksmbd_session *sess)
>  {
>  	struct smb2_hdr *hdr =3D smb_get_msg(work->request_buf);
> =20

[Severity: High]
Can smb2_sess_encrypted_req() still match a different session if its
numeric SessionId is reused?

ksmbd_acquire_smb2_uid() allocates session IDs with ida_alloc_min() and
ksmbd_session_destroy() returns them synchronously.  Since
smb2_sess_encrypted_req() only checks le64_to_cpu(hdr->SessionId) =3D=3D
sess->id, a new session reusing that ID still matches the old transform.

In one encrypted compound for session S1, a logoff and a failing related
smb2_sess_setup() drop prev_sess and free S1's ID.  A later related
smb2_sess_setup() then authenticates S2 with that ID, so following
commands under S2 bypass the signing and share encryption checks.

Pinning the decrypting struct ksmbd_session on ksmbd_work and comparing
pointers instead of numeric IDs would prevent this bypass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796796235.gi=
t.research@rootsys.at?part=3D3
