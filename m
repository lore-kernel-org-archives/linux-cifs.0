Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880364;
	b=t33RahwaTQH2xWVlIH4LZ6gBnoDKYT4E1BebrNNu+dDQMPGrIb64jZlOXZ1JMoZb7ZWU
	 7LcYRMUVSan1YQ4nPN1Yp2fmmN2sKlI11R/SZL5VjqCneA3FmGVMhxAz3DNsIBsqnxs+t
	 EYtO6GYE44UrrQUTL4FGxzWBnxmi+3uzC5BEkDfivZ48WVq06JhrLaxUeZktwXReJb3CA
	 Rbx4AT32PLKrccuMhC9WIpJ7TiNr6hx3hHRyXChaqgnOdYC2bg3cYLANhDFR9t/CrUxmS
	 iqhWdm/dJ36W+h2sA78N0ZbogLlPzWxK8PTdrPvCiFSJbbPz7ur/4EvLpEQpgWIDGZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880364;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UGYkdnBxm1N7bIMgcgnD0NG4Msulmo+mMqeRSVmIzKU=;
	b=bxn8jTu7xotKpJPJndCu3SXjo4oZf01hzPn7fAYIwB9HN8BEFvlwCN+Ykm7MumjpFYe/
	 uNpS+TZ64g+B2dISvVMV6YuIAXrf3GyNMsF4+g+9UcWqVp3DafvquqjIfWfmJs0z5zL7a
	 W4EwyX5q5fBixb9RclzIuNs/vQbF6GT+7yPEYQnaa6JDpNiyHfA65Z156dbKOtEc94JlF
	 5wWqmtFyXVUzqZqfmG394pQVf5QgMUjdEslRE481eZQ2+SfiVYddK4W5kbqiAdzsaz6XW
	 dS9xE1Ua3aoQzDaHp96fqZSiaiyHzhrB85sDowjXMU6+ujLgbPSB60kbrv9OqxnI08g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixcRmAfH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7C4606A31F
	for <linux-cifs@vger.kernel.org>; Sat,  2 Jan 2027 08:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixcRmAfH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3AC31F000CA;
	Sat,  2 Jan 2027 08:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798880363;
	bh=UGYkdnBxm1N7bIMgcgnD0NG4Msulmo+mMqeRSVmIzKU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ixcRmAfHognqxycYQpHfXc/+Z7VolU0WwnHdgwSDlTDvQHc7k0Jt586bWhyaVh2U7
	 Pr8ewQ4gM8zdl9jTuZA/mmzX697XzckOYFUyHm7Y4VjpcowhpHLMqLWjda8dEK0C3q
	 pFtGNa1PNx2qNl2f7aPQooJAIAi/zfWTzkVwlzT1jk3dQG+CT9UZILC/2m0zk3naik
	 /jbfouUQ0c7LVdNM/ERQsrJLNlErCitnzOuix0gOZxqa5IVps3WacOA2qKhmSu+/Wn
	 G5t3qvz+iIZmHbIEXhHpHrpXeZnp7rSNyHsVM651AacZiD/16A5u9urNdPjZ2PBUef
	 qQlhgovZmAn7w==
Message-ID: <sashiko-outbox-295270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: fix tree_name UAF in
 smb2_is_network_name_deleted()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270102085041.3263237-1-zihengw03@163.com>
References: <20270102085041.3263237-1-zihengw03@163.com>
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
Date: Sat, 02 Jan 2027 08:59:23 +0000

> smb2_is_network_name_deleted() walks pserver->smb_ses_list and
> ses->tcon_list under cifs_tcp_ses_lock without taking a reference on
> tcon. After dropping cifs_tcp_ses_lock, it passes tcon->tree_name to
> pr_warn_once().
>=20
> A concurrent cifs_put_tcon() can remove tcon from ses->tcon_list once
> cifs_tcp_ses_lock is released and free it via tconInfoFree(), causing
> a use-after-free read when formatting tcon->tree_name on the first
> pr_warn_once() call on default SMB2/3 mounts.
>=20
> Move pr_warn_once() before spin_unlock(&cifs_tcp_ses_lock).
> cifs_put_tcon() acquires cifs_tcp_ses_lock before unlinking and
> freeing tcon, and tree_name is a fixed-size array in struct cifs_tcon.
>=20
> Found by LLM-assisted static analysis.
> Compile-tested with W=3D1 on x86_64; not tested on real hardware.
>=20
> Fixes: 9e550b085206 ("TCON Reconnect during STATUS_NETWORK_NAME_DELETED")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102085041.3263=
237-1-zihengw03@163.com?part=3D1
