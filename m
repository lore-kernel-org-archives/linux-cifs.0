Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013896;
	b=ButfIE93OzGw09lqCiH4k3HvgyIr5B9D0bwNioLN4lV3VpNqqnuUkq+7w7cwkE+jNkG2
	 TDlu4an5WLVPW27epGPqDsvElq44nLAk7RpBfgnPZ9329Rlc4cgIX/+yXkSjxsGGuUYOF
	 /DPAUTpW95P20jsqnZ6XClgGm/cwWSSYNek1ZMcEZPbKHtGJ1vjSi2iLiIPNQFIB1FLAq
	 1VMKsNhk5qb3cbG1wqSSMplu4j238LU2Hh/QgS6bh4BL89o2U1xb8b6le9vZDR/YwGhHD
	 qhe9i+nnDFUAUACmBz8k4JMJOY3wtGqz7gUwhKusyp8lWT+6zx4CdwbS1LUinV/frxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fGfxHyImwn+mDAZvNbCmZywO7fQUE4caTdVRefifcRA=;
	b=VhgriNRdxHNxqIKFxYZ2QHeHkWOUaVqxTZgpk2hFOGROFycVB668o6DqVz2Q16czECQo
	 loSPknH6yWQ0vtCR7dfGqnBJopc6urMCbRx8lLxYq+TM9Cof2UH0NmEG/ks218NAhldt1
	 dWPeEJpzK+CfKmuLWpGZI+37Okkg2LC0KHJdi+tnek5/YOce2aOVF5lrFY5dLXBG+EGG4
	 7F8Tr3k8SOEOpDCqr4BIuvq89pjseVlpf9miCCTQRA3SvaZXVMYJP0UJned8lN8AzYi5s
	 DQfGk8HRCAuUsQ9/VRRjzC1FXbCKnOW7gu250VO0hEly3l4SEc+P6baIg3uWPo/5FSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JU8HKKUF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F68606A33A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 08:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JU8HKKUF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44AA81F000D9;
	Wed, 23 Dec 2026 08:18:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013896;
	bh=fGfxHyImwn+mDAZvNbCmZywO7fQUE4caTdVRefifcRA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JU8HKKUFFEuCSxGOjpsh1zTs7OBEl+oVmPbgm5zTWovJbzxrMsJBFQWVJdDeiM8st
	 os5+qqFsm08TV9XgdWa5twQ0oolkXiXkq3MafOgK+YuhAyPah7JGHz+VfokI3gR3P7
	 Piie6Rix60tIHTH9K5Op8hSe97mbcVmUFhGscYN6cSXznmBhwwr1YNK7Cljt4I1m/e
	 bw0Jy/iE7H/WVShhCgoSLHnO4iPinDXMUoLwohWDHBmKQN9w84AZ5XVm3I9ZmJA0vh
	 Ry2GTIffnf8RewHiG1nisZ680GoUbNl9DypKL2d3GKt1C9/MNo9NoeOhNzvHLrcw/Y
	 nl2RJYDfE3I4Q==
Message-ID: <sashiko-outbox-285790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: only reuse our own handles in
 cifs_get_readable_path()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhenwen Liang" <zhenwenliang@google.com>, linux-cifs@vger.kernel.org
In-Reply-To: <20261223080857.345660-1-zhenwenliang@google.com>
References: <20261223080857.345660-1-zhenwenliang@google.com>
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
Date: Wed, 23 Dec 2026 08:18:15 +0000

> cifs_get_readable_path() walks tcon->openFileList, which holds the open
> files of every superblock using the tcon, matches by path, drops the
> lock and only then takes a reference with find_readable_file(). A stat
> on one mount can thus pick a file of another mount of the same share,
> use a cinode that may already be freed, and keep a reference that the
> other mount's cifs_kill_sb() does not wait for.
>=20
> Skip files of other superblocks, and take the reference before
> dropping tcon->open_file_lock.
>=20
> Reproduced on next-20261217 with two mounts of a loopback samba share
> (same user, different actimeo): unmounting one while stat runs on the
> other left busy inodes on 97 of 8442 unmounts, and once oopsed in
> _cifsFileInfo_put(); with this patch, none in 12443 unmounts.
>=20
> This problem was found with AI-assisted search for siblings of recent
> fixes; I have reviewed the analysis and the patch.
>=20
> Fixes: 496902dc173d ("cifs: add a helper to find an existing readable han=
dle to a file")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223080857.3456=
60-1-zhenwenliang@google.com?part=3D1
