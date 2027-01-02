Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798876249;
	b=rFX835F7VWFo08nT9QSPXAkZ5vRCU+E3dSvc3+uxmdSQTKSPV+zRSVLK6G0PXDq/nWdu
	 8FEwBZ4hx4Yuim49OB4qvHLLq4Dvz0vq2xKTa5qz+h3rBuNM4etpouFsEWOKLPS/kLRWF
	 /1rw0Vr7MMQlkS3AvghW2lWnIqAxr6E5XKn1XEHlGQV4E1uMSAyX3B6ONiprRaTuuJ+si
	 Juhk4xdyUKlmoD0CuBe4Jqry3y4cFreEKND3JuZbH/XNZ9zM6JjusKgOic5qx3uc6elo5
	 YoSR5n9rQvU6jSjd10DihQil8l+MPggfezpd4U+tFFbDO1hWGD/tRucGPONzPcdD7OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798876249;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FF/3TUrtyXmXQ14yzdb0c/fpvQ/1tBEjwWatnJavPoI=;
	b=1hvwHifZOUY/aWGkjum0oiWl/sApvoXgTCaNiaVCjseUvQazuNKkyPYBFNiL/AiF6P2P
	 yAnzCS2w+I06s53z3HGfSaBNmMslEt/APPnGSjzWoYEbRZzhwbMuyukAyB7z6ZjAF2SjF
	 l+o1l8if3DBTu+pb6CFOQARNl5ztkqA/o0DFHecPaTbWo4UfcAMYwsjDrCbfVqWIXgwZV
	 xNki+6J5Iw2aZ6wyiT3fH2q9BaQ2mTdqN5+ccZHLgbYyWyNO/8+Mq8ajoXsXxOBlHHmeN
	 W8thW3+JJTEvTccSzcGdRNbD48+85YmENytIQRrU7QvvraxC3NXUMxj54h4JMu0p6Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VIYSlHxT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7993E606A68A;
	Sat,  2 Jan 2027 07:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VIYSlHxT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66B041F000D0;
	Sat,  2 Jan 2027 07:50:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798876249;
	bh=FF/3TUrtyXmXQ14yzdb0c/fpvQ/1tBEjwWatnJavPoI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VIYSlHxTFVAYgrJ+G1RvWpLCKWsWFnmed6/nVReC2DAmfXWr9buGruxqAusmaDW/d
	 F89mrDtu5VQNdK6lUcrId+sLk2H35MAd1ymUsaNpa0sdn835H2l0IhZ6PgRA8XbNev
	 bGSNdLkWVZfqyozrJbNJd7FBtu5QmZ1aGtGEZFrU=
Date: Sat, 2 Jan 2027 08:41:22 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Taylor Phuong <macncheesetay@gmail.com>
Cc: stable@vger.kernel.org, linkinjeon@kernel.org, senozhatsky@chromium.org,
	tom@talpey.com, chenxiaosong@chenxiaosong.com, sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH 6.18.y v3] ksmbd: handle encrypted compressed requests
Message-ID: <2027010258-monorail-sharpener-9e47@gregkh>
References: <20270102012647.370076-1-macncheesetay@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20270102012647.370076-1-macncheesetay@gmail.com>

On Fri, Jan 01, 2027 at 05:26:44PM -0800, Taylor Phuong wrote:
> From: Namjae Jeon <linkinjeon@kernel.org>
> 
> [ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]
> 
> SMB3 permits a message to be compressed before it is encrypted. After
> decrypting such a request, ksmbd must trim the AEAD tag using
> OriginalMessageSize, decompress the nested compression transform, and
> validate the resulting SMB2 PDU.
> 
> Share the decompression helper between the connection receive path and
> the post-decryption work path so unencrypted and encrypted compressed
> requests follow the same validation.
> 
> Fixes: a08de24c2b85 ("ksmbd: negotiate and decode SMB2 compression")
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> [ Backport to 6.18.y: drop the decompression, because 6.18.y does not
>   support SMB2 compression. Keep struct smb2_hdr as the minimum size in
>   smb3_decrypt_req(), as a smaller payload is only valid when compressed.
> 
>   6.18.y needs the checks without compression too:
>   ksmbd_verify_smb_message() accepts an SMB1 NEGOTIATE header without
>   validating the message. Inside an encrypted message nothing refuses it,
>   so it is handled as an SMB2 request with unchecked offsets and lengths,
>   and ksmbd reads past the request buffer.
> 
>   An AI tool was used to help make and test this backport. ]
> Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>
> ---
> Changes in v3:
> - Also take the OriginalMessageSize check and the trimming in
>   smb3_decrypt_req() from the original commit, and correct the note about
>   it (Sashiko).
> 
> Changes in v2:
> - Restore the original subject, commit message, author and Signed-off-by.
> - Document what was left out or changed, and why.
> 
> Tested on 6.18.71 with KASAN: requests that caused reports before are now
> refused. Bytes behind OriginalMessageSize are now ignored, and a request
> whose body is not part of the encrypted data is refused. Before, ksmbd
> processed it. File sharing with smbclient and the kernel client works as
> before.

For all of these backports, we need some acks from the maintainers
involved as the reworking is quite different...

thanks,

greg k-h
