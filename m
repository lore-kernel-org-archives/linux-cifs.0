Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798689556;
	b=AoYhZKcbHG70BnWZhmee45tO9qa/HDBZ+DL2zYgSll1Oq7kt5yh9ti2buDx1R6QcEtlJ
	 6pRlqbYBG7nBX0CwMgylCgBXbDB6WmymCpiqDF3aH7f3nr1vtipmD0CMXhfAE8OppC8Zz
	 qQXEhvr1rffrsmRPbSB5MBMUQ7Q9fh0oKLT9EL5F+BBcZNvqiAg+hTQDeD0XgEC1xX2PE
	 75Gj79hNCtv2l8Ezin9W2KYc2h2QoPCslJcoamj78ulDyDsbpLpsgXZ4zW9KJ7QvUHFWp
	 +mU+BQdFHmtyqjMvhsp5qqzAacfzTdX9hCjrnbbdsDT++M+P51FKq88snRuohN/kUng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mBXCE47G4jelLTY85UYhch5slvDxWCZinsnDbG+G4tM=;
	b=OhOywTmPnAkzVjCM/UpsDEvDJiT2+L/RvSVlAbPFEWttq3lXQ+Wb/PqZsBRrsBLr+nGh
	 dHXiPVD1wmNCB8kHxs9M4RtvOs+xE8+VjD9RqpE/1gyl5u4ihtDeC7qFZApllQ9e/KEOS
	 2Vabh/DCwklb2yYC720/iesPrEQCphiKmSFoVXJe3ybatzVkXmlbGVVmjW/cJchnzWjqn
	 Ae13yXZQJa0shfV5CJR6muxQbBGlXmrlvGBULlXvfOPmmdyslolF6njOD7//DIyie+81X
	 d3dywxT8t51cBQm5Ke61V4IlFNKnSrnmgYdDWBlP/JJmvaAWXd8G+3sBm/T0adyXFjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PD/gX26C";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4187C606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 03:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PD/gX26C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C02341F000DC;
	Thu, 31 Dec 2026 03:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798689555;
	bh=mBXCE47G4jelLTY85UYhch5slvDxWCZinsnDbG+G4tM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PD/gX26CpyEp3I8ctuOXgVpOW2pJrLYr9puTX0dXIU1RVT+vajaBJt5d7pnZupj2l
	 K4dMrU/E9uA9eTcjPPGZ6MgP8sAERXHOQj5KD2jICViOOOBC3jgtQhzK0adIYs+hXC
	 02Z9GZe0flF+BAo+qb+vfiPLGfe7aZ0V/DojiZNH4w1WtCtK6yxrV4dzjYO7vWOJ4G
	 kkjfDc4Hwo+he294RjOK2ioWX3PaXr27ZgzyuCYP6bjv+fUurY7Jjst50uQ7J6BUVf
	 R7f9ow0xkuM9e+q7L99rQ9Q/1XePEH3gM0DY2/gtgBy56ze+5tpjgX9jOjVAlHz+os
	 f3K33a6Cj4/WQ==
Message-ID: <sashiko-outbox-293556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ksmbd: honour write-through for a named stream
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Bridges" <icb@fastmail.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261231035117.1354425-1-icb@fastmail.org>
References: <20261231035117.1354425-1-icb@fastmail.org>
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
Date: Thu, 31 Dec 2026 03:59:15 +0000

> A write to a named stream ignores SMB2_WRITEFLAG_WRITE_THROUGH. The data
> can be lost in a crash after the client was told that it is on the disk.
>=20
> A stream is stored in an xattr, so its data is part of the metadata of the
> file. Sync that, but with an empty range for the data of the file, which
> the client did not write. Otherwise, an error in writing that data back c=
an
> keep the stream from being synced. Some file systems, like btrfs, ignore
> the range and write all data back. Some, like ext4, still return an earli=
er
> error of that data, but only after they have synced the stream.
>=20
> If the sync fails, so does the write, but the new data stays in the strea=
m.
> The sync always fails for a stream of a directory if the file system has =
no
> fsync for directories, like orangefs.
>=20
> A write of no data does not change the stream, so do not sync after it.
>=20
> This only handles the flag of the write. FILE_WRITE_THROUGH in the open is
> still ignored, for files and for streams.
>=20
> Fixes: f44158485826 ("cifsd: add file operations")
> Cc: stable@vger.kernel.org # 5.15.x: fc10b6918ee9: ksmbd: do not open a d=
irectory with O_PATH if the client can write
> Cc: stable@vger.kernel.org # 5.15.x
> Signed-off-by: Ian Bridges <icb@fastmail.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231035117.1354=
425-1-icb@fastmail.org?part=3D1
