Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161981;
	b=mvIWB2bWcA2DdqPZ8KXBQXdZd8MOI0Mf0dlxqL6e8ZxPxm+14tW1DPw0PKwO1WhOb6dh
	 camieGs1RGrCIa8yd7e8uh+sO0l/Ajrt2DdnwHdTkDPfTRrFhTt85p/lZsNV07Z6sFEK1
	 +/CYYvR05EG4tNrk0O1yq6wZpTvc+YgqyzMSz6wOh0ZI8Ga9F5fAT5I1mPSR1f5lWLHlh
	 TIRhZzDKYbYLMctS/u9ylBapxIZ3hl2KGt2Z/L16p5v9DR0tom4NO1nzEIeKjfiN82BDZ
	 JSGffKXZX4RONMSLpe7ExFHmyAEmbVbPASRWZdCYOdKR6t3Px9Ja+eSO+6YUqDJXZpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161981;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Ra6E7RYE1u65TPG0kGjH/XFPqfsZeg/sQgWwwVUig5I=;
	b=p3HMYDd9s8jxeJTMw1JsgjdZ52zDvY6WfH2u4QJazNmdiZsnVJTeEK9AKG5gK4ciRGn+
	 4XpWFTzXGOY8KQBVkP+jTs/V1w3dIXt58KupTwHL3ew+Jy0tG/33Bv9gPMvRPX6yWkVDb
	 Kf5wfmD7oXjo2gP/ogXI36yKiTOsMwKNHj5xxBxoYpjPbcteO5ndA+0UQfVawPFa8LRCA
	 sHfaa9LyVDekaIjGxdrvsawEPm+LVtQ6p2fbpQCP96epeO9sVr5j9IBkBiMYJd1zL15ru
	 xRqvG4Kx00xIzoLbLANp3rONoEtV0JpGW6VkUjt38KFufTpeGjW9/QJZLC0tRXDv/MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogZ6cka2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8898C606A31F
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 01:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ogZ6cka2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4147A1F000DA
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 01:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798161981;
	bh=Ra6E7RYE1u65TPG0kGjH/XFPqfsZeg/sQgWwwVUig5I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ogZ6cka2oZc/40NDAz9g/ChEcWE9j02WBp5I5Rx/UyZ0T5oBTh34Q7s2gws0Kq0Rg
	 Efd+z2mA7nsnFHq0RcjKaEXyQ9DejhHgVZUHzN3iv/VjmDa9LZoG/mV/bSn2Gte/Us
	 /9CkSb9hFNTxFpy88gk2+r930rHzFqD5TlfUhuWcPt/lGs9/5Q6FMElU46HRfaaqIW
	 rYwmC7Zopqmvx6GOOhYveO7aa+G9ushY0YHXY8wuo0rFS5On9PpjRbFKmVigdt8u9a
	 V0R7wdMxDcACMyOHaH/PIN/wdra7p/g0Oxq4O3IRDJb6hPQjp2z9QgdJtRv6Km7v0N
	 eHWFBRbvJ/DXw==
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so853385a12.2
        for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 17:26:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG6yZvKrFRE2lNfh71fQaS/0gEdU6VTsupF2QTWRZr/0HRF33poIboJBgNn8uYJ7Bb6KJgCW+IgBYXX@vger.kernel.org
X-Gm-Message-State: AB4q+uH1q+vkM4DEb2yNzV/iHmy6nmFQzKBEkYfQVz1jomVkNzmTkWbw
	lb9wZ93NlXTWciQFAyrIF4pWjsTbQkdM3NuQQppgGI7b/1BmKWeucDQE7orJlkAL8cwjD9q7jhV
	k4+6vtSa+MbtZApyI6Repvzc7IOeNzj4=
X-Received: by 2002:a05:6402:2422:b0:6bd:2ed4:d103 with SMTP id
 4fb4d7f45d1cf-6d2ffabbd70mr5819875a12.33.1798161979971; Thu, 24 Dec 2026
 17:26:19 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224011903.712-1-choam2426@78researchlab.com>
In-Reply-To: <20261224011903.712-1-choam2426@78researchlab.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 10:26:06 +0900
X-Gmail-Original-Message-ID: <CAKYAXd__wc15nDhF2Z9bYrTxe8HvioYkWQa0F1OUXYrB4Gu5KQ@mail.gmail.com>
X-Gm-Features: Aa3M54rEJ2_m7qjaz4Ah_yHsYfQ_9F7uA2GKJMg91kryqkGDOwEg3e7AuDElfGM
Message-ID: <CAKYAXd__wc15nDhF2Z9bYrTxe8HvioYkWQa0F1OUXYrB4Gu5KQ@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: apply the remaining byte-range lock checks per open
To: Yonghun Shin <choam2426@78researchlab.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -2207,23 +2207,23 @@ int ksmbd_vfs_copy_file_ranges(struct ksmbd_work *work,
>
>         smb_break_all_levII_oplock(work, dst_fp, 1);
>
> -       if (!work->tcon->posix_extensions) {
> -               for (i = 0; i < chunk_count; i++) {
> -                       src_off = le64_to_cpu(chunks[i].SourceOffset);
> -                       dst_off = le64_to_cpu(chunks[i].TargetOffset);
> -                       len = le32_to_cpu(chunks[i].Length);
> +       for (i = 0; i < chunk_count; i++) {
> +               src_off = le64_to_cpu(chunks[i].SourceOffset);
> +               dst_off = le64_to_cpu(chunks[i].TargetOffset);
> +               len = le32_to_cpu(chunks[i].Length);
>
> -                       if (!ksmbd_vfs_copy_range_valid(src_off, len) ||
> -                           !ksmbd_vfs_copy_range_valid(dst_off, len))
> -                               return -E2BIG;
> +               if (!ksmbd_vfs_copy_range_valid(src_off, len) ||
> +                   !ksmbd_vfs_copy_range_valid(dst_off, len))
> +                       return -E2BIG;
>
> -                       if (check_lock_range(src_fp->filp, src_off,
> -                                            src_off + len - 1, READ))
> -                               return -EAGAIN;
> -                       if (check_lock_range(dst_fp->filp, dst_off,
> -                                            dst_off + len - 1, WRITE))
> -                               return -EAGAIN;
> -               }
> +               if (!src_fp->is_posix_ctxt &&
> +                   check_lock_range(src_fp->filp, src_off,
> +                                    src_off + len - 1, READ))
> +                       return -EAGAIN;
What about alternate data streams? check_lock_range() would pick up
locks on the default stream. This already happens on non-POSIX trees,
but this patch extends the problem to POSIX-enabled trees. Could you
handle streams as ksmbd_vfs_read() and ksmbd_vfs_write() do? The same
applies to dst_fp.
Thanks for the patch.
