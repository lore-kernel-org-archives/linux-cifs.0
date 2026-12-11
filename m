Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029096;
	b=M/I7Emx0gTlXQh5f/mF37TxJ3368lCQ6SIl93MUO5ZS23b6kKjXV9MDvXt/sQtVOtbua
	 pRzB9VXv/lQ/THaV0uIFT51aOw14siy63F2g8hkbQAel5zKd9havSmzBNmAlJz2BxjRH0
	 DRJlzdDQ+utusKRiTH9DTufwoDck/slgzIBSIQ3Un1qNwg9wNh0K73vlzhoRvXcwb9zZg
	 1Riqs5GTxG/0G0oMuR2W6Y0oq4cDg9fdfncM05MOk0ONSGwhxjJ19Xmwa9XgWt81dXKRo
	 iL0ALkKVd6wAA5IaxLWP06G/qv4SR4laIgBq1HKRt4IUxLj/2LvPEgySDV7pPW66Liw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1JMsK/ICO6N7HZxF7PxrARnKtELog99hiLgBjjqEVNs=;
	b=wFAKQWyokBcL91vpepmvI3Gbxe6HLcQerMFX8St/sV3kX5OOb+ArtGQM9ttPEVDmGOMK
	 wuIqmIo51fIekaFJtKHigfFPx0hVe8y597g9WAyvHqtn4Q8rqxuBsvVrdjodsPAHkAXNa
	 pEZpva1WA9DdJvz1lknSnI1iMwm1XXFFbJGhECkSjvHX25+pF3uaH6Iu7nlfoLomWQN2X
	 5FVI45cAHPTCPlC9i4KV8FjlvsSFtuIXhPGE40DlZYo+788Yt/dxXPUUTT85qfGY81CLZ
	 HAkI+beQ91Uitonx87lx6dVahgEE9xfLHhj4cg6eTmg4s5SJ/VT8gRpb8kN1lh8vV+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHEn6iS1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EDF606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 22:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHEn6iS1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C8ED1F01562;
	Fri, 11 Dec 2026 22:44:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029096;
	bh=1JMsK/ICO6N7HZxF7PxrARnKtELog99hiLgBjjqEVNs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KHEn6iS1u6YU5/njrvArQDanamrYSelzZOMGExYecGs8RtsCFb2yvsY9G+oiwpW7s
	 s79psI0bJIGfMS2Y+Ak7ZbWDCteKCZOZ2rVs43eyROIRJsMwgm/CzzQtHNtRuBht/W
	 3fSwCSq5TxQf9TiPKazWLdSP4OBJu3uEvmzuvbZ/zb6LEiivKY7IalIOOswhobdblI
	 +cF45Q2hyEfXFjrGtCtdTBVV4dDNkn9VWZv41+cyvvD1EaZcOfoE2gXuYz5hNoRylT
	 r3R5xe1Y0zStyDXD+RpwY/mdTR8zOV/5SkUH01OpUs0AVcKPn8vM4IYcdputrt10cj
	 K/0jD2+u/97Qw==
Message-ID: <sashiko-outbox-264695@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: fix the inverted setuids mount option
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261211224026.66995-1-evanfengff@gmail.com>
References: <20261211224026.66995-1-evanfengff@gmail.com>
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
Date: Fri, 11 Dec 2026 22:44:56 +0000

> For an option declared with fsparam_flag_no, result.negated is true for
> the "no" form.  smb3_fs_context_parse_param() stores it in ctx->setuids
> as it is, so "setuids" clears CIFS_MOUNT_SET_UID and "nosetuids" sets
> it:
>=20
>   # mount -t cifs -o guest,setuids //10.0.2.2/share /mnt
>   # grep -c setuids /proc/mounts
>   0
>   # umount /mnt
>   # mount -t cifs -o guest,nosetuids //10.0.2.2/share /mnt
>   # grep -c setuids /proc/mounts
>   1
>=20
> Before the conversion to the mount API "setuids" set ctx->setuids to 1
> and "nosetuids" set it to 0.
>=20
> Store the opposite of result.negated, as the options next to it do.
>=20
> Fixes: 24e0a1eff9e2 ("cifs: switch to new mount api")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211224026.6699=
5-1-evanfengff@gmail.com?part=3D1
