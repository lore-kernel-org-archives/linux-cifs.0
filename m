Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807282;
	b=lP2DwkalO80VSKbAjiexe8a7mGfhsYBrDiUIiS3v8+1djmKrkCj6MFQDeTcQmpEZfodL
	 6HZBsZgP1jsRdqqAg/Qasmv/X+gvbkCB3irrPiST2BsdBRBEs5Z1XOZSg+3m+tzyZCJM7
	 WzWtECVYw5ymY9kDrZ9kxaUatHKuyZIcxpQZnZtXDO9NQVlNteYey/6KgTFEZhlFSlo4Y
	 r8q0496iaLgv8qd6brY+7cWLQ3rT+2+rb/QUKAESlnprNgenwyN7FvknfM/H4GuX01OzN
	 zNmiSBe9jOWzZtbEk3IUuCwDtnsuQu1dmLHvMbhIie9U9GPnvj6yjepf1ejKydJxKYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807282;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AdWanps0BXS/MVT8A9X/mEPILtSOIqC0NSR+UbDsD1w=;
	b=Oe81HsnNjmew+YhMJv+7OmicCyRmt+MU6IfAQgESCriS/xtEIR/Le815WYEwqrKwc+lz
	 r51whP4F12JPmHiwCTkcWG3VWR/0LUCvK3QNjxJh66nyUTJRAxqcb54P0amnLi40kktP8
	 vVofrJa707IfdnIWMzXOxpqCBe7+95dXRAYqVjgu3OHpl2STgU5tzlocqWV2CytTQtzn9
	 guCW3bZHi3bixG1R8pa5280mZ8aZRAsdA3t7weexfFgxgaK47vG7FaZrLGXaLjPau5kh2
	 dpWIiPn+aw4GZARre22pwC/CZpP9qXoXBEzNB4YG5e6RJ2eXP54r34r4EY/b9Ffa0xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ydw8Ci8K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CAE606A32D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 09:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ydw8Ci8K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C7801F00936;
	Wed,  9 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807281;
	bh=AdWanps0BXS/MVT8A9X/mEPILtSOIqC0NSR+UbDsD1w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ydw8Ci8Kkaa49Av1Ygl/LdKigodosIJKnz96+L3VQf4dg0XdUiSqUdazkTVve0C2h
	 hwEbythu+n/xjKf5EiPjJsYWl5RjuxjUzT4iElcMD5cg1Ms3cEx8ydVxyHNxI16egR
	 LyiP7Kc7SVy+xaTiAU5xp4X0lJCQuuKvxQ+XWvc6b3nzMyqUfypK7B6ybX9csZfUuV
	 k6WJ2rMiu8CKW1Un46lqurTM7MYvevJQmGtoadqGvfiPm/zc/jdT8xWix/9gxWenRf
	 Bc/ZcOpuyr6LypS24l+qemDAGoZNGALms2Ma5aXoJZ4KxrjsyROK7wrfX47VeehEwi
	 E7N6uP7hx4dvA==
Message-ID: <sashiko-outbox-258346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/7] ksmbd: check the session state with acquire
 semantics
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <0740c54d6d643879c130f3517a1ed50b514267b7.1796796235.git.research@rootsys.at>
References: <cover.1796796235.git.research@rootsys.at>
 <0740c54d6d643879c130f3517a1ed50b514267b7.1796796235.git.research@rootsys.at>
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
Date: Wed, 09 Dec 2026 09:08:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: Signed-off-by uses corporate role alias instead of human
  identity
--

commit 5edc1c0eb56d1e2e6f2af27a2b601767615b0445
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
> Signed-off-by: RootSys GmbH Research <research@rootsys.at>

[Severity: High]
As reported by mixalhs on v1 [1], does this Signed-off-by trailer satisfy
the Developer Certificate of Origin?  It uses a corporate entity and shared
team mailbox (RootSys GmbH Research) rather than an individual human
contributor.

Documentation/process/submitting-patches.rst requires a known individual
identity for the author Signed-off-by (with optional company affiliation in
parentheses), and Documentation/process/coding-assistants.rst requires the
human submitter to add their own Signed-off-by for AI-assisted patches.

Without a proper signoff from an individual human contributor, the patch
cannot be merged into mainline.

[1] https://lore.kernel.org/r/D3CC3C6A-0F15-4533-9687-F776DD1BED94@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796796235.gi=
t.research@rootsys.at?part=3D2
