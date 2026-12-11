Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019576;
	b=uUjgvYQ8B0oV72hPym/w2r017owAfSGhIdXZrkHceRknJtMOo7ySLAklYXBBsx/dT2TW
	 TlKL7r7TiChC85HP5U7BZrT5PKKkG8ZXlSSJ3Qin0T4sFeTHSn/vbkCZ4VHXp+1Gh0BMH
	 wJ8eJ2MURGLbwtyj8jNX2d0359C3hDebZ1h9cLln15C7ZB1jeNRRQBO3JuY+ud4IiSHuN
	 l5+T1nZv+OVifDjH9Si/1z7bUrv6coR3lBs5ZsgnWN9q+uivI67r8ahLeruxRktguePys
	 6exN2v2MeTOX1RsiQRahUlDXs+axpPqPb+pPYaJuRZfze4nBnCkWCgRSDM04FyrTK6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019576;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/oU7fO/3Fx710Gtt78L4PQLPyRnB+N+47+L5JD1hEbo=;
	b=p5YOiEF34atypaj+5DlT6rnnBydR6vHKSGeDYIcctyIk2e2mjbYmyJAR8uBNg4sdX2zW
	 Cje421Oc5QdbrRY28vg7qxe4JwCbBlxTeJrDPocH5i8J8D1xQmexEaKppmoANeQJefyjp
	 McDAz5r2AXWRpktREvhSTC2ASJivpsPu0qMqwQTFMg+dCADbqMdeZP3h0h+X3rV331Kns
	 BFiiWsD8+lYOeJ3qhGSQUuA89FgUZJ9fmJW9zqdxzdvxqPi7V22m4Z9JCNygwi+SCeBE4
	 +lyqZ5FKglShZ6gLROeJLg66nSn8+qFfvYEiSu69QU3eEvR+wM0X65/JS1CkO94XLXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxtbqLEr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0ABF606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 20:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxtbqLEr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79A651F01562;
	Fri, 11 Dec 2026 20:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019576;
	bh=/oU7fO/3Fx710Gtt78L4PQLPyRnB+N+47+L5JD1hEbo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RxtbqLErZLjDAIs7bo62jNouJR4O6HlvPcq04+HI/TE/H/qdmpswGx4RV0PSOhcsU
	 euF7xcOsdrcJCi/cFSqj0Wkjwdi5iajBo+22NUbqrcer8Ce6mWAs9xUh1wYO4Krvni
	 YT3m1Gl8lzW3T2C2+tyjJkzT5arFRQMXuy1Fsn0LnQ6Veivk29+6xoQYmlP1mKHCrh
	 d1eu+2KgOnyCRKVVIvRGkSKiDCXMfNPAcESwVZkuHEmz6FCA8tPrS+rtaRs5OzZs3H
	 AGOBG+tICUWIwtY+xStTXU/7gEq70r6t0v9ldkcpVaKUKUuX+LU2/5J4ims9mQuZ+3
	 YtZPYnvY2Holw==
Message-ID: <sashiko-outbox-264501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 18/19] smb: client: don't read from or reuse a failed
 socket
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <c0ede232f386e9b58833302c39f4e5ed7b262af1.1797017646.git.metze@samba.org>
References: <cover.1797017646.git.metze@samba.org>
 <c0ede232f386e9b58833302c39f4e5ed7b262af1.1797017646.git.metze@samba.org>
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
Date: Fri, 11 Dec 2026 20:06:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: client: generic_ip_connect() breaks noblockcnt RFC1001
  reconnection
--

commit 947cdeb382cc59b17bd92cb08bf7649bb2a21ca0
Author: Stefan Metzmacher <metze@samba.org>

smb: client: don't read from or reuse a failed socket

This commit makes cifs_readv_from_socket() reconnect when the transport is
missing and releases server->ssocket in generic_ip_connect() when
bind_socket() or ip_rfc1001_connect() fails.

> diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
> index 2c5e3be403975..3d764ccb37921 100644
> --- a/fs/smb/client/connect.c
> +++ b/fs/smb/client/connect.c

[ ... ]

> @@ -3831,8 +3843,19 @@ generic_ip_connect(struct TCP_Server_Info *server)
>  	    server->rfc1001_sessinit =3D=3D 1 ||
>  	    (server->rfc1001_sessinit =3D=3D -1 && sport =3D=3D htons(RFC1001_P=
ORT)))
>  		rc =3D ip_rfc1001_connect(server);
> +	if (rc < 0)
> +		goto release;
> =20
>  	return rc;
> +
> +release:
> +	/*
> +	 * Don't let the next attempt reuse a socket that is already bound
> +	 * or connected, bind_socket() or kernel_connect() would fail then.
> +	 */
> +	sock_release(server->ssocket);
> +	server->ssocket =3D NULL;
> +	return rc;
>  }

[Severity: Medium]
Can releasing server->ssocket after a failed ip_rfc1001_connect() break
reconnection for SMB rootfs (noblockcnt) mounts that use RFC1001 NetBIOS
sessions?

For rootfs mounts, cifs_get_tcp_session() sets both noblockcnt and
noblocksnd.  During reconnect (CifsNeedReconnect), generic_ip_connect()
turns -EINPROGRESS from the non-blocking kernel_connect() into 0 and
immediately calls ip_rfc1001_connect().

Because noblocksnd passes MSG_DONTWAIT while the TCP handshake is still
in progress, sock_sendmsg() returns -EAGAIN, and smb_send_kvec() bails
out with -ECONNRESET without retrying while tcpStatus is
CifsNeedReconnect.

Previously, keeping server->ssocket allowed the handshake to finish
during the reconnect delay so the next iteration reused the connected
socket.  Releasing server->ssocket here tears down the in-progress
connection on every attempt, trapping reconnection in an infinite loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797017646.gi=
t.metze@samba.org?part=3D18
