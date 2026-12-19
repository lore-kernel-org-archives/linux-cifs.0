Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663183;
	b=LeVNJFCpfyOke3FCIBdlZkNmWHpuY4VePQzw5otf243rvtn2XCBwUaYQ0W0HZqXQCI/4
	 H4Uwsjwtv8wiIif2wrSDwFQ07pbuhW8BBCg8EOHMTwvrVJR2UDpT0/kYCBWdabrmkkBUL
	 Cr3bqKty3Y7loNzyv0hUg+ouFDj0k+hRHhEMsLZ6i6+l9kobLlh7kFSDecMx19mtVyxaA
	 hnb0YziEFcGGtUw53ELfXr6hnnycixaT6ZPurEyoarRiVckBMEB+BbefE4B4qxzw96v2Y
	 4RhRY/ilhBoLyKp1K4TyhwrzLTnEK784hYghLZUpeyDY4YWcC7wmeCZhwmPKxVArbZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UVcvXTZKr8/FcTGWOyyA5YEm6dJEJq4Gj9B6KVfnXHI=;
	b=xL6KaEjkVkmfZyst1nARAYLAXTjliMAZjCMHZZ3h/VCvPYulBjaIug6obq5Z8dUYo0l9
	 t+aP3clq3SwZmJg3FM7ab6G/m8oxzKbtMSkZpgRmhtB9ZANz/ghjMQbM2c52bLw5TIInq
	 Mmy/vGFb9TxePM3HpEWattsFpLBilVksy5Zm23d6CxCxVMklSLpGS7xTPvqmN6WMP/E9o
	 NDPHyzwOIKuErTBgxLAjzvUfiaXVUTbBQV6r9570U4rR9sAMxJwxk/zhb2nck9IwDu+FF
	 He4Zn1JUt4gJPjO5Zc6RmoUHjvb1RCiehuQ4SoL75ojYKzprEwNUtGqoKaq+3vdCL9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEfUEfE5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AC0606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEfUEfE5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33A3B1F000D9;
	Sat, 19 Dec 2026 06:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797663183;
	bh=UVcvXTZKr8/FcTGWOyyA5YEm6dJEJq4Gj9B6KVfnXHI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZEfUEfE5HhLEnjRdBzyM9rTY3mu7GgMW3TYJG6twg3r+CZJqDGlqO8GDjin40Lfqz
	 zb6C+REGPeNu6lyU3jkdIQaZ6yseBw6z5gcxyWQJ8HrijVYpXsTsvZsZ80YLVqsB9L
	 NtA/oVATgbDULbQz5IRXdDPfucM0Z5EixFxk3JHTDuCaANTcxqRlLhfkpTSEZpM8rg
	 b6LB7VMdtURBk0UaYkaRPihXjURo8vcus4fHJfEb2P8npfUQz8iJ3bqhZClxqT/yfD
	 /BAbc2n7CNsPwme8qRoHxu2mPOXh9vgQ49RLlCKHMoWl8Vsr+sLfaPcCn+/wAnCVaO
	 vRC4EpXJBAupw==
Message-ID: <sashiko-outbox-279150@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 00/17] smb/server: optimize SMB2 reply buffer
 sizing
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com>
References: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com>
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
Date: Sat, 19 Dec 2026 06:53:02 +0000

Sashiko has finished reviewing this 17-patch series:

- Patches 1-11, 13, 14, 16, and 17: no issues found.
- Patch 12 ("smb/server: bound normalized name replies by OutputB..."):
  2 potential issues (2 Medium)
- Patch 15 ("smb/server: use small error replies for unsupported..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 12 and
15.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219063408.6602=
26-1-chenxiaosong@chenxiaosong.com
