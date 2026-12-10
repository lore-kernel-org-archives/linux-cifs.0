Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891825;
	b=b09kxCJ+OF22Kipc4hIrJ+8NLoAYhMdIuSKd8qNoEVcM4nTloffnmpBXN1MJGRb5YTOO
	 Ib9WZ17svNNgrb5PkaUsMpAviDBP9J3NiQqo19ix6X1/p0807l8nI3d1cCPl8J/OIrWlr
	 At3+OCzDv6+gQFWy/orWHdd0rEQB/lB6BOOcBmUyLtwFFmVgpxM8dEy050XA0YpbbDgoi
	 k6iee/Yb3hyw+3CTva4N+lqshlCQCa7KPBnEbgsf948KDG5a7zC91Wi0/xEqiC21YTCHS
	 9sqLb/UX/Ug5M8V2J/aDBx2gH3J1X9GMUkgzWUZDXQb6yAaaJDc0TkAn9qmk7xkClkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891825;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=81vRzZwawcxjwPKrhRW02Jyp4dZODoZylfFcM2+pF2o=;
	b=38yyF7i+TTOM+irWZ1kNTcx2Dhg3e4sZ5cEcwsD5jFran+K+LPYohGX9FihmYUzVl5z3
	 ZxOabhziK4gQORh3NoaaCVASqdRqkXiIqtngsKED3LuZmy611dK2qjkcja1LtlnYZIr39
	 YxrQ84TpfUy4ID9KuqVuvMk6VpMaGGLeq+nYnRf4XyMpt8DHYQo8DrxTvHLzkRbWMaX5m
	 1TTOiW9kb4SfLih6cOKjGCRjLiCY4OJCHcGs24ixeXvan87yHSObHdrGei6lMZQh5Hk3s
	 1apefKS56ct3Bokre3yiOs8l6W+00BpgKCPIinNgtvcTgLhEFjFn60YoBaCafHrxhzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Sfhy/8/e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D577606A688
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sfhy/8/e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB31E1F00A18;
	Thu, 10 Dec 2026 08:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891825;
	bh=81vRzZwawcxjwPKrhRW02Jyp4dZODoZylfFcM2+pF2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sfhy/8/eAAuf9fqGtBB4iYxC/b7MGHs21S6NkNtupk6QpIA6r7HIcRD1w0faeM+34
	 U77H9SR10g55ITo5lTEXC5MY6VpKheBTvAs+SWNOQsyAriUvUy3uTZei1gb+cJ5jvz
	 W9Ba79NNFQS5D1ZZJOJZk8/Nd0RPl/7cY2oh8fqcQQgnRKJh+DF/im9ko+6Q8Y4/dG
	 86OhPKIGdvgyaFcrP7bb6k1WExx7fPSy6yebtujvdxhcJvVeOxS6iz2Z3Kg7RhizmI
	 MQJmtfZ7vk79pLlsaj6vC65tpCAqfR/D43VLQTd0m+US9JDdhMOM6kiW4YBD8Awwur
	 wWyvo0VlHi0Iw==
Message-ID: <sashiko-outbox-260544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/7] ksmbd: check the session state with acquire
 semantics
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <0740c54d6d643879c130f3517a1ed50b514267b7.1796889999.git.research@rootsys.at>
References: <cover.1796889999.git.research@rootsys.at>
 <0740c54d6d643879c130f3517a1ed50b514267b7.1796889999.git.research@rootsys.at>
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
Date: Thu, 10 Dec 2026 08:37:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ksmbd: Signed-off-by uses corporate entity alias instead of
  human identity
- [Low] ksmbd: Fixes trailer cites prerequisite commit e1b357794105
--

commit 230f0daef40bc4ac4506f85999adc5a9021bfab4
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
Should the Fixes tag cite the commits that introduced the plain state loads
in smb2_check_user_session() rather than e1b357794105 ("ksmbd: verify the
signature of session binding requests")?

Commit e1b357794105 ("ksmbd: verify the signature of session binding
requests") did not touch smb2_check_user_session(); it only added the
smp_store_release() in smb2_sess_setup(), making it a backport prerequisite
rather than the commit that introduced the ordering bug.

The plain work->sess->state checks were introduced by a47634cd729b ("ksmbd:
expire SMB sessions when Kerberos tickets expire") and 609ca17d869d ("ksmbd:
reject non-VALID session in compound request branch").  Citing a
prerequisite in Fixes can mislead stable backport selection.

> Signed-off-by: RootSys GmbH Research <research@rootsys.at>

[Severity: High]
As reported by mixalhs on v1 [1], does this Signed-off-by satisfy the
Developer Certificate of Origin (DCO) requirement?

Both Author and Signed-off-by name a corporate entity and shared team
mailbox rather than an individual human contributor.  For an AI-assisted
patch, Documentation/process/coding-assistants.rst requires the human
submitter to add their own Signed-off-by to certify the DCO.

Per Documentation/process/submitting-patches.rst, the primary Signed-off-by
identifies a single author (with optional company affiliation in
parentheses), and Documentation/process/5.Posting.rst states that code
without a proper sign-off cannot be merged into mainline.

[1] https://lore.kernel.org/r/D3CC3C6A-0F15-4533-9687-F776DD1BED94@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796889999.gi=
t.research@rootsys.at?part=3D2
