Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991918;
	b=Mp7DoilffvX6axogJtHa65yxj+1oJ0h6Owj+3Hbto3Q6iNv8S4rc0CIPfAoFniQ7yg82
	 2PoAsbSyDLmOAmS2ZdqYEi93jESr2D92RFvZkRdYZV0eRCqEIwQPvyTU4OodgQutgmabS
	 9U0b6OaexZ/ylzrBW/j909Zqc6/NJNiZwcR9EU7bIZlkoO9334JiTHQvipFoXRImyNg2T
	 eQ+7YlWPk3wujGXNvf5BmI+M2oKRZbsinbg2GnJeFx3pX+2qOG6dazTD2Hnil7EdLuB2B
	 BnjwG4xrv2vy3EGE/z1H/1ss3ITyqylenCj8EjEUDhAq4+ACmuTnOGKy1AeIuIlXJ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991918;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DGYjII2SfbRkAy3L0v80WspjeC9M590HNw2p5HUzVFQ=;
	b=RPmI1ig0QcoFzneEXB/koFXloWuV+FcRUQX+zNJ7UTe0hmTPlF8OiFNVwl46mJeE/B25
	 6UHbLLLQolizC5nPS7yqWz3T+CDpiU3ON0tZJrMUZDBBXauIInnGPLVlsiMSFKOQvdrlL
	 vnZrOml+pvXs10J/4OcaNy6FKKf+iYjt1P8iexT6kkQHQYYnI8H32pbuqiv4eFESai9ve
	 LGI2gJt7S5itemtt/GBPXKMnKEuxAdgcuSBXT8wnJERfi+voxOIwDNVQL9eV3QDX7B/l0
	 rFWM5kk9N672dLR5wrmGmI7jedUG4ShiZ2npXpi4r3ZB8tQLeZwO+BidsN0m8oKqlbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8mhGyuU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C34606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 02:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8mhGyuU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C5571F000D9;
	Wed, 23 Dec 2026 02:11:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991917;
	bh=DGYjII2SfbRkAy3L0v80WspjeC9M590HNw2p5HUzVFQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z8mhGyuU0KolVmWvv2X49m1AGbJCPyFiN04mpHcg1YGQuPvsVC8BnG9mVB7P2zoDP
	 sKPZ84YjOPmdsaSoAkUsiXXcwcjszJZ8QsOMWguxn4jRfp+p9kvVmEYUPqEZvuszCF
	 Sns3e4WHOEwgvKo6L6MEcEyCZCNNB730L39e2wt+aaY4ilhbsUjTOdx2fU1ksT6/fn
	 LemEOg8Xbya+dE6J5Q0kYAWDJ1aPaOrFzrsExsvVADyXDwDFx5qqU2qzafMd8P7y1K
	 xlwTuzaEU4PCp03FGO0cqdubXfbzi1NIwW7/GdfF8cClj7appjNZ9395W0c9ySDJZ5
	 4PpGhUEwFDXjA==
Message-ID: <sashiko-outbox-285255@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: charge RDMA writes for the data they transfer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223015851.18336-1-choam2426@78researchlab.com>
References: <20261223015851.18336-1-choam2426@78researchlab.com>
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
Date: Wed, 23 Dec 2026 02:11:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ksmbd: smb2_write_req_len() ignores Length on RDMA channel,
  bypassing credits
- [Medium] ksmbd: RDMA WRITE credit check exceeds MS-SMB2 3.3.5.2.5 and
  omits caveat
--

commit 1708daf46af7baafa73b28012602c6134bd47ee6
Author: Yonghun Shin <choam2426@78researchlab.com>

ksmbd: charge RDMA writes for the data they transfer

This patch changes smb2_write_req_len() to return RemainingBytes instead
of Length when an SMB2 write request specifies an RDMA channel, so that
smb2_validate_credit_charge() charges credits for the RDMA transfer size.

> diff --git a/fs/smb/server/smb2misc.c b/fs/smb/server/smb2misc.c
> index 4103a33e6f845..c96ae32e49b5c 100644
> --- a/fs/smb/server/smb2misc.c
> +++ b/fs/smb/server/smb2misc.c
> @@ -281,6 +281,15 @@ static inline int smb2_read_req_len(struct smb2_read=
_req *h)
> =20
>  static inline int smb2_write_req_len(struct smb2_write_req *h)
>  {
> +	/*
> +	 * An RDMA WRITE has Length =3D=3D 0 and the size of the data that the
> +	 * server will read from the client in RemainingBytes.
> +	 */
> +	if (h->Channel =3D=3D SMB2_CHANNEL_RDMA_V1 ||
> +	    h->Channel =3D=3D SMB2_CHANNEL_RDMA_V1_INVALIDATE ||
> +	    h->Channel =3D=3D SMB2_CHANNEL_RDMA_TRANSFORM)
> +		return le32_to_cpu(h->RemainingBytes);
> +
>  	return le32_to_cpu(h->Length);
>  }

[Severity: High]
Can this allow a remote client over TCP to bypass multi-credit enforcement
for inline writes by setting an RDMA channel with RemainingBytes =3D=3D 0?

smb2_get_data_area_len() validates inline write payloads using DataOffset
and Length regardless of Channel.  A multi-megabyte inline write with
Channel =3D=3D SMB2_CHANNEL_RDMA_V1, RemainingBytes =3D=3D 0, and CreditCha=
rge =3D=3D 1
now passes smb2_validate_credit_charge() instead of failing.

On IPC$ shares, smb2_write() calls smb2_write_pipe() before checking
req->Channel or req->Length =3D=3D 0.  smb2_write_pipe() blocks on entry->l=
ock
in ksmbd_session_rpc_get() while an RPC call to ksmbd.mountd is in flight,
letting a client pin many multi-megabyte request buffers for one credit eac=
h.

Returning max_t(unsigned int, le32_to_cpu(h->RemainingBytes),
le32_to_cpu(h->Length)) for RDMA channels in smb2_write_req_len() and
rejecting non-SMB2_CHANNEL_NONE requests in smb2_write_pipe() would close
this regression.

[Severity: Medium]
Could charging CreditCharge against RemainingBytes break spec-compliant
non-Linux SMB Direct clients on RDMA writes larger than 64 KiB?

MS-SMB2 3.3.5.2.5 computes expected CreditCharge from the request's
variable-length payload rather than RemainingBytes, so a client (such as an
untested Windows client) that computes CreditCharge from Length and sends 1
will now get STATUS_INVALID_PARAMETER.

This protocol deviation and untested client risk are noted only below the
--- tear-off line and omitted from the permanent commit message, even though
the patch carries Cc: stable@vger.kernel.org.

The unbounded allocation happens because smb2_write_rdma() calls kvzalloc()
before ksmbd_conn_rdma_read() -> smbdirect_connection_rdma_xmit() calls
smbdirect_connection_wait_for_rw_credits().  Deferring that allocation until
RDMA R/W credits are acquired would bound memory without deviating from spe=
c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223015851.1833=
6-1-choam2426@78researchlab.com?part=3D1
