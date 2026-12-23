Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026367;
	b=qpmwEk5St+XrCEsqAryZ+tblg+/tll2uvtWNRr8WjkX8X8vb2h36y32QtDx1AxHjXkGQ
	 S0e9PV2lmnmkeh9OWZj1Kn8CcnnweZNAMgcPzfBvxu00Sc3Sr1Qf7NFp9crgA8BWhtsfa
	 XTsfwxMNq7/KWuwyqfMzfaBUaMae7esGgfsH7RpYd6GNB7tv6PcXgu3BlSTn7+Q2km3YQ
	 Mfkbu7ouqp/CH2P7C+RjoRdcQ1abNjJtZjEI0mAAhUXDUb+HyXaxy1Y4SYDSIYrERMlwn
	 AYTR5rY9AGxkGjkmsTk5yBufvF4D5PFHsvyM8O+VjsJ0m1hn2xZwl6+1djznIZk5iuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026367;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hmllk8KBqil14bm4NWJhm8IuZyvsbcLnFDYMqgCYI20=;
	b=kw3znuDjP71TMonhXaAggc7ca21JLv+cap3nMRe+C2GrrA48yLwMIPh+H3zhc4hX+AZJ
	 bKi95/RKT3YnfMhPSZ7Vn6tivs1nlZz2eBLMHTdAe2dVPye8RY4Yz3nen62dvIYzKJMRN
	 iw0t0JLZPf1ciVD2rBqC+J7Jd57skCivGVLwvPaGK2TbZPoDayakROHUiTgfX83q1GeDc
	 nZw1SfOUVyWsddnwA7ETEhufRc18MkCje1+6aFo2YWpUtPWfb8Dc+yZC6WpdpXGQ/NMsh
	 c/59cRWKQOdL4AYFyo4DBSgrnN9Pvv6cdUb9Di6UXpQ0EbycRSHGTZ/IhsMxvTR5ERw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TujR8L3S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2261606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 11:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TujR8L3S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733251F000DB
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 11:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026367;
	bh=hmllk8KBqil14bm4NWJhm8IuZyvsbcLnFDYMqgCYI20=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TujR8L3SOIkyNYHa3N8Tex4y5WVYfm5ycZB+4NTvivKdWV+RcY2weflztGqlAccX7
	 KaHewg4LvoIERrY8BMCh+aytGuOb/EymHtx1+8xw3KbrK72eXLHNxwY++N6qykp9IN
	 XzNkY6fM2ZOoKZW/kicxSyUGx9cEqIAQHfK+7G9I80KX4588qIsk58JayMtpUkn/He
	 G+1kYNwjffHw6OQJ/+b1/h/ytm7ulQNZESpHf442Ik/Hi/UPa1z+a61kFbCMOxqmTU
	 X9E+AO3/fFjp02cU3mw7nqQxL64bNY7gLHOd4HimiFDkUG17dPT/q5XQS58bO4gQBs
	 vVDnoGnee5JlQ==
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so1875991a12.2
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 03:46:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG/fhAqxbTcs7GPk6y8bLCRTbAmJ7d+SthNfqatuLJJGp0NsXqn+3bAbmnzdnZBX2m9rzTsVICjtFN6@vger.kernel.org
X-Gm-Message-State: AB4q+uEfZTiOO9cQ0clPmNh2pGDBf69mtzSkzYMzQfSWHzoKSkZ8SOwu
	l4fcePOoAS9PYepPRNXy5NTpq8I3tphde1JuACqLcYO6qulFmlo5AhJ3tEDoHK+MOPVKJbYEXkD
	CvkWE4Djp2L7hXJVdXscslgfWFKxeKis=
X-Received: by 2002:a05:6402:2753:b0:6d0:af82:8955 with SMTP id
 4fb4d7f45d1cf-6d2ff4f01e8mr3289512a12.21.1798026366129; Wed, 23 Dec 2026
 03:46:06 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179782946959.3834726.17245384094853828538@otcaix.iscas.ac.cn> <179790806011.1290947.7545973987673546199@otcaix.iscas.ac.cn>
In-Reply-To: <179790806011.1290947.7545973987673546199@otcaix.iscas.ac.cn>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 23 Dec 2026 20:45:53 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_tNsL8ZNT965SCQPf1C4oOSTv=1_EsTUganXE-TQLt2Q@mail.gmail.com>
X-Gm-Features: Aa3M54ojDIrAUG-2ainxrteQRXXoU36AfFUmRU7najywbCGNp7oFB6RmDRnIIPU
Message-ID: <CAKYAXd_tNsL8ZNT965SCQPf1C4oOSTv=1_EsTUganXE-TQLt2Q@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: remove lockless waitqueue_active() check after atomic_dec()
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 11:57=E2=80=AFAM Yang Wang
<wangyang25@otcaix.iscas.ac.cn> wrote:
>
> ksmbd_conn_try_dequeue_request() calls atomic_dec() followed by a
> lockless waitqueue_active() check without an intervening full memory
> barrier. On weakly ordered architectures, the waitqueue load can reorder
> before the decrement and cause missed wakeups.
>
> Remove the unordered early wake_up() check and invoke wake_up_all() from
> both exit paths in ksmbd_conn_try_dequeue_request(), so the waitqueue
> lock orders the decrement against waiters.
>
> Found by static analysis and manual code review. Not triggered at
> runtime and not tested on real hardware.
>
> Fixes: 43fb7bce8866 ("ksmbd: fix broken transfers when exceeding max simu=
ltaneous operations")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
This issue has already been fixed by commit 92611129a19a ("ksmbd: add
a barrier between atomic_dec() and waitqueue_active()"), which has
been merged into mainline.

Thanks for the patch.
