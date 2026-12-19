Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674132;
	b=okF75HfowXYFuVR8FzS9pF1utepySHx5me9jwvAXO8WhRDP8NJfjQ0O4qEn8jthzUWcJ
	 jJQFvdAdkMk04Y847SX1GBz8BRJtDYPd3nUfy72hpPN1JUbaavOJvc2IQmu9NQJeb8vxG
	 yW3BtlOwTfgAfeI7+YrdmOee0ccwriCYkFtLTAWltqt56ggyMG/CQogIEFwa/erZv+WXE
	 gkWg64MobeXajJVQvKvxS3uha30pwgG2ZPOSyCP/qwVQg384X5tObKj6f8ribOgXgdCdy
	 US6nlwYISn7fJfXGl5KB7pO1Dg+p+1QBDuSyID58koa2xNOu8LoDSfg83EPvNdqcCwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674132;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=G3DgBo1Qvnv0uS6e1Q5cJdFTtPHOXA6A6rDxz9hdzVs=;
	b=t4GVAShlRlZ6EAhsjY1dl5zKYAcL3abVEQMxKY3fJ3VyYaJxot86zck8UJmwMg+SuRhn
	 mQv2mQkEt4SuuhkYi4JCJvhQMrz3k689lL7576s2vKAGcFcvV0gna+qXdwzZMdBJE5mFj
	 Uz70Vf33RA9IqGbH1SA5nCMir9oP32r8NcQNKneScUdxNAsFb75KU5nygXPFifTqzjDa4
	 fr1gqWFPjr8szHmEstNrqBNM4t5hC4zL7WJxSipfceHjUzuBYZY12tNHsg1EauLwoFHX5
	 Baj3PSFeEnmi6QrYZKPO3hmGA+ax5nYvIeLJ5HApqAkmX0j06C0X0Bbi6Di9YbKTktg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EK2n1k7p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EE4606A32F
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 09:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EK2n1k7p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E75D1F000DA
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 09:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674132;
	bh=G3DgBo1Qvnv0uS6e1Q5cJdFTtPHOXA6A6rDxz9hdzVs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=EK2n1k7pKZR6hFNRnoQp19/XOm0zHz0dcPW/xol5i03uzQFlOdswx3qOhj/bDBona
	 NgdC9QcJtKMV7z2I0i4stF7H2ChSp24Yy1Ul58FXUOMgJbu6pya37CODYw0sFDThTR
	 a59/0tbgS7y2ZBIFe+9VhbfaMAtXiOvCVHpphm2+LQV51qfv1W5XssFt9LCrOcY4/C
	 /mY5RD/BcH4iIjfdFzMBV2HdRGnaXLvZONGKRpeVRZlSjbL4ZsvGl8m/6J//wuf71E
	 dtOoxO0QtM6oZMs3N22dOoDjROfTWqNad/2IyQQdmPpoOIeq5aFCaIEB+8LrzwSEJp
	 KU9AT6ZwY6FRg==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c598e30a5a8so133841366b.2
        for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 01:55:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFGivKM/+lPe3QlmrErTCO6rhybbmFp2onFkmsfU6p6hyibjGSPlRyZTv3MrK30k+o5QmOy4EegGiNc@vger.kernel.org
X-Gm-Message-State: AB4q+uFj1YBmoO0i/SmhFdEehPOubZBBxqy+pVU9mJP0YnibHnSGPUOn
	TYowlfzwZZqvVUbDNztHzIp5EUgw3bBXNGYKc4pH7dtcndc7csVV/uJDStKBlfZ5/fFwi071uud
	ZHIyFP2kgw3IkC8M+BIAcNqZkRQcjCHg=
X-Received: by 2002:a17:907:7287:b0:c55:fb80:dbbc with SMTP id
 a640c23a62f3a-c599c20082amr65963066b.3.1797674131047; Sat, 19 Dec 2026
 01:55:31 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218164724.3543767-1-sashal@kernel.org> <20261218164724.3543767-2-sashal@kernel.org>
In-Reply-To: <20261218164724.3543767-2-sashal@kernel.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 19 Dec 2026 18:55:18 +0900
X-Gmail-Original-Message-ID: <CAKYAXd--Kq-TzMcGoK=3MMiF0E_QbeD6RaC=1F+jMEcWVAb+TQ@mail.gmail.com>
X-Gm-Features: Aa3M54pYjvnsbuZ9Rs8QIiD2kCw8iqVN9DVqgLTDBVanMFxBLUvBWeGHVk-7R8c
Message-ID: <CAKYAXd--Kq-TzMcGoK=3MMiF0E_QbeD6RaC=1F+jMEcWVAb+TQ@mail.gmail.com>
Subject: Re: [PATCH 2/3] ksmbd: take the connection thread's module reference
 before starting it
To: Sasha Levin <sashal@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Hyunchul Lee <hyc.lee@gmail.com>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 1:47=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
> A connection handler thread takes its reference on the ksmbd module
> with __module_get() from inside the new thread. The TCP and RDMA
> listeners keep accepting connections after rmmod has committed to the
> unload, until ksmbd_server_exit() stops them. A thread started for
> such a connection takes a reference that no longer keeps the module
> loaded, and the unload waits for it only until it has removed its
> connection from conn_list. The thread then still runs module code: it
> frees the connection's buffers and drops its reference, which can queue
> the release work on ksmbd_conn_wq after the unload has destroyed that
> workqueue, and it goes on in module text that the unload can free under
> it.
>
> Take the reference with try_module_get() before the thread is started,
> and drop the connection when that fails. A connection thread then
> always holds a reference that keeps the module loaded until the thread
> exits, and none is started once the unload has begun.
>
> Found while reviewing a fix for a report from slockdep.
>
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Applied it to #ksmbd-for-next.
Thanks!
