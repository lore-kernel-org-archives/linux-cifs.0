Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075836;
	b=cBPnP1cQ0E19UhR6koS0pn3q48ClNul0eU4Ubun5JmnsM+hCG9uvzvWZZu2PF6ajemdN
	 vvd3yWNJScaBgOr872UGL9eRshddc5nfNh80efJVW96OF29MbdK+D1+/TjG3gzPaUM9Pn
	 zT6S1H9kM4eSnyADovxXRrOhew+wN1NvGjchpVaksEhwuy1T2oe+lDyEux82UGrYD0FSR
	 6fnhLpd0Auj6RRda27QnYN+BNfG1vZWzc32KOCn9H7kf+kDZU3JHGR4oKxzpGr7lPsWy6
	 IWMnYxtZZjX4cNvrGxOmfgyOHLbdGHYF0KhlZOFtt8VvNq8p7Qqy9H50yNqNdwzcYWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075836;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dknsU1FYUC0nhVBHjetZbnVpTQPRjA1FFylNDoyy8hQ=;
	b=WbM+WZynEglaLqPnBLrt9JFS+uHUoBlvdFvD1V6l6z6tCJnepPDmaY26y0Z917YGNnXO
	 tC1nFx0LuFis9C5ehf9HFAFaNQLYv4fGMYyX16njKnxkYb/NxKi9HkmjAvIIOcXf/E5JX
	 rUolK3AEU8OaRgR09cTFJTFXNxXW6FkTz48C91cRxLNv502BpaAy3jTSeXVEk2Da0Wgv0
	 n7wGDfBNi40x63AMO/krETGcn2jcOTO97usjr4qZOICEWG4Sn9Ecz329qUJpUT7Ll+XG8
	 pKcPRFed2CR9lSRolek5MxKpfaTr4wpDDlZqexBK1kiLbIbKBfxCw7YfjzOQcCk04pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hy80CVvV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B56606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hy80CVvV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CE551F000D9;
	Thu, 24 Dec 2026 01:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075836;
	bh=dknsU1FYUC0nhVBHjetZbnVpTQPRjA1FFylNDoyy8hQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hy80CVvVqovasf+Pn69UBaeAeovMiU4Ecv4nAEYR25FgnjKrwM4WZ8pPDayHlMM7B
	 DbiBgzrWDdaJPBF2iLJ5jnyBtW/iFYaYcXNhLQ6A+awQxXdISTP1Lp8eibmDvBPn3b
	 ZpGy/dh3bEyz+yBakEAiqpRUwPFJsPWRBbabdoQh1ik6wEOLAdynRk7HGkzt8jArYY
	 S+1ThOqulKmmViP3N1vPmLCHVMq8x4G8vANTbGKCoQl6ZPJOB9xTxGmNezqjKhfe9I
	 82BCPIEIu6BQvZ4ZfS6k7epHqk47hMZkXVSXraj6bsyBKZ37rqc6Hm9RILTRh0L07T
	 84xEYBDMDHShg==
Message-ID: <sashiko-outbox-286712@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] cifs: reject large encrypted READ response for sync
 mids
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-cifs@vger.kernel.org
In-Reply-To: <20261224011553.59370-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224011553.59370-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 01:30:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cifs: lost wakeup hanging compound_send_recv() on rejected
  sync READ
--

commit dd85f74f8aaeaef030b94685a9510d70ddd19d1c
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

cifs: reject large encrypted READ response for sync mids

This commit rejects large encrypted SMB2_READ responses for synchronous mids
in smb2_decrypt_offload() and receive_encrypted_read() instead of passing
them to handle_read_data().  It marks those mids as MID_RESPONSE_MALFORMED
and completes them through their callbacks.

> diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
> index 54f6d5433653f..02438f83e4236 100644
> --- a/fs/smb/client/smb2ops.c
> +++ b/fs/smb/client/smb2ops.c
> @@ -5389,6 +5389,17 @@ static void smb2_decrypt_offload(struct work_struc=
t *work)
>  	if (mid =3D=3D NULL) {
>  		cifs_dbg(FYI, "mid not found\n");
>  		smb2_add_credits_from_hdr(dw->buf, dw->server);
> +	} else if (!mid->receive &&
> +		   ((struct smb2_hdr *)dw->buf)->Command =3D=3D SMB2_READ) {
> +		cifs_dbg(VFS,
> +			"Unexpected large encrypted read for sync mid %llu\n",
> +			mid->mid);
> +		smb2_add_credits_from_hdr(dw->buf, dw->server);
> +		spin_lock(&dw->server->mid_queue_lock);
> +		mid->mid_state =3D MID_RESPONSE_MALFORMED;
> +		spin_unlock(&dw->server->mid_queue_lock);
> +		mid_execute_callback(dw->server, mid);
> +		release_mid(dw->server, mid);
>  	} else {
>  		mid->decrypted =3D true;
>  		rc =3D handle_read_data(dw->server, mid, dw->buf,
> @@ -5522,6 +5533,15 @@ receive_encrypted_read(struct TCP_Server_Info *ser=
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

[Severity: Medium]
Can this lose the wakeup and hang compound_send_recv() when the rejected
SMB2_READ is not the last request in a compound?

In compound_send_recv(), non-last mids use cifs_compound_callback(), which
never wakes the waiter or server->response_q; only the last mid uses
cifs_compound_last_callback().

For smb2_query_mf_symlink() with cfile =3D=3D NULL, SMB2_READ is the middle
request of a create/read/close compound.  When server->min_offload is
enabled, the close can complete before smb2_decrypt_offload() runs:

waiter                  cifsd                    kworker
compound_send_recv()    receive_encrypted_read()
                          queue_work(decrypt_wq)
                        handle close (mid[2])
                          cifs_compound_last_callback()
                            wake_up_process()
wait_for_response(mid[1])
  sleeps on response_q
                                                 smb2_decrypt_offload()
                                                   MID_RESPONSE_MALFORMED
                                                   cifs_compound_callback()
                                                   <-- no wakeup, hangs

The waiter then blocks in wait_for_response() with no timeout until killed
or the connection reconnects.  The inline branch in receive_encrypted_read()
hits the same lost wakeup if the server sends the close response before the
read.  Waking server->response_q on both rejection paths would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224011553.5937=
0-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
