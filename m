Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509928;
	b=WGNxVlMX5iymvRZUDvhSA6xOjoGa0k4Cic+bpymm+Tu09Per/eva+HAm5JNhhxfNiSbV
	 lkGXDOdon2/taqAkyaNdw2n8XSzMCVO5GzZBZMc3JibavdNPTpyYRQhlvLLgzXcw0mdQk
	 DZEoAhfz5oVYdOEQtVyUCMGAUVt1GmeeksTx3wqQBUnOhCbCUobaKiz/X8UXMY/WtWg2G
	 En40a/db5sDGxOUdeiz7Moz6rI0+d/HVOk1VKOn7UJwNCcVHeeQ7Y6WppD16zstqSY1bU
	 Z+PxsVYN0+sGeyCja3xFzF7Mx7Mqdbkb3w5wDE1r9DYGdzHVKYM/NaEcrcLymdvNCMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509928;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s/6WWxqFxVV7jtsC+cngbxrcnLVhB1pUZ0N2+raiPlc=;
	b=CWbdEm7D44FiP6lApVcriVFXnxgxiO+k/q9XPJnb+gkckcgj58uoSXXYLE+n4WU1Lx1x
	 gHIpIZhPTE7zdQZKE+oLa7HuakmSYSxt+Ano7PtmCCFUUZuVvXJ+Ww+AtnK7CUL5qPA4o
	 JUlRBylZvOFn3pTXSYY3pfUdyJPb1tCYD59oc8BauRDAa7vsv3hDBsRrhlP7KZuMts0r5
	 g0uc5a7ykocmTN5Nk4IVhPx24k3+2J31/SI8hXKOHbYvluvpC5GESsR6CcfJon3hn0UE2
	 N9+J40Z2BAuM3JtFbmZBGU5AaJjO2iubbASV70n1Dj2ew/7lUG2chYJbLVR9OINN+jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HM4dpCk5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41DA4606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 12:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HM4dpCk5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7C91F00936;
	Thu, 17 Dec 2026 12:18:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797509927;
	bh=s/6WWxqFxVV7jtsC+cngbxrcnLVhB1pUZ0N2+raiPlc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=HM4dpCk5/ZPxIWxXEtgii2hUMFGZjl/lidBBFy3VoXonjqjZoE+7/alXqoFasvuZ5
	 NSpb+lCijIB5n0a1nhu9rBrkzipzyW7IDcZLSrE2ZBy1Ei3gnGrLRUxT4T+O3JTkf9
	 d3eV2b5sggzX0RXK6wc6730doKzj0ABME8IlC+kRLFw8FOjKC0PMMDi/pic3fb0fIw
	 tAYUNuCdkHjdEEuqRarklgdaT761jheLY1qyc3rJ9NRpkA/5hTa9y6t3GZOtKZCxaK
	 USCEDHGzJV0LnydttBBmWZStP16qxHVZ3AC20yJtael4Vo4n96RxM86eo+K9JiCYWu
	 ng7MwrfpifyIQ==
Message-ID: <sashiko-outbox-275200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/3] ksmbd: parse SMB2 CREATE contexts in a single
 pass
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261217120935.302329-2-linkinjeon@kernel.org>
References: <20261217120935.302329-1-linkinjeon@kernel.org>
 <20261217120935.302329-2-linkinjeon@kernel.org>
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
Date: Thu, 17 Dec 2026 12:18:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: missing Signed-off-by trailer in commit message
--

commit 688d24b04a954a57446a0a4d4060d36cb15a6ef0
Author: Namjae Jeon <linkinjeon@kernel.org>

> ksmbd: parse SMB2 CREATE contexts in a single pass
>
> smb2_open() walks the CREATE context list to check for a POSIX context
> and then searches it from the start for each other tag. With durable
> handles enabled, ksmbd walks a list without durable contexts four
> more times, once for each durable handle tag.
>
> Validate the list once and save the first occurrence of each known
> context. Reject duplicate POSIX contexts as before. Leave payload
> checks to the handlers and process durable reconnects before requests
> regardless of their order on the wire.
>
> Pass the saved lease context to parse_lease_state() and share the lease
> handling between ordinary and durable opens. Keep MxAc and QFid out of
> replay and reconnect responses.

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required for the
Developer Certificate of Origin before the patch can be merged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217120935.3023=
29-1-linkinjeon@kernel.org?part=3D2
