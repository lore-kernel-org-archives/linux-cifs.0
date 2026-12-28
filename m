Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456203;
	b=ZkZLqGJKIgGPvf0FJ2wOm8E19MEIiD1hSi94Zxml0tvyVvgJG2Db0lY0x99ldmvDki2g
	 SFjclvaSb5iLSW6LdCaqL2qCMZoQ3eOIvzhsLCixm+c7lCoNKGDHsMeZ9bk21WJFhTp1L
	 ZkEGrFTy2Vp3quz8fB0Iq1eGrfg9HJ8/gaE8ol2l8NidbLfGjXlMQ7VbTU3edlClMzeoB
	 HIKEQLrBu462HsBDAeHvY+7/+HetbOy+/nyJ4PFzvXyt7PKVh3m+j/4+5IEbjBiWXxutB
	 1XiNVHFAC4HjmaVEh0eTKD2X5rUUyGqlGE4pj7D9FKxhokyfBGWhnyISu9D/mFZVRTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ccPmohA+lURq2yyw9PWGNC/QBIPQ0PKLrjkGxg2tmfA=;
	b=f6a0mEkoJO7KtG2SU6O9VzJ2xd4loBN5wu3sf8BMSyjPNWUQRDfylJ6ZYUq5MBW3Omk1
	 PoM9kVwGVEG2+lRRD+PovjRNHsXDa6E/QH/0vx9h5xRf0H0xF+nyc0l6zxIH+HhvgD/4W
	 4DPPRUr1EljSRsgyECZdCCITrfTrlA8sKXsgnZDTYnb6XBL9fpHIxx1vs+UhYeZ4ISx1x
	 aWe8GJiDxaNYrAxM4j1WexwGFQjZIInn5pAE8bxD7Q6CB6ZLeOTytLynWTp6WghRPWqGA
	 IoeW6UctjHjt2miivI5R1UYjO2nPjP9liMOvs/1cGzi1IWDNAI4H2fPsIChnlWCqQRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0HXVDSy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB165606A697
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 11:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0HXVDSy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 857931F000DA;
	Mon, 28 Dec 2026 11:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798456203;
	bh=ccPmohA+lURq2yyw9PWGNC/QBIPQ0PKLrjkGxg2tmfA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C0HXVDSyIU6yLEvNJyljx6PJS2R3KWwJZRV7XgLxhLdcHKXWkr0tOrE4KIQnjWu1H
	 BCUNhS+DjWERjkP5JaSqQOGqdtUoOfI7NfFu0H72xMhDy9fbR3dbIy0C8DT2h4+6c4
	 t+A7qmRZVkLq//ahARtzymt2RJ4OnHTLEJ/2WlcicB2yOFo9ighkiBKa6IpENKRqCe
	 Anpxow8cBngjogAU9nrHdZe1xtOPB8HyQaQ6ph+MUq2/eY0S4hDHJShRPYwBk0iYDZ
	 G/4OIOBdNI+MWPW51jXTLeHWWf0FXazW1nk5jRmXZJr3BENL61SR/zSnITvYRAEi3m
	 9xyTMn/4N2/8w==
Message-ID: <sashiko-outbox-290280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ksmbd: check byte-range locks per open in zero data,
 trim and copychunk
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261228105636.447-1-choam2426@78researchlab.com>
References: <20261228105636.447-1-choam2426@78researchlab.com>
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
Date: Mon, 28 Dec 2026 11:10:03 +0000

> Commit bfefe7354319 ("ksmbd: apply byte-range lock checks per open")
> made SMB2 READ and WRITE check byte-range locks unless the file itself
> was opened with an SMB3.1.1 POSIX create context. FSCTL_SET_ZERO_DATA,
> FSCTL_FILE_LEVEL_TRIM and FSCTL_SRV_COPYCHUNK(_WRITE) still skip the
> check whenever the tree connection has POSIX extensions enabled.
>=20
> The tree flag only says that the client negotiated the POSIX extensions.
> On such a tree an ordinary open from one client can still zero, trim or
> copychunk-overwrite a range that another client holds an exclusive
> byte-range lock on, and a copychunk can read from a locked source
> range. A WRITE of the same range through the same handle is correctly
> refused with STATUS_FILE_LOCK_CONFLICT.
>=20
> Make these checks depend on the open, as READ and WRITE already do:
> skip them only when the open itself carries the POSIX create context.
> [ ... ]
> Fixes: a72692c5bcab ("ksmbd: support file level trim")
> Cc: stable@vger.kernel.org # 6.18.x: bfefe7354319: ksmbd: apply byte-rang=
e lock checks per open
> Cc: stable@vger.kernel.org # 6.18.x
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228105636.447-=
1-choam2426@78researchlab.com?part=3D1
