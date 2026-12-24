Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113512;
	b=MxWJHpVj6dubwE2k6aLvq/uGjmSInUknN9/Hs2JJ8EadjF8utlinDyfbJfLXCLF4F0g0
	 +0wfzruHLRaTcUOI44GPwgn9Hzoj1fyBmnL1mKz6if5BdwUIG1gMOCqZiYLp4fzbuLJGt
	 +qpBd5wmkgja6kX7sLNhdIsKf1W+1sH2fyh0S5XnBMtaBIuIFhzoF48/DSZCaSSzUTigt
	 s3ukLpL+EU1ngCkwjJm/iCcJHdhBBycbt8Q4OG+iNFgiYrutd1u+zWM+MSLMdfWNayzoR
	 NJqEfW8Gn7FcjbS1AhD7l/BfKOitCeIXDy2H9XMKcR2JWplA27uO2qCHDRRytPYTVOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113512;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WgLxxaZY5DGlc82ykWntZt4alaVAvmrCbWt/605NcmU=;
	b=vOJVYU0B2B3uwDo2smvEtAeZ5CDp2odP1vTpu2Rpvinc5CDdJ330j9wDAYDVSDyg3wks
	 4WyT2IFS+DV91FFPeHKjdJmL1aTgy3XlDktMuYhg7hoX6w0RTnJjQpN+nE5cFdc6GNaRW
	 HT97EjrnaluWaatk9NiCwftj+S7kEL3bcrxRcYQ3rq6eDfW+CXT2+ojZNdJxgFKjanPxp
	 +ZOqQtE+YJ0RPmiOzsAK9SwTUE4nrroJILeCIjXgl776StpfGjm2OrO3MAUjnf5ZIs+8/
	 8vYiKfr77WII9N81fzHa6CD3bkdXNONEjfBs1KpRhptPmoTHnzPqqAScuSupuqMSwpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hx0Q7vw7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB04606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 11:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hx0Q7vw7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B283D1F000DA;
	Thu, 24 Dec 2026 11:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798113511;
	bh=WgLxxaZY5DGlc82ykWntZt4alaVAvmrCbWt/605NcmU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hx0Q7vw75kTr+D/IWlowK1EE0g3tBhXFFDppfLEOoG1NRZyVmg62490Ovi4tAhW61
	 SItb80Fl1cFRiSWFltsiGs4yKHvi0A9w3QlbB4DVKDARHQhD365ubrINjcllo1lWXE
	 UBzFUrubSvrckjxYWBxCdTaEEDFAUs1tlaJxILquHBxKXXKzfplWWRbuyyFnhbbRl6
	 W/6wa/TVvAgSg+zUjgjvOXxqndpb/+l2NIbi30IJtAuWyZi9rnmKGgeIchw4bZycsm
	 37pEOw4mRviB7M5G6ALJW1CDeZ0KlP5In5XSY3WlWkTcX43bH5WYiBK1sL9Jbjhbt6
	 J1k6D3EaHC1YQ==
Message-ID: <sashiko-outbox-287265@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] smb: client: give FILE_DELETE_CHILD only to
 those who can write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224-cifs-chmod-v2-2-zakinko@snowrabbit.org>
References: <20261224-cifs-chmod-v2-0-zakinko@snowrabbit.org>
 <20261224-cifs-chmod-v2-2-zakinko@snowrabbit.org>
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
Date: Thu, 24 Dec 2026 11:58:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: client: populate_new_aces() and parse_dacl() disagree on
  mount sticky bit
--

commit 81348d88bb46e962ea8e5a27c52eb79e018de904
Author: Showta Ishizaki <zakinko@snowrabbit.org>

smb: client: give FILE_DELETE_CHILD only to those who can write

This commit restricts FILE_DELETE_CHILD to group and other ACEs that have
write permission and stops parse_dacl() from inferring a sticky bit when
neither group nor others can write.  It also clears the sticky bit in
populate_new_aces() when neither group nor others can write.

> diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
> index d554c29d04021..d80eea9a7b28a 100644
> --- a/fs/smb/client/cifsacl.c
> +++ b/fs/smb/client/cifsacl.c

[ ... ]

> @@ -1184,6 +1197,13 @@ static void populate_new_aces(char *nacl_base,
> =20
>  	*pnmode =3D user_mode | group_mode | other_mode | (nmode & ~0777);
> =20
> +	/*
> +	 * If only the owner can write, a sticky bit changes nothing, and the
> +	 * ACL is the same with and without it.
> +	 */
> +	if (!((group_mode | other_mode) & 0022))
> +		*pnmode &=3D ~01000;

[Severity: Medium]
Does clearing 01000 unconditionally here disagree with parse_dacl() when
dir_mode or file_mode has the sticky bit set?

On a cifsacl mount with dir_mode=3D01755, chmod 1755 drops 01000 from
*pnmode and cifs_setattr_nounix() caches 0755 in inode->i_mode.  Once
the attribute cache expires, parse_dacl() preserves mount_sticky from
dir_mode and flips inode->i_mode back to 1755 for the same ACL.

Should populate_new_aces() keep the mount's sticky bit in *pnmode instead
of always clearing it, to match parse_dacl()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-cifs-chmod=
-v2-0-zakinko@snowrabbit.org?part=3D2
