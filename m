Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033107;
	b=WKcsuBcKbSfnB/9gD5KLKqpnnTN79fNWTqsCcH2vmTsJb5UCTqzNSbev/0627+qqrMNU
	 sWTfkVs6ef7uvvJ+OSmi9Jot8PXiE6Bk/gJHTIfVtzFr6bA1es7tunTsGNwbkcTTEfvkp
	 GDGnvN2CJDokjAu6mnmMFFDkzL5sthSJZpdf8rhHFi4PRR8SFk/PBAGHTCbDpThUsrHX+
	 SlQQYKRDT3cCxG3+Rcup7Ko3VoxdGOz4K3R3on6gn5zfBCI+NDAgCKGkubNWGFS5kJToU
	 sxiXiuIzlC7pyj4SFTNnfrQpbLSF6TvYNFLchIIU4GrnKGzV0AabL1UpAmzlkHYpnKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033107;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=I5d5Os3Kq8TDjbN1HfnwtP0g64ELMjaiHhNmcqhIHOk=;
	b=llkDZlS7HagrYUsgTCCLMzWCnsE0Onv0N9/Ad0y4t8m+EDIb2juzy35eYDh0rzOlRCDx
	 mqRliuScrANKNdi6pEw6LNOhHF5IsnDskOrYhfl41t58M0HM0VXZrl/+zwEpMVMirNaEq
	 ErHaTCMkZ+K3HA29+hjFIcjZS/3PWSIvEF3dBDOHW5+LSyMdwbUiFJfzJVQkS/bNNId1B
	 WYb3WETluajH4lYiy2nXYWTsezXNGVMnUCXzlKa5kS+Uhnvt8rBX4sbMi1ZzZ4rZvFJV4
	 aMyOdEfatslhy8UwNlN1lqzU7FnXnv/M/G+5Ls7Bz0Lnil7ahq0oBh/Dwvt2NtpzONw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKsMEYhX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FC5606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 13:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aKsMEYhX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 201491F000DB
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 13:38:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798033107;
	bh=I5d5Os3Kq8TDjbN1HfnwtP0g64ELMjaiHhNmcqhIHOk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aKsMEYhXtuLdGaHqGCiOk1a5lAfQ6BhbjMGJfXY3Dk9T1I1IQB6iU6RpqNB1jn6qs
	 972k+La+WofReoxGQQEaipfe1KAlXVhDrSQNaEJJIpQAj72hOB6zq6x6pF9XtnPADC
	 +MQC35pwLBh+UNGJ8ER4Ppa+NSiBZFEBB+g5GsGOXaQEY/GjaFhQEGeqZe0kt7xnVP
	 Q9Xu3w+n5Ae0auwQFY2z4XOH3Z1ESNMwHRPoDFRb9s8eXCtjJc/7lU/P86b9S6v3Rz
	 yY+gTcwILeUORuFAZxb2yqpr6QysN2yIVrUuhduGXLCqvjlAzKaoO2XsW1OlNxdJb4
	 cijyWbepXePUA==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c525b413cceso320508866b.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 05:38:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFZs3MPljdcc5wOf0scuKBZWVOtbF+9J9lMtPYB3cyaUqXoqJTFO9MaScH0tMmJS0Nd8vSOKgqzJd7T@vger.kernel.org
X-Gm-Message-State: AB4q+uFjLGUiKTRrkp12McNt868LA3lIP3t6B6HSRnnhbclV8VI/jEAI
	U7aHv0ifbx33fSE7v/QayrUOpft1ZT0nhgvIshDlKWd2/zTH1SnpIXxscBSis8hTZFA9U8Ya537
	FCwFHkyOXcVjMq9k3l+T/8D5P88Zshzs=
X-Received: by 2002:a17:907:940f:b0:c56:a3dd:a412 with SMTP id
 a640c23a62f3a-c59ea80ccd2mr391838666b.29.1798033105798; Wed, 23 Dec 2026
 05:38:25 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223074658.1563-1-fleyah33x@gmail.com>
In-Reply-To: <20261223074658.1563-1-fleyah33x@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 23 Dec 2026 22:38:13 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8+jDKN9M+N-JxQEwE2nbWV3n0YMf+1J17B+6fDR9yu0w@mail.gmail.com>
X-Gm-Features: Aa3M54oepuaRBZjk1j_352438SKfiT-XKBojEdK30qtDYb5yq3is_K391AsclGI
Message-ID: <CAKYAXd8+jDKN9M+N-JxQEwE2nbWV3n0YMf+1J17B+6fDR9yu0w@mail.gmail.com>
Subject: Re: [PATCH v3] ksmbd: check the stored DACL for delete-on-close opens
To: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Ian Bridges <icb@fastmail.org>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -5253,7 +5253,7 @@ resolve_path:
>                 goto err_out;
>         }
>
> -       if (file_present && !(req->CreateOptions & FILE_DELETE_ON_CLOSE_LE)) {
> +       if (file_present) {
This breaks delete-on-close opens with DELETE | MAXIMUM_ALLOWED when
DELETE is granted only by a group ACE. smb_check_perm_dacl() skips
group ACEs for MAXIMUM_ALLOWED. Can you fix this case?

>                 rc = smb_check_perm_dacl(conn, &path, &daccess,
>                                          req->DesiredAccess,
>                                          sess->user->uid,
> @@ -5267,6 +5267,15 @@ resolve_path:
>                                                  0, sess->user->uid,
>                                                  ksmbd_user_authenticated(sess->user),
>                                                  false);
> +                       if (rc == -EACCES) {
> +                               /*
> +                                * The parent or a group ACE may have granted
> +                                * this open's rights, which the query does not
> +                                * count. Report them, do not fail the open.
> +                                */
> +                               maximal_access = daccess;
> +                               rc = 0;
daccess may be a subset of the user's maximal access. Why not report
the query failure through QueryStatus and let the open succeed?

> +                       }
>                         if (rc)
>                                 goto err_out;
>
