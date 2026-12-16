Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455877;
	b=GyO/b0DHFiuKmJTwpyfD+QybZgpDWOTtfBJlNkLfTXdkkfD2pMRUmyzEkhlqi8RaU3qY
	 QsIouxtUitJv4Nu9WMMW5/T09iLc9LJKyWufUNZk1ujBxh3dLiju9trQMl+oma1F3+0Bl
	 fHCN1wA/rb4PlGnqoWCrnlfR/b/LEG1kTcgIrL54MbIGc3ygVD6sjWMNoomeHIyRi9CzX
	 dziBtsPHUi9qzzFXpohNe0QPY3Azyfasl7c8rT5M3DUViyb2XkXtgX/27Lef/pCB0SA3U
	 7NHIQFA7Z7/8PnOroDL5oJ/W6f/UCudn/DD52T150JEmuIUcz9n0rJuD3g7ilfVGezA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455877;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G9soVrJeJA5a3ydeWUklTY4TniHRf+FwgxOZxetWu0k=;
	b=5VaI5NbGnWoeuES/9iYrvjiz5291AMLNlAUS4XMukIlEk5XG/WauR+tIIKZM5Y0LwPo6
	 XfIhUnHLSJi1ms0FVrxKR2Vre9f3rv0ekHo7egdpLP4sGZqG4ds2CoGl+8XPIvOhZ/EGj
	 v7zZigTeHqiaZGnSeL11J4ypWhDuTbPKg0rxVV0oqmK1VA8afcJbTf7BNk0lC+lS/zRrG
	 6Il6zY5KIbaJ19tKTK5sFNjCtSaiTt/78ej4tZLRyFHu/lJ1rTy2pzC+AcpC/H2WW6my0
	 5kUNf5jV8kZTui1039zsTtjbHRt4tko39JZssYEV9RF8yQUOA7YQaLQgGUu+umA8A4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaXdIdwf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C7E606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 21:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaXdIdwf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B8BE1F01562;
	Wed, 16 Dec 2026 21:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455877;
	bh=G9soVrJeJA5a3ydeWUklTY4TniHRf+FwgxOZxetWu0k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TaXdIdwfueafqaS3SfJ6QJhUDRy4n03InnYcaIGbqTptIPxz+7UizvoTlyu/X9QpN
	 Ev28k7+JI18EpQuYVLRzuX9S66fUbBYEAsSQ0gNBroYD/UE9uVEPrujoFvhEHb/V4/
	 sYOae1/Bd7ApbtYDb1v9VrEbF7FiZlSA4zmrGteqfxxBypwrKICBNo21aYV5BU+1py
	 o2gkG6qXjtwjRpv86s2Q0S46sB+kKSmX3Y5vMyFu0XLD5b6ykrifVnDbHMgNXt6Lim
	 Oce2xRKWQz7t70i5F/59lTEDw2EET/7AMhAKjEwpVxkI4akz/xfDPMbkY1e4GFTtdT
	 OUTEznMNWU3rg==
Message-ID: <sashiko-outbox-273926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 15/24] smb: client: let SMB Direct connections use
 the srcaddr= mount option
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <89037192001da0bd0348f6aada6a4b5b3751f888.1797453368.git.metze@samba.org>
References: <cover.1797453367.git.metze@samba.org>
 <89037192001da0bd0348f6aada6a4b5b3751f888.1797453368.git.metze@samba.org>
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
Date: Wed, 16 Dec 2026 21:17:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: client: pre-binding :: in _smbd_get_connection() drops
  IPv6 scope ID
--

commit f9a8e83510a2dede86f821bb2ec6a960ce9d6c1f
Author: Stefan Metzmacher <metze@samba.org>

smb: client: let SMB Direct connections use the srcaddr=3D mount option

This commit binds the SMB Direct socket to server->srcaddr in
_smbd_get_connection() before calling smbdirect_connect_sync() when the
srcaddr=3D mount option is specified.

> diff --git a/fs/smb/client/smbdirect.c b/fs/smb/client/smbdirect.c
> index 5ffbac935d88c..df49788d5d65f 100644
> --- a/fs/smb/client/smbdirect.c
> +++ b/fs/smb/client/smbdirect.c
> @@ -343,6 +343,21 @@ static struct smbd_connection *_smbd_get_connection(
> =20
>  	*sport =3D htons(port);
> =20
> +	/*
> +	 * Use the local address given with the srcaddr=3D mount option,
> +	 * like the TCP connect in bind_socket(). rdma_bind_addr() fails
> +	 * if it's not a local address (anymore).
> +	 */
> +	if (server->srcaddr.ss_family !=3D AF_UNSPEC) {
> +		ret =3D smbdirect_socket_bind(sc,
> +					    (struct sockaddr *)&server->srcaddr);
> +		if (ret) {
> +			log_rdma_event(ERR, "bind to %pISpsfc failed: %1pe\n",
> +				       &server->srcaddr, ERR_PTR(ret));
> +			goto bind_failed;
> +		}
> +	}
> +
>  	ret =3D smbdirect_connect_sync(sc, dstaddr);

[Severity: Medium]
Can pre-binding the IPv6 wildcard address (::) here drop the destination
sin6_scope_id for a link-local server address?

When mounting with rdma, srcaddr=3D::, and a scoped link-local destination
(fe80::...%scope_id), smbdirect_socket_bind() calls rdma_bind_addr(),
which moves the cm_id into RDMA_CM_ADDR_BOUND with
dev_addr.bound_dev_if left at 0 because :: is not link-local.

Later, rdma_resolve_addr() -> resolve_prepare_src() sees the cm_id is
already bound and skips cma_bind_addr(), the only place that copies a
link-local destination's sin6_scope_id into dev_addr.bound_dev_if.
addr6_resolve() then sets fl6.flowi6_oif solely from bound_dev_if.

On a multi-interface host, IPv6 route lookup then picks the first
fe80::/64 route instead of the requested interface, failing with
-ETIMEDOUT or -ENODEV or connecting on the wrong link.

Skipping smbdirect_socket_bind() for an unspecified srcaddr would avoid
this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797453367.gi=
t.metze@samba.org?part=3D15
