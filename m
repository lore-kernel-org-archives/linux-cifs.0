Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807264;
	b=PlDdnVc8XxWef7uulRsbkHc6LLbLdCCI4Lmxcdo4j9GuYF6iE7udgAKt6n/hXOGUbX4Z
	 CCgsujxL1a7c0LqGAlo5ZhoSiLF0HGTSQHXIIl0pyeWU2VtygM1DX0isls4bXQEQJZvTk
	 H2LYovr+r1x7UEvEZotngCq3NwtyU1p7I8PyM3YJSxpzCAMr+lUr106eNUy/rARNVVjfy
	 cQmwP+kQmcI9zvPHw1NEq63Em6QWh7vL2Hh00CGzfRwY033ib7PhqYLSlCqvlMMkn2ZW6
	 DJrWuw1/X61FP9vutqJ6RwG3IQGJa2YyAOsyI1vDIijCJbj26ZhkzBHFuA2zosZ9smw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807264;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZLKYovUpb6AZ2RTyjLMw2qwmEKjCwdajxZYpvkJA4VM=;
	b=y9QTd0Pwwx0vAirnGWdMBIjPG+TgZnbUmH+bPJZt17JkCi1kNQUk8nJO5mU4F4wpVHPZ
	 Ar6Wu4gqMnWicYnKQCKdg8nNOyo2V7R47lj53VyhR9kqo/oGSpicZE+r6PV7W5UgzpnWC
	 vmn0k8UmIgFb5ti0omw89A2hmCnm9uzFoA6wS5uzkGipenIe4LVfU3m94oeJ8e7ep//U+
	 eAlKhOjdd48wkP5v/RzFRlfNxeak5h7lY3D6SI14n2HxVZcXCG7eabtDXG9Nued86dSjl
	 ybB/8wtDg3gUTn1TW/YSaUvajXzYkP4QR5gbCI0yo6/XYAK1QJK5tnRKIZLgESWhjNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHJhUFS3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57E6606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 09:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHJhUFS3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FEBF1F00936;
	Wed,  9 Dec 2026 09:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807264;
	bh=ZLKYovUpb6AZ2RTyjLMw2qwmEKjCwdajxZYpvkJA4VM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DHJhUFS31ezLQ12KDP/eaZIghoROxYfl/JXpLpGBoTaGPO0Tc+AFrkYOZflrgo3DN
	 koXK/3cqA5Yah2WQgyapKDaPKRDGNHwFH5KFvrZ1+XcT+xQ7Z8FMZWH+G5cZkl9M/7
	 Jf0tWw3uX3fcy3bFN17ie8fARFzi2Cp68Zb+wW9VLmkMDu5I+Nd4cVvw32CEa6UeGK
	 b2CArEpACLcq9w5q9uvPpfp4CpmhOGC3/qnEmly0WQJR44aAJ7CzuxNP1SN4ioU3nr
	 nmvzzO3gvn0WJvy74Unlb5mSammwfFnVWyizBR9J7uI0gMLDZ/44/yKoeAsKeuItiP
	 4MRS/Qaiz5ANA==
Message-ID: <sashiko-outbox-258343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/7] ksmbd: refuse a binding request without a
 SessionId
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <8a76aff57afa1a5ee474d063e7a43f21c28656ae.1796796235.git.research@rootsys.at>
References: <cover.1796796235.git.research@rootsys.at>
 <8a76aff57afa1a5ee474d063e7a43f21c28656ae.1796796235.git.research@rootsys.at>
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
Date: Wed, 09 Dec 2026 09:07:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: Signed-off-by uses corporate team name instead of
  individual identity
--

commit 042506153b6e5803a8a303769ce547e9dfe4f28c
Author: RootSys GmbH Research <research@rootsys.at>

> ksmbd: refuse a binding request without a SessionId
>
> smb2_sess_setup() handles a SESSION_SETUP with SessionId 0 as the start
> of a new session and clears conn->binding, whatever its Flags say. The
> authentication paths, though, decide whether to derive encryption keys
> from the request's SMB2_SESSION_REQ_FLAG_BINDING bit. A request with
> SessionId 0 and that bit set therefore sets up a new session without
> encryption keys: sess->enc stays false, and with "smb3 encryption =3D
> mandatory" the response does not carry SMB2_SESSION_FLAG_ENCRYPT_DATA.
> A client, or an attacker relaying a client's NTLM authentication, gets
> a plaintext session from a server that requires encryption.
>
> A binding request always names the session it binds to (MS-SMB2
> 3.2.4.2.3, 3.3.5.5). Fail one without a SessionId with
> STATUS_INVALID_PARAMETER, as Samba does, and use conn->binding in
> ntlm_authenticate() and krb5_authenticate(), which is what the rest of
> both functions already looks at. A request with a SessionId and the
> bit set either binds, with conn->binding set, or is refused before it
> reaches them, with multichannel off too, by the binding checks in
> smb2_sess_setup(); for those the switch changes nothing.
>
> Found with AI-assisted code review and testing.
>
> Fixes: f5a544e3bab7 ("ksmbd: add support for SMB3 multichannel")
> Cc: stable@vger.kernel.org
> Signed-off-by: RootSys GmbH Research <research@rootsys.at>

[Severity: High]
The Signed-off-by trailer names a corporate entity and role mailbox
(RootSys GmbH Research <research@rootsys.at>) rather than an individual
contributor.

Documentation/process/submitting-patches.rst requires a known identity
for a single primary author, and Documentation/process/coding-assistants.rst
requires the responsible human submitter to certify the DCO for AI-assisted
work.  Without a valid individual sign-off, the patch cannot be merged.

Should this use an individual contributor's known identity and email
address instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796796235.gi=
t.research@rootsys.at?part=3D5
