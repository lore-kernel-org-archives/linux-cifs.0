Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964053;
	b=WdStQlljJzNhUk/PW3F21p1lrLkJoKdwpdF8EDMOpQkTpJtWjtigaRYnCNayVnLtnXUY
	 lhuHG3RzQDL8aIh69ngOtTUUUAKB9iZU37HOPtEVHZc3tIBR21zr4eH3RTwTZhbPrkyZe
	 g7jsQj0R0cZ4yjtvwZ2fbhUmcsHZIsp5HJ5mul0oiwfZsVcJJPROWAjy7zVxnvfU+pdsm
	 mGNKd+x+d7F/MNn5CMyo1wg4XCQRVfALvZZXd0ywg4VROC/DQLpczBAfo0fpIypURA3Yv
	 3Q6hgkkbcyDPUIRlxGTfaABzhVFqd73J794CeGGkp+N/kgspPYzTvrzBj2wsXXmnH7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964053;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=WMp1W61DlWNcLnz23d8n3yKdeTpLL0ESFPUjceC2jm0=;
	b=PUi/P+fd4lHbLDS48k4A0oxT87Ihqjg7EuSjTsG0GJuTVs9M8l3wcYCkF5k1l5MqP/6H
	 6FnlEEI4pGeuTVW+nJLoZf2eiAHuqLQsHsejeMQ+w6n8c4f5lo7AjoAFBCQ+FrZevR64n
	 uDzEPoIXEz/ustdrySGVo4g6tFVXE5ma7eVhY4bSu8a4R9tnA38D5joaObco7GmO6fe2H
	 QPY5Si//W0L8j7gRk9TFnigc1S42yukHYrIL2ENcucHY2+ABs0+26hefN8T2GOy+bg3AC
	 dsklKz3z+DQIPo2P4aSdthjyAHVJGfDT/2c1OpGh4AFyPAla1tSWwR0DRklX+Jh1eEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=KetHDqWq;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37BEC606A31C
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 14:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37BEC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=KetHDqWq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=WMp1W61DlWNcLnz23d8n3yKdeTpLL0ESFPUjceC2jm0=; b=KetHDqWqoEmcxQ//Uy2at3v1Gu
	0phYgENpBRAVLF6OgojI0tsN3TG6ZQMrxB1A9fzL4qaCHeuK3EDoUlsNlcdXt6JArzxAnn+Hijfop
	YjuIJ3IuIRcbUFio+K8eliehac2n+ScXbsMVoYLKzmGE+P8WogZyjnEth84dz+/8DPU2uZOUlDZT8
	ZkPlY2vTbS0VfufszET/YujCSHoN/PRNqu8KiaOSbYQ5A8SHA9ELKBLmwFPRWJ0E1DALuctEY7J3U
	EgTY4qzHXyn9GjC/iBUWqNzUkOv2LRJ1mnUYeqTOB5j7/ISrAMAvEDUfaivT2CMkBfZHFpjZ5ddq+
	FWoZlTJQ==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xXgI3-00000001D7M-0C2a;
	Sun, 29 Nov 2026 11:54:07 -0300
Message-ID: <c8e3e6252c24815c8e57aecf6abc8009@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Enzo Matsumiya <ematsumiya@suse.de>, linux-cifs@vger.kernel.org
Cc: linkinjeon@kernel.org, ronniesahlberg@gmail.com, sprasad@microsoft.com,
 tom@talpey.com, bharathsm@microsoft.com, Enzo Matsumiya
 <ematsumiya@suse.de>, Michael Brunner <michael.brunner@noel.gv.at>
Subject: Re: [PATCH] smb: client: fix -EACCES when creating read-only file
 without O_EXCL
In-Reply-To: <20261126173806.1051181-1-ematsumiya@suse.de>
References: <20261126173806.1051181-1-ematsumiya@suse.de>
Date: Sun, 29 Nov 2026 11:54:06 -0300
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
>
> Reproducer:
>   # mount.cifs -o ...,uid=1000 //srv/share /mnt
>
> As UID=1000:
>   $ (umask 0222; echo test > /mnt/file.txt)
>   -bash: /mnt/file.txt: Permission denied
>   $ ls -l /mnt
>   total 0
>   -r-xr-xr-x 1 enzo root 0 Nov 26 13:18 file.txt

Nice catch.

Please check sashiko's reviews.
