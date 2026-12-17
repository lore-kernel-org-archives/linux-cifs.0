Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534811;
	b=4gY8zM06yh6r/G8/fZ7dSTv16AUs2toITCVQLzOwG9dpZGZyX6iNBVYhuHBIUfr99vnY
	 YgKdxHxjltnv11/LdNmv1VQfrULcpae84n0QXuSQM4umhgCyXUxFs7gjqF3A9E6QUp/MF
	 DaUJYVPRd2SmwYZFbYOveL2hJ2KcCdSb6YmMs+B8xkREm1w1X5qaTbHU+aKFC5LwzJi8U
	 UIwlLKsBh2p7QEYj7gU29fDBZlNzgDj8I3fHln6bLlPOEEhZ3RX9O5R8ZwoVpgPVgf0wx
	 cZ9fD5ouVbE+w6c9w381pAy+u1xIoHrGZ9zxLBcEbwcMqPgyKmtGfdgI8IgQkUe89uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WUMI8UDlcLx7Da6T0oi8UqaRBNtKAB8uNBDSu0dg1QI=;
	b=qlFKh0linl3IVa1+qtzYwwq5Fc0XRd0ObyaRhkv7SUI44q+Y/iMr8zGuHtzvRdRDxbas
	 d+xz0vchCf+aNoqazk03AsJ8pf1mz8jdPOLPkEBq4IfRPsghNQqAQqNX41yPAbEBqeE0m
	 h4BWxM/cN86U8QE7H0GzX5wg3N18gqKe68f5p+gYMW852Ls9aeb+v1fRAay/NlBqwtQzG
	 PxMxSmSEjozLyM/e1b8WOyc7+oLAsRgpN4trctkN8auGs9/BcVaAGwxHnPo3UqkvNOLp4
	 AeDYt00amLrJv9Qcs7Hb1q0iW7ZlOSKNoJuhgDdbgu6pMWK2fANxVm4wq9oHLzhLN5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAlHSUeo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5ECB606A33A
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 19:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAlHSUeo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DA061F000DA;
	Thu, 17 Dec 2026 19:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534811;
	bh=WUMI8UDlcLx7Da6T0oi8UqaRBNtKAB8uNBDSu0dg1QI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NAlHSUeooyMCdQVEXW32hQ1L9FPcH2hcmbBA0MkN5tVgxv1HNB1vhgXUV+Mu+6jLm
	 OQ9Bt4+9pKrMtNUoIe88cImB2cQEo6+QErWS/CFACUjgRTNeLD3GSAYW7PqVQCsI+k
	 3Wi2JOhNGDwMfmmXOQbVKrFLvzKqFBM1hywGKD7qpcSHO9un7rcB+b3fjKLrEMWCWq
	 g4bmyEoJBI0qyG9oL6Zx78fEO2r+Qz5AwM5lOl2ReQ5HcklQfHPTt0Pz6fA0Iv5WVY
	 iZtX7KLL/SXgcegAMp95YA9CWLFgzQoTXBWW5SaYzbE2hyB+NgQYOUipJVVm/iNTiQ
	 0wUygmhn/zBOw==
Message-ID: <sashiko-outbox-276018@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: release master_tlink last in cifs_umount()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fredric Cover" <fredric.cover.lkernel@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261217-smb-umount-master-tlink-v1-1-316435693d18@gmail.com>
References: <20261217-smb-umount-master-tlink-v1-1-316435693d18@gmail.com>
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
Date: Thu, 17 Dec 2026 19:13:31 +0000

> On multiuser DFS mounts, master_tcon holds the active references to the
> DFS root SMB sessions in master_tcon->dfs_ses_list, while
> master_tcon->ses->dfs_root_ses points to the root session without taking
> an extra reference. When another user accesses the mount,
> cifs_construct_tcon() creates a secondary session and tcon that inherit
> dfs_root_ses (likewise without taking a reference), keep dfs_ses_list
> empty, and queue tcon->dfs_cache_work.
>=20
> cifs_umount() drains cifs_sb->tlink_tree starting from rb_first(), which
> is ordered by tl_uid. When master_tlink->tl_uid is smaller than a
> secondary user's tl_uid (e.g. uid=3D0 vs uid=3D1000), master_tlink is put
> first. cifs_put_tcon(master_tcon) drops the last reference to the DFS
> root session via dfs_put_root_smb_sessions() and frees it while the
> secondary tcon and session are still active.
>=20
> [ ... ]
> its dfs_ses_list) outlives all non-master tlinks/tcons.
>=20
> Fixes: 4f42a8b54b5c ("smb: client: fix DFS interlink failover")
> Cc: stable@vger.kernel.org
> Signed-off-by: Fredric Cover <fredric.cover.lkernel@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-smb-umount=
-master-tlink-v1-1-316435693d18@gmail.com?part=3D1
