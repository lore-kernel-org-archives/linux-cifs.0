Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997913;
	b=j+6+2+OzMIdMZXFyh1eUuCslBYP3MNTvmfzfJiDTG3N78lMgJQKtM5ef3IBXMIwzTjtq
	 4s+HFi8Ru7VJuM/5UpLrBr91wJ/JrUnoAfI/8ZNFcAI+bhDklKh9JiQ/GfHlU/uQQq7ht
	 2iG+u5WzuskeH9rIfD6xkzogzpHNpmowDUiSpW+qcd82TLSxYXDh+D5Oe1OLJHCa6TzN5
	 MiROO6GQt2erlSTHArOuc5i1OszBfRfKWbcrqpkq2hW9R+LqOibHzEII+tM69pJ3e6haM
	 yRSzUuel5ATzV+klK97XJGs8UXFnyrx8BloHUwHvzN/k+aHVR6lcP5wKYFPW2gFWQXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997913;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w2TISi9zAzeevFQ1VylnFu1RgjXtzRdgUWBplEPNQRg=;
	b=NihkpyNIwieIs5JnLB7zRxe7QKPMKEVNGWY7cwWJuqd5UQhW5c6bJjAc4UQWmSoEjy9p
	 wkTq3PfUXZUqOpQSO8ae6UU3Ljr2gpzju8A55t4DnMfBxOGl/Bh0uFOV4l0TrgTxZzmKJ
	 Ycq8BvJHX8wLfzh5Uk95Sg5XKINhTy2DbAtfz6QAOKa9jTl8xxd4MhgVtzOPa5r7vp0qd
	 tRcXrxaI06team49Qrwmr4pYSgjrcw5GSIwYL7ZBX5Wf+zTJBvzRl7Fj58a+rUYVPZqLs
	 myL6FgQSGAb7AKeE+kLlzP6y0Bu9jWYvEbEDmJjRY8clVzVJtknczFtjJLgc+6cnDFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8wlUxZ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A7CE606A31D
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 14:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8wlUxZ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EB751F0092B;
	Fri, 11 Dec 2026 14:05:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997912;
	bh=w2TISi9zAzeevFQ1VylnFu1RgjXtzRdgUWBplEPNQRg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=N8wlUxZ8clRSNbmQKzF5rmgFc2zRvDQMwfWVbqhz7YhakscEcfvdDcHIksGV1FW5Y
	 piiXfmdmjonR8lapwYVpHpBcWWwNcejjXsFtKjrp7bhuRw5bwd1LhazIiQHuBVysPr
	 kOlRJ6Aha4WE2BAddUo9lOTUkQqyt934cp5hCA0td2OAjXcO8m/8rsCq5Y5cIfmO1j
	 IlKx2KyCg6Qlg9BprzLp8eQ8pZ6+gmwF0SZX9DYr5dspf7tUiLTEKrNQg+CqSaT4HP
	 +7KVVmiiVktFqfU+dpnRRt01jSQnwt20tHVJLxdVVnT7OslSni2eJawWaDTVzLTVOy
	 p4MWkLcvRznhA==
Message-ID: <sashiko-outbox-263607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 13/18] smb: client: soft mounts only wait until a
 reconnect attempt failed locally
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <34b055e73b009190a47eead562675f3ce0365586.1796995435.git.metze@samba.org>
References: <cover.1796995434.git.metze@samba.org>
 <34b055e73b009190a47eead562675f3ce0365586.1796995435.git.metze@samba.org>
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
Date: Fri, 11 Dec 2026 14:05:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: client: cifs_reconnect_error_is_local() misses -EINVAL from
  __inet6_bind()
--

commit 3e792ba9bba1692fe8bd95750d6c243740af00d4
Author: Stefan Metzmacher <metze@samba.org>

smb: client: soft mounts only wait until a reconnect attempt failed locally

This commit counts reconnect attempts that fail due to local errors in
server->reconnect_local_failures and wakes server->response_q so that
requests on soft mounts stop waiting instead of blocking for the full
reconnect timeout.

> diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
> index efbd67fbb59a3..2604402e6e237 100644
> --- a/fs/smb/client/connect.c
> +++ b/fs/smb/client/connect.c

[ ... ]

> +static bool cifs_reconnect_error_is_local(struct TCP_Server_Info *server,
> +					  int rc)
> +{
> +	switch (rc) {
> +	case -ENETDOWN:
> +	case -ENODEV:
> +		return true;
> +	case -EAFNOSUPPORT:
> +		/*
> +		 * E.g. IPv6 is disabled and the server's name resolves to
> +		 * an IPv6 address after a DNS change.
> +		 */
> +		return true;
> +	case -EPERM:
> +		/*
> +		 * A cgroup BPF program for connect or bind denied it, ICMP
> +		 * errors never map to -EPERM.
> +		 */
> +		return true;
> +	case -EADDRNOTAVAIL:
> +	case -ENETUNREACH:
> +	case -EHOSTUNREACH:
> +	case -EACCES:
> +		/*
> +		 * These also come from ICMP errors of a router on the
> +		 * way, or -EHOSTUNREACH if the server doesn't answer
> +		 * ARP or neighbour discovery, e.g. while it restarts,
> +		 * and -EADDRNOTAVAIL if no local port is free. They are
> +		 * only local if there is no usable route to the server
> +		 * here, e.g. as the source address is gone.
> +		 */
> +		return cifs_server_route_missing(server);
> +	}
> +
> +	return false;
> +}

[Severity: Low]
Should cifs_reconnect_error_is_local() also handle -EINVAL?

When both dstaddr and srcaddr are IPv4-mapped IPv6 addresses and
net.ipv6.bindv6only is enabled, generic_ip_connect() -> bind_socket() ->
__inet6_bind() fails with -EINVAL before kernel_connect() is reached.

Because -EINVAL is not matched here, the bindv6only check in
cifs_server_route_missing() is bypassed and soft-mount requests fall back
to waiting the full 10-second reconnect timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796995434.gi=
t.metze@samba.org?part=3D13
