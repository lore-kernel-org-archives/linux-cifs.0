Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049392;
	b=ZYGTO9cwKW+Gx0sL9/xG+Y6nUrRePcHKzh86rmPiny8YPgHOeAvGhxRyr0Dd2g6rxm2f
	 vK292FgeHGygp82Nx1eXZv9aEahnroOH9V0vpSZK6suEEtSRm0h/Q3aHJBlGfhOfkze4D
	 A+GV9EzIunTynWy86ohU1HCx5jW7TBr26+WgYwMMnAUu27h5+D3GH0HEP2BZHfBOoLdqa
	 LOZrk8hrT1jSBOAfTqtCbNmRjo3BsS0jq5mb3tAN52kCuzb5QGF868S3ZQf8qG0Yq1btL
	 nnhY0Ov4qQj9PzNvk+g+64XWigh+cNdqeo1xX0HTHyFyl6/CJHx/S/9dSSiyKB/wMDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n/HBLuAuS55OxhTIc5Ke1RM21rVQo51RNRj8oDhdL/8=;
	b=R0fGpVKBmzzMM+kRtla+330Cxy+IiT9lVXh6gBDxT/EGtdQsLzbEUu0g1d/M+lrfTjRU
	 /F6HRHaj1qPEe2ENu3SzENGo69UQhDYFMvyAEmwW8m+Hp244HUR5AR8qM25Z/0F9srNOr
	 4QCZ+cn5e2qz9GZayxEm3Q2+P47XhitCbBHSNmImThcytZ9isI9P9S3uRN92VJ+nA/Bd5
	 qKT2X4f2irZGOey90m1y9+MhSgi4z/pvX9zidgDMauuD85hrTied//GtWi0EeazpGdrfY
	 sFpnP8gU4rgCa8E41sPV1S4xavEX0fUIDg1MvtBYA0jXjD74u8ij+AdzIWQV34KxLEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+bbMZlV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFF5606A333
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 18:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+bbMZlV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A5931F000D9;
	Wed, 23 Dec 2026 18:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049392;
	bh=n/HBLuAuS55OxhTIc5Ke1RM21rVQo51RNRj8oDhdL/8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=d+bbMZlVuCuDSonDRzTfcZlJQTNeqsZGKVj3zzkSuUbIlC/3job97jQucWJQAHWkx
	 aW2IpMTDZdr3zFCMqp0XRCsGO/maTt+2iJZAanJSxk9KzYZeEQIrvt9b571KXWNmFb
	 sQhAQr2jvZYgoaO048bB82z0ER2+grJQox7TsEFNsEpNFj7p3cmEymj2Jtb2M8G6Ud
	 sO3QRb5ae7k1VgCsXsKuHa1+dNPJbNN2llYUqLwVMwycnup+6FYddkOzOQJHDXUUTu
	 zrDbO2XPtU6cwPSTTL8HmFyKhSmN5lkftW2nYhDVb+EAiNp5VaTWXO3xTOZz+NZJOF
	 6DzOgxBix5yRw==
Message-ID: <sashiko-outbox-286520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] cifs: reject large encrypted READ response for sync
 mids
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-cifs@vger.kernel.org
In-Reply-To: <20261223175910.94103-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223175910.94103-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Wed, 23 Dec 2026 18:09:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] cifs: smb2_decrypt_offload() misses sync SMB2_READ check
  for task_struct
--

commit eeda9e10bc8ee1108db0fbae7e0bdf1a85f12487
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

cifs: reject large encrypted READ response for sync mids

This commit rejects large encrypted SMB2_READ responses matched to
synchronous mids in receive_encrypted_read(), dequeuing them as malformed
instead of passing them to handle_read_data().

> diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
> index 54f6d5433653f..5f51fb0ad5bab 100644
> --- a/fs/smb/client/smb2ops.c
> +++ b/fs/smb/client/smb2ops.c
> @@ -5522,6 +5522,15 @@ receive_encrypted_read(struct TCP_Server_Info *ser=
ver, struct mid_q_entry **mid,
>  		cifs_dbg(FYI, "mid not found\n");
>  		smb2_add_credits_from_hdr(buf, server);
>  		rc =3D -1;
> +	} else if (!(*mid)->receive &&
> +		   ((struct smb2_hdr *)buf)->Command =3D=3D SMB2_READ) {
> +		cifs_server_dbg(VFS,
> +			"Unexpected large encrypted read for sync mid %llu\n",
> +			(*mid)->mid);
> +		smb2_add_credits_from_hdr(buf, server);
> +		dequeue_mid(server, *mid, true);
> +		rc =3D 0;
> +		goto free_pages;
>  	} else {
>  		cifs_dbg(FYI, "mid found\n");
>  		(*mid)->decrypted =3D true;

[Severity: Critical]
Does the decryption offload path in smb2_decrypt_offload() still pass
synchronous SMB2_READ mids to handle_read_data()?

Earlier in receive_encrypted_read(), when decryption offload is enabled,
server->in_flight > 1 (as in a compounded smb2_query_mf_symlink()
request), and server->pdu_size >=3D server->min_offload, the work item is
queued to decrypt_wq and the function returns before reaching this check.

smb2_decrypt_offload() then looks up the mid via smb2_find_dequeue_mid()
and calls handle_read_data() without checking mid->receive, so a remote
server can still corrupt task_struct via mid->callback_data.

Since smb2_decrypt_offload() has already dequeued the mid, rejecting a
synchronous SMB2_READ there needs to add credits, set mid->mid_state to
MID_RESPONSE_MALFORMED under mid_queue_lock, call mid_execute_callback(),
and release_mid().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223175910.9410=
3-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
