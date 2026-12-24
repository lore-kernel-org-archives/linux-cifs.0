Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082710;
	b=tqwblcU9hvAw3xAL98N8btRUWYKu/xaUDUgZlWvQmMzDmn4jbWsLdo0B9a1uLJv1XWYw
	 3BTWKFXRQRz2YBlA4n8ERQvEnmfSvTCfH1uTxM+eU97bsP5XoeHQb2J5dO2JP7xpuTcNz
	 fXJzGNvBsKiD8UE31rcixh6VrXD91YGXAAqBPSfXD2WvxOlRlgPiQGHe4lCNT7rZeiZ+x
	 dNQtPd1UdikAeOpD0ivLYUw4nHe69/wMmOfg6dXKFOh9w5NcPIMkyUkffYLcpsg918zN9
	 Q1Yygb6ppFGVDalPsn7gfWfezDp/LNDfi7J9mMZOuZMMf0+BculRSylELaMZjidkHjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082710;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FFeSny62t/7bltKrfP5iqG01F1Ky8n+fEgaJzMkeSMA=;
	b=OcLSovNj+7EKAO1KNbIZUP3yx0w8Xe9XY6PZF29qwrzc2/QbrFxLuaP+CWQSp2ns4eRc
	 c8H7bfEhY+IusLfzLcy4jmF0gCjSxnspX3ewbdRuY4YpyHJ9CSKQhA6nOQQ0NiCWWex5j
	 86hY0sIGxCAKY4pnBNCfkqD4wOGTw8uRdHxgYJCpJRFN880SkBzbi1j/AWy/N/0F8HdZV
	 wFmjwl+esOvgAd6a447qQms4BrnfknwdF27I7kBG0ZkXtvMmzVJ8vz+2AArBEh2jV9og0
	 xG1oG4kExDGuaVSPXxTrKJIKCtXEt202Y0mvbyChY1MoH5VR4iReRHszwgFjiVhe7Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CY9R8tUH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6C3606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 03:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CY9R8tUH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97C6D1F000D9;
	Thu, 24 Dec 2026 03:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082709;
	bh=FFeSny62t/7bltKrfP5iqG01F1Ky8n+fEgaJzMkeSMA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CY9R8tUHnwxBp0vcPxFUAydzxwqMhALV3BA1mWO0JgSOZQYF5vrzw2GpP8dnNSc5G
	 +xf+VljaJWPfsWIOhZIhm3SBfNkFpVoQzypNRZfEcDIPzY4ymA0L7VE0xACJ5V8LYi
	 oJk9Cl9JVEj+qusLTHqfoiqh+tog7xvKSvJL9mz9FFUNIEhN8OBPJFt/EgiTX1tM9d
	 vzKJNULvvDyLbWrN9M68k9Rf1YJtL3J0uyc0Z5m9RJXXZ7r3KGj2loqbIirdlpFFrY
	 N7MKFgaPbGWb/1Bf3iG0bNe+iDBLiLYDsRtqbjCMbCNTEs+yMAPnjGmb5jDaR585oG
	 63gC/ZLTdAOUw==
Message-ID: <sashiko-outbox-286798@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] cifs: reject large encrypted READ response for sync
 mids
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-cifs@vger.kernel.org
In-Reply-To: <20261224030612.63253-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224030612.63253-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 03:25:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] cifs: returning -1 on sync READ rejection skips chained PDU
  and reconnect
- [Medium] cifs: race on sync READ mid between receive_encrypted_read()
  and offload
--

commit c48656cc41f39b98432db1d60b4acb589f5cff20
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

cifs: reject large encrypted READ response for sync mids

This commit rejects large encrypted SMB2_READ responses for synchronous
mids in receive_encrypted_read() and smb2_decrypt_offload() instead of
passing them to handle_read_data(), completing the mid as malformed.

> diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
> index 54f6d5433653f..8a9c703300068 100644
> --- a/fs/smb/client/smb2ops.c
> +++ b/fs/smb/client/smb2ops.c

[ ... ]

> @@ -5522,6 +5538,18 @@ receive_encrypted_read(struct TCP_Server_Info *ser=
ver, struct mid_q_entry **mid,
>  		cifs_dbg(FYI, "mid not found\n");
>  		smb2_add_credits_from_hdr(buf, server);
>  		rc =3D -1;
> +	} else if (!(*mid)->receive &&
> +		   ((struct smb2_hdr *)buf)->Command =3D=3D SMB2_READ) {
> +		cifs_server_dbg(VFS,
> +				"Unexpected large encrypted read for sync mid %llu\n",
> +			(*mid)->mid);
> +		(*mid)->credits_received =3D smb2_get_credits_from_hdr(buf, server);
> +		dequeue_mid(server, *mid, true);

[Severity: Medium]
Can this race with smb2_decrypt_offload() on the same synchronous READ mid?

receive_encrypted_read() looks up *mid with smb2_find_mid(), leaving it on
server->pending_mid_q.  With offload enabled (server->min_offload > 0) and
server->in_flight > 1, a server can send two responses for the same
MessageId, one offloaded to decrypt_wq and another handled inline here:

cifs_demultiplex_thread           decrypt_wq
receive_encrypted_read()          smb2_decrypt_offload()
  *mid =3D smb2_find_mid(...)
                                    mid =3D smb2_find_dequeue_mid(...)
                                    mid->credits_received =3D ...
  (*mid)->credits_received =3D ...  <-- data race
                                    mid->mid_state =3D MID_RESPONSE_MALFORM=
ED
                                    mid_execute_callback(...)
  dequeue_mid(server, *mid, true) <-- already deleted_from_q

Both contexts race on mid->credits_received and mid->when_received, and
dequeue_mid() hits pr_warn_once("trying to dequeue a deleted mid").  If the
second response is standard-sized and handled by handle_mid(), it can also
overwrite mid->mid_state and corrupt credit accounting.

Claiming the mid atomically with smb2_find_dequeue_mid() before updating
its fields would avoid completing the same mid twice.

> +		mid_execute_callback(server, *mid);
> +		cifs_wake_up_task(server, *mid);
> +		server->lstrp =3D jiffies;
> +		rc =3D -1;
> +		goto free_pages;

[Severity: Medium]
Does returning -1 here cause cifs_demultiplex_thread() to skip remaining
chained PDUs and deferred reconnects?

When multiple transformed PDUs share an RFC1002 frame, smb2_next_header()
narrows server->pdu_size to the current PDU (pdu_length > server->pdu_size).
A negative return makes cifs_demultiplex_thread() release mids[0] and
continue, bypassing both chained-PDU handling and pending_reconnect.

The unread trailing PDU is then misread as the next RFC1002 length header,
desynchronizing the stream and forcing a TCP reconnect, while any
pending_reconnect from an earlier PDU in the frame is dropped.

Releasing *mid here, clearing *mid =3D NULL, setting *num_mids =3D 0, and
returning 0 would preserve chained-PDU framing and deferred reconnects.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224030612.6325=
3-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
