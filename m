Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278501;
	b=bvS53T//E3q9HdzYg6FKhyxlO28xn61XbtrY1rKXVdzUkhnQqw5CCq+AWXgAQIdEX33F
	 d8uL+m/XWpjTBG3/Pjt6ZKq4eu6OT/sBp83jR/cpejMXBguXt9JGRsGkFQbRE3o6pMUlU
	 w7tG+QFkI0OXENut+aHp30zoqk279GW7JfhEDXw5u7sVTDlSkUBHmLMSpU4iAadgZJU+J
	 DMQavujgQdeDNm8tnOcXUacVfBYir0tsTjwb6sxu5LJLMxcMS6TCv18GY1SgL6dYoYTDS
	 N7S0w0DA0yPePaGQy7pyI7oGi7ItfQQFbUIq+mupWGA2m/JFu56nM9kwGKqmz9JStYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278501;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=bVQtDPdDjt2zgzktUHLnuUHIpdNlSRPZQFZ1E9O/kVM=;
	b=J+n6d6fn9bqOVyVxnNBMtzdVFDThz8ZBTrP/5HXtBgh2v17RDSz7KuOz/e9jRkU1otpG
	 Caq5pNt31jazIMWbfwr/3c2ueZwfNbtHdUKIkYRxqAFWW1Q10C+HbZJgn+c+khHmHIV6G
	 JyrDkJ7PHS2rft2U7zIU6lRewKfHQUK8SbAOqqm2vih14V8B4JI42WzjmLyy11KxIeOfu
	 XDp/LG7JBgMdiveUjE9LlFSk9ZimiuxvSMwbD9O/ToEBs9JTtd7LrPGnATO4+FNr9HNu9
	 tEl3N/xQ5ZencjofBUju1yG+MJ4cJmjaRsSiKpowRnZ0lMRdEpbj38UAWnu18p0klOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q55SOXc0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFB3606A336
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 06:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q55SOXc0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A57211F00899
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 06:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796278500;
	bh=bVQtDPdDjt2zgzktUHLnuUHIpdNlSRPZQFZ1E9O/kVM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Q55SOXc0l6aVbbRep9DX63veX+7k1vq7W5KYzxyQp22htuG5fXhy2H2Ua4isqGAbS
	 Cf5+E/IV+ziwhuNh0hCETAWNkQve9nD+I7zyplRlFmlIl7p4IfXwu8dAmAw7oGEEYR
	 CvrYBqmSxi9DS9fmGU1moOuvv/VwtP63GyIrOZzvS4/0TklD8NNaRZ/kEuEy0buJ3h
	 Qju3cS7i9l4hc1BPeYF4FxBxArUk7vEBiQy/N5+MBuC895PP4KuMAEDnfX2pYG5X98
	 k/rgC7ayk7iB5Z4kIDHdjFkDlRnraLkycE8oavFpS4YGMOUFf+1EM0w2fJJIACaEhh
	 BS7Suv/FuMPMQ==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5127c7abd5so2137460666b.3
        for <linux-cifs@vger.kernel.org>; Wed, 02 Dec 2026 22:15:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG5OuMkbz4Ss9r2blkzIVgaalDwTcvkLTaGc1ZEpbLS3UbPD4UIf9EfNSbv5HoXWp5MSXdnebw/PDvb@vger.kernel.org
X-Gm-Message-State: APuU4Z/llsNYPHFmJV7ac8Pchv706aTRj3/6mUB3cuL2XVX2qRt712Hq
	+lad4eit14wyBd9OmD3x8jJmlBMWc3F7A/teAXurgNjqwJa9MDgoySfjqbxVoN3asZRf50VWEwI
	+oHRPOUpXmmcsxtj8bx0uy03PdwGpWCs=
X-Received: by 2002:a17:906:5908:b0:c3f:d8f2:f08e with SMTP id
 a640c23a62f3a-c513aad1aa7mr2550082366b.44.1796278499310; Wed, 02 Dec 2026
 22:14:59 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202012941.2332340-1-icb@fastmail.org> <20261202012941.2332340-2-icb@fastmail.org>
In-Reply-To: <20261202012941.2332340-2-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 15:14:46 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8Z90HksbnP3SZnOPq3b5WJWdd-keATQp5DcHophkTs2Q@mail.gmail.com>
X-Gm-Features: Aa3M54qm_Vd48Yja02flFOBjmpoXwjPC2Znem5Rr5BBuyuIFB_ry1TeGSpsQvo4
Message-ID: <CAKYAXd8Z90HksbnP3SZnOPq3b5WJWdd-keATQp5DcHophkTs2Q@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] ksmbd: share one stream object between the handles
 of a named stream
To: Ian Bridges <icb@fastmail.org>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	gael.blivet@gmail.com, linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>                 /*
>                  * Attach the stream only on success, so that a failed lookup
>                  * or creation cannot delete a stream when fp is closed.
>                  */
> -               fp->stream = stream;
> +               rc = ksmbd_stream_get(fp, xattr_name, xattr_size);
If ksmbd_stream_get() fails with -ENOMEM, the xattr is left behind.
Please allocate the stream object before storing the xattr.

> +               if (rc)
> +                       goto err_out;
>                 file_info = FILE_CREATED;
>         }
