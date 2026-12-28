Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438767;
	b=xV/LzEF29Dj9/H0Fes2Tk3a4XrCD7tfaQgBZBuf9/g6bFx/awn7rELFquMz4O3rBfQSl
	 MVLwtm4SNAGSnC2lvaWUvzzULYhmcIfYtCXnkgHhQUaTigN6MeZR2HzDlJYbPM733RkR6
	 V4kPoPxy65T15MDUajrHgTeQLzscjb3/WQwXfKK1+zDRl4ZJxjNcwhXxpNtNilGJyH9Cp
	 ZKcxR+yYz7YnNxylxomhSbWrMpoHn2siMx50XP7388fod1CnfiI9PzhgogGXlknUwhPBx
	 BsIKC0eeMKyeX1JKF3YMb6cbz8IUH5u0MpUIFSyfoKc5LTfh/T44Y2Rnq/4TkNVtAlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438767;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HLtF1sV0I4MwIiPq0sk4BGqUIuj66LbGZvHUAXdf5fw=;
	b=ac1HKkOG5zwmfBA/xUOJOI4iHkZK6eE9Tb9Q/jWt2miv4AE7fOGAnWM/eECt2pIGvJir
	 HtWj5cOFKaP/HYoiUC3ReR1FHAHtMsf+zFGIFanx/OuotZQnYgCiMIxBprOAIpHNHMVvH
	 RZct4PNeKalKOe7wImQ3AXUwRAjMZj2IvsFhjhMA31WDYrIHWpG+1WCs+NofchWw6+WMD
	 Oz6tC6STOu+R8Krrt/KGpz2Twen04CQPiy9Exbx14A3wkMF/L/Vt2EIsCePlhFTa4O87F
	 pf8Y1YP0JU1pYg+njmx9lGnFUO+/7lj9aLEAYTzk9ojv04hdE6OQr9M7R1GQeCWfVGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JL/scXSN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B8E4606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 06:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JL/scXSN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742B41F000DA;
	Mon, 28 Dec 2026 06:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438766;
	bh=HLtF1sV0I4MwIiPq0sk4BGqUIuj66LbGZvHUAXdf5fw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JL/scXSNt4Hk/krZu/+7UTKt3w4kexlhnFFYLSLpu625pxC2rITimT+HkN4wMa7Wq
	 ZGKcVAhkJVZj/ZYfoA0ILLX8NQ1WLkc+Q2/v2LcJeYPyCreXAt59RJeGHKBcyfJXgu
	 pdhKBUFOkGMmcEF6IY0RUvdnhMnXrkIscDar54eh12rwZuBFlpNKWxD8tOPKPUlmPX
	 JYHrfU/Dhn5IFpHvwKgExXbjYoxZ98AIlxSLPDS+S2nzcxgmmeAlQTz4PN9jO0/Jnm
	 XazXLrCJp5OTNawzkdmR2jzx37tJq9eRl7i6nYJ92MTB5XxURWaYPwT7G+OEQQXQ4c
	 1Xr0PI8+Z0mzA==
Message-ID: <sashiko-outbox-290057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: always initialize struct msghdr completely
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicholas Gould" <ng.contact.secure@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261228061327.219738-1-ng.contact.secure@gmail.com>
References: <V1-MESSAGE-ID>
 <20261228061327.219738-1-ng.contact.secure@gmail.com>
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
Date: Mon, 28 Dec 2026 06:19:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ksmbd: redundant msg_control and msg_controllen zeroing in
  ksmbd_tcp_readv()
--

commit 40774221f443a4993e8d2711e83256db6aa571dc
Author: Nicholas Gould <ng.contact.secure@gmail.com>

ksmbd: always initialize struct msghdr completely

This commit zero-initializes the on-stack struct msghdr in
ksmbd_tcp_readv() to prevent uninitialized reads of msg_get_inq in
tcp_recvmsg().

> diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
> index 09ec711996259..11e12f1e87fb3 100644
> --- a/fs/smb/server/transport_tcp.c
> +++ b/fs/smb/server/transport_tcp.c
> @@ -423,7 +423,7 @@ static int ksmbd_tcp_readv(struct tcp_transport *t, s=
truct kvec *iov_orig,
>  	int length =3D 0;
>  	int total_read;
>  	unsigned int segs;
> -	struct msghdr ksmbd_msg;
> +	struct msghdr ksmbd_msg =3D {};
>  	struct kvec *iov;
>  	struct ksmbd_conn *conn =3D KSMBD_TRANS(t)->conn;

[Severity: Low]
Can the explicit zeroing of ksmbd_msg.msg_control and
ksmbd_msg.msg_controllen right below get_conn_iovec() be dropped now?
Zero-initializing ksmbd_msg already clears both fields, and nothing
touches ksmbd_msg before those assignments.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228061327.2197=
38-1-ng.contact.secure@gmail.com?part=3D1
