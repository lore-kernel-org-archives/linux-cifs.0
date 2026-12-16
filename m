Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396668;
	b=WQugdh3B+BqbLauYQVz/jLPW9xtbE6LbAdhyYNVv8ljX8K8gyGQL7HUBTJQdh+wxxTD7
	 DaoZpZvnq3lBtGTwbKFzN40yl2QaKB327RZPxjZ7SbrwQZshp2A4ssG0DcB5qPvIZxEof
	 SrWBGUJ0VBJbu719A7fYPewoS5dpjd4/uNXch0fvIqa3+UnyTOxzatIlQMDEUaEDBSrdN
	 1SPfm7w8Cki32Putj/pd5XxSPGhWKNnRrfTiCw1iSd4ZAW6+XETyf4KtCkKPtublY61f6
	 JpUr0Qge7Xi98Px1oph8+063aFOHsxf9FxI6w8otKhd7YcgVCqn7aMXMywLuEEjsZPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396668;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kLPidPkRSBlyzXV2JKTi9Bj+4vpA/9kfY6DyAh2wH84=;
	b=5qzayVlfXADQtN10ZDS2LT5hssz/zLoooyGqShLFjsPtLzvgjQ8xu87pQO0ja4P8gHB+
	 /Kb/T1fTOHdZQ+k/Q41P9Kg2cpPx/D5shQpqpaYcbLAJEg2qU4Dy1n5gAsEVDJ25E50Ob
	 naIBrh2/Csee+PzRnrS/iraoXuXOSethNJnu+VmbfvAdVHDUvn4utk6dtHhABxiXTPHyX
	 tiw+P6IRQC9DYCg7bdHuI709omWFpY4/ednsXG0NZnfa0fK5UnHUHn/5AYUL8CglrcKGY
	 0v8qUM6Cyc3BWIzgcSNlLwdhxJKCYgYcBfygy8OfDzma3sLHv8/GdDhM6fKhlG0dT/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gq/U8TPd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A45606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gq/U8TPd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F9321F00936;
	Wed, 16 Dec 2026 04:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797396668;
	bh=kLPidPkRSBlyzXV2JKTi9Bj+4vpA/9kfY6DyAh2wH84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gq/U8TPdZxlD1zBj8chwfLSpYulsL0G46d0dHjrPgC7fr1R+EbG+q0ejXa06k8Gdj
	 ET+hXJwq0cXxvwGrABk98KTi9de65LHXbWpJNmPciMBT7mkjR4pWk7tVI6iTvLevTX
	 QpzCwW3w96+eLQINeRf1dCsAJuw5gIIKe7GynCH37/EeHj27i602cD2uFQ5K8/PD0n
	 MEndkGQOkYC0YwQQIs8stZnAhPZVetPbGmW8m/IyciDdPI091jL8T3y3xxN6GtvQJ9
	 MobFMJX9LoRdL3I7/ofmQrj4+Xb1GMycAaOsQk88IYRd3jnWVHLz6FKtNCqxk3ele1
	 gLZdt0n3upFxQ==
Message-ID: <sashiko-outbox-272102@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 08/29] ksmbd: validate SMB2 EA list entry
 boundaries
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044013.Aij9ZxNYJ37QDTRTAd3shRQCpG5wryfQxNMsBRXwCHc@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044013.Aij9ZxNYJ37QDTRTAd3shRQCpG5wryfQxNMsBRXwCHc@z>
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
Date: Wed, 16 Dec 2026 04:51:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ksmbd: missing Fixes trailer for smb2_set_ea() boundary
  validation fix
--

commit 964f96e52a83ccc227fd6496bd1fb063ba5244a7
Author: Ze Tan <tanze@kylinos.cn>

> ksmbd: validate SMB2 EA list entry boundaries
>
> Check the fixed header before reading entry fields. Reject invalid next
> offsets before using them to advance the existing EA loop.
>
> Send SET_INFO FileFullEaInformation on a handle with FILE_WRITE_EA.
> Use a 16-byte first record (name foo, value test) followed by a
> second valid record.
> NextEntryOffset 16 should succeed. Repeat with offsets 12 and 17
> and expect STATUS_INVALID_PARAMETER in both cases.
>
> Signed-off-by: Ze Tan <tanze@kylinos.cn>

[Severity: Low]
This fixes EA header and NextEntryOffset boundary validation bugs in
smb2_set_ea() that were introduced when buffer validation was added.
Should this include:

  Fixes: 9496e268e3af ("ksmbd: add request buffer validation in smb2_set_in=
fo")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D8
