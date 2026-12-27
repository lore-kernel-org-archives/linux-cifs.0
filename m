Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364870;
	b=wIx40+XYEDbdbo5aAyCCW0S2S62T3VL9ummvBKdids7JgJN55PmmxjIDXycpWHP1YaQi
	 kfsmB34lwJjbfjVA3i5kfOoWSAc6R4vUBHRi57003grByRSoaBl6lHDFDo4TDHcR3tCA8
	 jXjor2V0K5Nw2tFTDCfLE8Cr0lWtotWm0RnTcdDGa4Jt/nQobIQ+KgR2wTtl4WKH/G+Iu
	 1ddnka+aGsDU46iSmjfVPnSfx2seBohIkToazaA4O1K3KKoF7Bbr0ZFeEpxQA71kusBjm
	 PSv2ZSL40su9pa99AlJJ3pTcwh6YtxGUNW3sXtBdJFS+t7O8USKktZ5zP1hp5XzmN2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364870;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=88HpeFnC4kUamBbPWoqG524aLP3nfU95sRCkujmJh+c=;
	b=zvOElK6F1QQomua/ExbAbkFg+iwbx0aD8c8d8p7aHjZF/y59r4jGMmR6XidtvaxR1UJb
	 olwQsUd9mfMPYTv2m9MmoMS2rlI0IazdNPcMOE4+tOMkc4/osxsnPmhr0QSXOZikwE3YT
	 ozLyIAukmwO5vidQplCs27qNuJVdMNEyd00gDny2aew7EzjMvJJay0cFFqXV86HeQSUb5
	 yvGRsp1U0na+/8H9iL17A0mrSE+fXhaq+hzXA48T20rzgDMMp7EveZI9VMWGyTotb4GSP
	 pOSl82PLT9RLUtpHMreAVmoA5YzkXMeZcVH7WQ/XtMlhJd4ackCFMTxNcKvm/4LfwAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZ4avrzk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC770606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 09:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZ4avrzk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F4271F000D9;
	Sun, 27 Dec 2026 09:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798364870;
	bh=88HpeFnC4kUamBbPWoqG524aLP3nfU95sRCkujmJh+c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TZ4avrzknLA2RdvUmoC+nCBlWP5MKQV/wJSUgnOLr7dJp76VrSALuWUtzFhrCPVm0
	 dEKyrVJvkcr9cyZASwXby2Lt866GrRGnJW9PxIDzqovSd+e3lqbAcQ9HbI5OHDahX2
	 QdstseWRtiIW/evuEQCF5sWLkXX2Jz0gXSE6kfxyZnESjDgy/8FCMbmPKW1jg3ZcZh
	 A1BLm0yvlq8fhKDjWakN2ScbMYnyjj9ZB0TmPDX2B4n+PBRRkIbsuaIP72sRgei+DO
	 hnKx8Enx4m1vo2hZKbPWtXGcuONHbG2U6G7OMVeHroSOYaBW3E1ko3Mug/dtPmS7la
	 FCaIdSQ825fbQ==
Message-ID: <sashiko-outbox-289513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: use the parent mount's netns for
 automounts
Reply-To: sashiko-reviews@lists.linux.dev
To: "GeunSoo Son" <soovwv@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261227093556.962476-1-soovwv@gmail.com>
References: <20261227093556.962476-1-soovwv@gmail.com>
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
Date: Sun, 27 Dec 2026 09:47:49 +0000

> With the default mount options, an unprivileged local user can make other
> users of an SMB mount read files from a server that this user controls.
> The share must have a DFS link or an NTFS junction. Mounting with "sign" =
or
> "seal" stopped those reads in my tests, but neither is set by default.
>=20
> The link is mounted when somebody first walks into it, and everybody who
> shares the mount namespace then uses that submount. But
> cifs_do_automount() connects from the network namespace of the task that
> came first. In that user's own network namespace, the server's address can
> belong to a different server. Then:
>=20
> - Other users who open the link get the files of that server. The client
>   accepts a guest session there, even if the real server requires signing.
> - The client tries to log in to that server with the credentials of the
>   parent mount. "sign" and "seal" do not stop this attempt.
> [ ... ]
> code, tests and text.
>=20
> Fixes: f1d0c998653f ("Make CIFS mount work in a container.")
> Cc: stable@vger.kernel.org
> Signed-off-by: GeunSoo Son <soovwv@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227093556.9624=
76-1-soovwv@gmail.com?part=3D1
