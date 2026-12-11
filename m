Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019561;
	b=G6NVu4RgOwj7pTroGKneZkJSWuxQCSrGF//4jn9wHjCGm23yNf8bIgbtxKq/o6bpvt3L
	 rgwfQO/oADqKfDy7NnqLr+rsCyCFQpQ/Grme0nZz4nZT+S548qLFBLE+80V3rg0fS9js4
	 DsqtXnKbM9EZsy7cDVa5YMAJ709yzzeG5dkWgJH+s6bprqOrZKgxsNsL8QdvL/vt87zU4
	 2p6yRajSBsteUL2XdP8JUjBPbOEjfOjn8tKiVF9SZQ4vrSFI3bGfDc4pgmayhfEjlSbyw
	 ZgFzfWpCjNo6VMi+eX3L75nAAZQn6+38u7F+qZSLVQwmdD4pPgwh8W0i28pvJDztBuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019561;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xdDcrCHUoJud0X2tfCe/v0+ie/E4pDolr4zceiMgCAA=;
	b=1xOREbpD0FhFLGfMQJyc/BSedavSGdutQoG/1wTB8loo6Sv7upomb/oREUd6uCT7UhZ4
	 vmX2MFxY94zAhYazd5HRQF0g+mqBy2mGe9btEnaF2lWpmeMkDim0VP/yLSRsqVknz9qtV
	 dKltAMaqK7ja2PWGJrz6FtH8jIwyyO7jgV4/Q3Pgf3eh6cdVCnhMC1kALSp17ZcqA6BTX
	 Yb5a3JnRlE2VWDrCS7Bh1b93wLUZPcl5fzrl5X5y953fDK0XIj+935d33xjvUY9z82pBV
	 UdzmUxVsrBgJszueW45D3d4Sj4Rf33mrGhmKhTi0dvGdHJ1uHWMkMcIg+D7F5nzxWdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWqOTV5O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66954606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 20:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWqOTV5O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2CA11F01562;
	Fri, 11 Dec 2026 20:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019561;
	bh=xdDcrCHUoJud0X2tfCe/v0+ie/E4pDolr4zceiMgCAA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CWqOTV5O5h1HFAJsdCX/PbVBgTrn+otcaPL1h6Rt+BiWw7W0jdUytI3XChpvNBgSY
	 SPvinC/59aTfhL/DG8pcHEytbEciHmVu9vWbe0TKRnVY8dQop/PcEESqHg7VH4ljYw
	 0skiG4mzJDbh8HXi2/8EOBma/4BbgVLTy1+DhbsmWOJGCHWeph8zzRkFFx9YQLkzSj
	 VpZ1Pp1SpIR/lZXp5e4uT+ZzvhPo0cwssaX7w+7dItMSLvxx87NF6HMgm87jnkHftW
	 ps+/qwBgVmhZp9Ln1cUiWTZvYgTog7gOR9IO6VsZmMZb9yzUzmlKOzymBL60NvTEMz
	 t1palU5t6fl4w==
Message-ID: <sashiko-outbox-264500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 13/19] smb: client: soft mounts only wait until a
 reconnect attempt failed locally
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <170cd1dcc0d95e138411f39bb0589c586745fa6d.1797017646.git.metze@samba.org>
References: <cover.1797017646.git.metze@samba.org>
 <170cd1dcc0d95e138411f39bb0589c586745fa6d.1797017646.git.metze@samba.org>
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
Date: Fri, 11 Dec 2026 20:06:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: client: IPv6 link-local scope ID mismatch in
  cifs_server_route_missing()
--

commit 7d9083b16b4b84b043af9d59978536541bcfb05f
Author: Stefan Metzmacher <metze@samba.org>

smb: client: soft mounts only wait until a reconnect attempt failed locally

This commit counts reconnect attempts that fail due to local errors and wak=
es
up waiters in cifs_wait_for_server_reconnect() so soft mounts give up early
instead of waiting 10 seconds per target.  For ambiguous errnos such as
-EINVAL, it checks whether a usable route exists via
cifs_server_route_missing().

> diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
> index d5285e1155c38..c7451cce1d883 100644
> --- a/fs/smb/client/connect.c
> +++ b/fs/smb/client/connect.c

[ ... ]

> @@ -409,6 +411,234 @@ static void cifs_reconnect_wait_before_retry(struct=
 TCP_Server_Info *server)

[ ... ]

> +			/*
> +			 * The bind() to a link-local srcaddr binds the
> +			 * socket to the device of its scope id, which the
> +			 * connect then uses as output interface.
> +			 */
> +			if (ipv6_addr_type(&src6->sin6_addr) & IPV6_ADDR_LINKLOCAL) {
> +				fl6.flowi6_oif =3D src6->sin6_scope_id;
> +				bound_dev =3D true;
> +			}
> +
> +			/*
> +			 * Unlike the IPv4 lookup, the IPv6 one doesn't
> +			 * check whether the source address is still a
> +			 * local one, the bind() fails if it's gone, for
> +			 * a link-local one on the device of its scope id,
> +			 * unless net.ipv6.ip_nonlocal_bind allows it.
> +			 */
> +			if (!ipv6_addr_any(&src6->sin6_addr)) {
> +				bool nonlocal =3D
> +					READ_ONCE(net->ipv6.sysctl.ip_nonlocal_bind);
> +
> +				rcu_read_lock();
> +				if (fl6.flowi6_oif)
> +					dev =3D dev_get_by_index_rcu(net,
> +								   fl6.flowi6_oif);
> +				missing =3D (fl6.flowi6_oif && !dev) ||
> +					  (!nonlocal &&
> +					   !ipv6_chk_addr(net, &src6->sin6_addr,
> +							  dev, 0));
> +				rcu_read_unlock();
> +				if (missing)
> +					return true;
> +			}
> +			fl6.saddr =3D src6->sin6_addr;
> +		}
> +		/* a scope id of the destination overrides the bound device */
> +		if ((ipv6_addr_type(&dst6->sin6_addr) & IPV6_ADDR_LINKLOCAL) &&
> +		    dst6->sin6_scope_id)
> +			fl6.flowi6_oif =3D dst6->sin6_scope_id;
> +
> +		/*
> +		 * Without a socket, only a socket bound to a device makes
> +		 * the lookup use its output interface strictly, so ask for
> +		 * that explicitly.
> +		 */
> +		if (bound_dev) {
> +			bool missing;
> +
> +			dst_entry =3D ip6_route_output_flags(net, NULL, &fl6,
> +							   RT6_LOOKUP_F_IFACE);
> +			missing =3D dst_entry->error !=3D 0;
> +			dst_release(dst_entry);
> +			return missing;
> +		}
> +
> +		dst_entry =3D ip6_dst_lookup_flow(net, NULL, &fl6, NULL);

[Severity: Medium]
Can cifs_server_route_missing() misclassify IPv6 link-local -EINVAL failures
as having a usable route when scope IDs are missing or conflicting?

When dst6 is link-local with sin6_scope_id =3D=3D 0 (e.g. after
parse_server_interfaces() zeroes it) and fl6.flowi6_oif is 0,
tcp_v6_connect() returns -EINVAL, while ip6_dst_lookup_flow() with
fl6.flowi6_oif =3D=3D 0 matches any up interface's fe80::/64 route.

Similarly, when src6 is link-local with sin6_scope_id =3D=3D 0, __inet6_bin=
d()
returns -EINVAL, but leaving fl6.flowi6_oif =3D=3D 0 lets ipv6_chk_addr() a=
nd
ip6_route_output_flags() ignore RT6_LOOKUP_F_IFACE and match on any
interface.

When both src6 and dst6 are link-local with conflicting scope IDs,
tcp_v6_connect() returns -EINVAL via sk_dev_equal_l3scope() rather than
letting dst6->sin6_scope_id override the bound device, whereas overwriting
fl6.flowi6_oif allows the route lookup to succeed on the destination device.

Because cifs_reconnect_error_is_local() delegates -EINVAL here, soft mounts
still wait the full 10 seconds per target instead of failing fast.  Returni=
ng
true for a link-local src6 or dst6 without an interface, or for conflicting
scope IDs, would match __inet6_bind() and tcp_v6_connect().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797017646.gi=
t.metze@samba.org?part=3D13
