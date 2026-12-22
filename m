Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898119;
	b=vHcHYAt38o5ds7nLPTaIfMAEC6xfugq2pvOyW2Hvwgms+B4St4FVmsulFp0/X2B/EiST
	 ssXFoYA0q/OrlJD3ydUxPLjryZj+TL054a9pfU+rTG59pDB/lN0cA4N4GzWWBgyEXZ4mI
	 i/8wOK1BgRnuoxH9qTMPz5Qd6KXkxCYieBLLmGlzB//eeZPCTb8IyqhM8w+GQQKKMHezg
	 aelChXFRug0QOVyCAiRz69d/WgXQY5f7D+sc/MLHMx7DrzVtwr+tQbjL4I3etghLWOwpK
	 mtiZz8cR3UvWQTnHrBfr13AEQp3zTuyfxrcGXP+IVP/PspEVjim33bVb0/ifCCcqcXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898119;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6Z/NvMbAKwdEFE89K5oIf1zI7MwSpUlu+Wjd/flKIVk=;
	b=LGOv4t6pL424PxogZIowWPtqm7Hwot+Tuy8JxvdxGhZIl3OYI6fP6FRQI1LGawx1GlW3
	 f35bOdXuZNjpHllIcx77644GRkbiooPjfe2EhBExwENqr50JxJdB77UyuHvCbhTuRoXVO
	 J/msqQq595xP7HmdQIkemsnxwN7QpbxzNmELUT9QiyLF4zti7j9iwnVKP0WcXMV1giLFW
	 enTER9HK8E6wWTmNgixLu6Zx5HEQzuPWg3KBZASdcNrzPbfaz58tMGf9/qp+sHgUYtUnM
	 WxvxTzO1yhI3RtMF57ierdsMueQbpFsFIcfMSNfYnDiAF9baea//Uk0PT2ZnKhQicvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJiu8tdW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D15C606A333;
	Tue, 22 Dec 2026 00:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJiu8tdW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E4FD1F000D9;
	Tue, 22 Dec 2026 00:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797898119;
	bh=6Z/NvMbAKwdEFE89K5oIf1zI7MwSpUlu+Wjd/flKIVk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cJiu8tdWtq4gyz2F/RHDVHYa52dO0DXFfbv/HBgAyAk0eVaBss7l4AGBVlmnS8q5d
	 mVEsYHcp5AFXx98HQzon7QvJczM6bip6FqMw8NCV8+aV4xNE9bgj9Wmq+6FPqmX32u
	 gTTaph59fsxBSumrFgFejDsIQvBFg+JGODP8WmdYzUXzEvsRS0suZS4ny8rBYvs4U6
	 qqEWZJZmHGl19Hzisw04+3Tu6zFzq3ZnfcgUqdj0DGvdnLpDve4pYlkgdpQWDzAdvL
	 IP84CpXYYSc7nK34xOMdWPc+GVis5FEIVZMrgl4gF0ucCZEaNlsPsvtlm5vdazjGAO
	 cGrZ1HHEzG0Mw==
Message-ID: <sashiko-outbox-283520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 09/15] s390/cert_store: Start tracking subsystem
 keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>, keyrings@vger.kernel.org
Cc: linux-cifs@vger.kernel.org, linux-s390@vger.kernel.org, linux-security-module@vger.kernel.org, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Anna Schumaker" <anna@kernel.org>, "Benjamin
 Coddington" <bcodding@hammerspace.com>, "Bharath SM" <bharathsm@microsoft.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Christoph Hellwig" <hch@lst.de>, "David
 Howells" <dhowells@redhat.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Heiko Carstens" <hca@linux.ibm.com>, "Jakub
 Kicinski" <kuba@kernel.org>, "James Bottomley" <James.Bottomley@HansenPartnership.com>, "James
 Morris" <jmorris@namei.org>, "Jens Axboe" <axboe@kernel.dk>, "Jonathan
 Corbet" <corbet@lwn.net>, "Keith Busch" <kbusch@kernel.org>, "Marc Dionne" <marc.dionne@auristor.com>, "Mimi
 Zohar" <zohar@linux.ibm.com>, "Namjae Jeon" <linkinjeon@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Paul Moore" <paul@paul-moore.com>, "Paulo
 Alcantara" <pc@manguebit.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Ronnie
 Sahlberg" <ronniesahlberg@gmail.com>, "Sagi Grimberg" <sagi@grimberg.me>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Shuah Khan" <skhan@linuxfoundation.org>, "Shyam
 Prasad N" <sprasad@microsoft.com>, "Simon Horman" <horms@kernel.org>, "Sumit
 Garg" <sumit.garg@kernel.org>, "Sven Schnelle" <svens@linux.ibm.com>, "Tom
 Talpey" <tom@talpey.com>, "Trond Myklebust" <trondmy@kernel.org>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Willem de Bruijn" <willemb@google.com>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>
In-Reply-To: <20261221000657.335245-10-jarkko@kernel.org>
References: <20261221000657.335245-1-jarkko@kernel.org>
 <20261221000657.335245-10-jarkko@kernel.org>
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
Date: Tue, 22 Dec 2026 00:08:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390/cert_store: unused linux/rwsem.h header include
--

commit 71d17934fa8d5d7e332001912fe96a9430542945
Author: Jarkko Sakkinen <jarkko@kernel.org>

s390/cert_store: Start tracking subsystem keys

This commit registers key_type_cert_store_key once during init and
explicitly tracks cert_store keys and keyrings so refreshes can
invalidate and unlink them directly.  It also changes the uninitialized
status value to positive and uses READ_ONCE()/WRITE_ONCE() for status
accesses.

> diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
> index 6e518ff383228..bc12d415b0718 100644
> --- a/arch/s390/kernel/cert_store.c
> +++ b/arch/s390/kernel/cert_store.c
> @@ -17,6 +17,7 @@
>  #include <linux/key.h>
>  #include <linux/keyctl.h>
>  #include <linux/kobject.h>
> +#include <linux/list.h>
>  #include <linux/module.h>
>  #include <linux/rwsem.h>
>  #include <linux/seq_file.h>

[Severity: Low]
Can #include <linux/rwsem.h> be dropped now that invalidate_keyring_keys()
has been removed?  Nothing else in cert_store.c uses rwsem primitives.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221000657.3352=
45-1-jarkko@kernel.org?part=3D9
