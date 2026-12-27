Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338444;
	b=KLHlagmu5XBzdg+doq9JrLjADHo9qXrN3J4xJyrr8DqwbXcBF++owiZla8nMOAKdZLB6
	 f4A+U6dot2GlDyjoznJDdhARBGAmymhUww/kjwLOC+e0Q1k7Kt1A3NgJr3hNDfCN344Kd
	 Di8DNZhL+MIk15HhBXhwQZ6cUAfJ0Jq5V1iCSoHu7AgNyJ/s6z9SoeKfxatgU+SR3QUxF
	 pkzs8HPewf0WM8NkFvyTaN2paZtqG+fQCtxho9zHJJ2b3wRYsEj+KyMtJoJ3nw/0dX7EH
	 b1c8owX72LDxfbxT3LloktjgE1TWtutu63EJvQpXdoSKUn7tg9P4t4iE0Wu0udu3mgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338444;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ksC5kvtGqAnXEHtaPPqzwFRDvHDGH5jgdmwMubdGIGU=;
	b=uhqCQOHs4zIfVKnWCADjvmpHRXeWl+MCVG2eTvHO5CDBoNH1O3kIqkXlUcgXBhD5CSW6
	 SqTN7nqB8q7QDH5F7953K2xb5TXwWzCY6ccew56zZU+a3Baq32LPshqwTbhQJE3RmtNdP
	 dIJJtD8F4YZnEEx+HGJ0YSzFGiztDMJZhTouJJSl87OvsKcV/n7WRXQd1IcFE1gE7MfHZ
	 jymxtdm5mfMzEUVQorD7ZDAtfMqKtKrFe2qIcJHBGWqMa9yYfWJx1u5JbZ17EoWP8RlWA
	 AP7VmmaHwdsqtarWI7uuXWZNirr/U/58ZdHF9Yzr7r2wPNJM+9sN4oJnOA7UZg/QRKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMOPQZRI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D993606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 02:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMOPQZRI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C811B1F000DE
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 02:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798338443;
	bh=ksC5kvtGqAnXEHtaPPqzwFRDvHDGH5jgdmwMubdGIGU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lMOPQZRI1sa31Z0yN/1WCgPUeIdZXyQBRCfLi25yFl0CmLd4jEUjXygLCDw9LVts3
	 bvY0U3KxEBg9c/WBNqd+1k7Uuraj9ceDIpSMXsBnbrAGGsJcXVurfq0YBDy73RSMH2
	 1Uv7CArJQDLujphQZCejmdkxDuZNYMzNTw0uXaE1YDE7Ag4J9K6IbZ4/3bPF79Qjtc
	 yaiFuw1WpP/dnT1O3XQNI6d2dOgsYdjgzTg1lA63ojiWpX+eBsbDTVBtBRKpL8d3yS
	 QO3OwLsuXLbvBR7K1UBh8ZpFw98t+iasvvjdpbiuF001z8Yr4kgxDINo3Ik5aSaoZf
	 kKo3nZXwo7vhw==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c566eb60272so679873866b.1
        for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 18:27:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEHiEFkF0Cn/QAF5Tj9z+gIZGhE3+5/3ts4DiPXBUNI1nTlvy1GPTd9ybhA17WHb2tcNIcG++8S+RVP@vger.kernel.org
X-Gm-Message-State: AB4q+uFNNVoV8PpENJ070c+QaIj26+4CMWhN5XKP/c4PZqWlucpuCwji
	luOXZjiQZKN6BIul9/ZG3JAx7CbQwhNZth9jSQBel7NuOuSzcSsC5sumJfs/NiOAdWs9wUeCxDU
	3wliM4KK/SDWnQ9pzAxg5Sa5ZwdAMAXs=
X-Received: by 2002:a17:906:478c:b0:c56:b12c:c538 with SMTP id
 a640c23a62f3a-c59ea81a87amr993180966b.29.1798338442426; Sat, 26 Dec 2026
 18:27:22 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222122317.2692-1-fleyah33x@gmail.com>
In-Reply-To: <20261222122317.2692-1-fleyah33x@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 27 Dec 2026 11:27:10 +0900
X-Gmail-Original-Message-ID: <CAKYAXd82CgyA5iqcDO0g_c7dj6ngHOUJh+UdF5r4hCrLC8x3fQ@mail.gmail.com>
X-Gm-Features: Aa3M54pn1-z7ru1f2TzO1w4w2Ah2RTxC_E-z4TtknyNUjPRUp-PEP-Kc49m47Yg
Message-ID: <CAKYAXd82CgyA5iqcDO0g_c7dj6ngHOUJh+UdF5r4hCrLC8x3fQ@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: check the DACL for the access an overwrite needs
To: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Ian Bridges <icb@fastmail.org>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> +       /*
> +        * An overwrite needs FILE_WRITE_DATA even if the client did not ask
> +        * for it (MS-FSA 2.1.5.1.2). So does a supersede here, which ksmbd
> +        * implements by truncating, although MS-FSA requires DELETE for it.
> +        * The handle does not get the extra right.
> +        */
> +       if (!stream_name && file_present && overwrite)
> +               needed = FILE_WRITE_DATA_LE;
MS-FSA 2.1.5.1.2 specifies DELETE access for FILE_SUPERSEDE. I
understand why you check FILE_WRITE_DATA here since ksmbd implements
supersede by truncating the file. However, for an attribute-only open,
need_truncate and fp->implied_write are both false. This change would
fail previously successful FILE_SUPERSEDE opens even though ksmbd does
not truncate the file.
Can we limit the additional FILE_WRITE_DATA check for FILE_SUPERSEDE
to opens that actually truncate the file?
> +
> +       if (needed)
> +               rc = smb_check_perm_sd(conn, path, sd, &needed, needed, uid,
> +                                      authenticated, strict);
> +       if (!rc)
> +               rc = smb_check_perm_sd(conn, path, sd, pdaccess, raw_daccess,
> +                                      uid, authenticated, strict);
If the client already requests FILE_WRITE_DATA, we walk the same DACL
twice and may also look up the POSIX ACL twice. Can we skip the first
check when *pdaccess already includes all the bits in needed and
FILE_MAXIMAL_ACCESS_LE is not set ?

> +out:
>         kvfree(sd);
>         return rc;
>  }
