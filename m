Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254039;
	b=etmXyzcPy0BsgTl5htkwsLv8gnAWhL4SsYMz46/KC2sr5JCK8PYf1+cx+jdIFYXzEdfR
	 CIqz5ODNIB0iKtENazl9ihH3iSnZmF8SWMoE2wYhETitgt4oL67yinNRey/kzWa4Klb7M
	 zGQr7myYjNvJ+XSI2U3BCtYDsZs7SiGRazgnbKSAXMwhLCnkdJyPcYNl3OUcHGY6/vd9g
	 sNR/7DhcBFtsiDZI6LSxyDFFm7D/K/cV2mc/muWm0BPBp7v7h2V1e3FtfKFlUwoF07Dbp
	 NTE/Uv1WBaWe6zCDCVt4Tql4ck4KZW3mtZSiAdWvkhg+kCyE1K/P82R9A8g1wsBDPaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254039;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=md/Ij8f3a8cf/jtLled62JEHbiRxklEXHcYnb9cEe+U=;
	b=QCRdICbE6EuXvl+cy/lk5ofvmMRlWYflBiD8rvZk1LZKAiO2MkrMUoLxsyf4+SgWjYuD
	 MKLeU/W0zmbwYEp8RrJ9bHyAnSzOaZFikTT+dP9vgEyPy6H2UEihBENG1l87BPIlFCaJQ
	 Y3jydcElqMo9uvITSfMIBNqcUkpS8SJGcDbO5M5Xtwlnkp3n5IJ/K/Ngk/7FruI1RzoE6
	 BOL9G00TTaOOjJUZt6WruTt6dVQW/fsp6QRErcS9/V+0QgEzWcC8e5IhBEnC0jLbZBBlI
	 ebVj6b17oYlkv8VOQmyQ2xpYEOeY6IhUyGG1wzpMCt8lFAjDRryQx+KeKB+3Xcx2xZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eTm8c/xp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF45606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 03:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTm8c/xp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B20A91F000DA;
	Sat, 26 Dec 2026 03:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798254038;
	bh=md/Ij8f3a8cf/jtLled62JEHbiRxklEXHcYnb9cEe+U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eTm8c/xpWHe6K/GlclRRxHdigCoXub4PlW+a8szXEFupMoTRJTnUeGKWicQPy4dVA
	 c6dipGp2hNbUxyFzbWcZfvaklWT5ieNHoPOreq04UkxoGcW/zw8LRoU0DmHiYMh6ry
	 NjD/3SFM9PNoxXOp3jjco5XQ5AMYQ4ONahIHifvR/BmOsnEIFaBGAyd/Q4cEbHXieT
	 AGA0mM3iLPZ7RLIN5ZV6z+qkIInUZ7jiInV14xgFVC50W/GFPARcAN7EKp8WeimeKw
	 yzuQsOzSKgTARkbBeC9oUPs0fbJz8m7EFrWp5PcOST0S4Iy80704K/DBZsUw6GKe22
	 YR7SakBJcnBvw==
Message-ID: <sashiko-outbox-288618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: zero-initialize resp_iov in
 compound_send_recv()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taiqi Ding" <yinshibai114@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <179825349808.21532.13476267572433461306@gmail.com>
References: <179825349808.21532.13476267572433461306@gmail.com>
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
Date: Sat, 26 Dec 2026 03:00:38 +0000

> compound_send_recv() initializes resp_buf_type[i] to CIFS_NO_BUFFER at
> entry, but leaves resp_iov[i] uninitialized unless a response is copied
> out at the end of the function.
>=20
> Callers such as SMB2_negotiate() declare struct kvec rsp_iov on the
> stack without an initializer, assign rsp =3D rsp_iov.iov_base right after
> cifs_send_recv(), and pass rsp to free_rsp_buf(resp_buftype, rsp) on
> the error path.  When cifs_send_recv() fails early (for example, when
> the server resets the TCP connection during negotiate), rsp holds an
> uninitialized value and triggers a KMSAN uninit-value report at the
> free_rsp_buf() call.
>=20
> Zero-initialize resp_iov[i] alongside resp_buf_type[i] when resp_iov is
> non-NULL so all callers observe deterministic NULL/0 values on error.
>=20
> Fixes: da502f7df03d ("CIFS: Make SendReceive2() takes resp iov")
> Reported-by: syzbot+ee68e8ce9c27df02a299@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/all/6b2cad19.eb87b31e.378437.0018.GAE@goo=
gle.com/
> Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179825349808.21532.=
13476267572433461306@gmail.com?part=3D1
