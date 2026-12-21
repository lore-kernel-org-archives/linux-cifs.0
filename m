Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877919;
	b=hSg4ydPEetWQd0dDX5kPKjkynUps+RcBDb/jaO+lMDEC9PxEHgWDgQPFkok8Y3UdxUuG
	 iucrrUXQ6cvLvUIWpdfHdW4SEicsOOmwmiR4Ak2RE3dhQzzSEum8/fbsItvGdKEV41Pez
	 mAS9YoQVY4cNa9eOcxPTNpDyrN7FPL/cw9076eKxyfpH+6dSVwPcwJVEvFe+7eHQBrno2
	 iwAdf4j50KrYKVScjaq4kF/CmHsy0Ascd8iVlXoeQp7L5uK9LphPLmaBCRNA3xwB8MUby
	 UpfWQhYX96WDP3ji6c6a6THBaIeFuK27ZoHG6cxpSTso7ZU6/lsreyNbzGBRWHTncAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877919;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fw1fWfpU8+3B7mGeJMIWf/zMShPFeYa/6hZRoSriSj8=;
	b=SmGyskABeCzsEVWETye06vlV9J+qS3Nd0K9CURPK72PXVcPiJCz8l8BKxzuDll5fu36o
	 5gUZodsuSW6eEkBPzeXTeNGrheyBMfq1O0y20A7DNeNMwmEhr/f7/DzHPJpsbHgnzliI0
	 cAIN1EeTj2NKp7tkWI7wi4ccYor4HSfXXyeEqafhTl40iwb7Qr7PElZ1uKIkZ6XkMHuxl
	 kMBohkPn7801S6/md634zMGTtUc+jJY7zXlcEoJnN/+MGWnXiIK/w2Xoj0qXl938cSkb/
	 /lLtppoFUYUpOJZApxJa/HejH89nP8etoGYw1GWcif5f8Z0HVJQ++0GWqD+ZrnZ+/ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8BKyyhz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4219606A6A1
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 18:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8BKyyhz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78EC11F000D9;
	Mon, 21 Dec 2026 18:31:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877919;
	bh=fw1fWfpU8+3B7mGeJMIWf/zMShPFeYa/6hZRoSriSj8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e8BKyyhzPD/OEKaewNzBGvTcHCf0FdjpvhBC0IWQFXDgz81kBxR8ebxlCNNGBu+tQ
	 RljehRfncv6Yd2kVS/L1VqWqdt94q7A5Zv1yonp4T8cM+D7j4YV85tnqozpEoweB1e
	 xDGN0Y0iXHj3iO4NN7LPGBVn7UFienV3oCVUxYl6E1m5WFYKaSln+/1DNqy6aEtlft
	 JqK7YjSgmTgc0HcI9IXwXYCkKRR3VBfPUKbV1Y0agF5yTUrFsHUp1IGonS2npTmO4X
	 Ft121MAWQk8lI1h2g2tQFw6XywNorjiIKIFHj9Lwlv7gx1HUgyOZ0/ET0F+E8kkBmg
	 jq8utxHYLIjAQ==
Message-ID: <sashiko-outbox-282454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] smb: client: implement fileattr_set for
 compression flags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261221171316.1184659-447-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-447-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:31:59 +0000

> From: Huiwen He <hehuiwen@kylinos.cn>
>=20
> [ Upstream commit 273913b7c33a591e1747ffdc2bfc4daaf88bbb88 ]
>=20
> CIFS handles FS_IOC_SETFLAGS in cifs_ioctl() because it does not
> implement ->fileattr_set. This causes the request to fall back from the
> generic fileattr path and bypass its permission and serialization checks.
>=20
> Implement ->fileattr_set for regular files and directories and use the
> existing compression helper for FS_COMPR_FL. Accept an unchanged
> FS_CASEFOLD_FL reported by fileattr_get so chattr can update compression
> on case-insensitive shares.
>=20
> Tested chattr +c and -c on files and directories against Samba. Non-owner
> and read-only mount requests were rejected by the VFS checks.
>=20
> Signed-off-by: Huiwen He <hehuiwen@kylinos.cn>
> Reviewed-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
> Reviewed-by: David Howells <dhowells@redhat.com>
> Signed-off-by: Paulo Alcantara <pc@manguebit.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-447-sashal@kernel.org?part=3D1
