Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743234;
	b=IM/rtm5Yq5eUGTz3z/ImocyJIchj2hWFie4AvpNP/vcqBAB8+SzEMNmS3dKmEGGW2C6j
	 lagAUdUmwrB+jUtU9mdH0KnqI8lp2u8IKuQUVZrzuh3jOzjT9WpwYxDhBJQsNykO/McpY
	 0e95MCV+VIWTpyCZ/7qbaLviFdpY372A6dt/Q+v+OKY+yyDtThNTpEf8t9JclV5FKs+X+
	 5M2iFNk/bJcePlxF0vxowIp4bVI4DDjMTK3mThB+eZzVCmhxo3iIB2XSzE5jSeOABr5RD
	 p4ZpkPSaU10Htv33A9SbGExhS/odQ5fqWQAgnYlWkwzh/jaBB0Ou5OMLngH2XiXwbWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743234;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=IuDIiwFzyDuTj4kH/NYJnbMVnIVegfMH3qht2qdXCU4=;
	b=akV9fOzR0yUpBxlxtWoYnlSucurASnqo5xAosB1u5NfKexvTOynoim5J9hGCYDHlEpw8
	 xkQnKk8U8OtiWI916O0TKat2CbnUdAaFiddbAd/lDAAwabbCarZUGbsqQ2zT+JkG40KrL
	 PKqfKi5WIkgTFnrbuM/XA37xswPKPc/MROirFDJjapAujkT5F/uBBeDxLkFH8T9Has7kA
	 M0wnfjJyS679Uf5KPqVzZm6UV+QuKuEp8vPL9GVDZPrtQm+rImB3rAcCtGmjt/q6leY2d
	 t3qIFTTer/QCOmD90NCW3v6PHWoS+3hMxL+hjycj3p0uiutuOXtayo1qG4VleP1D5kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=AfJikDkc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VkTZZ2qO;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127F6606A333
	for <linux-cifs@vger.kernel.org>; Tue,  8 Dec 2026 15:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 127F6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=AfJikDkc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VkTZZ2qO
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 5027F1D00232
	for <linux-cifs@vger.kernel.org>; Tue,  8 Dec 2026 10:20:33 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Tue, 08 Dec 2026 10:20:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796743232; x=
	1796829632; bh=IuDIiwFzyDuTj4kH/NYJnbMVnIVegfMH3qht2qdXCU4=; b=A
	fJikDkcQVnvRUwC04vska0DOA6wvcbLTf9Ezz24JR3MB+PZJKpFhnmb7rsSr94Al
	TA4AKGFj1EnOxPbcRd12LxNYIb1SkirEntgrhitHWDTMcxAgZmfccpGgdPbJrEcf
	mlckDqGw/6gGd7NgyP7l4aAj1JPRATMbhpf2w927Wm5mGoJNfM5vSNtuty0e3j9y
	Ylznlp3G/UgGFn64UDKl87aByFOCF3bXOzLZ5Uwmkyhti2glC9RWL7UOnkiK8FxG
	gvEXztvZM5Q0+/a9cdd97JD6KuJKLnVh25/2Ilz502zXmKFh8b6rNPhjPaQhtOjP
	9+fyYG4Exrcem133ijPKw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796743232; x=1796829632; bh=I
	uDIiwFzyDuTj4kH/NYJnbMVnIVegfMH3qht2qdXCU4=; b=VkTZZ2qOCrvQgYcGu
	noWTl8m72FGv9/UnPyF2fP2UH4wWfwEz+4ssyhAKOvx26NwZdPRSQ9yiUV7irGJt
	wFgk5Y6ORHV5Y51IibT86W761pMlujMUVrE3jKAnqpcjrBZjNDTg4uCGVfp9zzkX
	2v9S+4WB+spsp6QjmhNhtxATXLSXUDExRDHy0pmUaJcFeKwSWNYgTIlJG6CHw5dv
	Ouv99GC72TbItZXT9JPOnI9mvWn8tbu2C1DcuuHtzQt/UwTWFrXIeLbv1MvRDjub
	3ws80glcN44/wggzS1X54Lv3dRtX+QsBZmdol39s7GJeb41G2eR97h7MqZ6AgOBm
	LDAMQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796743232; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:eXdJMUqP/e3x4XDULo0yVIxarGffUK3a6ufrLeCNQkXVQuD
	a1BziUObUb4jHMxnmmr63j9D2+LIV+Jkev6/E4QlcpspGUOK6WAFfEOxI5Ibc3Tn
	yjYVJcPqL3f3N4nMajtmI5KDa+fzp3xq0EF66EwNz2URJrAqwc81KYy+X3XUUyS5
	y9ZbUyvLMuWxXNd+TQE3HoGTuc6DCl/0gtmktpdnmfKnSw2d5Zq4++nI4TrnnqSG
	DS5+IjClN8LV0QU1MfReTgAD0+FZFyh+CZrO+a0OyAwZVTW0qrnEfKCYjuHQ21rF
	qM+MJweGtVHvZNtcNAiOOxa/JP9zcb1aiP1Q4Xg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vYIxP0Ucms31EcmquuHPLwb5YwwvIakW1HFZaHjQaSw=:IuDIiwFzyDuTj4kH/NYJnbMVnIVegfMH3qht2qdXCU4=;
X-ME-Sender: <xms:PyAYa1qAhHowTXTJsUqZ_ATd27E8XyI80YiwTuQL_QpHVH81wQtk2Q>
    <xme:PyAYa8k3QKKw_XuOIhno-19oC9hTJL_IPFWcQSc3N6aL4vxm6FDVTp5uGMDJSsGHW
    2gsikiikuNZZGxrpFPvSXVOqcp9KeMhK7mXUJksE-SA_IS8bi3WWGxc>
X-ME-Received: <xmr:PyAYa2eGQgSlw6e9GXfcX2wdjh8py6NXOy5fOcyH0jzpz1g3L237beq6Jd9VHNXh>
X-ME-Proxy-Cause: dmFkZTFiE/zP9nz7RrA0dbiUH59tA5hix8df9C8BxTd4G3PEJ2qqds0oZbOx2efF+UAIGZ
    FENnlMjkkcpKItQeAF0bxnLuBRVGZb8EIdA1LBmPhB789RFVSxPOJUiRGqljoK2ZsqrB/Y
    00bbkxGzA8OrTQW+t6ryd+S3OBR8KOlLPVn65jGbOPWbnU2+avbUDnADEF+SaMsJOuZyjm
    pNQunBN5E9RwwtlUmOZoIb0ESl6JYBs6FtAFtzUqXkWSH3K9fWRXt/Ab+ZSkHPB2lL+im9
    CDEgxicmZLRGiypmS8WJ6SNVrUhYgUeZtzyeD6kVMF4zi2gZALhgOZu8CbCIujryUIfQga
    b+QNK8O0ZIR+EX3ECPxDosFza75loPNS2iuzQ+Vc3RvHMLdyyFILFG9MJtPccbgz5f9jiW
    l6nJ+35rdxvQUBrNJeAvPHzN3YDyAOpHt26CSIxjEv5STHS4HyXKt1CbeT+KBLlo4jQq0d
    EyAJ6UOFgT6driGVSqidiYvn1azfSZziamrK1avclEW1177za+AURRW84nPvPvQTttQ3oW
    CfiSoyNX9xNTFiYQayqW8aH097jHcgntkyZd+jXl31HDp9ZTTXzPxM+Ug9BO+YlKMN+CZq
    havbI6wr/Qe62TIpV6gmIFWw68Wz2HlKHTm2FjP1D4Pl5Mb0r/yJ1ETPjYTg
X-ME-Proxy: <xmx:PyAYawp6qd8GBXiM_cSEya2pquiVd-6DUP_FsQYLttprCLk8U0LG_A>
    <xmx:PyAYa4PuDHWpYvqkSLkJCw-QYcVjnGER0i6iH0UdOxV0MmRkx5X9jQ>
    <xmx:PyAYa7gmW2fW8JPGvI8oSATyKxhkqi0ukQbjIazJNQS11WfkpXBaDg>
    <xmx:PyAYazsF35u7kITtXIl5l04o_AuVFyDQsIZiTPMb-pVoGXPNZUHsEg>
    <xmx:QCAYa5zAaqBwBAibzyuT5sNi64T-h0rUXq3sARaEv4fu0kwtiu0dw-eZ>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 10:20:30 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Gael Blivet <gael.blivet@gmail.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v4] ksmbd: delete only the stream whose handle has delete-on-close
Date: Tue,  8 Dec 2026 09:20:22 -0600
Message-ID: <20261208152022.17338-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207234003.5659-1-mike.michalo@gmail.com>
References: <20261207170958.3058447-1-icb@fastmail.org> <20261207234003.5659-1-mike.michalo@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 08, 2026 at 12:40:03AM +0100, Michail Andreas Michalopoulos wrote:
> Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

Thank you for testing it.

> I can send a fix on top of v4 that does the rename under
> m_stream_lock, or you can fold it into your series if you prefer.
> Let me know which works better.

I'll leave this decision to Namjae. The rename bug is older than this
patch, so any fix should have its own Fixes tag. I will review it when
it is on the list.

> A minor point on v4: ksmbd_vfs_may_remove_stream() follows
> xattr_permission() and may_write_xattr(), but not
> security_inode_removexattr(). An LSM that denies the removal still
> fails only at close. That may be fine to leave as is.

I'd argue for leaving it as is. security_inode_removexattr() is not
exported, so ksmbd cannot call it when it is built as a module.
Such a removal fails at close with and without the patch.

Thanks,
Ian
