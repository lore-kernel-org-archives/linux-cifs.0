Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502887;
	b=Sdnr7vY/iil8dnauBsjUu1El3B0VdhZsKxjfqOq56d7QVMTTrLfJOXNA2spAn4OdLLB+
	 NBYP1oiZpIa97vehNrZVFob5apwddZmocaZw6FBV7Q1wyCnPUtPmKWDdJp6LMn82bS//r
	 +3CvLoPPJCqJ7u6HrssG90Z2OC5kWdCITbjhROyQIuMBZAbiebQNp4epC6qJ1/YhciC6Z
	 Gt/q8U3vFLQzDHP+izKW7zwjurX0ucvxWQNBk4zQxZuBP3/QFOB75iAEEEndQHrDEPHW4
	 emx0skqNvsNixRmalfYZA3gLWeQqyHvnBAklwZuADRFv5tie4idQVf34VVm3y4nH2wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502887;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CaBwNGszPvOF8MRBC6eTbqXBfXey3FbwwAyICZDpoSY=;
	b=cBk6rNMh+7hVXzVDXDnVKolKxhFHDihbed1GJoPCJOpD4Y5azEwxqJ1e+I3ygbKepkq3
	 ncgaKAb/QRMbQJtkSE2ov3m92zCD6fmXyLp5luY7OXinTmoIW+hMPSYrdHqbq/lRQJTjH
	 MS8wXsZshGtq/bJZvw6DLkmwvH5QD5GUttxGdqQxNyJEzZOm401kz8NJ1ii0SCQSVAgG4
	 vr+8ZbUoJGmBOirhSNLNq3DUq0930D2v0dpl+rwYs5HupSVyIpFb9pbxp3XHNoJQp/DrO
	 /Erss15hmg9pe3fHUjgQdOlffN3OXaZxB02G1kh/RlcSR83fgn9cyhlb4ncJA9ILP1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4N7osTN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E1F606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 00:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4N7osTN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3308D1F000D9;
	Tue, 29 Dec 2026 00:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798502887;
	bh=CaBwNGszPvOF8MRBC6eTbqXBfXey3FbwwAyICZDpoSY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n4N7osTNkBqpac7OCgk5qa9q5qUEsgDM7AkSdWV8aChu1zs1UCdF1MYc62wIiOjWZ
	 DykQaFRI5+FxgwI9Kk6LnUk8wYRuHwfE10m98bNoEet2C5c4BaeyLpqR2oZlLv6+Xc
	 ctgV1WojFW9qGAKeYkpMGOxx+37dzr6Jw80XXSP96pmb5OtEQSk1sX141GvdpxQk8y
	 q2hflCq2l4JOYcVxvnkVl2aZJ3Zsv8KjUaJ0uVZw+6QOBUhgvlyKu9/SXwvujT+yW4
	 nd0OvTPG1O2nBLqyWWhEe2SMVPY2Duec3e1QHQWU5W4AiZgBtVylAryuK/zfNIVWNg
	 heb7DNk9OyKRg==
Message-ID: <sashiko-outbox-291001@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] smb: smbdirect: fix the error paths after
 ib_post_send()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Bridges" <icb@fastmail.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261228234707.4104440-1-icb@fastmail.org>
References: <20261228234707.4104440-1-icb@fastmail.org>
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
Date: Tue, 29 Dec 2026 00:08:03 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("smb: smbdirect: don't post RDMA READs that siw can't..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228234707.4104=
440-1-icb@fastmail.org
