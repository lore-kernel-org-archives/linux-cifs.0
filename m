Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396922;
	b=iMgHZ7VSYrQxHgsStduvCRC3fB5JDRyR3jaqbfCGEL8I+00lUE3Ot4UgyIBn9ResvHzP
	 7QZZXBzpp50C7Pz/yPoA7+uvaZVEJ6WLR82ESQ/5Dcv5bllaWc/GYt7bqqvfdDAdfrLn3
	 zhfcfdtxjzhZFL1YixksC27/hhl3UEnosVXld39P6fM9PBVZuV579VjFrcIt1XCgWyJkt
	 c0gmZE1ITUAL6VYyyfQQomcvt/zojVSCBKF5AwzI40i4ra4cejwlN2r/+TbNfY4VYzyPJ
	 pO2SPkA/ix+Ca47kv2k76/g4nIhv2tTb1fs0DmU/etvksyz4TpSvLUJbeUB10EB5p1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396922;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gLqBK4bnRNL4jt/KjRrq2QgedFH9N5rR4M9P2AD9V7g=;
	b=oSrqvfNQxGie/KAd4H6l4GUQuuCVXiJdiWhcJn2d5Cnbawn6yByBv4XY2WoUGkYAQycc
	 kfv5807KbVjliePmphxodZBjCGy+Lqm6MRdq0Eq4dNszVF5N3hrLXDhlTKjMPu96IlPEw
	 rOOpxJCbMMyyXnwv8M944/nKeDjQVIbMp446VWRvDIVMkWReSL1LZdA+MOu9ROipKfn0k
	 qp2SsnfJ9YolcXM1ACCB63ESWewvPNiyGQ8TZsBuFY4lvnjvP50RCwbyCOsJiPJJMKJhg
	 xBAsB6RsjE65qCqLFL3CgMeK0zPHoULZ2xwV2jL1+AFAtTviaXxLjT0aSFpuPZzsmoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QgWn/khj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55346606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgWn/khj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF8731F00936;
	Wed, 16 Dec 2026 04:55:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797396922;
	bh=gLqBK4bnRNL4jt/KjRrq2QgedFH9N5rR4M9P2AD9V7g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QgWn/khj7JZ2JlWKhVmI8RpskhxcHZG3DYU73XVH5ilGXugF07KYtO2OrGNO3aBfZ
	 OJkY3gIzILnF59VZUCWHTXP0k/yoAAYq+EaX5EVWs8Ai/rn3irlBXy90hq/ikxQ3au
	 5XhnpRg/kJ3hWljNuVTI2IKw7NH8I3KgX7zvUPivl9MFV6/rdBzGwFQ+Dfr/Iq6NfR
	 Sy6nQFs6uHI5VTwAXqdpbdGSvAlLj5WAIb82BKySHXENGAyHc8/QfKcnShK9fN3/2y
	 ts59kqGCROCZa92lmJBrx9yQvMUd/lB78sr+OuCJFiUnzc4obyRvWophJbH7JLO4qI
	 Ed+Voqeq5/ZnQ==
Message-ID: <sashiko-outbox-272113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 04/29] ksmbd: match SMB2 EA names by exact
 length
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044009.VrmDmkSc_1g9O7NwnABxIqW87WnOd1kuf3HmpnQ-7ok@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044009.VrmDmkSc_1g9O7NwnABxIqW87WnOd1kuf3HmpnQ-7ok@z>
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
Date: Wed, 16 Dec 2026 04:55:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ksmbd: missing Fixes trailer for smb2_get_ea() EA prefix match
  fix
--

commit 54731ea87e33a6ec92284da342675da35bb196f1
Author: Ze Tan <tanze@kylinos.cn>

> ksmbd: match SMB2 EA names by exact length
>
> smb2_get_ea() uses the requested name length as the comparison bound.
> That also matches a longer EA whose name starts with the requested
> bytes. Compare equal-length names so a request for "foo" cannot return
> the value of "foobar".
>
> In the backing directory, create a file with only a longer EA name.
>
>   $ touch ea-test
>   $ setfattr -n user.foobar -v longer ea-test
>
> On a non-POSIX handle, send QUERY_INFO FileFullEaInformation with
> a single FILE_GET_EA_INFORMATION for foo. Expect STATUS_NO_EAS_ON_FILE.
> Query foobar on the same handle and expect the value longer.
>
> Signed-off-by: Ze Tan <tanze@kylinos.cn>

[Severity: Low]
This fixes a prefix-matching bug in smb2_get_ea() that has been present
since the initial SMB3 server implementation.  Should this include:

  Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D4
