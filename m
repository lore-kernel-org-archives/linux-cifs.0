Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202892;
	b=kZks7iUWFZ1cKGoa+irJfSSkFZDgWvSe5QrDsTWnBItzKtpieb9rX3O0C7OKBB20fGKN
	 821b0nElpirQIS0M0gOxjZb1GvU/mqbbtrpPl18psRIdxXvRWTXjBSjebxeEDD0TWcbsW
	 IRQdLMsUDdwk/Ku+iwjMm6oljxhTaB++ha/6jhePvYDuyqA4elxbNcI4CmEyjaSKbqT1M
	 M/TCzJDVy05yAD0AxgQgLE+XXdCo6k0Apt2ixiMrGy9vZILY6Avhs0KWT0k6thSkYBTje
	 w6g9W6ZlXp+cqKzkkvqJBrwYqTt3I4dmsENsxVJwGC+IkmJMlDWJr+SMxzouzI79Yhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202892;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yuubbf+ihTRGdQEbRAESZ4st8TmOFYfGo9bVQjfrSI0=;
	b=3fwsQR0kSVSAh/TxwS7V0hBXcrK81bXUkIl8ZmuBLVP1PYcf3E4uSm6PgTGMM26N2BWJ
	 kVB6AgHTww1KDGtUi9nvDJ15b+N8Up4d20VNuXE0JJ2+C5HOnC2Z9PAXzP7poKhOOh7Ae
	 JfZm3Q+KG2kVf/ZxFY2ZXJV47GItAE143dc8yO3zZNvxdg/bqmC08/7lhGwzgQkbvXoev
	 ai3ynpE5qC6HEn8qGIiGTuxqKjOUszbKNoiQrddx4+M7bWT7wM1AkALc+j3TNsvwLDFK7
	 X5yD8fme2uNKwhVgBM68DfOAN1YNaT19pyL/d6PWvpMp/0CJuqmHUseADsFlWNEL0dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Myv+vAcw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C31606A32D;
	Sun, 13 Dec 2026 23:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Myv+vAcw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BB7E1F01562;
	Sun, 13 Dec 2026 23:01:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202892;
	bh=yuubbf+ihTRGdQEbRAESZ4st8TmOFYfGo9bVQjfrSI0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Myv+vAcwkqOUh0BFb2W/E/r7Q+PoMqiTFDAY/goWe9H4JCkP9bShb0ggDZTVwdRub
	 0D822J0+HYQqHSRemOUzsEarG3nXx/V4zykhX93Qys9wfirYohyCuqDYsLen0JSFvx
	 z27eyNNy+tSHOA8BS2XMDNCYcB6ZRaBbC5Mr8WfRMRNmO7hcNJAnMKVKC3Hqzi9+4W
	 D+l+aR7/RS4gFMGnJpEAEcP6hB4Q3hhZwtY/9QZHO6IW/i++L+/7ha8gGQntFm6+6I
	 O4OT6kR2LKeRRoMGxLzUNFKZUREjtVC34eC/WdQs3KeavTf5hEo1NsjpLYimrfkWSq
	 FAiH8y4XeGpHA==
Message-ID: <sashiko-outbox-267405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 11/14] platform/cznic: turris-signing-key: Flush key
 GC on key release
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
 Corbet" <corbet@lwn.net>, "Keith Busch" <kbusch@kernel.org>, "Marc Dionne" <marc.dionne@auristor.com>,
 =?utf-8?b?TWFyZWsgQmVow7pu?= <kabel@kernel.org>, "Mimi Zohar" <zohar@linux.ibm.com>, "Namjae
 Jeon" <linkinjeon@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Paulo Alcantara" <pc@manguebit.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Ronnie Sahlberg" <ronniesahlberg@gmail.com>, "Sagi
 Grimberg" <sagi@grimberg.me>, "Serge E. Hallyn" <serge@hallyn.com>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Shyam Prasad N" <sprasad@microsoft.com>, "Simon
 Horman" <horms@kernel.org>, "Sumit Garg" <sumit.garg@kernel.org>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Tom Talpey" <tom@talpey.com>, "Trond
 Myklebust" <trondmy@kernel.org>, "Vasily Gorbik" <gor@linux.ibm.com>, "Willem
 de Bruijn" <willemb@google.com>, "Chuck Lever" <cel@kernel.org>, "Jeff
 Layton" <jlayton@kernel.org>
In-Reply-To: <20261212225653.4053928-12-jarkko@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
 <20261212225653.4053928-12-jarkko@kernel.org>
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
Date: Sun, 13 Dec 2026 23:01:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] platform/cznic: key_gc_flush() bypassed under active refs on
  unbind
--

commit 83c358fb143caa3550e7c5885c89fecd888cc061
Author: Jarkko Sakkinen <jarkko@kernel.org>

platform/cznic: turris-signing-key: Flush key GC on key release

This commit flushes key garbage collection in turris_signing_key_release()
when the parent device unbinds, allocates the keyring before registering
the key type on module init, and revokes the keyring on module exit.

> diff --git a/drivers/platform/cznic/turris-signing-key.c b/drivers/platfo=
rm/cznic/turris-signing-key.c
> index 3827178565e2b..fc06a44f96f3a 100644
> --- a/drivers/platform/cznic/turris-signing-key.c
> +++ b/drivers/platform/cznic/turris-signing-key.c
> @@ -129,6 +129,7 @@ static void turris_signing_key_release(void *key)
>  {
>  	key_unlink(turris_signing_keyring, key);
>  	key_put(key);
> +	key_gc_flush(&turris_signing_key_type);
>  }

[Severity: Medium]
Can key_gc_flush() return early without reaping the key when a concurrent
keyctl syscall still holds a reference to it?

In key_put(), key->type->gc_pending is only incremented when key->usage
drops to zero.  If a userspace task holds a key->usage reference across
unbind (for example during keyctl_pkey_sign()), key_gc_flush() sees
gc_pending =3D=3D 0 after rcu_barrier() and returns as a no-op:

CPU0                                CPU1
                                    lookup_user_key() (usage > 1)
turris_signing_key_release()
  key_unlink(...)
  key_put(key) (usage still > 0)
  key_gc_flush(&turris_signing_key_type)
    rcu_barrier()
    gc_pending =3D=3D 0 -> returns        <-- skips GC flush
                                    key_put(key) (usage -> 0)
                                      atomic_inc(&type->gc_pending)
                                      key_schedule_gc_work(false)

When the syscall later drops the final reference, key destruction and the
key-type module_put() fall back to asynchronous key_gc_work.  An immediate
rmmod of turris-signing-key after unbind can then still fail with
EWOULDBLOCK.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212225653.4053=
928-1-jarkko@kernel.org?part=3D11
