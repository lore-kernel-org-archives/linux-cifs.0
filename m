Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130829;
	b=topdBYaivVDFa7rri3plrQ7bJvU4r1xLSoD0rBHFp+VSSqia9VjwO/L8hwwl03kbZ45T
	 aGKdW/6Bzcuqa3auUvuNVaeJNQp8ang0q/mk1zcuDE4U0B/V6bPs9ZnQ3zEPki282XGWa
	 zb8LPkJG6Vvg4b9lAQGvObwmcuzMTCBHwgOdgQ6rTE81JFJPjfzZ7msW7DEzT54hHviVf
	 rESwG0F9XAHmLy8wsSmEZzS4GlTtTckvnglIotZ6jEHd68EfZZLCpgo5/tQn+mLheQkPU
	 I1vexwUb1m6qpbI8CJcMwYhHbcVyrmg2upJGGPbKmMH4bYjugrLDIbQ/Pg6ffS25SoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130829;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=3VlIJ+7dXLKznpfnvxiLbXFpRkl3efzjcTCgbhjUcZ0=;
	b=4znQ3fn+C7inN+p922Xpk5j03zCmygJRO7ez/u7+1a3CcoQ1biYQb16squaZOTQcyqf4
	 eki5RQZ+LFNTjWGvFmCWzb8PofQj4pgaIAgMDdjUk9HtjGWg7zsIOvuK528GQzhM8hNk+
	 wVsNd42dsitqhzPgApxpBRYfOE929EqsJO1lr5uc9oLDydnNI3vh/V1QuwFhXaw3yPDe7
	 w2gOToKrwrQJ3UIlMB4kD6vF/op3SM0PBYg21cJhH7ocyJA7QCOduKHWkAAlrr8BCFg6J
	 /JpvrkzGP9OanXton+mliMV0pnt1h1+mQ5bbiVv0dv33Itzq6fMIk8c+lahu6hJtvZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=Kc1zttRV;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A408A606A31A
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 13:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A408A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=Kc1zttRV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=3VlIJ+7dXLKznpfnvxiLbXFpRkl3efzjcTCgbhjUcZ0=; b=Kc1zttRVbetAEFCZv+xq1cGjh1
	2hmiU4ufHzCykxdUhw5hZl9JDJCI1ZZt+PEP9AZYuphjGV/g/bzeN1eST1P1v8r2FfoS7ioSdNO4N
	pPEdpyDp8mRVZDX5H/vI5EVq6MA+HN+qiSWI/F0FJHhvMKEjFGEDRmxx3bNeLkPkTGz0La4Y3eImX
	AeIJW16Ic5CTtkr3qPEQImBTjBUJfc93Ck6GQODQK4r0esKjCOIewPEwjUy/4QAaRjuw1SkcnUJnt
	bHnTbsW/JMcGSSiifRKzFwTdKJFOPiEtnSI/McKaBHm1EzsHxAHkso0MQXWCHtp5gqXHSEUt32zOC
	OmKD5rDg==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xYNg2-00000001O0Q-0HHS;
	Tue, 01 Dec 2026 10:13:46 -0300
Message-ID: <0c1941826c37ef4d7ceffd333ce7a031@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Enzo Matsumiya <ematsumiya@suse.de>, linux-cifs@vger.kernel.org
Cc: linkinjeon@kernel.org, ronniesahlberg@gmail.com, sprasad@microsoft.com,
 tom@talpey.com, bharathsm@microsoft.com, Enzo Matsumiya
 <ematsumiya@suse.de>, Michael Brunner <michael.brunner@noel.gv.at>
Subject: Re: [PATCH v2] smb: client: fix -EACCES when creating read-only
 file without O_EXCL
In-Reply-To: <20261130172327.1515288-1-ematsumiya@suse.de>
References: <20261130172327.1515288-1-ematsumiya@suse.de>
Date: Tue, 01 Dec 2026 10:13:45 -0300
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

Enzo Matsumiya <ematsumiya@suse.de> writes:

> Non-root users get -EACCES when trying to create a read-only file,
> without O_EXCL set.  An empty file still gets created on the server.
>
> Fix this by setting FMODE_CREATED based on server CreateAction response,
> not on open flags.
> ...

Applied.
