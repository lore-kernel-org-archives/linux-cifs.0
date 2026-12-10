Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901150;
	b=MSy1NBA8eP5GMJbHLnL78wMHTmYCcVQMJ7L68fzwcQScka3b7PhuBSQfi3kR1xahJYyX
	 N8q9r16ZXdyMms5Tl+We7yaxuJrpoOXYuQhREwDmWMz3+xL3lRWateGtYX3hAFi2YJs/4
	 g7S8gf35RzFKGALlmc/KPZOxmXkqiA6BsVMENzfLwNU2zVJMuNX4BBDppKhTgDImbNcom
	 9NydQYPb7eVXxaz69wXH2qCx6ZUk2tlvPZkPD7DjrYWIx4RuPOn1soIqTodpxhsGzst+w
	 Y81d7W0PxiuAfpzQu4F+STkQfuuQ7/dtxGK9v8KVK5oyDYKGdojlonZpSigqbfNcFOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rVq083NB01jG3WAv5KIlf5OfqPLS7QKC4ogCezmB9/Q=;
	b=HdMVAfrqiVCxPovCSLwpFLud1gOfZHUiQFqkjaEYwjwyJPWld+o7jqLHOUi57q5l1s4k
	 Nk7g5BI/x/iSJMrQJ7nPTe0FfQM4KTlLQzsuODFWFGOGLz1KAWXShJjIlcPzn4ad1vPqE
	 MrU3SYwQiyN2UBkTp923OINEOyWhX0rieiu1AoKCHJQI/xtDmuECvginjNz4sxo+DajOx
	 Rm6LFEWhrSkbvwBEu6hlv/qS7ccj28a+qjuvc3Js7s9QM0P22SJGn9BQacifrl6hsQ5Va
	 EdYFJFg/pzKFGp7kV+MM3saDiWq7XQ5xUPmglML6EXkZ2FBsH8bJ/RerySN6zX9thaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pik+q1JJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B914F606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 11:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pik+q1JJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32A761F00A06;
	Thu, 10 Dec 2026 11:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901150;
	bh=rVq083NB01jG3WAv5KIlf5OfqPLS7QKC4ogCezmB9/Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Pik+q1JJd+0bKf8pPjErRKCNQ+jg54Uk4taXFoOtnCCm8K3eYe61N+TO4L9sRbm9+
	 Zt95xIQ2IPUCYa/lAPD3mw3cnsMD4E8g88Swoz/bvIX/R1Zjv/OHYFC7K4N/PmsYgR
	 2/4gTf8KpRRYcfGdhIAnvxxd+73DTP5WAiQ+vccrJUntQ34Q/FOlNp1cAG3r47zYhj
	 ewkuNGFOTgJZ1Q5ckv41NE+YFbNZYSwKnXK501YQsNqqQfj2GTQgi+oHcvxsNune1v
	 xDV2WF4wESzKWwe8cuR3yQRaFe0Zn2hKOJ+at7XYStAok76nq6VfGPrqLvdGujkQKT
	 iUCllcYh5p3Hg==
Message-ID: <sashiko-outbox-260886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 12/14] smb: client: soft mounts only wait until a
 reconnect attempt failed locally
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <0c980c0a35f973b6377699334a44d1febf5a0fd9.1796897634.git.metze@samba.org>
References: <cover.1796897634.git.metze@samba.org>
 <0c980c0a35f973b6377699334a44d1febf5a0fd9.1796897634.git.metze@samba.org>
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
Date: Thu, 10 Dec 2026 11:12:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] smb: client: cifs_server_route_missing() ignores
  net.ipv6.sysctl.bindv6only
- [Low] smb: client: cifs_server_route_missing() ignores
  net.ipv6.ip_nonlocal_bind
- [Low] smb: client: cifs_server_route_missing() ignores mismatched
  srcaddr family
--

commit a33693968a9f463bd68a778d9b3c2387c30e2586
Author: Stefan Metzmacher <metze@samba.org>

smb: client: soft mounts only wait until a reconnect attempt failed locally

This commit counts reconnect attempts that fail due to local errors in
server->reconnect_local_failures and wakes up server->response_q so that
requests on soft mounts stop waiting instead of timing out after 10 seconds.

> diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
> index c5fa675e6a11a..0c4391660fae5 100644
> --- a/fs/smb/client/connect.c
> +++ b/fs/smb/client/connect.c

[ ... ]

> @@ -409,6 +411,218 @@ static void cifs_reconnect_wait_before_retry(struct=
 TCP_Server_Info *server)

[ ... ]

> +static bool cifs_server_route_missing(struct TCP_Server_Info *server)
> +{
> +	struct net *net =3D cifs_net_ns(server);
> +	struct sockaddr_storage dst, src;
> +	struct sockaddr_in *dst4 =3D (struct sockaddr_in *)&dst;
> +	struct sockaddr_in *src4 =3D (struct sockaddr_in *)&src;
> +
> +	/* the interface query of a channel can change them */
> +	spin_lock(&server->srv_lock);
> +	memcpy(&dst, &server->dstaddr, sizeof(dst));
> +	memcpy(&src, &server->srcaddr, sizeof(src));
> +	spin_unlock(&server->srv_lock);
> +
> +	switch (dst.ss_family) {
> +	case AF_INET:
> +		return cifs_route4_missing(net, dst4->sin_addr.s_addr,
> +					   src.ss_family =3D=3D AF_INET ?
> +					   src4->sin_addr.s_addr : 0,
> +					   dst4->sin_port);

[Severity: Low]
Should cifs_server_route_missing() return true when src.ss_family is set
and does not match dst.ss_family?

For an AF_INET destination with an AF_INET6 srcaddr, this passes
saddr =3D 0 to cifs_route4_missing().  Similarly, for a native AF_INET6
destination with an AF_INET srcaddr, the src check is skipped and
ip6_dst_lookup_flow() runs unbound.

On a soft SMB Direct mount with a removed srcaddr whose reconnect resolves
to the opposite address family, _smbd_get_connection() calls
smbdirect_socket_bind() before smbdirect_connect_sync(), failing with
-EADDRNOTAVAIL before smbdirect_connect() can return -EAFNOSUPPORT.

If the host has any route in dst's family, cifs_server_route_missing()
returns false and requests wait up to 10 * server->nr_targets seconds
instead of failing after the reconnect attempt.

> +#if IS_ENABLED(CONFIG_IPV6)
> +	case AF_INET6: {
> +		struct sockaddr_in6 *dst6 =3D (struct sockaddr_in6 *)&dst;
> +		struct sockaddr_in6 *src6 =3D (struct sockaddr_in6 *)&src;
> +		struct flowi6 fl6 =3D {
> +			.flowi6_proto =3D IPPROTO_TCP,
> +			.daddr =3D dst6->sin6_addr,
> +			.fl6_dport =3D dst6->sin6_port,
> +		};
> +		struct dst_entry *dst_entry;
> +		bool bound_dev =3D false;
> +
> +		if (ipv6_addr_v4mapped(&dst6->sin6_addr)) {
> +			__be32 saddr =3D 0;
> +
> +			/*
> +			 * The bind() to a native IPv6 srcaddr sets
> +			 * ipv6only, so the connect to an IPv4-mapped
> +			 * address always fails.
> +			 */
> +			if (src.ss_family =3D=3D AF_INET6 &&
> +			    !ipv6_addr_any(&src6->sin6_addr) &&
> +			    !ipv6_addr_v4mapped(&src6->sin6_addr))
> +				return true;

[Severity: Low]
Does this miss READ_ONCE(net->ipv6.sysctl.bindv6only)?

inet6_create() initializes sk->sk_ipv6only from bindv6only, and
tcp_v6_connect() immediately fails with -ENETUNREACH for an IPv4-mapped
destination when ipv6_only_sock(sk) is set.

With bindv6only=3D1 and an unset srcaddr, this falls through to
cifs_route4_missing() and returns false when an IPv4 route exists, so soft
mounts wait the full 10 seconds instead of failing after the reconnect
attempt.

[ ... ]

> +			if (!ipv6_addr_any(&src6->sin6_addr)) {
> +				rcu_read_lock();
> +				if (fl6.flowi6_oif)
> +					dev =3D dev_get_by_index_rcu(net,
> +								   fl6.flowi6_oif);
> +				missing =3D (fl6.flowi6_oif && !dev) ||
> +					  !ipv6_chk_addr(net, &src6->sin6_addr,
> +							 dev, 0);
> +				rcu_read_unlock();
> +				if (missing)
> +					return true;
> +			}

[Severity: Low]
Can this misclassify transient remote errors as local when
net.ipv6.ip_nonlocal_bind is enabled?

inet6_bind_sk() skips ipv6_chk_addr() when ipv6_can_nonlocal_bind() is
true, so bind_socket() succeeds for a non-local IPv6 srcaddr.

If a reconnect then fails with a transient -EHOSTUNREACH (for example
while the server restarts), this unconditional ipv6_chk_addr() returns
true, causing requests on soft mounts to fail after about 3 seconds
instead of waiting up to 10 seconds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796897634.gi=
t.metze@samba.org?part=3D12
