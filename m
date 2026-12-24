Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798088016;
	b=T0R62GWjHfv1N9PRGqZayngLyBpxGxvUmsFMrCMxd48mm1AcWMCZKGZGpeOKG13R/QdE
	 gy+VJ3BqgzllfykznAVOzwxVyiYY8V5AS78YKYIdZW5TUdWB41cE0CzWf8MvTPKjwOm5o
	 BG9DX8TyPfCa+vqZG+akWD4BdqBR+Z+2H/4lwkyVwNcP7KHTFmuqEY0qS/ntJHMQFSalj
	 JuU5gOFe25OdXL/7rc5+M8ycCvdQDDHhVyYNJzktQPcl13F7HbyCSa0p3eoI/eoFxBEAP
	 o3GHT8h2zquKvSkP9w8KIuRufaAY5bNWdw2zDmXbRRyvuMZTQJbeyvjjF/ENTZSkuhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798088016;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=56eEPRysyvSGtjo0VXANQKK7seW0O2sBFGQkJUcC3JQ=;
	b=zK12Q5AATYJSJapZZgXtMbDWEixBq5ziCrMxmnAiTt8uXcbjzReAqLG29wopPi8WZMco
	 p/xllonNZu9PKnaQpAwmOIO8UL003CKo+CfIP6smxXP2EvpXQszUwxUTVMGBRwcl1vqe+
	 idHezB7rUfKT2J+g/LIucTVWPFpeIoz3Sx9Fzl9xShQmsfJwMhEO/B7+dHZ6kBCN5RdTX
	 T1wOHpy0qjik78CMsJhzhn2mqOnIGJIC6I7Lf/ns5PexPkKUy8xqx415kf/mWnOnWpVvW
	 lOgBpjGo9BU5nb+5y7WPcix6ZP8TwRBVnkQzWpwFMzRVQ7TuCbg/pOiOHjmTbPdPz+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTTyHeVe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B281D606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 04:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZTTyHeVe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 312FA1F000D9;
	Thu, 24 Dec 2026 04:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798088016;
	bh=56eEPRysyvSGtjo0VXANQKK7seW0O2sBFGQkJUcC3JQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZTTyHeVenbMABirDnUyA9v/7EJ2Q3jj5C3Ys61ASwKMGy99Lo+gueI2JPS9z9u1y7
	 QsMSHPl5vNv7QXHnA54ldrOXOt3A3Zvzepr+4GKZVT4jzmirD0Hh1JeyeiumLoXQuN
	 cEYIAd/JvWCwETqUF/Zkpb8gCNMZK3WUh/Cegz9DdSH4TC1xOzfEjTszI6sLDzfJn7
	 fiqANZYsOMeMMzHXl7p6woE3gVUU3dF/ntjsofsnsqpRsme+fGt+NbbJcVSzCMa/dp
	 5Qzh0+McV3S+/gWp+mO0sZKSN5uIO94hFNmHniltGLYD6BYJe/8ver9HQ9iEWtRxid
	 3bFpN1x1QPG2g==
Message-ID: <sashiko-outbox-286885@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs
 to block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224044045.511-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224044045.511-1-sid753855@gmail.com>
 <20261224044045.511-2-sid753855@gmail.com>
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
Date: Thu, 24 Dec 2026 04:53:35 +0000

> smb2_create_sd_buffer() unconditionally passes posix_open=3Dtrue to
> set_info_sec(), which allows any authenticated SMB2 client to inject
> SUID/SGID/sticky bits and persist NFS mode ACEs via the SD_BUFFER
> create context, even when the POSIX extensions are not negotiated.
>=20
> Thread the actual posix_ctxt from smb2_open() through
> smb2_create_sd_buffer() -> set_info_sec() -> parse_sec_desc() ->
> parse_dacl() so that non-POSIX CREATE requests strip
> ACCESS_ALLOWED NFS mode ACEs instead of applying them or storing
> them in security.NTACL.
>=20
> When stripping removes every ACE and DACL_PROTECTED is not set,
> set_info_sec() applies only the client-supplied owner/group (if
> any) and returns -ENOENT so smb2_open() runs DACL inheritance.
> Mode changes and ACL removal are skipped to preserve inherited
> [ ... ]
> mounts.
>=20
> Cc: stable@vger.kernel.org
> Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
> Signed-off-by: Hyeonwoo So <sid753855@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224044045.511-=
1-sid753855@gmail.com?part=3D1
