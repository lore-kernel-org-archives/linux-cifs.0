Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849481;
	b=sEoXGgd9H9yadKS75Wq0lhq4G394RS4c5CET7zO1cJNhcA2cgv1joXoi3BdG+kp7H1rk
	 OcJbVjcEle8Gu9Ft+xuyzCQ/4wb75RCgwep4fujPIfKMZDGrsO5CjHY2+rFhRz3KNFBli
	 uLlZ9pDKhr+l7IlzS2/S9iqmkpz6I+d87hHKC3biQGGbRuQi5wY96XAK06yGLHqpOwzJe
	 5P+w25Fcht9NBRAQIf2ruIuKHjnRBRWMTkKRVROurQEyXbupaj33VTlojXWbZy85BPAhi
	 e8rZLI4PMfV/mbY3C+3cOW15xdv7YZmnVo+wsV51uJ45ixAceAcY5t1px/GoxcSwtOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849481;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=IOSt6XsJHmHY3YTnbExHtdSEaz15JrKywEGV/lHDzTM=;
	b=cbDfafH8SY3UzuZ2Re0PYvo81b/V7S5tK/YyB+HayQJ/eh21IE1WztufLvv9aoOKL3Uh
	 kEJkiBpbhRRjOG2JfuDMWYCn0IWUeXV8hjozeTOa1cO7a8PR70NVGBUXTUhQ5vYF5BBES
	 q/jb38ddDx83b6SaA0P7m1a7xndNO5Fh3Z/0bUb3NNktPSTKvssaPXiubQd9CMjhVaB9L
	 sSpgBQHL7UmN9N8PCWpIQ5YNx4S65JDPNi4+AsAp1eR1wHXaN71lGmjmGfnVLPONqb0rm
	 /82kgO87J+yjYXe28l+/zU5yPbuRj9uOu2VBfDB8mHttMWvVZfVutX/YnJ7kDMCU7EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=fEmMO6Ev;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FA2606A31A;
	Wed,  9 Dec 2026 20:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36FA2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=fEmMO6Ev
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=IOSt6XsJHmHY3YTnbExHtdSEaz15JrKywEGV/lHDzTM=; b=fEmMO6Ev+if+KawQfovbFBYA2N
	3kJNdaV+7ZaUCxW20Xd7LPHkWvLxRo/0vkiGhGkTVpTrKK+HVI6D0v6EtQbhL5DpIastQHQJKLGnz
	crEN12FnHXs3L351AT9G3uKuYvyqow7AaPaZRGa7vvY+x0iQQ4EoligSs5fURePM84EIcYbHdmuWV
	6r26R+FeQcWfegr1k3DzDRHmVWvTNDSJMW0/98nxceGZaIZ+uUXwXYgys5hcFiXJLQbpcKygmzZOR
	f4pX+MtQHoYfizJ82v/KHTRp+Gzd1mg81++qa+53BaedqEyHVe2zgH9pXvmmc1KDPUCAxAXn1cKM8
	NPf8HdSQ==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xbOd3-000000005Bc-0eQ8;
	Wed, 09 Dec 2026 17:51:09 -0300
Message-ID: <7035825505d625368819e8238d6aa678@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Stefan Metzmacher <metze@samba.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N
 <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, Bharath SM
 <bharathsm@microsoft.com>, Eduard Zateev <hackerowskiy@gmail.com>,
 Aurelien Aptel <aaptel@nvidia.com>, linux-cifs@vger.kernel.org,
 samba-technical@lists.samba.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v4 0/14] smb: client: don't sleep through reconnects and
 umount
In-Reply-To: <bc0442a9-b9f5-432f-ad5f-6145ad2280de@samba.org>
References: <cover.1796819475.git.metze@samba.org>
 <bc0442a9-b9f5-432f-ad5f-6145ad2280de@samba.org>
Date: Wed, 09 Dec 2026 17:51:08 -0300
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

Hi metze,

Stefan Metzmacher <metze@samba.org> writes:

> This series needs smbdirect_socket_set_status() from ksmbd-for-next
> and is based on the client fixes from cifs-fixes-7.4-rc6.
>
> ksmbd-for-next is still based on v7.4-rc4, so there's currently no
> public tree the series applies to completely: on ksmbd-for-next only
> patches 1-12 apply, patch 13 conflicts in SMB2_open() with
>
>    d07b26fe7c1c ("smb: client: fix -EACCES when creating read-only file without O_EXCL")
>
> That's also the reason Sashiko is not able to apply the patches,
> so there's no Sashiko review of this series yet.
>
> The following smbdirect series depend on the same combination, so
> having ksmbd-for-next on v7.4-rc6 would help for them as well.

I don't think you need any of that.  linux-next already has all the
commits you need for this series to work.

You probably want to use the 'base-commit: ...' tags to tell sashiko
where to apply your series on top and then perform the reviews.  AFAICT,
it should work.

Additionally, this series should go through #cifs-next with reviews from
Namjae on the smbdirect patches.
