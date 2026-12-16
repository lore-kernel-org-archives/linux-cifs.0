Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396486;
	b=crrWB1pL1jBkfCi0n6W4TO4qNRzDbha5De4OIvIcLxF5iPc7uLsULVtHIqFjY72hccDQ
	 RthUvIJ4JL3dlJXz03RbenkVHagrTKt0Meq9hUmVp/y0jt/0CtMdcCyvTsdeXOoi413qc
	 ZAaMcIOy0ExicMFvo/12v4jVEXs/634ikBotUxPTmvWAWUCxYkE3JXfVqDmCXJWQu2Piu
	 jhoWmyxBZyVc+c9pPouyPmfc7U+Ia5Scl6S/PZEqsAgBT9r+wqIajxf/NF0ij1dY9kwup
	 bOWWrwM7BesZdHDV4fFV2nxoRCgvxNr7M5d8AFyGz6DD2kE7PNxR7Qx3IQmTTsNV4Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396486;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u8Y5MsGzQsksTXxiTGWTcaXivtI2LefmaqcdFsny4qM=;
	b=Wrnr9zSkNqxODeAvsDiDT/cQN6MeDPGUGm5DNsVcTKNRWIsKC492VwMbfOrGb3YvuPT0
	 zqq9dfBuqO+HdQ+xs63rCWDXvAazPMuvjv8xT/dktwlBMxtvDIpjfRNSPLWDXPmBcN74F
	 JGs54M4J+fOzIJRipszvpmXxtrHmoVVzu9YdfP2c1yhcph4ngFp0kQBhZuQuZkfdeIiNf
	 oUwarzDZm19W3rl8rUcMeqw9Qrhb2BWP9CXXehMlOjza3dIone3D76FZmqmAvMWSrs4fR
	 w3CcWpfnljuq+5hmoklH4mY1hNa7GnG4w2HyMVNii+AKp5P3sR1+55NW+s4326po7Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jE+mAfmr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF6A606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jE+mAfmr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C356B1F00936;
	Wed, 16 Dec 2026 04:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797396485;
	bh=u8Y5MsGzQsksTXxiTGWTcaXivtI2LefmaqcdFsny4qM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jE+mAfmr6kWpoN6djEAtocWiv09AVgorUCQ5ghnzHt8aFjf1FWjaC6+6TMZ/PLmdb
	 parOvehm9IwP30Dldyvz/op8ky414+1kVHFGLdpNKmQ9JMK2Ve21+2GrG0+9AvQTbJ
	 9BMyMcOKC6nFZ6L3IbE6kDzL+xH+NKTZO/7o0yFGTlPBcq4eJduuNPhVuPVoj6uLlC
	 /E/lO4ObIcDh6h6V8yMKVKrYFOAR/bjJHq52I7U4ZlS6HzRpBUtrFMcJkhguOlXMY1
	 LuM5ucvcma0Emx+9kNHM4tFYVEeA2yA5+8Yq/laHNU/9c61g7BB0Pg14N6V7/RFVrR
	 bimioBhCrJGJw==
Message-ID: <sashiko-outbox-272098@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 06/29] ksmbd: bound SMB2 EA name debug output
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044011.8ZKozQvravdiWm3ZpHozYVzpaFwY81xCJj2piT53v9U@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044011.8ZKozQvravdiWm3ZpHozYVzpaFwY81xCJj2piT53v9U@z>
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
Date: Wed, 16 Dec 2026 04:48:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ksmbd: commit message misstates OOB risk and printk precision in
  smb2_set_ea()
--

commit 51bb768acfb8502a4a2f395b5549d5b9783215a1
Author: Ze Tan <tanze@kylinos.cn>

> ksmbd: bound SMB2 EA name debug output
>
> SMB2 EA names carry an explicit length, but the debug print uses %s and
> therefore trusts the client-provided terminator. A malformed entry can
> make it read into the value or past the request buffer.
>
> Use EaNameLength as the printk field width.
>
> Enable the smb debug category on ksmbd. On a non-POSIX mount, run
>
>   $ touch ea-test
>   $ setfattr -n user.short -v payload ea-test
>
> Check the server log for name : &lt;short&gt;, name_len : 5. The value
> should not appear in the name field. Restore the debug setting.
>
> Signed-off-by: Ze Tan <tanze@kylinos.cn>

[Severity: Low]
Does the commit message overstate the out-of-bounds risk here?

Before ksmbd_debug(), smb2_set_ea() already checks buf_len and rejects
any entry where eabuf->name[eabuf->EaNameLength] is non-zero or
strnlen() differs from EaNameLength.  Describing this hardening cleanup
as an active out-of-bounds read fix could mislead stable backport triage.

Two smaller inaccuracies remain: %.*s sets the precision rather than the
field width (%*s would not bound the read), and the log example uses
HTML entities (&lt;short&gt;) instead of literal angle brackets
(<short>).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D6
