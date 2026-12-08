Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734057;
	b=z4ZUeljoi3ccPeDXUzPzKkbozrn7j8Wlz6wvgEMqBNB8ctTpv50NU1gdm8h2i7BweBaT
	 +4Lw/uVK2aj3MDCL3WHk3/VuTaNLjpS0U2gtmms4D2KiU9RnwPShO2HiKW8DcvaYJ+h0N
	 6xnC3X2XZCEVVNaIRFH9U0Q0v2+ItT4zm8MkCJhTJhPfHtmn7J5U3YDY6fWaJYYKEzkDq
	 dbIkh9BR2tDVpMJBXjWHaYPIqc/I45fIkVRW0AGiJRku7cLi99leuInzp9OCxHRkUptKZ
	 1aa9vtHT8Mxi+NmcdzLIy7onAtXjc7MPs63xIM5E+THX4m+iyvB/7MrLn2KMVJ7OJkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734057;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=v8KG9np5d+qJFn9Rr9YMFoJoWjnjdMuPfDVXaxt89u8=;
	b=rKyvyPWyFIZgkLIEyn+85iSq/xeMPLx1WCRMwjlGC3fBvV5XilFY3ikXeicUEni9qPGW
	 6DwnNHT/StDvNZxdsKcByhth9ji0ckiLGSn6rp/9Ji2ozU4ADdDbmisMDtypMBYkdki0r
	 VLCQvT2bvcTNvZIh7ZYEXnqFvJw1KO1uUxpfY4VIHMmfz7of+PwSlykqYS2VHj05uf1fS
	 GVNskTg1WpNzIYvaZHp77lR5fqmQmA7IeS7FUMvnuScVYtu+eOGXq0MwRwLM6q1D8KiXK
	 R1wiUoyketEFEI1szzdjPkFqdxQ2Oqr2jRRf3xkcQua9/1dTdbBGhYbYTXgK5rPszCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=f73OX4hZ;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4728606A6B1;
	Tue,  8 Dec 2026 12:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4728606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=f73OX4hZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=From:Cc:To:Date:Message-ID;
	bh=v8KG9np5d+qJFn9Rr9YMFoJoWjnjdMuPfDVXaxt89u8=; b=f73OX4hZxSlNoA/R9f6whTE3Xg
	jRVdGEOfIVGh+hkyy1zvc8uknOZkz26029UymnK+4IBdJkz3conPE6+jL4+43qoNxH5kv1UtMr+x9
	X/oOWcN++gpB8wk4IePw3bhrJ9cvCyiRkuVpPnigXe10v1GvPerwPiV8euMC6SmasZQi2KY9j02rz
	QfQL4XXy6EegT3OG3t+UQeOxKukRGkLFEYc5P11fXrcB4UWjvmVyCSbKIN18KkYTprZrrXO+M6qPH
	PH2ihCk8FJUPzA+KfwrBfVnhKep7ZStEufOkB4by5jhzvAXmwfing4kT7ncnNKFawHw+tu9Lvnc8t
	BZzYSoBvaFUsZF1tVRv9ky+kv2ABARCnlRdrwZKHv9m9i558FIfARvgk7fR2lng9CrpZqNiO0BOlh
	PeI3ahE0FGfkqhq9rgskZoXENkdwGD3fYmzl2c5KTTECrZ8HvWXwOptvzzDE9165MijO9MfGFIMQn
	0byZ5xPOY6CrPDZz3H19R1wh;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xaubW-00000001JJQ-0sUE;
	Tue, 08 Dec 2026 12:47:34 +0000
Message-ID: <cec4cdd6-ded1-49ef-b22d-bd2fbce22683@samba.org>
Date: Tue, 8 Dec 2026 13:47:33 +0100
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] smb: smbdirect: don't use the iWarp port mapper
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-cifs@vger.kernel.org, Paulo Alcantara <pc@manguebit.org>,
 Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
 samba-technical@lists.samba.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Tom Talpey <tom@talpey.com>,
 Jason Gunthorpe <jgg@ziepe.ca>
References: <cover.1796244426.git.metze@samba.org>
 <CAKYAXd9DscctwO9nE-GrcNC8NOH40j9aieFY0dhcvG6SguYaAA@mail.gmail.com>
Content-Language: en-US
From: Stefan Metzmacher <metze@samba.org>
In-Reply-To: <CAKYAXd9DscctwO9nE-GrcNC8NOH40j9aieFY0dhcvG6SguYaAA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Jason, hi Leon,

Am 03.12.26 um 03:46 schrieb Namjae Jeon via samba-technical:
> On Thu, Dec 3, 2026 at 5:49 AM Stefan Metzmacher <metze@samba.org> wrote:
>>
>> Hi Paulo, hi Namjae, hi Jason, hi Leon,
>>
>>    - "RDMA/cma: introduce rdma_set_iwpm()" lets the upper layer decide
>>      whether the iWarp port mapper is used for an rdma_cm_id. If iwpmd
>>      is running, every listening and connecting iWarp cm_id gets its
>>      port mapped, and a connect asks the remote iwpmd for the mapped
>>      port of the remote listener. For kernel users with a well known
>>      port, like smbdirect with port 5445, that's more harmful than
>>      helpful: if the iwpmd state on both sides doesn't match the actual
>>      listeners, e.g. a listener created before iwpmd was started, the
>>      connection goes to a mapped port nobody listens on, while it works
>>      fine without iwpmd.
>>
>>    - smbdirect uses rdma_set_iwpm(false), so iWarp devices always listen
>>      on and connect to the requested port 5445.
>>
>> Jason, Leon: the first patch is needed by the smbdirect change, so I'd
>> like to take it through the smb tree with your Ack, if that's fine
>> with you, like "RDMA/core: introduce rdma_restrict_node_type()" for
>> v7.0.
> Looks good to me.
> I’ll take this series through the ksmbd tree once they have acked the
> first patch.

Any chance to have a look soon in order to get this prepared before the
7.5 merge windows?

Thanks!
metze

