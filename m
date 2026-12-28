Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459637;
	b=2V1DaVtq7hN2I9AbJpKjrKmz32gGL7+7BrFmy2gxt2RlnRe1wrgEk8Dx3oqJVcqaJpLh
	 YznSI/vgL4RJoWjoOLQ194hFtPVmChe6CCSA5qdmwDxPda2dfGDhxZLbRPaqI7uWEQGFD
	 eZ5Z5c+Af8tBpkOk+YlOsuLIvf1mv4AfAyQqh92jl1kz9vPyx9O7Kcqj+frTOXFMwJnwA
	 J1fp7qQ9A2JrjYK30HRaP43QFVC8eHzTtF27VyXh9ibjs77fV+Kq+2G4M2+xO34kfc2Xm
	 tCKZY2gaMz+/sbYPW9RAuODca6iHkiRHHECP46iaa+6C6jjoiJyeOU4gaqRmTEBtZoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459637;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nqNB0fAN51DjA2mePMQAmoGE/gB1QAac3G4l5z9nCI0=;
	b=Mbgb0gPFTkwMKsF55yYUpe6VW5uvAIWPslWXe5GkpJtEcS/uEJDv0MsyNpYfCc0+qRts
	 SFz+rnUZp6ZIoEWbIf6thXNTqWMy6WXChVeMZSSwchHhdEFZ//cv7oDC9/bnra0biUCww
	 8CpOsH8CEkp9ZaTETfx5FirE4X2/j8MN9583Eal03RqpYumJ90oVxaIlehCsc10591jbC
	 OGqTnCJQ/bEMIiW3uF0EE2c6uLgNdmYdS0kqAUMMStzmT2bQhHxPRNDczrgdkIlHIU+XI
	 IQiIt0yOgjHDgU/tRDj3P4BiutNulV/k5s2Nspib3MLma6ZDhOKZ6sGWVUK9hDa+AvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAHOof2S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73053606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 12:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAHOof2S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39E0E1F000DA
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 12:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459637;
	bh=nqNB0fAN51DjA2mePMQAmoGE/gB1QAac3G4l5z9nCI0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PAHOof2SZ13IBLbjLRsg02U8DvXfB9cXpQeRtGgiTGaNYLp0wzB0dWSL+eGqTbZfP
	 9susqB+r2DpTFtOQWtoVDLXTnWg0WhvHiZh8NmeFHqhwcBtm5Q/dygeX9Bk38TabtW
	 H5IMFAJdmsFvNDZzMFGOIYrSJqrlUbA0gbk6To6xUhonth6Skjbo/BWslKNjxnc0M3
	 RiibuV8wJ1xFSLX2B8zbroq9Vh0YBPaz+tiu/h+WpBWqYV9+iBqUEVzR+uXHWeFF1n
	 N/IrUPUd+EIddk2IPy8Cl9vyji/Pvs8FyKXe6VytzY7xas8Lb7yFrEzkMqAiwxz0Gj
	 Lj8Fzo6JmTzng==
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso4384230a12.3
        for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 04:07:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFKzsUGBbT9g6DokS9c1eHCYAzczoDJ1/+8LCwGSxp7LG72X4ckil65zF3tFmQAHpdZLcvGszeFS5KK@vger.kernel.org
X-Gm-Message-State: AB4q+uGzkC1Pyv4Bs9NsxGMEXUmDh/p07a3QX0ot4l1GssZH9gnpZtqh
	j+kADLWQ7+lhBWtbCHY7gYGgk1uNbEQEbYk7GP4nrMq+kLl3rpzVWMyPoYn2nzUSnAHCf8tfcrg
	gN7DwQ9kaz+4gKCrKszfOtNbsq3gLLPc=
X-Received: by 2002:a05:6402:1cc8:b0:6c4:99ba:e8d4 with SMTP id
 4fb4d7f45d1cf-6d2fff90883mr9617235a12.25.1798459635910; Mon, 28 Dec 2026
 04:07:15 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227110742.78810-1-mike.michalo@gmail.com> <75D781B0-6A52-44DC-BC02-7988748F6725@gmail.com>
In-Reply-To: <75D781B0-6A52-44DC-BC02-7988748F6725@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 28 Dec 2026 21:07:02 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-ob07WWcLzBasP2NiCRMQ5Aq4BGiA_oXRkqGjrfuqsSw@mail.gmail.com>
X-Gm-Features: Aa3M54oEzaT5ERCKb0_C89M-huJMHKqc1UaIQ9MuYomxAIQnYOxF7d-AV7y5W4g
Message-ID: <CAKYAXd-ob07WWcLzBasP2NiCRMQ5Aq4BGiA_oXRkqGjrfuqsSw@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] ksmbd: do not turn the ACL mask into group permissions
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 8:33=E2=80=AFPM Michail Andreas Michalopoulos
<mike.michalo@gmail.com> wrote:
>
> Hi Namjae!
Hi Michail.

>
> Sashiko has a point on 1/2 that my commit message does not cover. It says
> which checks of vfs_remove_acl() are skipped for SELinux and Smack, but
> not for EVM and IMA.
>
> For EVM there is one difference. If a file has an immutable EVM signature=
,
> vfs_remove_acl() refuses to remove its ACL. With this patch, the ACL can
> be removed if the owner, group and mode stay the same. If any of them
> changes, notify_change() still refuses it.
>
> I think this is minor. The old code already set the new ACL with
> set_posix_acl(), without these hooks, and nfsd does the same. The EVM
> checksum does not go stale either, as it does not cover POSIX ACLs.
>
> This is from reading the code, I have not tested it with EVM.
>
> On 2/2, Sashiko is right that there is a small race. For a SID with only
> deny ACEs, the current mode is read before set_info_sec() takes the inode
> lock, so a chmod at the same time can be lost. I can fix that in a v6, or
> in a patch on top.
>
> For EVM, I would leave the code as it is and only mention it in the commi=
t
> message if there is a v6. Please tell me which you prefer.
Given the regressions Ian reported in both patches, I would prefer to
wait for v6. I'm particularly concerned about the temporary permission
changes during ACL replacement, the EVM HMAC mismatch, and the
handling of deny-only ACEs and default ACLs. Could you reconsider the
ACL update sequence and the DACL mapping rules based on Ian's
feedback?
Since both patches are intended for stable kernels, please try to keep
the fixes focused on the original problems and split out additional
changes to the ACL mapping logic where possible.

Thanks!
