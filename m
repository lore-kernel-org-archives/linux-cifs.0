Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756873;
	b=DHjqoLrewIviS12L8gpQduLMsfmi3TWatMZIFuPBj5JxWsz25Wu5ER51K+FQXccyFusg
	 lRrkidcoy0k9ANh9+SFOa7BV4BjR3OzJdqV4Y8s/9wdxXezu3wACIwoVZ0XuiYFssXFoE
	 9PZnUmo2tWwFj+Gm/q6Tl8kQM5t0iQsLSZ4jy2jrAM6obbcKOaInY0nPG1aOEGRrq2lMv
	 15us2MRhXorKauoRobfcJlUVRDcPU/cFYGajsUGpuXn5FKi8BIbDdbk4qLTXxIXs04kzt
	 KVkleIbHsiZrdaGXmjoZuQVhYMVRb+C5WHMzZUSLPOiZ9Mqt2MIwmeJubgMFglB8m0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756873;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mgk/Vrq4iESqs/vx9Euau/Ulzp+xwVJYsu5W18Q4HyE=;
	b=Q38GM/vYWqc9pcfkVjjNueZaxXwaWXrmjGDNP5MVgpsa1myoOyAxyPvJibvTM0W5ThQP
	 7n7sLpt/REzYF/eA6ArinX373yXCV0IMOUpvfyo6npwAVSOX3e7AwxOAnlhiMKJ3vikt9
	 IVAoVAldFgPXbNSOxrVKJJbnNL5XdIO/FFpE+nBMJWYkFvHjjhrXmn6sgnZX9bFEBKVx0
	 8ZPHjcFJLgRB1Pat50uhwJU0n5rAJjoziIl2xQUW2Yt0dvFGxi2Ay4qskmfA/jN2kNOJh
	 k/g21U0CFC3TxuiHGdir6pLF3at7PM7+NIM0LvG5ahCQ+Jyar1D+YN7JqgdpahkSFTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODXm8zjs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F68B606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 08:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODXm8zjs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CBD61F000DA;
	Sun, 20 Dec 2026 08:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797756872;
	bh=mgk/Vrq4iESqs/vx9Euau/Ulzp+xwVJYsu5W18Q4HyE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ODXm8zjspT33DexWQi3/S5w+VPHtoyZ5d232YOGExs04a8wNgKehmf3BO4owhIgHv
	 DFfTV/HxbG1RpXT+Zw1fsiqrN27N9XLjUTzSgOiJcw0XF5iCeUBAA71o7/5bFrCXaz
	 tyAgHY+a/0ZiuloU5JOt6AJZMdYWMhwIe5iOxgVztLEU0bf3K6d58a6+Yx34QA9wiB
	 vo/Oi7e1guKx2UOs2JPdQvTNIYVHazoEr8RGM4Ik59/kL/cAwVp4XqKT9fQ/RUJHlS
	 9yMeRlMWAZ0XWGG41Fk2Kob2z0Y8xsNde5JzywXvOZq1j2aSr1JSLv43vjUbfvBcOn
	 pKQf7abmEsN0A==
Message-ID: <sashiko-outbox-280172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 0/2] smb/client: fix tcon lifetime and speed up
 cached readdir
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261220084241.817091-1-chenxiaosong@chenxiaosong.com>
References: <20261220084241.817091-1-chenxiaosong@chenxiaosong.com>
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
Date: Sun, 20 Dec 2026 08:54:31 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("smb/client: resume cached directory scans without se..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220084241.8170=
91-1-chenxiaosong@chenxiaosong.com
