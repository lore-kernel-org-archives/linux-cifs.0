Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906648;
	b=Hzpt93bSVQc6newRBigST7S4LPBqhgoApOXCy9s8VPdUnuy2New3ZZWjqTZGFF9bFdli
	 Bj0CXgcr9qkFY/4ce/ybNTfjRh1nmR7FaWskQKfZ+IsQ54+CKJrIgrobMTcKGzxzDVpPA
	 z9KbHdPfHw1OJwovARSwPtkQQ3wJlX+49/NXH9mkv6fc1TGAkwmY4cZ2xRa9d871olvRT
	 UIV8W2iMLG9xp6zm+ZV+I2J3POCUyjH9oePAXegHsaCGQ+XLzAyhmLXIWXqQV4P+Loap3
	 kM/zHWkx5XOUMt8yV3oP8/+KoDuK2lkFeyL1/klNqBw2RQHZA6GFAT9nUlNKCJjN1zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906648;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fbW8cgYFQjIdrFyVcxHv1CmlmwIJlkG/oiAPvkt5p/8=;
	b=ySKwJmLGdLGGVIW19pG2K8I1DwOETHhE+cyH6ejuO/VDqeWig6n5h0YFQzexZ4jooMtL
	 vOl2CQ05o9yvVrUofuvJxlAvzBY0bJl8U1oiMIAcuYFO0L0LYxzVZrcdrvAZt6GDsJY3u
	 5o6JROpEPgagSagLbpZ1l7dX1AZLWK/R3hiJWrRGleDBkWhWwWuldl4FCaHbjOtTYp1+s
	 tqwcJYBR4TE2OK4dHkqVtS8Ob3MCZtV3JqXk/djcZ9kuldPT5OZG6U2lkMDEHMntDZi6Y
	 ik4cw05qzi58cn1UFVl5rgQfkLlR5UWucUOjFUbpYHb7GPeRNvtpT2dOz1ZYtgk+tEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmDjinBb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A79D606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 02:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmDjinBb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 721381F000D9;
	Tue, 22 Dec 2026 02:30:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797906647;
	bh=fbW8cgYFQjIdrFyVcxHv1CmlmwIJlkG/oiAPvkt5p/8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mmDjinBbPlV2JULHAh0leDpEzRwPgHv3LwvhS+6jW5FOxzlLu92OMsEzxOpQNUqix
	 lQHsLBux5UiRmLEtbluEl7ZjZ3+BSK74SYdbTs5bTiD2BewsC+8BewlN9jylROgZRU
	 rQp3WO3MAV5Ef1mvef03BWhYKLF2V0NUEO6l2hvvo2Hq8xrsePD/Hrv5+lSj6843Cr
	 idp04htKvz20YMv0YoMdMc4ai00FerVTZ0WvaeP+WuG9jDQNYtLVIabABHXLDSaTWr
	 qdkUslGQ5mU4NNRMjq/yJWQP50udezuEcCSLkzTcOxnySZlmSTjyI2vqXS9L/8oZYj
	 4T1ee9bLWXqZA==
Message-ID: <sashiko-outbox-283629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] ksmbd: fix SUID/SGID injection via SD_BUFFER
 create context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222021926.503-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222021926.503-1-sid753855@gmail.com>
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
Date: Tue, 22 Dec 2026 02:30:47 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("ksmbd: mask SUID/SGID bits instead of rejecting non-..."): 3
  potential issues (1 High, 1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222021926.503-=
1-sid753855@gmail.com
