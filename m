Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343519;
	b=cuRtFVfyyb/DuKeYbmKZk9QD3DV7VuxRlDUUrk7kMJrCIcKLU7XC1u1Y0og9wUiWWDMu
	 kofyReRMxcH1MSG6fXC7djSzOgZ2LGLA57HZaf4YZqtw4bMlEOHtZZ8bzt0c92S439RBd
	 wKQC+QOmAu3n00xfHBM9heCH+WUNlKNB+SIBypjeTZTjFFi0c0clxEMtOuhrp8HVg/HBl
	 JSCikOMUIK5An/TqQSkG9QfoyZo0pTVioK+NT0NcPk5PkkgeRx459rhQFMiOXT68Z8rY/
	 zlrG7MkwkVTNPPyzBYQkxdYfU7xDIcdiiZ9eeW7nQngAAYUVsy15PVwwSDgUbaJAzDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343519;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=oXOpaM0uD+Fnww4uR0N+orwMmrvABXaPwBrh4iloO9E=;
	b=gUErpinxOb3mq9o2jP8jCwSz/ElRGUh27A8fGM5YorgogPkTlumRgpBlRGrG9ztJ+W4I
	 H2bAWxXvzV/9kF4h3oNF9BQebRqqogCrMm4jKFiege0wv/+hu8uvXXspOF0AyQiXLGVtE
	 b8AynMRH9EhmVowymGTm6JNkbGzHheq415fKwI/4i7W78WthZP3FG3NOOI87wl2hVWeHY
	 dmXYi963UzuGzTAK3PgjCx4L9li8TdZ6tgEV1toEoM9tSYbcweUTRTT4fIVH+wg7HkqCA
	 +acCQgRjPfayoNrGJYzlZLqkWOHawTJXtwjVXo8dsTrwk0MGNDl1XiJZ0g9wxwOsJRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atp17Mhj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4DD606A32F
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 00:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atp17Mhj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81B801F000C2
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 00:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343519;
	bh=oXOpaM0uD+Fnww4uR0N+orwMmrvABXaPwBrh4iloO9E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=atp17Mhj4Ef3WzOSYEZ3a1TDicZ6+3B8a9UKSYxy+mmhw7bBuU39kjcXcVnB5Q0r7
	 MX6BcxfFFiTrVpIPS8ng9qG0CicnZ/z3jwWq+F1udo23AuJRZIRIBuG8may8FX9wDp
	 dHtW8DylAlr19bj+enU3ABWroC09XQvbf5gs6kLcyvB1VjKQ1Wr69B7M5aMwBfcP6R
	 d77lZ3TcULJuH6oB8aSXGBguASra5liSuYNJoI6dRKZYvXbOejKJX9l2RsyPFi86xF
	 q8JGuSSLh0pywfcOov3BlcbMeGM66QZjFaxo3iFPERoM9YXGdDRHLRW4hX/RAK8TVQ
	 PdtrkHiXBYMaw==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5118deebcfso72971466b.1
        for <linux-cifs@vger.kernel.org>; Thu, 03 Dec 2026 16:18:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFwD4JR0Rlg4FQqZoueg8qM0yQfvFlzQo7IPyUz13mj1U9i4a1Gh4mpYxl0/rPxsZIpdTju0hdIjR9S@vger.kernel.org
X-Gm-Message-State: APuU4Z+zVqp/2jq6HB+UXVzuecuGMoctl+jjcyXb4I0sAfrm7Jo8uI5v
	AfTlturMAAe17EmO9MvKVnl2ciu7simcRQAR7WlFMQeMBESp3F6obYGgtFgt24ZIRZiD6qN/aiP
	H7kvdKOD4R1HtosZs//ZcDI1lV9o0nzs=
X-Received: by 2002:a17:906:ef07:b0:c40:4965:72bd with SMTP id
 a640c23a62f3a-c52621f952bmr14355566b.19.1796343518200; Thu, 03 Dec 2026
 16:18:38 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203141229.3570996-1-icb@fastmail.org>
In-Reply-To: <20261203141229.3570996-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 4 Dec 2026 09:18:25 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8EE=yR8y9pLYjDfLNXUgrkj2FNvU-qFNt+rNu59TORjw@mail.gmail.com>
X-Gm-Features: Aa3M54rbgEGnyAXi28gZqAFHhr2zzV7zGYxAHQWzjLQ8T0bJ3Oc847fEpk0qct0
Message-ID: <CAKYAXd8EE=yR8y9pLYjDfLNXUgrkj2FNvU-qFNt+rNu59TORjw@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: use wrap-safe durable handle deadlines
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> diff --git a/fs/smb/server/vfs_cache.h b/fs/smb/server/vfs_cache.h
> index bc1955b87855..26e10093b2ae 100644
> --- a/fs/smb/server/vfs_cache.h
> +++ b/fs/smb/server/vfs_cache.h
> @@ -152,7 +152,7 @@ struct ksmbd_file {
>         bool                            stream_del_pending;
>
>         unsigned int                    durable_timeout;
> -       unsigned int                    durable_scavenger_timeout;
> +       unsigned long                   durable_scavenger_timeout;
Could an expired durable handle become reconnectable again on 32-bit
systems? The scavenger skips handles with refcount > 1 and can exit
when none are eligible, leaving the handle in global_ft. After more
than 2^31 ticks, time_after() can treat its deadline as not expired.
Could we store the deadline as u64 and use get_jiffies_64() with
time_after64() and time_after_eq64() for the lookup and scavenger
comparisons?

>         /* CREATE action returned when this durable handle was established. */
>         __le32                          create_action;
>
>
> base-commit: 030c481c019bec1fcb3fd66287ad80dfbdc1b62f
> --
> 2.47.3
>
>
