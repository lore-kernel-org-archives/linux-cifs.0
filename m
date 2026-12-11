Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974622;
	b=Rxp6bOlpC4S2M12e9FPIxWJGx3k3bEaoJpIK50Mk0Hmqh47M7Fj/mL0EP+vlgS3RHikp
	 DWFHQeoX9kff19P50+yeRaQZQSyLg0TFKnFwmAn+OGLvxCWChNA1oLvh+OOZcrZHVpdr+
	 ocLuMoh0WnILAMixqp9ifX8YhAFnQOMs84g3qUa611OF0QkYTFKeXqixVZuCMF54rrjrs
	 TjBT+L2ePE1IkTZUIVubKUycxi8RamQ4UVZYoobXs3JKP6uuYxVpxgspUh1INuC2yy1MX
	 ReDPjekn7k5j6g5MVHRodNfdr4gWzdnfJwBOfBzf2DQAMb+5E0pbCEsxmreJISoevzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974622;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DlnFnZobOsO/ajMTHFdB0Dfa+88A2APa1Y9DsLFRUqw=;
	b=mP3jmJQbULA+lBiY/HI1GGEQbhg9SaQgXsfwn2l3jYT8rH8JoPgJzejXQ0jLnFEp6knK
	 2CzgCRNMLtpUez2t4Z8opPdXIR0fOQNFzDVjJnWS0RcctU/Rl2hP/uI7rdtP7Hc7xaZ9I
	 5mNBirY6PRnbLTc55UXjSUi/HGUosVksFD2rakz4POXXXetY6V/XxjYzm84duENdEu/PX
	 cFtGX2ON5+LauAzM+aUH+mr4OZcb+bZ5o07698TENRwPER0pBMp+8CSqT9WZTseONJmsd
	 nmPRYSTqBRwW/fZ4xMYX0ZPYvxwxeuwm5EKKiwt0LgXbDWV2V9LJfQ7J3ornil+fdsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cDD/jot4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0336C606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cDD/jot4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A84691F0092B;
	Fri, 11 Dec 2026 07:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796974621;
	bh=DlnFnZobOsO/ajMTHFdB0Dfa+88A2APa1Y9DsLFRUqw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cDD/jot49PG9ppb8USJiFO/UkVleHPN/7LyMNtczYAsnYTduiteF28+NDazGb3iFq
	 dV63U2UQK+2Ufjp9LZAJqpnbsEu2SFCEtrEwtKADgJbpiexB91lNRpdBRTJbD9dQl3
	 e9J2YUCMavtfX0BEju8UZT9StLUzERyvEXcEkhX+WxvO93ReklJ1NZaakyFjqANbUI
	 KXNjzr0Hra9oLeMLL94dNMPiVEHwr0qtbuuh6mAM3SSnH7D7WNqbOA8vH62RlkBreN
	 dyiHzbDHb8b11B1kOTJvZDaSQBDK0SEv73dPFTq2zeok2nKD+iRlKz1I5cCe0xo/3f
	 RC/0ch1IHm8Mg==
Message-ID: <sashiko-outbox-262799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/7] ksmbd: check the session state with acquire
 semantics
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <0740c54d6d643879c130f3517a1ed50b514267b7.1796893705.git.research@rootsys.at>
References: <cover.1796893705.git.research@rootsys.at>
 <0740c54d6d643879c130f3517a1ed50b514267b7.1796893705.git.research@rootsys.at>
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
Date: Fri, 11 Dec 2026 07:37:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ksmbd: Signed-off-by uses corporate entity alias instead of
  human identity
- [Low] ksmbd: Fixes trailer cites prerequisite commit e1b357794105
--

commit 40d90691620892d18f73902f0e0e155247515a0b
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
Does this Fixes: tag point to a prerequisite rather than the commit that
introduced the bug?

Commit e1b357794105 ("ksmbd: verify the signature of session binding
requests") never modified smb2_check_user_session() and only upgraded the
store in smb2_sess_setup() to smp_store_release().  The plain loads in
smb2_check_user_session() were introduced earlier, so Fixes: should cite:

  Fixes: a47634cd729b ("ksmbd: expire SMB sessions when Kerberos tickets ex=
pire")
  Fixes: 609ca17d869d ("ksmbd: reject non-VALID session in compound request=
 branch")

If e1b357794105 ("ksmbd: verify the signature of session binding requests")
is needed as a backport dependency, that belongs on a
Cc: stable@vger.kernel.org prerequisite note rather than in Fixes:.

> Signed-off-by: RootSys GmbH Research <research@rootsys.at>

[Severity: High]
As reported by mixalhs on v1 [1], does this Signed-off-by tag satisfy the
Developer Certificate of Origin?

Both Author and the sole Signed-off-by name a corporate entity and shared
department mailbox rather than an identifiable individual contributor.  Only
a human can legally certify the Developer Certificate of Origin.

Per Documentation/process/submitting-patches.rst and
Documentation/process/coding-assistants.rst, the human submitter of an
AI-assisted patch must add their own individual Signed-off-by (with optional
company affiliation in parentheses), or it cannot be merged into mainline.

[1] https://lore.kernel.org/r/D3CC3C6A-0F15-4533-9687-F776DD1BED94@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796893705.gi=
t.research@rootsys.at?part=3D2
