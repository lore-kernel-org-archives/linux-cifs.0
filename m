Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978370;
	b=xQ03SrfO9pRHY0W35HDwj1kZmQ6xuNjEK9qrs8n8Z/1iM/FCMnWZNnFZRgQStOPhGHjh
	 L2vQKCAYToyV59/KkYfucRrl9a7M+f9RHKNMl8RNdLyZ7pB9RwYd3KAM5ma1a7XxShmcf
	 Tib1bIZOlHs1W2IShyo3qUvqCP4VBiv/HM4eCNSbpaKps3WpxupBKFGFdU7BqcxGKd0Vb
	 W5uztulIAVmSJWIBGhFYCoJvQrvM/v2xeC0AIZBIOTKgFXw8fqNBRG+wDkpvDlfPoZP4F
	 bXlXN7xI9Pt5MKu5NbULGfY5ZG/yLM/6kFttOrgF8MMkivBK999nO5v9A263xDQZiAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978370;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HqkAmExWAIQ/dhe7OvDB71R71sg4WmamcEeSEOOwfOU=;
	b=So4X+n+qbdKluDXgNdBdaE34BHhLdvJPC6ZpgHN1YHR9V1c2pN5ke7+Z7aHRfqIGNIDC
	 lwJWJ0kzLx7FVkN0yS0ZXc0tjaDadDtaO4Ixel0i6G/aIYyRBBXMzXl8Z2CZRAwfvESPt
	 4GJFUy21ALDakZV/8pthSNbSYOD03Q3G5FhK0k0m4EEUlORsXi4kUTOeWVmfADbfj2p+y
	 k9QIIovkAISUDkH9nMMo/E4WGSA5h6gV5TAVq2CZ4IPQOb74ekwiHfaq9WIe4PDXgSumG
	 P1HFqF33VcCB8gLHikB7HRKONgRv89ZqIFsmWsrmZVeix8Ijr2KLWB3d+DArVgrd3VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGrdGom2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1E6606A336
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGrdGom2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F5E51F0092B;
	Fri, 11 Dec 2026 08:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978370;
	bh=HqkAmExWAIQ/dhe7OvDB71R71sg4WmamcEeSEOOwfOU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BGrdGom2h1nTk73MuDNsi8L+v+w2sLqOgspQJWmTOzRmGwVRKj76/zZGLDmuwD9V5
	 89FTdjxn7a6GKVbYAd2oc5Yx95jMw55WP5NQHYETmVbQ0uFzeg0XoUfDI5cO9287uT
	 twHXSqNzmL+cdZQcQ3h9dtnWo2JKyozXxlRlHfHK48V0G5gTQttE2yAfr/dcXyWvcW
	 kb0zXSMU0GeJX4XcyAAogFtRqjhHL7XOUweGm3w/5Z4EB8kbb4ngMf71xu4n4zNStL
	 o52ZVMU7OvPwJPz96/l+nO48X62IiIkOsRjwKUmIP73tZi3O2tybDknxzg7XcmtLjJ
	 grRajT75QcnFQ==
Message-ID: <sashiko-outbox-262892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/7] ksmbd: check the session state with acquire
 semantics
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <0740c54d6d643879c130f3517a1ed50b514267b7.1796976892.git.research@rootsys.at>
References: <cover.1796976892.git.research@rootsys.at>
 <0740c54d6d643879c130f3517a1ed50b514267b7.1796976892.git.research@rootsys.at>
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
Date: Fri, 11 Dec 2026 08:39:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ksmbd: Signed-off-by uses corporate alias instead of human
  identity
- [Low] ksmbd: Fixes trailer cites prerequisite commit e1b357794105
--

commit 83a2af1c0894deb7abf41f1d9e31edce6671dc02
Author: RootSys GmbH Research <research@rootsys.at>

> ksmbd: check the session state with acquire semantics
>
> smb2_sess_setup() publishes an authenticated session with
> smp_store_release(&sess->state, SMB2_SESSION_VALID), after generating
> its keys and setting sess->sign, sess->sign_required and sess->enc.
> smb2_check_user_session() tests the state with plain loads, so a request
> on the same connection that is processed concurrently with the final
> SESSION_SETUP, which ksmbd allows, can see the session valid on a weakly
> ordered CPU and still read the requirements from before they were set.
> The checks in __process_request() then treat a session that requires
> signing as one that does not.
>
> Read the state with smp_load_acquire() in smb2_check_user_session(), as
> the binding paths of smb2_sess_setup() already do.
>
> Found with AI-assisted code review.
>
> Fixes: e1b357794105 ("ksmbd: verify the signature of session binding requ=
ests")

[Severity: Low]
Does this Fixes tag point to the right commit?  e1b357794105 ("ksmbd: verify
the signature of session binding requests") never touched
smb2_check_user_session(); it only added smp_store_release() in
smb2_sess_setup(), making it a backport prerequisite instead.

Citing a recent prerequisite in Fixes can mislead stable backport selection
into treating older affected kernels as unaffected.  Should this instead ci=
te
the commits that introduced the plain state loads in smb2_check_user_sessio=
n()
and keep any dependency note on Cc: stable@vger.kernel.org?

  Fixes: a47634cd729b ("ksmbd: expire SMB sessions when Kerberos tickets ex=
pire")
  Fixes: 609ca17d869d ("ksmbd: reject non-VALID session in compound request=
 branch")

> Signed-off-by: RootSys GmbH Research <research@rootsys.at>

[Severity: High]
As reported by mixalhs on v1 [1], does this Signed-off-by satisfy the
Developer Certificate of Origin requirement?  Both Author and Signed-off-by
name a corporate entity and shared mailbox rather than an identifiable
individual human contributor.

Documentation/process/submitting-patches.rst and
Documentation/process/coding-assistants.rst require a human submitter to si=
gn
off under their own name (with optional company affiliation in parentheses),
and patches without a proper signoff cannot be merged into mainline.

[1] https://lore.kernel.org/r/D3CC3C6A-0F15-4533-9687-F776DD1BED94@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796976892.gi=
t.research@rootsys.at?part=3D2
