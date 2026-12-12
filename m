Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034291;
	b=fMzi0eMKYBXDs5Hp/A/SWuP4Gf+IneUia9hbHIxUZcrV0k3c9JoFdJ161EuxLYUWyxa+
	 wiIO3WWk95Zo/BFhyromYCkza+yy+TV1LDRfjTsoLoNCaq3ac7TBuGpa+OffcyvoVkbBY
	 xntUePKIW+NCz0pwF47+RGW6d6BHCRin/l3ZK4lcsh1tOCi5zJjfTBO8VdeHHLC8HU4kD
	 iDJUScIsKtrsPwOOm9ET0XgZ/RB9r1o7sVZf/LftdXgN+1aO047bMRX5S5XlevRbTSbky
	 WlG94NsQSrLhTIIP4SGpsG1BFk2QuabnWTyvc+7aoJwOTB/t8ZAerJ17GwXfd3Lcb3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034291;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=YNKdM+ZbyTkglONgLgnYEckFAVlK7f93Mg1pBL8Mdd0=;
	b=gYJJj6JbpXCwTSQ986APSJu+L3iXyFu+otoJqNpMH1ujh44WxbXJLzdLh8AcrQxKWWmo
	 Ua7OoSlSejgE1+MHt41h4/cb48+8Zd1rzizrCRaliGrsLulJDEsc9SkgkhHanfryk/DRR
	 Qv0aHGjF1R/WIj3m05CQ2vzKDY6HEDC+9wdsTTrMXSwAtllMJ5gHzC+y80dniUKrqOXnw
	 uz4sPZdUo6XhpmRu76XMSlqgn5aAB1iFsDJWPEVAbjhSvZIv6KJ+YL9mvi6FNvYPTBjoS
	 4cNAWCt2t9mQBnmJ7SvS5LMy+gw2fRs8whb/yqvwwoOxNmbY9355r+utKs5AaOIgbFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=2Q0y1tKR;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A956A606A331;
	Sat, 12 Dec 2026 00:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A956A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=2Q0y1tKR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=YNKdM+ZbyTkglONgLgnYEckFAVlK7f93Mg1pBL8Mdd0=; b=2Q0y1tKRbtmDIuCMgZ72JfUDSo
	rieKOdwcoAk0a3iHm5UQvQzzwL8iEyn06rkppi17AaxVmXFrpEZ15hNAo3jhGDAQ5vGyqLoK35NOz
	3uPqCBaQOS/0mXOVtT/Knry+/KbzI1c9dWzR4FAj8LDkbxPGHD8nevXHzRYtHDqVg2P49WMiX2ENB
	/sgMA/c/q7QfypVj6mMoIfGgKekgRlyLCAWSegpo3nNGVU/+/X0xG8NKXMZ2nyhurXglKaRh0ANIl
	XFM4D2qAJgkhUiQQjhudroTiIbJBVGUCtM/ezGidB0FcFn5I24wEdLEg7tpvrBVem4+5vt6Nn4KzO
	hn2Sbmmw==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcAi0-00000000IZ8-3j89;
	Fri, 11 Dec 2026 21:11:28 -0300
Message-ID: <9dbf43166b16960269c6eb69d0268d85@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Anh Nguyen Hoang via B4 Relay
 <devnull+anhnh.4work.gmail.com@kernel.org>, Namjae Jeon
 <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N
 <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, Bharath SM
 <bharathsm@microsoft.com>, Steve French <stfrench@microsoft.com>, Henrique
 Carvalho <henrique.carvalho@suse.com>, linux-cifs@vger.kernel.org,
 samba-technical@lists.samba.org, stable@vger.kernel.org, Anh Nguyen Hoang
 <anhnh.4work@gmail.com>
Subject: Re: [PATCH] smb: client: use the primary server's netns for
 secondary channels
In-Reply-To: <20261207-kbug-l1982-v1-1-146737074688@gmail.com>
References: <20261207-kbug-l1982-v1-1-146737074688@gmail.com>
Date: Fri, 11 Dec 2026 21:11:28 -0300
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
writes:

> From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
>
> cifs_get_tcp_session() takes the network namespace of a new connection
> from current, even when it adds a channel to an existing session.
> Channels are added from a cifsiod_wq worker at mount time, from
> smb2_reconnect() and from smb3_reconfigure(). So the extra channels of
> a multichannel mount made in a non-init netns fail to open:
>
>   CIFS: VFS: failed to open extra channel on iface:10.9.2.1 rc=-101
>
> or connect from the initial netns when it can reach the address.
>
> Use the namespace of the primary server when there is one.
> ...

Applied.
