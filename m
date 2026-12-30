Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618570;
	b=d71HlD14CsKPPYYLrzu/LI1JHXqh2wKfbYmrDGzdQJkX+ftVGOkkYc+9S9wXF5lvQooe
	 r9NzFiXfZKZpZqmUznfgnIWOejcvIlfsQgEsiQeIc+VzKAY5DoCv4ezaHDL2rtnSdIWmM
	 DHDX1woFQ6bGIyNFIfCr4YBoQtHp+yrZZqfLM0gKkLg/8r6fZ/CROFvUunBs1sskElbZZ
	 CPdqcB/KTmKinRSWs27EhJhMqLYv+pPzjBQuD8H6J9Rq7QUIWGbtLyji1L409Zio9C4fB
	 7oP6p1TgKYm6eSAPVAuy6OVANBgj307NnYG7YefObMtQJZO2eATuD3oThGiKRrbTfkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618570;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j9lt9Tjy5YOjKLmBqz8e+hNT6Qwcx7RnOP28g1+kgbU=;
	b=p7yZSyMIhX2DG9EaBFxmyNLyUkYo1IIuJHU6lWz1mlskY37kpSMwEBpmVGtfq0lluJg4
	 TDE5DmCoYlmKA6bVZ344G9wamOSaETRiW5KTFjPv9TQgYH3QjZ8FtvnjcCxFnmfAp4hFK
	 yBT35vSZVtfr+p3KykOcDfGwGWFVGlnuzXHVTt+uOU+V/pda/eZPcFEOBnvxTeJ+E7yFU
	 5JrJlL4b9HgRW1qZ9VZURieYnp12HwLEsZqOO4SDRjh4H7uWj9cCGvo8rPBTsHf6EsOLy
	 2a4qaAjT4QCaGdlgo1uRX97TV+iONHgKfM0D2I0Ax+NU9G0kGIqx7na5a+i+8MfE2OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQGqDmMc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42173606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 08:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQGqDmMc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB4B31F000D9;
	Wed, 30 Dec 2026 08:16:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798618569;
	bh=j9lt9Tjy5YOjKLmBqz8e+hNT6Qwcx7RnOP28g1+kgbU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oQGqDmMcMn6W2jiVWAvOQhzLyFIdTlfAfvxabWksKsOV5jfCDQSujHBIFvIzbIAp5
	 vm8tCXAEWocTaNXExN/LPdZQ4V2LLzV+DbkyXZdMlW6G0F5qeQ5lZci4wjq7Q5Mi0V
	 DviBdGQC6CKF29uHBGdzyCs4h4Gd+v1sGqZsZ63TlrIVXc7Ddl79fP9wRXj/RsWBP1
	 OFES9HkFHiknVkE5tjC3eRLjBDpSRk3abRa6hvo6qsdm/LRKBaLq7nndg70upq+eu5
	 MAWPLNKa/3jiFgHZrvog/8jDhcN+VyoYsfUglWtZufnkxTfDXL1LpLPMZ6gj2yW3Jj
	 sUtQGK9CZMKrQ==
Message-ID: <sashiko-outbox-292465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/4] ksmbd: enforce SMB3 session protection policy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230075328.247600-1-nanx95726@gmail.com>
References: <20261230075328.247600-1-nanx95726@gmail.com>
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
Date: Wed, 30 Dec 2026 08:16:09 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: enforce mandatory encryption and keep require..."): 7
  potential issues (2 High, 5 Medium)
- Patch 3 ("ksmbd: do not derive encryption keys for guest sessions"): 3
  potential issues (2 High, 1 Medium)
- Patch 4 ("ksmbd: use the full session key for AES-256 encrypti..."): 4
  potential issues (1 Critical, 2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1, 3, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230075328.2476=
00-1-nanx95726@gmail.com
