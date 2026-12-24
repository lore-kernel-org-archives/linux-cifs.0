Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079504;
	b=WCeimgs4fSensMAvfKAUumb0ZstCYbfvRtDz4zrfkG91lqG85Auep8K8wZicYWwX5c+P
	 AoHm7lv8F6gnzEXUus55p9NoGUT0MUL5HeyHFlFoj9f+IhoqQMarDuKBOWjpc5SlZaS2w
	 FwQlFT4h4WHWthNdJ8QsF4VD9gAHCCDQH5joCXOKBnlHxXMKZ3beb8/KEuY6VNFmfmvpT
	 aSi+QEpcjJAhcwu1zA8xzkV2jMDPmZrx9mMq35BBQSGm79L3fPKvqdondq21hzR2VNw4M
	 89gDTbbe1H/OddyB1/Sp7ckIuojDNhySrdNykJBWyONLk6Cst5xMOD0LcbwV7Ga6WvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079504;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=5wlquoCxr8vNOp20W5vdazWhh8PGy12/IjyRW9GpCX0=;
	b=omdvkUnvXw8AxaxEAFdjdPUj4jGHmCYqDtgCaijzPCZB2XIuE43UtumIEC3ojbi7zAv3
	 Yar1nxGxe6gS4hPlqGOTn+BNeTlAr3MuuRVMUgSHuUzmki7hIJt+Vzu4HRRys9cs4vxqw
	 HpXzHrCr+ASB5X3rxOezox+0fyzZQHPqOBcd858g2kEPo8H3IJB+L/cPxdOPnTRYeEayw
	 LZ5NPRhT9/TxZOm9PYD+OUCd0S2MfsaEFXk9+81/p3zTnu1R7UUBguNejHGHxk1/l7RAG
	 UdnqVD6htILNFrjVQ9vd/XNmi1nwzYciR4LjCh4lHNhirhLwBei4H/NnRiejd6q24rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNuxuQhL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5007A606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:31:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNuxuQhL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D46141F000E4
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:31:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079503;
	bh=5wlquoCxr8vNOp20W5vdazWhh8PGy12/IjyRW9GpCX0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DNuxuQhLw6QXMvAe1lCrgpKcmmKFeldL9yIJRJeSnF16h4bviMPJxlHm/mzeXeA/X
	 3aiog4K0j1jSLglYYAX08Y7BUkEQOsGsflyvGOtFRgd+g1LHeRrLYVepB9mFogoSjb
	 N1Jh/nAKcpfqwFXhVjYoTSD5+JeXm24EcoSf83a2O/jJcf7DVdoXC8zo27TPO6ZvCY
	 grVG2hF3rvembHuWxnhtZVULk4d1Jw1STGZNzBRcykr9Jm/1qOefFTvtmOtQcfXJhE
	 vJcmiOzAS141/Kp2rQrwn48E0nckfzHDbsI3cMKHgawKLrP0CyC9y4PSqprclGJtO/
	 4+yz/Cd3KTeRA==
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so3041219a12.2
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 18:31:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEezCL3KK7d5tMLEKz8M6+juctDm6OuL2/vOokQeksPHn66KvDNLiV/MBD1OupKY2OdgZbBQJJjrcLB@vger.kernel.org
X-Gm-Message-State: AB4q+uFA8oOn69fF36INmHN5hoT158jwkWzznAOUGZENRPgdmieU5bjS
	upEHFR6aaJRRwoD32lWz35GVDYfIHfCZ7bUkR97p6enG57jz1PCGyHXfdzsHQ7arKCcaFYtvvxA
	qQP8fYzAltDuZ6BmahiU0l5zFzz7U4ew=
X-Received: by 2002:a05:6402:501e:b0:6b7:a357:3761 with SMTP id
 4fb4d7f45d1cf-6d300084e82mr4571979a12.31.1798079502452; Wed, 23 Dec 2026
 18:31:42 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220160625.818529-1-chenxiaosong@chenxiaosong.com> <20261220160625.818529-3-chenxiaosong@chenxiaosong.com>
In-Reply-To: <20261220160625.818529-3-chenxiaosong@chenxiaosong.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 24 Dec 2026 11:31:29 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_Db5qaw1_EopX-Xqf0YmFZv6K=Z_PQw8BEEgGxFEwg1Q@mail.gmail.com>
X-Gm-Features: Aa3M54p4pCfNxmSI-aF80CMyukXZJRjE56uUoOQaoBEo52MAabd1aPJIr7Dw0bY
Message-ID: <CAKYAXd_Db5qaw1_EopX-Xqf0YmFZv6K=Z_PQw8BEEgGxFEwg1Q@mail.gmail.com>
Subject: Re: [PATCH 2/2] smb/client: resume cached directory scans without
 serializing readers
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: pc@manguebit.org, ronniesahlberg@gmail.com, sprasad@microsoft.com, 
	tom@talpey.com, bharathsm@microsoft.com, metze@samba.org, 
	linux-cifs@vger.kernel.org, ChenXiaoSong <chenxiaosong@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"

> @@ -928,6 +1000,9 @@ static void finished_cached_dirents_count(struct cached_dirents *cde,
>         if (ctx->pos != cde->pos)
>                 return;
>
> +       /* No more entries may be appended once readers see this list. */
> +       cde->file = NULL;
> +       index_cached_dirents(cfid);
__cifs_do_create() can invalidate the cache while
index_cached_dirents() builds the index. Then cde->is_valid = 1 can
mark the stale cache as valid again. The next readdir() can return the
old list without the newly created file.
Thanks for the patch.
