Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456134;
	b=lDa7G+Gh5k0kpL/+QKxaS1vyTPvyqYu7DUbMelSBAbn8RN3zhVlOp5Ed61JpdN3R6SMk
	 9z1V6D/otpU+0NROevoHR9l+5J9l3dPM5hyNIMb/3ECKBxf2MkcgxY89cNr8Sigxh7DmY
	 55PcByPcxjpdRDXbkF3iP3IIBmBuMXHnxzsCcYBUyO4D6SawvpKi8Lof9lEenoF/A1x3U
	 MlMe4WG6810y/5RpQgWlAcCRk0+jo7RrgQG/sXnKWXuN5tiTQPPEUbQKTNrjg+BFTCrek
	 geFZuYQdwEesfunhZjxAntKE/vfLd1wqSjidd6OW/v7PQD2JuKTlATYKEhnskDnZoPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456134;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IZTFYFQNJwqlizQUwB9LotNWYN9YZMcw2HbIKcg1sio=;
	b=RKB6UhV7SaCxsbfqqzaOtNZANTKkk78e9InI40biXMsMjhW7lWOWaXkygBjlUnMxScRS
	 yN2lXmdO0FtrFNReGs6oQjnbxUGrW6NJORqKneSQJn+wcmhFC6vHbRCwaZNq4LKPmQ3bK
	 X6Ng8VBetbOytiGPIeaFcJQWpRTwm2bRgZzx9OmJm60ocZSj1NgRr1dwGdpRVikTXdIto
	 tB54lpbD+9Jjzr9FIdWqosqc+Q+7GKEFOLd/VvNMLFtQ/TUdgzcG2KDxgXBuCM1qMghMa
	 YAuoiIgwo+xckS6II/lrMBkCtUndt4iacv+BGMmfBs6XHlajvWu/qE/dH9YzvRLCLLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPZJaIIQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A547606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 11:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPZJaIIQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3353C1F000D9;
	Mon, 28 Dec 2026 11:08:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798456134;
	bh=IZTFYFQNJwqlizQUwB9LotNWYN9YZMcw2HbIKcg1sio=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JPZJaIIQnjbKxbJruHyswlGCJ/xsUHIYvxdgrI4sLSIcOh4OQ0EQvHXm2irwSqfj+
	 TL9o6JNXxMnAqu8uvb9y8qdK0q9V6eHlQBgF1QXJfa0HAy4gauiqUtjR/CdqtxU5F0
	 DRAXs+rFAAVyxGEQ9uVyihRiChf66nJlWRzeMNgNi8RnWrhY/ym0WVi0lAj8K1CoOz
	 xtRa4nxzEa9bhkrOTshcXKgoXTPhrOBmOrSPjeFxN55si6n/EWGTwgvEnC4li1uxW7
	 wAr2nabE/7SeZPuQFCqIzF08uqtsSovKjToMpDT5QJchhXcFXE7r+AQj1BPGxkzRXt
	 z72N5wvRAHE6A==
Message-ID: <sashiko-outbox-290274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ksmbd: charge RDMA writes for the data they transfer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261228105907.465-1-choam2426@78researchlab.com>
References: <20261228105907.465-1-choam2426@78researchlab.com>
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
Date: Mon, 28 Dec 2026 11:08:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: RDMA write credit check exceeds MS-SMB2 and risks
  client breakage
- [Low] ksmbd: credit check in smb2_write() runs after RDMA key and
  interim setup
--

commit 0329b57feb1fcba200aca2edadf4dead4da228f5
Author: Yonghun Shin <choam2426@78researchlab.com>

ksmbd: charge RDMA writes for the data they transfer

This commit adds a credit-charge check in smb2_write() for RDMA write
requests, rejecting writes whose RemainingBytes exceeds
work->credit_charge * SMB2_MAX_BUFFER_SIZE with STATUS_INVALID_PARAMETER
before smb2_write_rdma() allocates the transfer buffer.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 3d4045176dbd8..4d36a4fde92c9 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -10921,6 +10921,19 @@ int smb2_write(struct ksmbd_work *work)
>  		goto out;
>  	}
> =20
> +	/*
> +	 * An RDMA write has Length 0, so smb2_validate_credit_charge() does
> +	 * not see its size. Refuse it if CreditCharge does not cover it,
> +	 * before smb2_write_rdma() allocates a buffer of that size.
> +	 */
> +	if (is_rdma_channel &&
> +	    length > (size_t)work->credit_charge * SMB2_MAX_BUFFER_SIZE) {
> +		ksmbd_debug(SMB, "Insufficient credit charge for RDMA write, given: %u=
, length: %zu\n",
> +			    work->credit_charge, length);
> +		err =3D -EINVAL;
> +		goto out;
> +	}

[Severity: Medium]
Can rejecting RDMA writes based on RemainingBytes break spec-compliant SMB
Direct clients?  MS-SMB2 3.2.4.7 and 3.3.5.13 compute and validate
CreditCharge from Length (0 for RDMA writes) rather than RemainingBytes.

Any client that follows the spec and sends CreditCharge 0 or 1 for RDMA
writes over 64 KiB will now fail with STATUS_INVALID_PARAMETER.  Without
verifying Windows and other SMB Direct clients on the wire, this risks a
compatibility regression, especially with Cc: stable.

Tying buffers only to per-connection credits also still lets one connection
pin 512 MiB (8192 credits * 64 KiB) with no aggregate bound across
connections.  Bounding total in-flight bytes between kvzalloc() and kvfree()
in smb2_write_rdma() or chunking the read would stay within MS-SMB2.

[Severity: Low]
Does placing this check after smb2_set_rdma_key() and
smb2_send_interim_resp() trigger unwanted wire side effects on rejected
requests?

For SMB2_CHANNEL_RDMA_V1_INVALIDATE writes, smb2_set_rdma_key() sets
work->need_invalidate_rkey and work->remote_key, and the out path never
clears them.  __ksmbd_conn_write() -> smb_direct_writev() then sends
IB_WR_SEND_WITH_INV on the error reply even though no RDMA read occurred.

For compound-tail RDMA writes, setup_async_work() and
smb2_send_interim_resp() also detach the compound prefix and send a spurious
STATUS_PENDING reply before failing synchronously.  Moving this check into
the earlier RDMA validation block in smb2_write() avoids both side effects.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228105907.465-=
1-choam2426@78researchlab.com?part=3D1
