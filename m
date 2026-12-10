Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886848;
	b=cDm3mH9q4mIITmBVo/MkugHlElAO/tIckpNLvYTRf5LSdknuQL+clmpI7m98fmKnO0Mv
	 hkg0eZziuPJ9q3wKYFBNZZgKMpsuj3FWOEZVHfKyHC0F1Bmsa+P5opuYmBLPqV92C9wjg
	 a/+Okg7xmmGCouGV8mHqTXnO/V7JqPZYrrZ1jguCM67ENJLBPaYnxiScwOD2R530xgiK0
	 Vzt/KRGb1nKA4ioEDdmvxV3HhSPxNA//IMFEC/+d0NjcAGKjjn5K5YRe8/vCjPAbP/ymS
	 K2cpLS4A4ahRK6Ns9bScNSsCoEILWtEakaJsIkFRDgb+RYE4Hoe8Dkn+VJIZIqmGXJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886848;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hhpPF+k4wh0Ije3xVeHK/4zZ85E7gAEmLblQ+mbaOJY=;
	b=JYJUuih+cIn+IeuFMOj4GeUZLa1ix3sVX9yf0Qt445gwppfQqh8yUOrGq/CcIubdLnfx
	 IodDHZF+Lbn8HZs8RwEIwANYnZdo1ATyPPSk/92TG0HZSSpRq8q43y1ciYHA2QBkBk07Y
	 eaaac1qttv/mPcB8YCCnybzA7aAJvTA0FmX+fsM/LVUVBzsv4A2KO+zgKdq7nH8QKgszj
	 MO4Kjzl3AJ701U2WxKmGEf1eIA7asy52QH+0Bmfh6pGVwWQRA2gGXkEg8PSCjIUmRDHBd
	 xBseS+DdT7rggdj0ZC6Q60Ge//prEEC+z6q0FCdKAqI+k+Pm/z4ukfNHMlHif5pynvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYPALkE1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0B1606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 07:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYPALkE1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 266AE1F0092B;
	Thu, 10 Dec 2026 07:14:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796886848;
	bh=hhpPF+k4wh0Ije3xVeHK/4zZ85E7gAEmLblQ+mbaOJY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OYPALkE1N3Oap8NvymGN9GnnuPb5siqob8GD85BmC6JJYJBVofOWfG3GmKUnb/wmg
	 kMljeGvQNleC+h590xEZ+F3qcZr30rNhGZQKwxtGAiDz19h6ugVlz4e+qtA6FsTceT
	 bHL2bJOTGyeusfNCPi6wvb7HK16+ihCqOPADOBM0UoZXxv9HNyBTl/FxsjGPl6qezb
	 XdsWcZmlXeYnhfm2NIo0elFQK0oaYlCi8AB4gdeSudB52lknBh3iI/SAS95xcQKmf0
	 klSV+j/gps/4wJl+ISneO/MuftGhkcmbEknoFmiyzku/NdgqcqsShMqVxQPY3FPdYr
	 2HSOB76nK5vaw==
Message-ID: <sashiko-outbox-260385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/7] ksmbd: check the session state with acquire
 semantics
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <0740c54d6d643879c130f3517a1ed50b514267b7.1796885680.git.research@rootsys.at>
References: <cover.1796885680.git.research@rootsys.at>
 <0740c54d6d643879c130f3517a1ed50b514267b7.1796885680.git.research@rootsys.at>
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
Date: Thu, 10 Dec 2026 07:14:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ksmbd: Signed-off-by uses corporate role alias instead of human
  identity
- [Low] ksmbd: inaccurate Fixes trailer citing prerequisite e1b357794105
--

commit f1d3cb80e81ef8ee98ce316311ee0f17368502e5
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
Does the Fixes tag point to the right commit?  Commit e1b357794105 ("ksmbd:
verify the signature of session binding requests") never touched
smb2_check_user_session(); it only added smp_store_release() in
smb2_sess_setup() and smp_load_acquire() on the binding paths.

The plain SMB2_SESSION_VALID checks in smb2_check_user_session() came from
a47634cd729b ("ksmbd: expire SMB sessions when Kerberos tickets expire") and
609ca17d869d ("ksmbd: reject non-VALID session in compound request branch").

Citing a prerequisite in Fixes can mislead stable backport tools.  Should
Fixes point to the introducing commits instead, with the prerequisite noted
on a Cc: stable@vger.kernel.org tag if needed?

> Signed-off-by: RootSys GmbH Research <research@rootsys.at>

[Severity: High]
As reported by mixalhs on v1 [1], does this Signed-off-by satisfy the
Developer Certificate of Origin (DCO) requirement?  Both Author and
Signed-off-by use a corporate team name and shared mailbox rather than an
identifiable individual contributor.

Documentation/process/submitting-patches.rst requires a known individual
identity for primary authorship (with optional company affiliation in
parentheses), and Documentation/process/coding-assistants.rst requires the
human submitter of an AI-assisted patch to add their own Signed-off-by.

Without a valid individual sign-off, the patch cannot be merged into
mainline per Documentation/process/5.Posting.rst.

[1] https://lore.kernel.org/r/D3CC3C6A-0F15-4533-9687-F776DD1BED94@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796885680.gi=
t.research@rootsys.at?part=3D2
