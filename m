Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889222;
	b=mPAe2Mzfvia23fDoHtBwHeuTBC6gerPjC+Wx150cg/YUi30ZHD/kH7LBdvk6NG0ZXaTf
	 ymDl01sfdtcgJ70Sjf5U1ROCY2amySsIScedrJRTkCCFdpiZfyg3ykPrOWZg60sjawB0X
	 C4An+dYTkSXrr6d07G3ueDlxjfiDn+lPWZt3MyFqkSH349hiDx37RYINaGqPrNQAnhcJh
	 AoEelQlE+NwMn1QWyikLFD8tiBaEENkfXFF6E73pcJVQB7QmU75C5tXYTis+n5vonBmO5
	 nEgFP3haYs7Oy0d/vK28hNjDnAj4stW3hVO8qgl8hjkTQI74qlneIcQAkPO9P1fhS7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889222;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3hojbWUo2/nHwmdLonW8FUjgkkP0c/qeFOVfj+Blcd4=;
	b=2QkHE7h7TqU+HIkdROsRysZqSqQSIv9XZ7XFyoHFfzzqBjlDnbV4iMQyne4rWJ1/o6CQ
	 KaOsMksbYR8Z8tjFbCIK1JM0neNZmOS6ULr8tcm0mNE5OG3VpHfQdYOGkagfYXRpJaPz+
	 d9yPD6hj2hL51nbAJeLMQ3aIrNtORe3BmouwruVZ4aEBL4khBkoD2NSwP8AiIuDjX5QaE
	 o5f4JNrlCrnQzp5+7lUa3m0s3pWbda3sJ0Iqw3lNf6n6T57HxmIycAr/7oKMU/mbJUaap
	 NJe2wUmHRfywtxW9fLdegB/6/RnARRiMrHxDxXL4vReN/PBcfUnDiMAIH1IZ4IVHIoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bDJYCU7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB647606A31F;
	Sat,  2 Jan 2027 11:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bDJYCU7w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C395B1F000D0;
	Sat,  2 Jan 2027 11:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798889222;
	bh=3hojbWUo2/nHwmdLonW8FUjgkkP0c/qeFOVfj+Blcd4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bDJYCU7wCdlnGcr70847aG6nPeoMPC827M0IfeG+mxpHJ3LG7qOAK91Suc3+3JE9V
	 IRN0ARowCM56qdxq4Qgfo6BDX4gtvOfsCjb8DsiShraqCqC46XrmeONeWypCkrRoDX
	 DVyxWWZexkSc5OdLhOPkjloymRK42Jn84SdAVdgQ=
Date: Sat, 2 Jan 2027 12:27:34 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Rani Hod <rani.hod@gmail.com>
Cc: stable@vger.kernel.org, Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <smfrench@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>, linux-cifs@vger.kernel.org
Subject: Re: [PATCH 6.6.y 6.12.y 6.18.y] ksmbd: close the connection after an
 incomplete send
Message-ID: <2027010200-unable-squander-36ad@gregkh>
References: <20270102110713.303-2-rani.hod@gmail.com>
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
In-Reply-To: <20270102110713.303-2-rani.hod@gmail.com>

On Sat, Jan 02, 2027 at 01:07:14PM +0200, Rani Hod wrote:
> If a client doesn't take data for more than 5 seconds
> (KSMBD_TCP_SEND_TIMEOUT), for example because the network cable is
> unplugged, ksmbd gives up sending. A part of the response can already be in
> the socket buffer then, but the connection stays in use. When the client
> reads again, it takes the next response for the rest of the incomplete one.
> A READ then returns wrong data, and the client doesn't get an error.
> 
> kernel_sendmsg() only reports the timeout if nothing at all could be sent.
> Otherwise it returns the number of bytes sent, and ksmbd doesn't compare it
> with the size of the response.
> 
> Treat an incomplete send as an error, and close the connection after any
> failed one before another response can be sent. The client reconnects and
> repeats its requests.
> 
> This is not a backport. Mainline fixed the problem in v7.4 with commit
> c0632d2010ff ("ksmbd: track delivery of queued TCP writes"), which adds a
> send queue of its own to the TCP transport (about 300 lines) and depends on
> other changes that are not in these trees. It is already in 7.3.y. This
> patch only does what is needed to keep the stream intact.

Please just backport all of the needed changes instead, otherwise you
just diverged from upstream and future changes will be impossible to
apply as well.

thanks,

greg k-h
