Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384508;
	b=3xEM0kKSrwOBCtlgj7lTC+dV4dMOdpti6k7KECF14wjdkE6NFK8aL+0tKF12nOT76E1T
	 D4L4U0Uk+4wNYov9bFhT/eqNtQzCgSuKDM99B3NtM6jLtdct98vuwF9sKs/C9xUycjlvG
	 GojqOYW4M8vKsKYT0l6YGnLgFu2dIxCjIIvWn2LdlXe4Jz3r27Ifro42myS7tgpPOdSV5
	 dxt5RuNCrfNupbFa0ufPMNJFovRrFA8AMrejr2sJs3KgxdAfGwfLFIgUGWbitZ4/jU//8
	 jQe1zf7OY/KsQ5q/iSZeUNRMcyNdvTakbLnfipCgRaIcwEU1fCEqvOa1HpxdA+dLBgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384508;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vrKs4PF0AwSVa3VWm5cyUpPnTQCba5SIMPXhJik7LM8=;
	b=T42Y7E/Ri+aKS1jZK/k4HUEhDg5zddRi7HLlHsqbPe9Y31Q+TLADDavPn7gMHzjpL0iC
	 N1UoJix0pGVxhuiz2ntuxhmkbNJh5R3xqqwk4n3hFwIUVeFUdS6gbz0g5NYfJMPabAv7c
	 nRUQX7v/9X/O5s2rZU8apaBbpbAoqHesqLdNVBAwadmJr469f6VngsEUhQ83ghrClw65z
	 Qe2kqMR+fnzyVSeHPkYHGKI9tQ+1d76WFnCLcJMtiGS/MxO2poVhgHGrjmx/r5KvMkOpl
	 FPkdtZy7ujS76G5u866KnJaTBt41GLyXvYIwYrtf0nLBgJiP3K3a3spGfksLAbstJrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SotaWWjb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F43606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 15:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SotaWWjb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC23A1F000D9;
	Sun, 27 Dec 2026 15:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384507;
	bh=vrKs4PF0AwSVa3VWm5cyUpPnTQCba5SIMPXhJik7LM8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SotaWWjbIig1baxrgUDnNYkxs12wFPnqziGR2jWJJVEdE2/MiBciLO7OpUIReCmg4
	 h/O7DTP7Q/OJDAVMey2Ea3rllM1wa7C9kF2lClS4i+bcZWnTdI3dmNC9s+UDZ3HyXI
	 ggUFUCeIgETfpwJW2oPidZ7r/Rzg/8kvI6OEQKGQv//9GcnPrr0KWTcTVlAc2dk9Tk
	 5+bcqmuKD0Oxwkq8ijpkHShlj8SyrM2CB7NNcbUoB3QGNGtrVf5y8vML7mUIkHee9n
	 colWhU/3jCGdCm5qK7icSibWXd9gb/p4VGq3zTd4XvL9R3LXk42K1ry++q5EKCQG3U
	 hDpse2zpQGOVA==
Message-ID: <sashiko-outbox-289635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] smb: smbdirect: size send queues for RDMA I/O
 without MRs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261227145653.4382-1-linkinjeon@kernel.org>
References: <20261227145653.4382-1-linkinjeon@kernel.org>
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
Date: Sun, 27 Dec 2026 15:15:07 +0000

> From: Stefan Metzmacher <metze@samba.org>
>=20
> The send queue can fill up even when we have enough RDMA credits. One
> credit can cover more pages than fit in one WR. If ib_post_send() fails
> after posting some WRs, the error path can free buffers still in use.
>=20
> Size the send queue and CQ for RDMA I/O without MRs. Round up the WR count
> per credit since descriptors cannot share WRs.
>=20
> Allow max_send_wr to reach the device limit since it already includes
> one WR for ib_drain_qp().
>=20
> Reported-by: OpenSec Intelligence <security@opensec.in>
> Fixes: 0bd73ae09ba1 ("smb: server: allocate enough space for RW WRs and i=
b_drain_qp()")
> Cc: stable@vger.kernel.org
> Cc: Namjae Jeon <linkinjeon@kernel.org>
> Cc: Namjae Jeon <linkinjeon@samba.org>
> Cc: Paulo Alcantara <pc@manguebit.org>
> Cc: Tom Talpey <tom@talpey.com>
> Cc: Hyunchul Lee <hyc.lee@gmail.com>
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: linux-cifs@vger.kernel.org
> Cc: samba-technical@lists.samba.org
> Signed-off-by: Stefan Metzmacher <metze@samba.org>
> Co-developed-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227145653.4382=
-1-linkinjeon@kernel.org?part=3D1
