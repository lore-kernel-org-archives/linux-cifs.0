Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094167;
	b=cOX09Ux0Ja3ezKnv7PvpelZGPDLgjTt0jJAj+LRlHNA4pGrYhNMsFsva4YW+K+4fgPCE
	 Cj87CcZWDXUwVagk8Mo+AWaWSwjfMJRw/mAxfW/w0kUj9BL1roIqa4AEaGLZLwSulSZwa
	 BqmB5FDXoqkytUQeNnJ5ZGsJ2NZA00Ba5MkLTKVbp7mN8KvLCR6mOZirOHNyDDdp236Y8
	 xhYWzeCK+AK784toRMbMq8qfg9XSiVvAs1XFTxW88oz6k2rHty+e0ENIjB4W3tt10Vzog
	 7yaxemqJBW+XF7tBDPFLxoqPky8HIdE7VE35nzkKXuDUuG4D89vAX7xEU96F8LuMg2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094167;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4rrHC3+wGHMfQvd8GlX4UHQkUDNwZmyhX4G+RIr1e6w=;
	b=GQ+b5tl6Mb8YDyHPRro53ILduZuS6INI+PkETiAos6Zho8vOzxQN6qVuEHwLrCvKSQiK
	 W1ECc2jHVBQqz8fmRY65Ct672UTXoMJZNEIty9ahEYyHJ5y4WG00dsVAn9ZWzfBIXU70E
	 C1S1xrnsnqnY3CD6ur+u/qcBLqdBD/4uOyO4nb+4FkfXs/z4UgkM3fJcr/ZHbd95oorYR
	 ToTarVPMxZvOHJycc9wZcFJh452QEY2wzUZcrR4WsTxAe+0KtigZTemGGyvJ8cNHsgEha
	 iusHQLBfKQv5KL4bSiKzxrI0hGurTWaI6HRVlJAQLrH/G0ru5hNfFTz2Aws+yX2PxkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8IbHJbC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863A0606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8IbHJbC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5159F1F01562;
	Sat, 12 Dec 2026 16:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797094167;
	bh=4rrHC3+wGHMfQvd8GlX4UHQkUDNwZmyhX4G+RIr1e6w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J8IbHJbCQ0BX759mca4RKB616a3JJetfM23gwvcDDyYjOFMVskOB6dmfa11Qrfk8C
	 lAuZpBYykKrAbd1vwSsTgbVZQ9cVXV5uLBumX9yVez2CE4UT7GYIEkdhTrqrwt8CYF
	 8uEQrJjSht1uc6e6WdOdLbPP0plrV7LxkIMApte5fWeNDFZloXQ6wr4bWYx3V3O1Yh
	 aM2gCp82sCC72u4debtLoI+6sFD3xo8amINpjvVMc8Lh4kbGmkdGzQeFWnIcgDYtve
	 LnHCFaQIHJeMTmNTIgcC0gjJTgg+70ff6z7fIHN3DTYaMJtU3qCuxPFk4Vu+7G60Ze
	 C/q6ZugVa2MvQ==
Message-ID: <sashiko-outbox-265811@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] ksmbd: enforce SMB3 session protection policy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212162039.61961-1-nanx95726@gmail.com>
References: <20261212162039.61961-1-nanx95726@gmail.com>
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
Date: Sat, 12 Dec 2026 16:49:26 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: enforce mandatory encryption and keep require..."): 5
  potential issues (1 High, 4 Medium)
- Patch 3 ("ksmbd: do not derive encryption keys for guest sessions"): 2
  potential issues (2 Medium)
- Patch 4 ("ksmbd: use the full session key for AES-256 encrypti..."): 2
  potential issues (1 High, 1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 3, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212162039.6196=
1-1-nanx95726@gmail.com
