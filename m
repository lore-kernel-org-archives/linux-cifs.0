Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345585;
	b=mUAdoAS96oBKVsgvAVhRY2swPPVlCyweLDTKSF1VKApTMUJ7xPYldwkATLo03YdbviDm
	 lag9W4jTiIhlizatqIDHheG/3WwOux0Z3ZFlugHdS1whkMymRv2/pCna1cHIwoxxD12er
	 hQq+jGSMx6d/7AtNuFIW8DnrGlf0cNKRXfLpqbUyvsjAr8k4HfHo+0MzogfBO8Atd8M5O
	 T5exaKI7YwO8D9wDi9OtZhIfy5TkLJLddXpoQprWkt3VbJfriI+wAvd6pLIELqNxxQ10U
	 OZTHuxhc45x2B0aj/oiI61GZ+vNCQRZRzrEjH3E2G9HiFAvSIiuvx49bl//giu7UBTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345585;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HO487m/HOoNSq+E2NSSPTy9MC6EC/l5jvCWrIF7XOPM=;
	b=SnqAkx+2007w8oZUryekNxD1S4yI0OKSIFWmfSKqERr65wJ14lDOvxIXwCNGH+m4AGGE
	 xa+gsVOaMoJH0KWmYJ2VHqJMQwfYhHZXQPNT1KEIjKVs6ZDeNcUaSDgHj0xSxFjQqv7JV
	 DkeJ7tnei5mbcSGt1vIc1LarR6eFWIGBNVDRWMYjPiZw4zuzdHH8Ef5VJ+zXA/iUoYmUW
	 d9LRyec7TGcF88KDwbiT22oVkMsqfOI1NmmqAUcWjVGfAeVFSERv0+o/leAKEq1Wdf+GD
	 EJvGNzES7/Gsiw7weplM4CbcUNGuofrs6m7vmlqBYTxqQsl7Kg6Ugq10cJUe70Qs1ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUIPd3TD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74BC606A33C
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 14:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUIPd3TD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E05D1F00936;
	Tue, 15 Dec 2026 14:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345585;
	bh=HO487m/HOoNSq+E2NSSPTy9MC6EC/l5jvCWrIF7XOPM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eUIPd3TDRk44GaPcFPjy3u4It7toeuzVGo19SUWZ8VBLozlMSyLvlLvQb6cYdRzTt
	 EfbhY3hT5CigMKNIaW9kD2TfEWI2AS8Wx6ZXLmQ6enNy7JOT0iRHscafIjwBR1Ceg3
	 wxCrGWU4sT4LIsZrfD7E4nndIbScYMsHTozfte35zswnQeVeDrcgdGabb3DDMbP1c6
	 rER/QKq1vaHhfA+PYYsTLzCc+z8WxOrdug7xFA4jbAuFSI2h4z81hJHzb2/seE7Kzl
	 y2wYjq5oRmvmdnCJAzdF+dXpTJbKA4vrLuHi9fhIX0IZr/E5uEclRTczbZV43vllcT
	 XWDwjneQkjJVA==
Message-ID: <sashiko-outbox-270842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] smb: server: enforce max_connections for SMB Direct
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261215142709.1841987-1-shawnq1@163.com>
References: <20261215142709.1841987-1-shawnq1@163.com>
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
Date: Tue, 15 Dec 2026 14:39:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] smb: server: unnecessary self-cmpxchg loop in
  ksmbd_conn_limit_acquire()
- [Low] smb: server: missing Fixes trailer for commit 0d0d4680db22
--

commit c15a9bccf55baa22beeb2406a6aea4467e7ec68d
Author: Shawn Shao <shawnq1@163.com>

> smb: server: enforce max_connections for SMB Direct
>
> ksmbd enforces the global max_connections limit in the TCP accept path, b=
ut
> the SMB Direct listener creates connections without reserving a slot. Thu=
s,
> independent RDMA connections can exceed the configured server limit.
>
> The shared admission helper must not increment the active count and then
> undo the increment when the limit is reached. During that rollback window=
, a
> concurrent connection can observe a temporary overcount and be rejected e=
ven
> after another connection has freed a slot.
>
> Reserve a slot with atomic_try_cmpxchg() only while the current count is
> below the configured limit. When the count appears full, compare-exchange=
 it
> against itself to confirm the value is still current; retry if a concurre=
nt
> disconnect changed it. Rejected attempts do not transiently consume a slo=
t.
>
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
This fixes SMB Direct bypassing max_connections and the transient overcount
in TCP connection admission.  Should this include:

  Fixes: 0d0d4680db22 ("ksmbd: add max connections parameter")

> diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
> index 9c54acf5e6b92..0b22a500e2f0a 100644
> --- a/fs/smb/server/connection.c
> +++ b/fs/smb/server/connection.c

[ ... ]

> @@ -277,6 +280,35 @@ void ksmbd_conn_free(struct ksmbd_conn *conn)
>  	ksmbd_conn_put(conn);
>  }
> =20
> +bool ksmbd_conn_limit_acquire(void)
> +{
> +	unsigned int limit =3D READ_ONCE(server_conf.max_connections);
> +	int active =3D atomic_read(&active_num_conn);
> +
> +	if (!limit) {
> +		atomic_inc(&active_num_conn);
> +		return true;
> +	}
> +
> +	/* Reject only if the count is still full at the cmpxchg. */
> +	for (;;) {
> +		if (active >=3D 0 && (unsigned int)active < limit &&
> +		    active < INT_MAX) {
> +			if (atomic_try_cmpxchg(&active_num_conn, &active,
> +					       active + 1))
> +				return true;
> +		} else if (atomic_try_cmpxchg(&active_num_conn, &active,
> +					     active)) {
> +			return false;
> +		}
> +	}
> +}

[Severity: Medium]
Why does the over-limit branch run atomic_try_cmpxchg(&active_num_conn,
&active, active) in a loop instead of returning false directly?

The active value from atomic_read() or a failed increment cmpxchg is already
a coherent observation, and returning false directly never transiently
consumes a slot.  A concurrent ksmbd_conn_limit_release() can still run
right after the self-cmpxchg succeeds.

Because atomic_try_cmpxchg() issues a write-exclusive atomic operation even
when old equals new, every rejected connection bounces the active_num_conn
cacheline across CPUs and contends with concurrent
ksmbd_conn_limit_release() calls.

Under continuous connect/disconnect churn at the limit across multiple
listeners, a thread can also spin indefinitely if a disconnect fails the
self-cmpxchg and another listener claims the freed slot before the retry.
Returning false directly makes over-limit rejection read-only and wait-free.

Also, atomic_read(&active_num_conn) runs before checking !limit, doing an
unused atomic load on the default unlimited path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215142709.1841=
987-1-shawnq1@163.com?part=3D1
