Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665424;
	b=tJCywFfEk3vGV+caaqQ7mEt/fikY5iSZqWny5mwyro8dmGz1BGtw+N2S76KYmv2nMuAk
	 qlRmXsLLrk3mitxw/G7psnMI7XAhWVq0AyS06pF4yT+EJ78P5UKUbK6AtSh0kn1XDqhw1
	 JkccnyKiIDIPWsZCMi8lKt+ajOx2YNUnJzLbkIcUYgYb8jjXVoBj2SV9FGtfOG+S7QgeC
	 vjoQ+ySYXDwH4JDrxKR13OkW0prUYZ0WCGP2ZBdF0Zsc7PsKWhJ6LDkGmGSn5LOimS4Vg
	 qYCxKbuiRUjcS77qfF+ngoDlHjUMe7iMXURD0Ia+80vx2T5xbvo4AjXfKKatx2LXnWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665424;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=myA/S9KYWMXH/AJEBeiEtborEBbB2EXefBL0q+4yh0M=;
	b=ZoMqTMtmx1Y7RP+kwm9XOUn0Oy1VvIBtlMcqEYRVVumYHB791BBMQi7iu7hUXVIR0fmC
	 ZtHy2AXSZM7XW+UYGW2x+J+qkhjJf+szPesVen9LoIqXtjBONaHGOxqI1ctZVQ2XD70gO
	 Hfl9W80KZNgSH9W3/9A6yVZGbGKm2warUj5rNryjaa5zGyVxk0JoSteTr3vBORY53GTpK
	 RBFg6XGHcdvvE/gHKkG9Nsla2ZkOMjVfYxoO/c77Qs9zD2mu7UQbknlBWWeU9l/055V+s
	 Bu+cJ9F+294XUl3d5yNm5F6/ow1+aSU2jLv7oIdSwfwSqhgWJEHznukTDx96WdYMWeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHcErilv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B7B606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 21:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHcErilv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F3E91F000DA;
	Wed, 30 Dec 2026 21:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798665424;
	bh=myA/S9KYWMXH/AJEBeiEtborEBbB2EXefBL0q+4yh0M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fHcErilvMDGOBQ6pvYKqFxPl5Imtj8C5kiATASEqYvL+bi7NzefcjxrhROVN6vrTe
	 vKqLpwOcKC9jansiQTAI4h7zxvZOw8CPf7yFi0L41/toKH+1nc1JGnQ+CZP8SjaBQ2
	 DSD7Evm9qObwN5Uh1IeaEVZ5ss7ETFA66mD0XqzGeKgU8yyUVDyhhVXxRaVw5FeLZD
	 /ulSomonISKJ9pved+XI3IiwVMf+h84uLPu72AxHk40XV6Wj62XwYpRQE0dHhOixdN
	 hHaLf2kkYy4PO3VgKYc4kf/U0j27YsD9V+LesIhkevuZtmk5JpO30E3C82yqOeq8aN
	 XTg2kg0wboteg==
Message-ID: <sashiko-outbox-293311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: fix iface refcount leak in
 parse_server_interfaces()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weidong Wang" <weidongw@illinois.edu>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230-kbug-l1419-v1-1-d8c1cbcc037a@illinois.edu>
References: <20261230-kbug-l1419-v1-1-d8c1cbcc037a@illinois.edu>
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
Date: Wed, 30 Dec 2026 21:17:03 +0000

> From: Weidong Wang <weidongw@illinois.edu>
>=20
> parse_server_interfaces() takes a reference on the first slower
> interface to use it as the insertion point for a new entry, but when
> allocating the new entry fails it jumps to out without dropping that
> reference, leaking the interface. Drop it on the allocation failure
> path as the success path does.
>=20
> Found by a static analysis tool.
>=20
> Fixes: aa45dadd34e4 ("cifs: change iface_list from array to sorted linked=
 list")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-kbug-l1419=
-v1-1-d8c1cbcc037a@illinois.edu?part=3D1
