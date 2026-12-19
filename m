Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647970;
	b=VLwFFwombiVoUrctGC4V6we7Iv/5cD0+eO8O9oZrPTlCkUTgsgzDXturuLTqBHWm0Ad8
	 pilJTUbwtrBljHC665Ql7ABWu8l688RBRsP35j9+flTfH6cpBhfJUqq3kwZKOjf8sO428
	 dvYAYh2VM5gB0DsOSaKUUINhxBEdQWg+09u9GyKmIqv+1G5Sr3hnHjstIGZRyCinPlbf+
	 gqvpFo6zDu1k/tUw6YSDMFNA5bmxcAd3seWzH9DAbHsgdA0MNRp1SHAcbF/jYfG3PTrFM
	 FDCNXAA/FZMjVTWiMUQV0oiyulH9QNK0W8tjIv42CGks2nPgQQ1SCP1gcH2VpakpMcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647970;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=98Zpoi8o9QqQqViBtBx25uSTG4A8LUWQVVPzh0rSR9g=;
	b=k5fbtagBCgUB5uaVEokcpGfHN6A354yVj1/ugfU5Vf41cYSMdgMp4YTee0zad0VN/MRV
	 0PNNF5/HWmuEao75n8wxXPAArtynhKTgxD0sOHt6lPHGxxXYghoLS/jSWARdU3usZClia
	 rFmhJJziohSZPEbRdp1zAjEkVgYgH08O0rY0ROPBbbhCzodC5LDGZjY1a6Cw0FPTEgFXh
	 iggfHoFZwgH23tr9rmWb5vm+O2cD/gmYSwsAe9AOX2OV5UUOGkMjr7rhg5DSb9x/nKUhK
	 Ec7Kyro4Q3VBmKc3okPLMghU+rXSoeq/lMBZmwCatBcv0yVgl+sga/p2Mbt2R9u6N/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjbTUBWy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5E8606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 02:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjbTUBWy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A4DD1F000D9;
	Sat, 19 Dec 2026 02:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797647970;
	bh=98Zpoi8o9QqQqViBtBx25uSTG4A8LUWQVVPzh0rSR9g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kjbTUBWyREfXPNk+s+T3835lN4egEZ3sRgovZ0LdzP7ytstX7508tk1toBFpPYM3a
	 YEUDwXJwzS8kKN7n5JYMFanib24tRjAViNKPn24j21HgQIqz11C+G2CHpPPt6YPmSO
	 9utMx95MZ0D4mTNJkLx28ABC21czL/+kNjMkj/r/78DGlm0+xUgLhQXCLYgkwM5v5/
	 W0UoHGu9Dr5mZ2svf05cMXQETpizzq268dSjs1U14qiDAEeLWU6+vey5LKprHNhjdN
	 lVCK2hOrTXrjXUE7LiBNscHC4sLl5/K6L3oaAkvqtzsQwmZZf0bCb2jtYt5DDSAadO
	 tX8i5idfizU7Q==
Message-ID: <sashiko-outbox-278921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] netfs: Retry atomic copy after source pages are
 reclaimed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261219023133.45-1-ndokutovich@gmail.com>
References: <20261219023133.45-1-ndokutovich@gmail.com>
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
Date: Sat, 19 Dec 2026 02:39:29 +0000

> netfs_perform_write() faults in the source iov before grabbing the
> destination folio, then copies with copy_folio_from_iter_atomic().  The
> faulted-in pages are not pinned and can be reclaimed again between the
> fault-in and the atomic copy, for example while waiting for the folio or
> under memory pressure.  If that happens, the atomic copy can return zero
> and netfs_perform_write() returns -EFAULT when no bytes were written in
> the syscall, even though the source buffer is valid; retrying the write
> with the same buffer succeeds.
>=20
> This was reported for CIFS buffered writes under memory-cgroup pressure,
> where the write fails with -EFAULT after several GiB while the mapped
> source buffer remains readable afterwards.  The bug was introduced when
> netfs_perform_write() was added in v6.8 (c38f4e96e605); 9p has used this
> path since then, while CIFS only began routing buffered writes through it
> in v6.10 (3ee1a1fc3981, "cifs: Cut over to using netfslib"), which is when
> [ ... ]
> Reported-by: Roman Rus <rus.roman@gmail.com>
> Closes: https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL=
7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
> Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for b=
uffered write")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219023133.45-1=
-ndokutovich@gmail.com?part=3D1
