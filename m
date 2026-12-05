Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474476;
	b=yvdEPax7B6f0ukyG+nLEit8s3DWSWrx1k+fayW+ch3inUdJt2TIiQhiAB1aOTwUpZmBu
	 fholpS0dZ57OsrIULgfp3m9A43GiIDajT86gMGaxCJJ3jGi9PZlvL7SBTtbOPe60a8sKF
	 4gr4irBk2X2KB8AwUnN0YNkTYNOBDFsX+91HChEw8OtCZDNVN7ePEMSi9BJznPY5p8V+e
	 +wK3bx+dsJB8YuL+Ep+bk+tX6NOslimBrHv1M0LEA3YcvGk4kbVo32VYlXAkyyn52O0jL
	 NNKifVFuHplAXl0tuTfHvlP1uHfssNTH30h+XGj5g0e5Z5iQf2OPIPOXWhGwVYF4gQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474476;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=DMfgqf2OPbJEf7TITDQiAQLpcBxTVluQG70CNj+ZLbU=;
	b=y7i13ZI6VRTVO2Wt/bm3wSHpctQ1uDXwvfEdg0HoKMCO76RS/nhnSX9v4zPplhTWdDHQ
	 isBQOGa2yc+ZOH48JMZzrlgZEfoaSSjQ0rx6dlsdK0SCe0OL29Zc3Uax4E70NuD+q0+ni
	 wIQPMNdNUBxXfL2I1UEr/+NjIeV7lIlWA2MvCxEg99PA+6LCJ6PLhYQMnoIi+8MlYl2pw
	 vHa9xgtpjzexQ/DCFdmLzncJ5JYY4E6s5fN0Y32i4vWSV5A8wc7u/H2PCl3pHY83Dr1sZ
	 n+4uuHYj5YYkmqntlP/utowztkaVBWhUhGHBn0NjgfCx7UBLpCKqp6EaBBVKx2FScSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KemhRv1k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2511606A332
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 12:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KemhRv1k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E67F1F00A13
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 12:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796474476;
	bh=DMfgqf2OPbJEf7TITDQiAQLpcBxTVluQG70CNj+ZLbU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KemhRv1kGf7FTs12Kf0hcHKxyfMo4bmxmjYQyIgY99aJ5xyNy26pcrZcmjQcbLCY1
	 HZY9USXgFScKcC8iYC7diwLud6HZgU5+knZ2L3y9Hu290GCOBNQMQ7t3sZeid2LE7I
	 +3ZjjCbmQY57jFcC0kSKsxYFG5TCbjI9jG/pYuqDqmeu+up6EiUPMaamvoxuvcnWD7
	 8zc05d7ZAv/LoCKH5nH8h7p1XGo9jqE8b7kizQF1H50vmydbn3xu9hRZGHGicIPtAf
	 xgz7x02BKYDkrumWnMwDeksz3T5RMQwaiEB1ILpkw2LF4pDnXDp0NbLQCHz/cuau0h
	 Hl47v91ARZ3sw==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5545be03dcso1121766b.2
        for <linux-cifs@vger.kernel.org>; Sat, 05 Dec 2026 04:41:16 -0800 (PST)
X-Gm-Message-State: APuU4Z+bgMR2JO2A2b47AUUbfjWLUgdfNy3+aYrHWIrdACUgjb2hFmFK
	AsZ1ZWoKXyXwuUC3GUQGSaCoomR//4MI1wNTvfNKDUOTNHaiG+nuBtuncVP4FZ24NS/c7JbmL1Q
	ukDT+kjxk7uzQWtFLgDvylO5U89l3Rg4=
X-Received: by 2002:a17:906:3d71:b0:c53:4e29:4cf1 with SMTP id
 a640c23a62f3a-c534e294e65mr99857166b.48.1796474475168; Sat, 05 Dec 2026
 04:41:15 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ksmbd-match-pattern-overread.20261205@iiitd.ac.in> <20261205101738.229603-1-piyus@iiitd.ac.in>
In-Reply-To: <20261205101738.229603-1-piyus@iiitd.ac.in>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 5 Dec 2026 21:41:01 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8YjBiFo9=9gZw1U37Lci7yi0BC1yiqA8AtSy73nR_MMQ@mail.gmail.com>
X-Gm-Features: Aa3M54ptaMXEHViYmYqev8knbMmm1UluzLHuoggbAFj98q4F7iF_X6tKHeDrlbE
Message-ID: <CAKYAXd8YjBiFo9=9gZw1U37Lci7yi0BC1yiqA8AtSy73nR_MMQ@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: do not read past a directory entry name in __query_dir()
To: Piyus Kedia <piyus@iiitd.ac.in>
Cc: linux-cifs@vger.kernel.org, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"

> @@ -6832,6 +6833,16 @@ static bool __query_dir(struct dir_context *ctx, const char *name, int namlen,
>         priv    = buf->private;
>         d_info  = priv->d_info;
>
> +       /*
> +        * The filesystem need not NUL-terminate name, and the checks below
> +        * read it as a string: give them a terminated copy.
> +        */
> +       if (namlen >= PATH_MAX)
> +               return true;
> +       memcpy(priv->name_buf, name, namlen);
 Could we make the veto check use namlen and check the name directly?
That would avoid copying overhead.

> +       priv->name_buf[namlen] = '\0';
> +       name = priv->name_buf;
