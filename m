Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907901;
	b=vrPEmRrJLUAPRXFaO85fEyKqaJ7hdnwmTt66iQlxwqc8Y3v9NsOBT++jsTYfVgEHXA76
	 7ziknj4X6y6CGGDdrys0W9+8dqCKvZHLMTnzJhuiXKTxjYbW5bO3XpTs4gkLYMEgyRQe9
	 Fk2R4dMcSYB89ZTOJSFYkYIcd5/TEoeTdSezPBxydBTzv9MGERriLNCJnmFvp/AzLmQnU
	 FcQBX/PuU8R64rvf7CpRYFu0AhO57cxcdR8YnfdahT66uhOBwJmYhS4fB9IuX5ekHjKPE
	 C9tdXtCYOI0cq5MVk1kgvAGgPLDBeFVMO5H2flIhZGfQnKMaJH9ug+FdKLgChDGFGgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907901;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+WDQ64KEsROWxcks/42GjoV8eZmrLEAqdYMAmKERTks=;
	b=KrMMFM9cYNETdvHeihIonVr0fHVHZ4jJaIak0kqXODBQE2GcBjWEErod/5UBcdjHUvPe
	 yWzKxaIFkivkE9/RlhC7Q4mJOPHIqgRQQJkwG0fDH8TrYbKWtBnThLyu/w+3vQFHIpjIi
	 1JkKTr+4N84FO4y7o64VLDG61X6/V5hB1LaKf1H8CTx4RB0gSF/ei2BY1Ib0qKpW68+q3
	 iJ8qyZgpfp+qpSl245I/z5wFsYvsX3pVHdfFsfup0tHyXHOV4MGxAsvxRi+U09mtSmKlE
	 my1S8hN+LHhMMJfNsMxvXm8IvFW4QaUWy97SPWEdIk3rGAeJveyPleNNfDbCR/IG8HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJUYmco9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168B5606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 13:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJUYmco9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A07731F00A04;
	Thu, 10 Dec 2026 13:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907900;
	bh=+WDQ64KEsROWxcks/42GjoV8eZmrLEAqdYMAmKERTks=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SJUYmco9pTzgv3j2qApnEVLFcJV6+BkNJCLZiYn/+xavI5d5oIcfvm6fB3YtpE27G
	 22/Cl/9oknF9KApXYqZEJ9gK4UAa6AUGY+Z/jw+r+Ty0MF2v03Bziq5bZFqrdLYwpA
	 UO0fBvMiyhgdFguxpM3Owx0qmbEfUsoQP333lqmQ7DgJt9n00HAHQ5lW+7sy4+d2vF
	 P4w598e3m6wLO5OdhZThTxwOkkOHs2xHD84+omZ75MceTaMYU5A8acSUePTe9oLjbH
	 m+34uDdq5MhFNIc5VWRYmBrgW9dSnNaMmPqkZzwDYV8eIHYM71gufNjMX0fN5v1uai
	 XxUV1sYXpIicw==
Message-ID: <sashiko-outbox-261113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] smb: client: apply traditional oplock breaks on SMB3
 connections
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Graham" <petegeeg@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261209212447.ee02da59030d9d13@gmail.com>
References: <20261209212447.ee02da59030d9d13@gmail.com>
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
Date: Thu, 10 Dec 2026 13:05:00 +0000

> On SMB 3.x mounts, the client ignores traditional (non-lease) oplock
> breaks.  smb2_is_valid_oplock_break() passes epoch 0 for them, and
> smb3_downgrade_oplock() only applies a break with a newer epoch, so the
> cached oplock level is never lowered.  With a server that grants
> oplocks (ksmbd by default, or Samba with "smb2 leases =3D no"), reads
> return stale data after another client writes, and a later local write
> can overwrite that client's data on the server.
>=20
> Apply a break with epoch 0 unconditionally, as smb2_downgrade_oplock()
> does.  This covers traditional oplock breaks and lease breaks sent
> without an epoch.  Apply it as an oplock level, which clears
> cinode->lease_granted, unless the server supports leasing and the inode
> holds a lease, so later opens do not ask a server without leasing for a
> lease.  Breaks with a nonzero epoch keep the ordering check, and an
> epoch-0 break leaves cinode->epoch unchanged, so later v2 lease breaks
> are still ordered.
>=20
> Fixes: 9bd454083668 ("CIFS: Properly process SMB3 lease breaks")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Assisted-by: Gemini:gemini-4-neon
> Signed-off-by: Peter Graham <petegeeg@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209212447.ee02=
da59030d9d13@gmail.com?part=3D1
