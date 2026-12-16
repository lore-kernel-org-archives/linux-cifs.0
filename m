Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455301;
	b=A55jn8bJP+EdcqgEiTTQPjTmD5lLqrzxS31wu/QUtO5h6o+o09rwOzPS9GTiAO+RcL2I
	 h7OxOfQ7o/SRkIze0r4rOxpl3Q9Kpbu/n+UyfAqnsoQ1zRZq7kx9aMvpi7+MxDxkhDu3H
	 Dk6p3BjgOFBI9v1nHPM7+ghnlm4Yjz18VBvGM5XUgxGtO6R+0U0169J0mDciZEMwpFMCc
	 QOe8n1t+q4sEIk/7DEm3DYKgMTGZ3FHrTnkvJ9NY6BK4Qxy1xCiRvWOcSWmjEi6AHfhaR
	 k8kilTmvYI2CRwu5tGk8VRaLtn9WUm3GEMdneF7ys3PiWXVQKUMH7xZ24TPs6RpGNkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455301;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ww75dQeIEXPCtaLKUqQy8MZ7++ZtmDMELk2oByTA0N8=;
	b=e9u3hx0+gPIKPRHR4LnG+VqC0c/ukvgIlscXtVHnF+CV1aRT1TC17W7hgq4ZRhpEEhJT
	 wSLZZbYr/rPzlZ5gaWeXBewUluqPRu5kq2cGpgL+eBjhi3ECEP57LGoga4VIbPEvTx/6o
	 AmxYG7+yzW6WlulYgcwAyugKyTvmv8Kih0d3G1TUqw34mp/GJwxV2HUM8r/mlJTipv9XP
	 9N25rnFclZtu3G+SQjaiLkg1m90ID4U/61ENDyzDl8R37APH02duEkumkl1n+IIsxY56/
	 fnRPtoM7Ph4wPoOj7ZqwLKWq2FCa0E+Z4WLTxoPClnMXf7AVZbOFTxowkzIhuir/BCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=2Uy4sWIw;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B74606A6AC;
	Wed, 16 Dec 2026 21:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B74606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=2Uy4sWIw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Cc:To:From:Date:Message-ID;
	bh=ww75dQeIEXPCtaLKUqQy8MZ7++ZtmDMELk2oByTA0N8=; b=2Uy4sWIwgWVHB3upJBAzJQc2z1
	FDpLjKUbKciTQyme3y/0zHuxCPIxwE8Sbokc7XCf1B4mHW0Rdaf+USt7sWe39q7BQiaZwID2qWiPL
	gFGSBiE7IKwc0rhVejqRpsbT+STIc+T0WPCfZJNBWd5wqSVKaRDq5I3TdkPPROa2RsXo1BA2Ohf6B
	YDgI09zQ7cFm48voLcyK7hUM8vnp0E40rFK9xSbV2BR2GUWUuDNwLYdKerWFKM0S/4OEdBisQAg/K
	Pw1LI+2PZypgvWjshaTbdhpmUPyP2t7bRPM3VChLsL6tup1czBi7fOVbsDAcV0+8D9K2/koYOD3et
	DpTGWifEnBbJSb5nvEfxRZlQAZs/ryPhyucziHXXFYJazzJ1N87Oe1zbzcLhMJz9ANfDH/vJ58C65
	fzOzk2ytMKwK4vMuWKCrTbzEzkQn89payDx/mdnNmVIDUY5+JHIYLVHHC1nyrakszSfbQ//YlNpEG
	Ib5kL8VrqTjGrxVHPTR7oJ+X;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdwEU-00000003pqS-0aoU;
	Wed, 16 Dec 2026 21:08:18 +0000
Message-ID: <443f363d-05a3-43fd-b3dd-fa55425728cb@samba.org>
Date: Wed, 16 Dec 2026 22:08:17 +0100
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
From: Stefan Metzmacher <metze@samba.org>
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-cifs@vger.kernel.org, Paulo Alcantara <pc@manguebit.org>,
 linux-rdma@vger.kernel.org, samba-technical@lists.samba.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Tom Talpey <tom@talpey.com>, Namjae Jeon <linkinjeon@kernel.org>
References: <cover.1796244426.git.metze@samba.org>
 <CAKYAXd9DscctwO9nE-GrcNC8NOH40j9aieFY0dhcvG6SguYaAA@mail.gmail.com>
 <cec4cdd6-ded1-49ef-b22d-bd2fbce22683@samba.org>
Content-Language: en-US
In-Reply-To: <cec4cdd6-ded1-49ef-b22d-bd2fbce22683@samba.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Jason, hi Leon,

> Am 03.12.26 um 03:46 schrieb Namjae Jeon via samba-technical:
>> On Thu, Dec 3, 2026 at 5:49 AM Stefan Metzmacher <metze@samba.org> wrote:
>>>
>>> Hi Paulo, hi Namjae, hi Jason, hi Leon,
>>>
>>>    - "RDMA/cma: introduce rdma_set_iwpm()" lets the upper layer decide
>>>      whether the iWarp port mapper is used for an rdma_cm_id. If iwpmd
>>>      is running, every listening and connecting iWarp cm_id gets its
>>>      port mapped, and a connect asks the remote iwpmd for the mapped
>>>      port of the remote listener. For kernel users with a well known
>>>      port, like smbdirect with port 5445, that's more harmful than
>>>      helpful: if the iwpmd state on both sides doesn't match the actual
>>>      listeners, e.g. a listener created before iwpmd was started, the
>>>      connection goes to a mapped port nobody listens on, while it works
>>>      fine without iwpmd.
>>>
>>>    - smbdirect uses rdma_set_iwpm(false), so iWarp devices always listen
>>>      on and connect to the requested port 5445.
>>>
>>> Jason, Leon: the first patch is needed by the smbdirect change, so I'd
>>> like to take it through the smb tree with your Ack, if that's fine
>>> with you, like "RDMA/core: introduce rdma_restrict_node_type()" for
>>> v7.0.
>> Looks good to me.
>> I’ll take this series through the ksmbd tree once they have acked the
>> first patch.
> 
> Any chance to have a look soon in order to get this prepared before the
> 7.5 merge windows?

Any chance to ack this:

https://lore.kernel.org/linux-rdma/ceddd25102b96870e9546646bae8515166b60c14.1796244426.git.metze@samba.org/

Thanks!
metze

