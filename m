Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798794540;
	b=tX1VVRVMkK+Y0dFMATiKIaRVkpCS0uJcGnw2dym9F+kEKvvuOA+8PR2P/++EEAjBxtUo
	 3krbfNh1nU9+UzvlOCg4Cd1Mm/ZBlyszHzf0JBMngOMXY2XUSdpiwqOsrEYtiycGi8gxY
	 VtuUKRGXCkhE25PmRF9LcvrzqJjccWk4VUAGTuEB2GtJuk5EZDL9K8en15KOYzJ3hU6TD
	 W8Z4c5sVePsEQIEUcCPTFzgWLtPytAZJr/Acg95g4mlBJIMIMuxAjyIfB2U0uT7TnnQaK
	 sIOZaw37XEb6/iV6nslz+IeWsSQ/l0RyyPiU8g5oJa6XGHQ5MFtPZ7Oz/F3LciTsVbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798794540;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uWYErF4JBlJGdjVa/kVXvBwe4Cbet0rv+LWAlEyQZVo=;
	b=WthyNK322CvlrCcOQlBRUVnv4l3JpEivWY38d8ruT2MtVSVdBJ9Cr2DACsVl2j0w/J7Q
	 akH95iOQRSAZ/1iQbAnNdmJDRwsc1U9kwSDJdcoQUXTrfGrVus0B7xrBcGBxDuJbZGhFe
	 T4nzraohaA41ViAzYRB1OoHM5HJZ5T87TBiSlrfOeH7aFgcP2WYgMuTH/v+sSE388NJhx
	 tvEDCZawyjgvuo4c8tNjBG91dRzp3xFmEFEhMJBHmg3MmVNMbBUyBLWGkNJU5UNh9n61Y
	 WtujitcX6hjUEENXhevGDY3wn+MByJGWXep6A7q2wP24YVm4rSBMKqpPZ/yI4niBr1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oRHvSzVI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEEC606A31F;
	Fri,  1 Jan 2027 09:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oRHvSzVI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A77921F000D2;
	Fri,  1 Jan 2027 09:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798794540;
	bh=uWYErF4JBlJGdjVa/kVXvBwe4Cbet0rv+LWAlEyQZVo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oRHvSzVIXa1kRd4uueaA4XfT2bM23fP9yzbbiuzFI/N1EoVbjZY9S/FaNjPX2oNsj
	 DSgTR32LKtPbZfY/I5q3iH833mtv6bc1ASO4J9B4/aKwdftq296lCN87pTKwCOIhvQ
	 MIyMrvVtBAOpmQiD2EWG1HSgJNOPrx2ckPBN9Iso=
Date: Fri, 1 Jan 2027 10:08:49 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Taylor Phuong <macncheesetay@gmail.com>
Cc: stable@vger.kernel.org, linkinjeon@kernel.org, senozhatsky@chromium.org,
	tom@talpey.com, chenxiaosong@chenxiaosong.com, sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH 6.18.y] ksmbd: refuse encrypted messages that are not
 SMB2 requests
Message-ID: <2027010121-spellbind-mutual-bf7d@gregkh>
References: <20270101085917.24795-1-macncheesetay@gmail.com>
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
In-Reply-To: <20270101085917.24795-1-macncheesetay@gmail.com>

On Fri, Jan 01, 2027 at 12:59:14AM -0800, Taylor Phuong wrote:
> [ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]
> 
> ksmbd_verify_smb_message() accepts a message that starts with an SMB1
> NEGOTIATE header without calling ksmbd_smb2_check_message(). On a
> connection that is already negotiated, ksmbd_init_smb_server() refuses
> such a message, but it only sees the outer header. If the SMB1 header is
> inside an encrypted message, nothing refuses it after decryption. The
> request is then dispatched as an SMB2 request, although its offsets and
> lengths were never checked against the size of the message. The command
> handlers rely on that check and read past the request buffer.
> 
> Close the connection unless the decrypted payload is a complete SMB2
> request.
> 
> This is a partial backport. Upstream got the check in
> commit 6639b6928ba2 ("ksmbd: handle encrypted compressed requests"),
> whose changelog does not mention this problem. The rest of that commit
> extends SMB2 compression, which this tree does not support.
> 
> The follow-up commit d00f935ad0f1 ("ksmbd: fix smb2_cancel()
> use-after-free during request decompression") is not needed for this
> backport. It fixes the part that replaces the request buffer, which is not
> taken here.
> 
> An AI tool was used to help test and make this patch.
> 
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>
> ---
> Tested on 6.18.71 with KASAN: requests that caused reports before are now
> refused, and file sharing with smbclient and the kernel client works as
> before.

You lost the original commit subject, the commit text, and the
authorship and signed-off-by of the original commit.  In short, you
dropped everything and passed this off as your own work :(

Please fix this all up, follow the original commit, and if things need
to be changed, either backport the original commits needed to keep
things matching what is in upstream, OR properly document what you
changed and why.

Same for the other backports as well.

thanks,

greg k-h
