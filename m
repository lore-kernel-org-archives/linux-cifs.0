Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209285;
	b=oC2CB0gG0lETsn60a4Li6B/qehPnPdL8hFCWQwWx/yF1l70RCkRCYj0re+vgjnQ+L7pH
	 JiA4bcqr7eg3C5adZQ7jgS+qo/XymxG8AtvikvTuR4YWfg3+vrak3Fxtyg7IHKNEfUdjk
	 TrCpgcBco9vlA4A//Dp4lbY7ncw5TfDhHwtmu/Y+qY6kgGLKcmSq3CQ3lQbbiba3szDwk
	 Vq3RtQADaPAmnYNSFry06jIY6fLRd4gGpN8XdXriUFCm8eWQfDLn7Q5DkFoI2V7qMFKf3
	 KcyOSMKKvylIplxtCFl+e2daJOfzn7jbWROIwidYlg8PpOrS2CIjRuOH1c2mNwI2iOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209285;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YknzR/GFtI6yNIrX2bTJ8vya8U22Z+yKzjuyAQNeCwo=;
	b=wIq67b6vnwKH/WGqD3YZNkF3QGgCwNS/QbAZYaTZqfGTvF6AtqZM+spQUwkmM24j6pjX
	 OI+ypyESjQIyVIl4fo34H1F5uwxiK6pPlX8MJL4tL9ubql7ADWDNrvFg6THl2w3kVrGDg
	 Triy4KFCd2+L/YiKhA/I+0Rkefb8CRd1Ct5zb6dnQlsoujCpu7tVjd+QYm2xE5LVz6i4k
	 ENBOt5ubhi/Y0ZwaG9rHoQAHz0ai728TXqchmBsmCBIh4213nn7ucklC49cqpv5cM3PZo
	 AfE7Vx5Kej9y6SwneLbxYloLnOuMBPjN2s6RHzl+EpaUe6GDHncxbukUn33PAtIw8Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WRfJnTGB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CEDF606A321
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 14:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WRfJnTGB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44FC31F000D9;
	Fri, 25 Dec 2026 14:34:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798209285;
	bh=YknzR/GFtI6yNIrX2bTJ8vya8U22Z+yKzjuyAQNeCwo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WRfJnTGBpF9q8l1k6+3cAPLOy39J/QTtLMhqW9fScbnY/aCxJu7RG/GFqSymjS/Tj
	 qHaPy67hcE9Uhz0E3oUhoVUKu/SQoEUaXCLq0lggjkD1XfpWs8g91STpM0XOK9Kr/o
	 6bDyUIs5SOmRSCdpy3wD8t7pJS/bUwEbKWxpCrruCYZEGGOekTdw0jgpukhU7h0d9p
	 CXrhWOaBNgEjRovYPmh2qs6D2oHxyS6maTCF9gPVvJRPRb1I7aY4Cpnq3QSCJ44/BW
	 TmwMXSVKW2ICxnhnDwalTQGTKtVTKmO5sDLKy1A81XTwWehYu3/6FdIDcgbjF6C3Nh
	 86j77GxUXcBDw==
Message-ID: <sashiko-outbox-288319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/3] ksmbd: use file credentials for writes and copy
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261225141750.55994-1-linkinjeon@kernel.org>
References: <20261225141750.55994-1-linkinjeon@kernel.org>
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
Date: Fri, 25 Dec 2026 14:34:44 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: use file credentials for writes and copy oper..."): 5
  potential issues (1 High, 4 Medium)
- Patch 3 ("ksmbd: support SMB2 quotas through mountd"): 1 potential
  issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225141750.5599=
4-1-linkinjeon@kernel.org
