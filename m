Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858383;
	b=L4g9+6KQgnBsIAjT7XGAu9zOTyvn+cVCxrbiX9HkdXnT84oNrmkhm5dOPWM3aJhLAbja
	 O8rxNMCNcrvBe0lcf8hCiuDh4x93wdMoyzgOl6mKFQqtlzV7RUYmlaZz1M+0xQy8aWRC3
	 2cR4vufiOHGprdmdY1Pw8ZUbFkp+F24J3ykZHDunkS4NrPEE4VphzQfRvL+sitMJ/MzMl
	 v/CNy1vbv8W+CWpMhz/R27kMA1TCNGKXgDQbS1ecUvUQFIgYeeSwKEfrYu0N+ubdfm+0I
	 p9/A8M9uo/mDTy8WhEMVgk1nHdA8ghZLyvUaBongDgqR6d6vdknwy1CAXcuxJAe64ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858383;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S5tobdIt32OKplRPSC1OZQ1+s5H2RzJus/nQEJQQ1KI=;
	b=VYvEzzEwZi2iAQjfWaJUI53ARTSOqYsQMAmr+pekvKwv1yTI06e8kCy/RuLMDKQfgLpc
	 6GJWdJtAal1v8TqWv1bBQm5+dkIg56NYuDff2TubM0Ps9h301MxuwuG1w1J+q8tIwUw8T
	 Ij3XYPrUZ10ZrtNuZVoYOjoIntrs1fGFqCD6P06ktGPFYZzAsw3EcmMgld3E4qxF4CeCU
	 QE+X+0dZJj5LAgOoS1xlaKX7dk7kcHisDjlMYqnu7iMMcNS0PbH7JSDtjKVhbJkGsms5u
	 9N4x2JqFA0FTFyQGTfcY/wRPRv7FWWNwSZw18s5iasV5qxBjAo4UppLf9AIeZ1ZxVeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJGKMYKE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212AD606A31A
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 13:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJGKMYKE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 980BD1F000D9;
	Mon, 21 Dec 2026 13:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858382;
	bh=S5tobdIt32OKplRPSC1OZQ1+s5H2RzJus/nQEJQQ1KI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=GJGKMYKEYDViE+86f4zru0Ir/2EFrP4haVHJuMX/USxL6ckKjZsmv7FJQbm0eihYp
	 YX9k4EZel+k+5eOcHYzNekFSES0FCoM9DvfHOzBgjvyYwLOvmq9lw9KNw/FSAKWaPb
	 EZ6JBgktHNvnzLNIm7owlF67WGUsIihmaB6Y3r7wg9LT0BLP8q4C7WQPd1QW/4ccTV
	 qKANrv2Zjqf/F/4c8qbqa2VyecsjKHCE8y+2j5B/+7RTEioB1+xJED3plO195gOhhi
	 SzIPnKflJT/nzETZY6SlwQVsuDs57aKzT+J61y+xNQYRwwUiDCVGzdwDBY8ERO2EY9
	 6OoGuYaylJsJA==
Message-ID: <sashiko-outbox-281656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: linux-next: build failure after merge of the cifs tree
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mark Brown" <broonie@kernel.org>, CIFS <linux-cifs@vger.kernel.org>
In-Reply-To: <ayki7cjQvg3OJMSm@sirena.org.uk>
References: <ayki7cjQvg3OJMSm@sirena.org.uk>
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
Date: Mon, 21 Dec 2026 13:06:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] smb: client: build failure from 8-arg cifs_find_lock_conflict()
  call
--

commit a956ca90ff5e5ce06855e7983503395427993968
Author: Mark Brown <broonie@kernel.org>

linux-next: build failure after merge of the cifs tree

This commit adds a NULL argument to the cifs_find_lock_conflict() call in
cifs_strict_splice_read() to resolve a semantic merge conflict in linux-nex=
t.

> diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
> index d32f14b6c5796..aae594c3e3e37 100644
> --- a/fs/smb/client/file.c
> +++ b/fs/smb/client/file.c
> @@ -3814,7 +3814,7 @@ ssize_t cifs_strict_splice_read(struct file *in, lo=
ff_t *ppos,
>  		}
>  		if (cifs_find_lock_conflict(cfile, *ppos, len,
>  					    server->vals->shared_lock_type,
> -					    0, NULL, CIFS_READ_OP))
> +					    0, NULL, NULL, CIFS_READ_OP))
>  			rc =3D -EACCES;
>  		else
>  			rc =3D filemap_splice_read(in, ppos, pipe, len, flags);

[Severity: High]
Does this break the build of fs/smb/client/file.c by passing 8 arguments to
cifs_find_lock_conflict()?

Commit d7980e3448cd ("smb: client: compare lock owners in byte-range lock
conflict checks") is not in this tree, so cifs_find_lock_conflict() still
takes 7 parameters without fl_owner_t owner.  Compiling fs/smb/client/file.c
fails unconditionally with too many arguments.

The commit message also quotes a linux-next too-few-arguments error against=
 an
8-argument declaration that does not match this tree.  This fixup needs to =
be
applied after merging or rebasing onto d7980e3448cd ("smb: client: compare
lock owners in byte-range lock conflict checks").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ayki7cjQvg3OJMSm@si=
rena.org.uk?part=3D1
