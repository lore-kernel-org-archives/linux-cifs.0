Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090071;
	b=fWrRa8szpyHppLxF1LNbdM7IXxIZ35ZrgIRvze4S+PE3q7KOKjiVw3uR15Bqr7Mmn9aR
	 KoGHJpS/lsyLPRIPgNDo0eryu9ChSn8wIXibDGkzq5o2vleGwRuDe1Rlya5Hb4bAtVODA
	 Lj6EMbFLwc7HJ4K5vrlb+J8DBQ1ZrHZvSphe2/WwrUd07+/8Wsba+qXNtM7iD+leHqBXN
	 PfTo895b0xI7idcJhxXRuJdmwK0dp80Y7Fbt+5+Rw8uPVMyuVmjd9OSIJrsig4GLlktDB
	 1XIXZEuOhCloqYlsjjR7nRzsmWhNTbc8LUuMH3vKaEsv65+T77DNIBfS/czHhsgwaRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090071;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CMCLq+LwLiNkIXGI6dLQm8Nh2yP/5cXM7fRZxBokd4Y=;
	b=PLvLSqDDe/vDdTeW1Ve+3VV43vrYWjwSxeUBGbIYdRhEx73R7oOrBxobPiv40bET1dXh
	 b/6hwZPXEPszh/6ZLajBvxRwYa6tloTcWiy9ICeaLNh5XH2ndEQrk4yMxbbZ5getkZEBp
	 JXeC9PuHlYyihP5QqRuP794c71kQxTnjyyaGwepINYEldtRLr2UDj/KvYTr1VsdUJptiP
	 1fxYy2ypOtHH1XUokVwTnvYu6wLuyz8CRF7GhJVp8+QHsATCeDBQWVDP30WGJTqwqFYSV
	 tpPQjMZUMytkG/8P5nSUVfIQsldjmxrktdkLhXGsXamxGg1ejhwcQczGgnDZuxHCM5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gaq/tT/+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C91606A31D
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 15:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gaq/tT/+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CDC41F00936;
	Sat, 12 Dec 2026 15:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797090071;
	bh=CMCLq+LwLiNkIXGI6dLQm8Nh2yP/5cXM7fRZxBokd4Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gaq/tT/+UnzApm0rT6osZiJD6BtoJ8ib5oxt4HMK6jx36hSNZCD6K/KfWWeoxEuSB
	 6hs+SQ83R5vq5VzdR5ptbmjVs4so2ENOmQ/UaSXsb9uEl/Ab2OjRfr72W0JaYjD241
	 i5Pz5F1QIVv7dKIKzxTlKVmW80o3m8t7N6RwYvZJWP9uQOXdL/IwmBCQBXd410fiCq
	 l4TDzfI8y1h7KIE81lEV/gsqtGHbZEUqDAkTGhfx/1Pg/VKdzhYEZZi/0XxnbI/W5H
	 u2Pm8s9G/b/wMvBZtct0h2zsRu2kjxvyIAoTsoYjhwADZvMbTnOhevya4XrC+eHH71
	 HlZwKLge49kzQ==
Message-ID: <sashiko-outbox-265749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/12] smb: client: byte-range lock and strict write
 fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261212150610.1422288-1-pc@manguebit.org>
References: <20261212150610.1422288-1-pc@manguebit.org>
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
Date: Sat, 12 Dec 2026 15:41:10 +0000

Sashiko has finished reviewing this 12-patch series:

- Patches 1-5 and 8: no issues found.
- Patch 6 ("smb: client: copy signed unbuffered writes before se..."): 3
  potential issues (3 Medium)
- Patch 7 ("smb: client: send non-cached strict writes directly..."): 1
  potential issue (1 Medium)
- Patch 9 ("smb: client: compare lock owners in byte-range lock..."): 1
  potential issue (1 Medium)
- Patch 10 ("smb: client: add byte-range locks to the list before..."):
  4 potential issues (1 High, 3 Medium)
- Patch 11 ("smb: client: drop the byte-range lock if the VFS rej..."):
  5 potential issues (5 Medium)
- Patch 12 ("smb: client: don't drop own exclusive lock when test..."):
  4 potential issues (4 Medium)

Detailed reviews have been sent as separate replies to patches 6, 7, and
9-12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212150610.1422=
288-1-pc@manguebit.org
