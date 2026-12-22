Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898117;
	b=JXumm/Jwi/jFoBw8VkCsxz86xPInFi+t+RlmwB9qmYWsCFZhffusehgK7Ez3qNAjIGfk
	 CCICAKbHwHglLQS9iK11Wf7DsUYM55kefuBL8Iu1HEDZI8Xe+L1StSwqVMbCAQyMqMUyE
	 RBj9mNYUiMt8WeIw3/NGfN8LU+mwQeLWrw11F9zeT/UWGHVCrtYC6x+n8bfIUZHGYZO2b
	 a4t2zSQZWdhmneWlY4hNrkzQOBSF3RaDi3x6l3oyrEkuiKWrhPRY3mQQ9dsCOXYjXZmfA
	 cY72S8qVQycp3YGKifBCOVp84FGj3qzPTO197wBLND65P50sBLCXbBsFJGliYR5Q7nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898117;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NGlhg38khgCPDWuuh5B5uhcxJncU0YcGtGvFypAtfHc=;
	b=ySaMYgO8FUFqsjDoBoyAYkGWqCmmbzGfx2bx0eqlx+Xyp9xVAPDKlgL7NPxGoYwkXMjT
	 1pPXhaY7ET2E41xz2+hJlRBI17mXb1ZDM9e0pB0uwQB1dmmCzEPzcYvZQKsVcLT8bRIlV
	 9pToyJ5E2rNB2eoJnlIGcdsyMAya57lfPsG8fltlm7i8ntmpuLUnf7odGisu/8IIC9vu7
	 g8Cpd4E2RIbeCtHQnGP+JvajMQ2ZHos6jaAvi8G/nWgbA+fBIcdQ751nZMub8fSCi48vL
	 Hl3XZjSFCRw+wwiFktqVRORNTcWu8x6ZLfi42CZNAk/JzKk63m7qZ+8t1xDfg9uZPEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifrqK4Wm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D809606A333;
	Tue, 22 Dec 2026 00:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifrqK4Wm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 144E51F000D9;
	Tue, 22 Dec 2026 00:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797898116;
	bh=NGlhg38khgCPDWuuh5B5uhcxJncU0YcGtGvFypAtfHc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ifrqK4WmzsYvWrZXQiXZQ2E6/pxqtm2Mc75TdDhO6h/nU6RQDGDh9Hy3xhf08p1Iv
	 QiHpg0Kgqn1Jbe2ADuAM6JUGBiSp5ODNF2UvAqxsOFJKwT6V8dSUJRqlJoO1/tnd4b
	 p1RgGxdL3+J7f6ujBQEGgt2KHAsNzMV2mHB6GEtU+SxKpXtB4Dmzv9+UwbnD8UnO0j
	 /hmB4LBvTtu/5Iab2CKjczmJiuJ07U1c4i6vpwr2DZoJLDK6J6dAFeXf4wodnolwM1
	 ihoM8/rBh9ue5/T+AxK9w6y/vvV/TpLAbNNN5BpIw0rqUm3Xv73c37z2RJ+WG9X2u6
	 V1zSK3JE28thQ==
Message-ID: <sashiko-outbox-283519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 08/15] smb: client: Clear idmap/SPNEGO caches when
 the last session is unloaded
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
In-Reply-To: <20261221000657.335245-9-jarkko@kernel.org>
References: <20261221000657.335245-1-jarkko@kernel.org>
 <20261221000657.335245-9-jarkko@kernel.org>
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
Date: Tue, 22 Dec 2026 00:08:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: client: missing key_type_in_use() guard in sesInfoFree()
--

commit e7407c7e48a39152c19ac1ba00481bc312a9651f
Author: Jarkko Sakkinen <jarkko@kernel.org>

smb: client: Clear idmap/SPNEGO caches when the last session is unloaded

This commit clears the CIFS idmap and SPNEGO key caches and flushes key
garbage collection via a workqueue when the last SMB session is freed on
modular unloadable builds, preventing cached keys from pinning the module.

> diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
> index e0110f2a8a1b7..4976b2e4c32bd 100644
> --- a/fs/smb/client/misc.c
> +++ b/fs/smb/client/misc.c

[ ... ]

> @@ -117,6 +150,21 @@ sesInfoFree(struct cifs_ses *buf_to_free)
>  		kref_put(&iface->refcount, release_iface);
>  	spin_unlock(&buf_to_free->iface_lock);
>  	kfree_sensitive(buf_to_free);
> +
> +	if (IS_MODULE(CONFIG_CIFS) && IS_ENABLED(CONFIG_MODULE_UNLOAD)) {
> +		key_drop_cached_request(&cifs_idmap_key_type);
> +		if (IS_ENABLED(CONFIG_CIFS_UPCALL))
> +			key_drop_cached_request(&cifs_spnego_key_type);
> +	}
> +
> +	if (atomic_dec_and_test(&sesInfoAllocCount) &&
> +	    IS_MODULE(CONFIG_CIFS) && IS_ENABLED(CONFIG_MODULE_UNLOAD)) {
> +		queue_work(system_dfl_long_wq, &cifs_cache_clear_work);
> +		if (!(current->flags &
> +		      (PF_WQ_WORKER | PF_MEMALLOC | PF_MEMALLOC_NOFS |
> +		       PF_MEMALLOC_NOIO)))
> +			flush_work(&cifs_cache_clear_work);
> +	}
>  }

[Severity: Low]
Should sesInfoFree() check key_type_in_use() for cifs_idmap_key_type and
cifs_spnego_key_type before queueing cifs_cache_clear_work?

Standard SMB mounts without cifsacl or Kerberos never allocate cifs.idmap
or cifs.spnego keys.  Without a key_type_in_use() check, every last-session
teardown still wakes a kworker, blocks in flush_work(), takes
cifs_session_mutex, and clears both empty keyrings.

Guarding queue_work() with key_type_in_use() (as nfs_idmap_delete() does in
commit "NFSv4: Clear idmap keyring cache when the last client unloads")
would skip this work when neither key type has any keys.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221000657.3352=
45-1-jarkko@kernel.org?part=3D8
