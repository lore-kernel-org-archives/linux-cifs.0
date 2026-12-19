Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797643437;
	b=nnkvWQ1Y3zzxWWgmA+At/h41y0r3ck6mmJGX9Jx8k9RGBBKf5KOB0QMtP+F64Fnk1hZj
	 2ui1PfAlrcbhnwd9osFC61HKCYIs1QbwbF8rsMleP9E5GblKekBYNxzC9QKiPGfNBxR7u
	 gPd92j8NcrrsbA2eCM9dQShU3XnVcMZRWO2RdT7EZ9biw78V0nfxDBmmhy+slSknx+URP
	 0qBmlDyEcmGyMupIRWY1EpJIKrQ3ukuVYZp9H/ReqJb2HWi2/6A07V5DswH2rvjE3pplq
	 bMic6BDfj7AyAjJcWBqyihmGLdhkvl+Xk/2imedf3F9T7dEvXHwxexm4oa7Z2oaqhvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643437;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=tWaP9gw2Z7UrCEDd/hQ8MbvS1yO0Oaq+736cO6mo1Qk=;
	b=fuyhmDIRgLNSj0IQLTTSVQkpFye/s/mIRV3aJ5lEya3Ki4DK09tUL6xJ0882lqbSzGgh
	 rNfauSKrJEXAGmKATSBGuWJ2NE7ThUrpiPg4NL1nqtu5r7K/G4op39jEFdPlhT6GE7tZJ
	 qtkFC4hSnPBSj3Rxl3lNgZTBEnuNm06ZQcijclTwNTFIKR6xB2qb25T75lWzs8Mzj6ydx
	 5GHXlLCVTXWjzQrWHg/V23UEOQZK3M5Dk7GL3eQVMCMWq6i8fSEY2XDjEVKc9JJgJm1lF
	 ZvkOMIPuwAsSOJuDHWApA/NFBRRYMODETxOIZC7XNOmzQoxNjf8PGkhef/2DEvGNJxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=iypV1EpA;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD57606A32D;
	Sat, 19 Dec 2026 01:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD57606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=iypV1EpA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=tWaP9gw2Z7UrCEDd/hQ8MbvS1yO0Oaq+736cO6mo1Qk=; b=iypV1EpAMMGA4m0BbjugibnegH
	jnPNQOmBwy+yUBN2JsD7DmJ4RKES1z11rmbvZUgcLVqyT4nw4hI4CL1STK/SmKGGTe3kH3sgfRtfs
	1du2imIzA5mUJSzM0ju/Sio3pTHk4PsSSNxh/kCvK7rCeSP048GAmuX1EjTxwnkptFd+85NfFw8Dn
	CpzTOhdvJlX9B2By17ooR44Fhvkn5xWRJ10r94m5nbKgW/HEgXrATOovRuWf48vNXdFV8b27a1XBE
	j8DA8P36L2WpL0Mp6yxFKySVqZERGePTo3ljN/OXP7r2m/8cdsdV9FJQZZyo2+l1u2NdYiCl9PmY8
	ZaEUstfA==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xejAx-00000000wsG-121U;
	Fri, 18 Dec 2026 22:23:55 -0300
Message-ID: <379d1f7e83618e9670c6f5bb1ab0fced@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Abdifatah Suruur <suruurism@gmail.com>, linux-cifs@vger.kernel.org
Cc: Steve French <smfrench@gmail.com>, stable@vger.kernel.org, Abdifatah
 Suruur <suruurism@gmail.com>
Subject: Re: [PATCH v2] smb: client: clamp SMB1 reparse point buffer to the
 response length
In-Reply-To: <20261214110014.89427-1-suruurism@gmail.com>
References: <sashiko-outbox-268318@kernel.org>
 <20261214110014.89427-1-suruurism@gmail.com>
Date: Fri, 18 Dec 2026 22:23:54 -0300
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Abdifatah Suruur <suruurism@gmail.com> writes:

> cifs_get_reparse_point_buffer() takes the buffer start from the
> server-provided DataOffset and the buffer length from ByteCount.  The
> only bounds check in cifs_query_reparse_point() is that the fixed 8-byte
> reparse header fits between DataOffset and the end of the response, and
> that end is derived from the fixed response layout.  WordCount is
> server-controlled, so &io_rsp->ByteCount + 2 + BCC can point past the
> bytes actually received; DataOffset can then be up to 512 and ByteCount
> up to 65535.  parse_reparse_point(), and the NFS/WSL parsers which use
> ReparseDataLength and never receive plen, can read past the response and
> past the cifs_request allocation.
>
> Use the received length (io_rsp_len) as the end of the response, clamp
> ByteCount to what is available after DataOffset, and validate
> ReparseDataLength against that clamped length.  Also return a zero
> length from cifs_get_reparse_point_buffer() when DataOffset is already
> outside the response.
> ...

Applied.
