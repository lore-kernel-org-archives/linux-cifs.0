Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043124;
	b=n2jF7vSlWP85uduE9RMbvj6F35idWgiYvqkN7nJv5ddQTh9IyZgtHRwhru0Tj9P/DERe
	 dm5AKYwAXNuzAQ4xGln5rsH6qUPhV5gh992fRz4VvKNhRlPr2qjwtTGOO3IXII+/uCPtG
	 cGVrlbDZ3omfoN3kxhfMfbB43F/5yZEVijBJKV6Scxd8Xw11A2FIisU+i509jKZb2AuKt
	 8cpGykCQG+2mU1wwQTaBo8B6G+shgmwPtlaWt6jr4AO7hMaCXEgwG+KcnxwAY6uD+4EJ9
	 FNG9nVFMmV71hhkQWegOukgwNKCvFWR9Nhz/W3AbZf3SOrFo0MtE23MR8q7xCl6xoMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043124;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=toSaNdOxlVylvC62WkfYDLk6FMg0pUREz7eVlT4HK5w=;
	b=abJLxmZ/1xz8w/toMYC+w833Krxjp0igOHAEGohRSiJ5BIumruBUncA6/C6gED38Eud7
	 5xQuWmYRwnqc3JGVPKZvRTxRp6AAx+J02uBCBpJvkDQKludD96wHRS8FTyACj73zJiH1E
	 gf7JvNWjKQVLsgPF2zkUTah/o5eYYO6QLPf1FZzssbOjYptR+dHjzBZhm+r6NfktsgdsV
	 7gDVNNXdyFNGAbRzNzq+7s77ilRY7SIP3uGUMkOFj/8CUctVF9XEUs/jEKaj8MZEkRpsY
	 RRPWKjuOZoxXBgnvAlZA3zCsV8JAGW1b45/9fUS7b7dRCsitu8X8IKKHwFsneDzKRuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBVuDfNF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99DD606A336
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 16:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JBVuDfNF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 986B61F000D9;
	Wed, 23 Dec 2026 16:25:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043124;
	bh=toSaNdOxlVylvC62WkfYDLk6FMg0pUREz7eVlT4HK5w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JBVuDfNFqJBsMUQpEMmlb7MS8uFjykj/wSX76pP31vFkDl4Oilufxzyxp4VL+iqTl
	 jJ7X5fnRGCBpIXvJHkfzS+B5nEJlfV7dBWpJOpOXtR04rENj6TLd2QJTXmfDA/SMhw
	 G9YfAaEyUuwGPZcisx1EL+JeBEuNerRx/MPX2kbMUFuDN6j1iWC55R3heacV1yveQs
	 t8qJM0ggk/HXWyukvEKr0ZTKNMQ7jQXEHqJV9pwsEX3mAS0TTr37FEbEl7KIieMWIL
	 YOU4U84bQLApxaf0zLR3MgDVWpjv42MvwFbgT+4bX4lDp8Iv8pk65w3S3ytR0GkRzS
	 dtShydQyJA7CQ==
Message-ID: <sashiko-outbox-286387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: allow overlapping shared locks in a single
 SMB2_LOCK request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Cao" <zong.carry@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223161444.2826706-1-zong.carry@gmail.com>
References: <20261223161444.2826706-1-zong.carry@gmail.com>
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
Date: Wed, 23 Dec 2026 16:25:24 +0000

> In smb2_lock(), the per-request conflict check rejects a lock element
> whose range lies within the range of an earlier non-unlock element of
> the same request with -EINVAL (STATUS_INVALID_PARAMETER, "conflict two
> locks in one request"), even when both elements are shared locks
> (SMB2_LOCKFLAG_SHARED / F_RDLCK).
>=20
> Shared byte-range locks do not conflict with each other under the
> MS-FSA byte-range lock rules (section 2.1.4.10), and
> ksmbd_file_lock_check() already permits overlapping shared locks when
> submitted in separate SMB2_LOCK requests.  Rejecting batched shared
> locks breaks clients that push multiple shared locks in a single
> SMB2_LOCK request on lease break (for example, two processes sharing an
> open file or repeated shared locks pushed via
> smb2_push_mand_fdlocks()), causing the entire lock batch to fail and
> leaving no locks held on the server.
> [ ... ]
> (F_WRLCK).
>=20
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zong Cao <zong.carry@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223161444.2826=
706-1-zong.carry@gmail.com?part=3D1
