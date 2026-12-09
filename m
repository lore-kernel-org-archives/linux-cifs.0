Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.193
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814536;
	b=0AlV/KC5hEyavrMvd477zBjrZ0wj1K071T7pTWCOGk0jZQWWwTpAMp8cfDX9IWmO9Yp/
	 7xO4a9j02K55swcYcqop4rmFzaUudnUOSYJN79LLkVZaXS3PdB636jNAqhaHlNiJBSOX4
	 /cadEGdmnAC5XGGS3xt+lD8tPS45KQwWx+dHzcvDMQ8mhT01DTMVIi+c+ApNzaHQ6vvK7
	 qIK+YKShrx6vozU6zMwPk2CZtzApDD5PD1zcsQZyVr6CVwEByPbI/a1ZCGfjqSIlntfFo
	 c+wJHPuQYCkbSfX/rgr0aAQaMY12KmIIaEL7FeKdvBltqnKw4pKk3NzcTPY3J+63npA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Im5ALYXW42DDYPrYFlEf0jXpZ5NseJM6xeRZl3naEOg=;
	b=hsF2JJVV/FgQ6cCTO7bHjuHnLsbiDmwScUvRHJ3i5ROjvoXW2Pq6+WfJM2IZ/x8jNb3f
	 yiqYbKLXgHoUCLIyKFq24UJI5ZcvLLif6YSNrlbkD86JayQEIL/0Bw8+MYgup2tXl/ycS
	 gkhSDiyc/BU7icZ3SYgRArxQiw/aw58EvLjptjZ2qq5IbA0JTBIdo/wst3Ff6E5bzZycM
	 0rBF9w1pPJtm39jXXTAXWg9GOCsVxss4LnC4EC5yWsRXy0m5IFNhRknQD4F3TJRLgL51v
	 Q+33MTQlqV0D77zEnzbsUvhi+hyY8cy1O4zSrYhQ+XDGYs2l9hW+QkohAMBKIxmDxOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFM7x2WJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.193
Received: from mail-oi2-f1.google.com (mail-oi2-f1.google.com [74.125.231.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0654F606A32D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 11:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0654F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFM7x2WJ
Received: by mail-oi2-f1.google.com with SMTP id 5614622812f47-539d2baa897so263097b6e.0
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 03:08:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796814535; cv=none;
        d=google.com; s=arc-20260327;
        b=qhH1uSkStL52gDk6jGiYoy8GQEqRQNAkHXK5iNeX1XrZeK8cVV377bD8J1JibQbBL9
         Or6dWLVPxvnjLtAJvT7DSvs+RpZ8CJ8BEsttwHfS8CGVkqPAQcWu+Vge+0d+/EfWPFvm
         zbVcY4TWf7bbfQzQ9HJrCEFmYTFwqcCRCPgdqRTdKruPNJLn3GlElbD2/WDLdu2ZYi65
         4IRAertpemXsDlszW1mXadGlTGocxi0g64iX/+78UJEfbCix7kSwL5EYipBf605+HNdU
         sKt2tRgx1iYwpgMy3YY7ai8z6CoSgb0IarDuWaYBpYOyQZQxxEbiNJV7q9gYhUiw0lzS
         q8Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Im5ALYXW42DDYPrYFlEf0jXpZ5NseJM6xeRZl3naEOg=;
        fh=mv6nwKtloWm8dltPU2kybaBK60WWUQes4C8wTl5Aidk=;
        b=eGiIhY092nTkXWFMrFwWyg0TFsvWRPq72xFULa9ARlHPN2QUsC3RVzqY9p4+SwpG+q
         JY1bpH0+mvsG5AhksmHZR66aoLWoqRrlfY3pf/jEwLZ298bntHxO2yz+DCi9eW/Eym5U
         /GC2pcFIT4Q1aVgKh6X0vDrVOpCpif1i/IMzldfG/rOeSdH+0bdghIlFfrAqSJsTLcU5
         CZF3z8L5N0pV1ylnHoTlAVEaDwVNNC8mm1OCSJOo2Km4B+kaO4XzRwG+R+qZ5Zgipewx
         8kQqy9Wjxxys4th37ZW4s4PhbAgl06JnOQawmzyzc9oMn1gEWEYZFxNVpD1LqpfG0Ds0
         nRTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814535; x=1797419335; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Im5ALYXW42DDYPrYFlEf0jXpZ5NseJM6xeRZl3naEOg=;
        b=PFM7x2WJgqoyTrdWcvpMrQNyOzXvFYor+OIgIZJoBroQMsPuMd04bRS3iaPbg3lRr9
         UuRJTnWnSYH38H+bjj0A41v8kk8tLZYQJnJNjTtpMN/McVDpec8lR4o62Y4hMp7SVVO1
         m/4G/KKOfDQKkhEyqPkiyeKYBuTb415xzxy76xXk2YnZ6s1lNXvkfByZmXOdJodKBwAe
         rpbIbtZpaQRnCetQWc9zfBpGtdK81pn1TiR7bXnM5KYH7d/a/UN9k/lKsoUqxnUt1tqb
         uEvxtgxLxcJ/kYgr+rb4+5BWJjqxIXFlMIqFY7tS+UQddJd3uWiuZ2Odw3O+j0Vcsb31
         iNyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814535; x=1797419335;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Im5ALYXW42DDYPrYFlEf0jXpZ5NseJM6xeRZl3naEOg=;
        b=bIjPUeZCrZ0yCrqL6i9uSklqm3Bir8EkjDQ62OcLYgqQkQB3h3VN75xyFJrogbejH9
         NDMQsFhFwGKLVk+dOU4Hx/mcWnKTRxU8e0WYNj30/Y9UDTbsBp9HAWItr/OmcaO++Iao
         3FME9Od/Y7Ob+5D+FOMshXoL9ZcQldGwc+6yWsd82ANY+eKvGj22T/+TPgAxsmd09zF1
         IeXqts0YNluUMKsQ22PqrYKKUyrxhyaO1b7F+1FzAnfh7eA9jK1rnIQSZuoTAjiBJ5O9
         F2fLY2RKT0UB5tVoWGLDIk8v7fDzx4u7oscKuvJc6BlBVu4dHFOIZ6JH9+9x371etNDX
         wAnw==
X-Forwarded-Encrypted: i=1; AL+hErG4tqMyKo1ZS40c0j01CuNHEdwnDON7erEGqH48r1QBsJ5voudqwcFvSiHJle9moHZWHXRtjSy+c0D2@vger.kernel.org
X-Gm-Message-State: APuU4Z/7E+KRTzoQDIyheDc3DjG7JJYbK+5VYkGK4adNA3RmUTnzOY+N
	f14qDfyiH+KosfqQu89ZwvRNqzD7ZyVDFOvuGdyuz87zuH9RzmAGX7lmTmKlOvZZ+z8W4dPI80W
	/VG3dG5I3Qk6HrJE2os9UR6oMvr5I/vs=
X-Gm-Gg: AZFdTZceNT84j1E7gcYQM89EInbm9G+uN3Yrvzq+sosBXFqvyq7x+ea7dHpQdBrSyNR
	WIAGflYRFcLDxi3Q3Du/+4LGplCuCbP+ioc1ptQddpnLe2l2HjtwTpgZw4e3QBa8i8q8xKLStg7
	xlDoYKYpnKqu74Ux/Ljt5BRVC0OK2N3mdWt7zuS3K/s7sdcCK2pcKjgy62MQJN+DQzxDl9AbWEG
	mjK/MoqoQIun7eBh5xYFarAZDKdLpNEFRAe53B3Uq8KgsgpsqtwocZK94tyR0NrqbB4KIKj2NgP
	tuFhZ85vEw0QRmhAfJna9SW71PDfm0PfoYGH3kjDuSsXcrdjqkgSGyEcjRKzaGLWQshzAAfeyAV
	NrdnB7idXatXlbE846PqdzJGOCmW+7go2kdzr0/t+itMmCk6GMybALyStoBzynQGv/rtjiPKsIQ
	0Yz/alhJNGfpL4rywhDVOFNoP5BDmvMEJh80mJWlIcqYsq1gw6TPDdCTnE6PfdXb1CR7zlAizKx
	A==
X-Received: by 2002:a05:6808:301e:b0:57e:bf29:e30c with SMTP id
 5614622812f47-57f93ee7763mr1720829b6e.67.1796814534820; Wed, 09 Dec 2026
 03:08:54 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207224833.16631-1-dennylin0707@gmail.com> <20261208171349.86769-1-icb@fastmail.org>
In-Reply-To: <20261208171349.86769-1-icb@fastmail.org>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Wed, 9 Dec 2026 03:08:43 -0800
X-Gm-Features: Aa3M54r8scZsDx5nF71B_HXgzKJsjOi3LIOhJmCkdHh79JfDN1UtZZxDq8CJW7s
Message-ID: <CAGEkeHfdnZ1d22QJFH2gJrD3Do2EoEKMkLd8o-jDAKDx291VSQ@mail.gmail.com>
Subject: Re: [PATCH v5] ksmbd: refuse to open an append-only file for writing
 without O_APPEND
To: Ian Bridges <icb@fastmail.org>
Cc: linkinjeon@kernel.org, senozhatsky@chromium.org, tom@talpey.com, 
	chenxiaosong@chenxiaosong.com, hyc.lee@gmail.com, lsahlber@redhat.com, 
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 8, 2026 at 9:13 AM Ian Bridges <icb@fastmail.org> wrote:
> An open for FILE_EXECUTE |
> FILE_READ_ATTRIBUTES gets the same result today, with and without the
> patch.

That holds for the user in your example. I am not sure it holds for a
guest session, though.

1. Share a directory with "read only = no", "guest ok = yes",
   "force user = tester" and "vfs objects = acl_xattr", and set "map to
   guest = bad user". As tester, create a file, set the DACL
   "D:(A;;0x1200a6;;;AU)" and run chattr +a on it.
2. Log in with an unknown user name, so that the session is a guest.
3. Open the file for MAXIMUM_ALLOWED and READ it.

Without the patch the READ fails. Without the block it returns the
data. Should the block stay for that case?

Thanks,
Hungyu
