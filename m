Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573576;
	b=Op6r0aildILdiJtN8KAqoAsBInn2F/U9VJeC+scVFiR7H/+jf86IzO3U3EPiPr8XuYjm
	 j1yCTOFXFjNIi0EHtGN5TIjPNI0X6spcEiR7Sjeiuv7NEzKyEW2yB17lBBu54hvIZnYZM
	 +E9K7vcDDghOzv+NqdLeSakuhi2NHBMPfH7XTZuaoeLcBcP2u7aoMFQtX3Rc3bXA6T1iM
	 roV8r1gSh/g7E08ksHT6k5k+nSbzVQPJ8MNBboJqq2snefMpnCLJePzmboko7E9H6De1d
	 XtfswZCCa1FnEWNqQDX4JHlDCrJJcK0Okmu7X2e/Fk09LNwHhaFz7dwQFtNkCJWxXwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573576;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B0RQjkWyabZtpk1iBF5RDgQCVbSlMRaY9EuTs1u/dJI=;
	b=Vi0ebKqW4vOGPmXOlUB36XI2R+CKmhZQhNxMqzG01Iy/bez/2p9D8cnWF7bHRNIRYuau
	 hr26P0A2ysxX/Z5xDPI5aIEh5LNMdUlaj2AgnjwNwbYjMBlat9Al9p8NqPvS78PdWTNi6
	 O7jWyddRSLBI71nczFZ2nEpUvrrZOXlQUyr0Isk9WqaLQJUHuMiM/HeZkrE2nG3lkdo+7
	 Fen2NEjmnCvzWMR9+HmuORtzPoSKJ/fRrd9fypRhNn0q6xJSxsc0Bc3I3/Yit4A/luCOK
	 Uwg4G8QwNY1Wkxunl6xjfQAvsduBvoXWVRFtCwWssTh+3NlQ6IhyFOqiwLdU5UT+QuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lCXZMLSC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EC1606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 19:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lCXZMLSC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3105F1F000D9;
	Tue, 29 Dec 2026 19:46:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798573576;
	bh=B0RQjkWyabZtpk1iBF5RDgQCVbSlMRaY9EuTs1u/dJI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lCXZMLSC4TGbaoS3MH7NN1p4vekKPjV604sPeJlw1bJAi3JYRVSSnUHZ8Fr/nJUHW
	 QZ70dZfE1qfFuzwGM7kbZ8g/Ve+dEq7YYUGNv8mQT0b8isrYj2fUsyYS/XW48HV2gj
	 rYpTMlkz1fa00q6esi2htj3r7P3HePGBiN0IKo+88wA/mRR4xutOzYKJjAOJh+9d2v
	 j7kzbXD1veeEPDWUwXL36A6JvWLoidd0+xkJRw+J+YA17kV1qXLEB/C+sFY4817Bu+
	 yBt0K3mzVkFRAMRJF/xSrRhHxVr5RvuZJl0cWN/CzziowXduwH6AERsWhXsmYA0I8T
	 eRN8wJGq+tR7w==
Message-ID: <sashiko-outbox-292025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: Use local fid when parsing OPEN_QUERY
 contexts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261229193906.71459-1-bugs@stellman-greene.com>
References: <20261229193906.71459-1-bugs@stellman-greene.com>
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
Date: Tue, 29 Dec 2026 19:46:15 +0000

> From: Andrew Stellman <astellman@stellman-greene.com>
>=20
> smb2_query_path_info() retries a denied query with SMB2_OP_OPEN_QUERY
> and leaves oparms->fid NULL. smb2_compound_op() passes its epoch and
> lease_key to smb2_parse_contexts(), so an unrequested lease context in
> the server's CREATE response makes stat() oops.
> Pass the local fid's fields instead.
>=20
> The issue was found by Claude Opus 5.5 running Quality Playbook, an
> LLM-driven code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
> OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.
>=20
> Fixes: b07687edee99 ("cifs: Improve SMB2+ stat() to work also without FIL=
E_READ_ATTRIBUTES")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229193906.7145=
9-1-bugs@stellman-greene.com?part=3D1
