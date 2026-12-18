Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598638;
	b=vJ6H4v+mkq/v7cKrbPrAD8/vS7rt9melU9d6DJ540LgsHoq1kouNB2f9ILu3xrbTVral
	 Co+fjBWIAtJx2C1gUz29bE4A/V3XsoV0XRxzTYt2gBrOqp1EjIVljOfAnkTSnibVz4Qn7
	 LuzeWUEyzPFiGqRBQC5oNfXO0gLfPrw0Q2IY7jl6NzLi6odlRTI7w4TkpiVYIGDyDNMXN
	 SDNNrgKy1a5qMgooEdtiXLdtO4zJBtvgl3N4OjB0nP1nciFKMsr47Ge5bHJuVEcS+HXO0
	 huG6End7hC+kZKCgBHGj4tQOlnM15zjC2tKjsBOiT6e6f/9JPYFZLGz02FxBUVSUeBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598638;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yWI7sBHJYssWYJrJoCbA27sVbW6wk0lOdVum9o3vavY=;
	b=ay0eSl2soZRcZaZ7Cl+tdhC4/iqfxiDOpWKRqguRFki1CMK0VDdecbSSmVx3MrFk192q
	 W83G/AVUH4VpkQqh50Hl9yNAMKWuOwVaezK9X65kDu1HOVUC/Oy8Nw1d3NAeeMFD/3HeR
	 pbTF8usEsEjlmo6Njb7BQCkrlB7dXSF3Cf4hSLU68PRpXMYCShSNd2T2mgcgGJRN+piSd
	 Y6Mj97CEBoBWkz60VBe2S+GzlKtAoEjU7iQUar5XNVzIRQ409v6bjRCBEZ/0adhpR2Cyi
	 CoCXJB05MIpjjRYrAUPo66D3vHk/DALZKSJkM2aWR8kH0EOLCljBB2/bDAix7Hs/Jcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6CyXGRG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991A8606A697
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 12:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6CyXGRG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 267291F000D9;
	Fri, 18 Dec 2026 12:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598638;
	bh=yWI7sBHJYssWYJrJoCbA27sVbW6wk0lOdVum9o3vavY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j6CyXGRGENzwprYP305WzOWDrkfMx3IUH7fJC3k7FgG93mWG+r7Ql/rEjqNuX72rM
	 uDBOF2/BcDJdiblEQhRz/pNFRv3UPMZ3Ayw1DSj5+mig62MVf778jyLcRmZpilQgu1
	 4vpfCGdVfUUJs0K0lzKNy0lfUGJWU4HWJhpgnnjIWSzQNbKOovrqs+bC7u7yxBhlRQ
	 2kZ5bI+Cri0lp1q/jpZUfwU8qEOj3FAWfSWUM72FHGneuY+FmQw73peo27ossqNR2B
	 LUmC94+hwTHfwP8FTQOLlhuwGFop9f1J8e0mE1KGfDVyUqplCmJ+HI3wcGPU2pxsTi
	 1TJBwcHmKU2IQ==
Message-ID: <sashiko-outbox-277691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] smb: smbdirect: don't warn about a status
 changed by a concurrent teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261218124438.2821843-1-sashal@kernel.org>
References: <2026121639-luxury-tibia-fa05@gregkh>
 <20261218124438.2821843-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 12:57:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: smbdirect: teardown callers write status before
  first_error
--

commit df906db72276c9e9b2a201c61a5a715f2f358640
Author: Stefan Metzmacher <metze@samba.org>

smb: smbdirect: don't warn about a status changed by a concurrent teardown

This backport adds WRITE_ONCE() and smp_wmb() to the client and server
SMB Direct disconnect helpers so sc->first_error is ordered before
sc->status updates, and re-checks sc->first_error after smp_rmb() in
__SMBDIRECT_CHECK_STATUS_FAILED() to avoid warnings during concurrent
teardown.

[ ... ]

> diff --git a/fs/smb/common/smbdirect/smbdirect_socket.h b/fs/smb/common/s=
mbdirect/smbdirect_socket.h
> index ca22b7c2d3a7f..81e490bef90df 100644
> --- a/fs/smb/common/smbdirect/smbdirect_socket.h
> +++ b/fs/smb/common/smbdirect/smbdirect_socket.h
> @@ -410,14 +410,24 @@ static __always_inline void smbdirect_socket_init(s=
truct smbdirect_socket *sc)
>  	init_waitqueue_head(&sc->mr_io.cleanup.wait_queue);
>  }
> =20
> +/*
> + * A concurrent disconnect sets first_error before changing the status.
> + * If the status is unexpected, check first_error again after smp_rmb()
> + * so we don't warn about a status change caused by teardown.
> + */
>  #define __SMBDIRECT_CHECK_STATUS_FAILED(__sc, __expected_status, __error=
_cmd, __unexpected_cmd) ({ \
>  	bool __failed =3D false; \
> -	if (unlikely((__sc)->first_error)) { \
> +	if (unlikely(READ_ONCE((__sc)->first_error))) { \
>  		__failed =3D true; \
>  		__error_cmd \
> -	} else if (unlikely((__sc)->status !=3D (__expected_status))) { \
> +	} else if (unlikely(READ_ONCE((__sc)->status) !=3D (__expected_status))=
) { \
>  		__failed =3D true; \
> -		__unexpected_cmd \
> +		smp_rmb(); /* pairs with smp_wmb() in the cleanup functions */ \
> +		if (READ_ONCE((__sc)->first_error)) { \
> +			__error_cmd \
> +		} else { \
> +			__unexpected_cmd \
> +		} \
>  	} \
>  	__failed; \
>  })

[Severity: Medium]
Do teardown callers outside the disconnect helpers still update sc->status
before sc->first_error is written in this tree?

In fs/smb/server/transport_rdma.c, smb_direct_cm_handler() writes
sc->status =3D SMBDIRECT_SOCKET_DISCONNECTED on RDMA_CM_EVENT_DISCONNECTED
before calling smb_direct_disconnect_rdma_work(), so WRITE_ONCE() and
smp_wmb() run after the status change is already visible to recv_done():

CPU0 (rdma_cm)                        CPU1 (recv_cq workqueue)
smb_direct_cm_handler()
  sc->status =3D
    SMBDIRECT_SOCKET_DISCONNECTED;
                                      recv_done()
                                        SMBDIRECT_CHECK_STATUS_WARN(...)
                                          READ_ONCE(sc->first_error) =3D=3D=
 0
                                          READ_ONCE(sc->status) !=3D expect=
ed
                                          smp_rmb()
                                          READ_ONCE(sc->first_error) =3D=3D=
 0
                                          WARN_ONCE(...)  <-- spurious warn
  smb_direct_disconnect_rdma_work()
    WRITE_ONCE(sc->first_error, ...)
    smp_wmb()

The client has the same gap in fs/smb/client/smbdirect.c.
smbd_conn_upcall() writes sc->status before smbd_disconnect_rdma_work(),
and the negotiation_failed path in _smbd_get_connection() sets sc->status
without setting sc->first_error or running smp_wmb(), racing recv_done().

Because sc->first_error is still 0 both before and after smp_rmb(),
__SMBDIRECT_CHECK_STATUS_WARN() still emits a spurious WARN_ONCE() during
teardown, leaving the race targeted by this backport open.

Writing sc->first_error with WRITE_ONCE() and issuing smp_wmb() before
updating sc->status on these paths (or applying the status transition
inside the disconnect helpers after smp_wmb()) would preserve the barrier
contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218124438.2821=
843-1-sashal@kernel.org?part=3D1
