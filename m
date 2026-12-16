Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394688;
	b=Tp0qfLIvbp9WORVF7BHiUVY4NUPBC8n/p7rq8jWz8myki0tCktPNgF2jDdbzTYcwd+rS
	 pWWRrZX8OCQ+G2GoH2TMTzVWuAyJkkU1gNkG2+9hrr8iqCSJoX7q4AI4XTItzFJgv6rqf
	 LpQlcZL7bAmxBMm8Cqfw3XkBqKZV7pOg7Oq7XMk38Tv1BECvXYfAbSkHCrSFcSf/KL6sN
	 D8ZO4hvkcc1oKnXDVOMxlolUXos6C5GuHyNLujkjpg2qcSP6oFWFEcdq3Tm0bTXaYeTSM
	 4pHzubLb1DT58OasEA2pxCoa7CNlI/jzvr0IVijuI6VmEqoM3PrWIfHEV8uZjuMA4kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394688;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IlEH6OFM4RsAbTRgirDn/QBp0V81StX1BB1aWvSU4gk=;
	b=u3PCBWClFfyTi9D9vAzXcdOeG98Oty9cpkCFv3y+SBiBnA320Pu+8Zsptq4b1Lm/uK/H
	 oSwPdTiRWQkDZ0sKUnpVo4lLm3j0zFNexpmlcRndj/Q1k8WOaJaLUlKsE5Vsua5Yt+uKG
	 MGggP9R5tmy62G2mOyiTKOE1jnuQXvWw8GUo8K59SFCCPXBsW+u+DTg8Y13OjGNT/8Mhk
	 hGp20klwXXkRLqxFLYK/Y3RnBi1TVLFVgFlWeUMuO4WiO1U3sYn//s5bN64qgKpiz7NHH
	 im4r+dO4CgOdaWaoSCYk4FATRzJ15Gdq/1iUWuTrKEziZMvnYnra7GsoaE8MBIUPlgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUt9V6MY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9B4606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUt9V6MY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 896111F0156E
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797394687;
	bh=IlEH6OFM4RsAbTRgirDn/QBp0V81StX1BB1aWvSU4gk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lUt9V6MYC5KaY0IFtEexTYcxZwDuST7K587EHKG+2Yjh8b748vh5CIpIs49hwpOkZ
	 VzSfG7kMVaTfKojdl3o0QCeAKhlv2mf3+EtlsMJG0e+cPJlnHngTimlJ/SyTV3eiPV
	 jEVc33Zaholwym5mPpgxF2rtzAlZxI14Y89ctGDNG46VjMyqelS/vAhL+cRCJaZQlK
	 31966Umw3+rT9RSSRDnb9dQUztJ8gCBkPSeSr0bJQMKLAjtYJ8EOyKXE5Tf0GrwFz/
	 TO9z7LWQwcwLRESTS6+d9tKRzzzm8qfhuEh6FIyk1qelifQBlc32R2djvtHL+CV+En
	 A5eQu499vtjAg==
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so2010236a12.3
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 20:18:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE9+EZyBZJoVgz6HsgnIz7gXr+iNlcc64bnhwQTXzxo1Ktsa9b6iN5qO6Dy2B4TomKdbi4KmZB3TO5b@vger.kernel.org
X-Gm-Message-State: AB4q+uGTvr/9Tva5T+Ll0kV1rnQSe7mG7e8C6dwkD5quWj68eU+gESV4
	uXxVaoMkUxdwA7G9Y6Se+sLMd65mSNt4f2aiQ91c5rpHMI/YhoNVxyA65CSGHTGJryjAuDY9I0f
	uqKNB94Bs7E3Abl3x3WlwDG3lfur9PIw=
X-Received: by 2002:a05:6402:e96:b0:6be:5c8:cc6a with SMTP id
 4fb4d7f45d1cf-6c962846829mr527114a12.35.1797394686145; Tue, 15 Dec 2026
 20:18:06 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797337087.git.tanze@kylinos.cn> <CAKYAXd_ByFy2im-QSpxywq_rz-y487+6h5M3csAft0eq1fsMgA@mail.gmail.com>
 <a6b7114b-ea36-466a-8ff8-1fc788229b90@chenxiaosong.com>
In-Reply-To: <a6b7114b-ea36-466a-8ff8-1fc788229b90@chenxiaosong.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 16 Dec 2026 13:17:53 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9UyBRrt4hC4ej-y0S+GhV-yX1VJ-5f8+M+6j1awnMhMg@mail.gmail.com>
X-Gm-Features: Aa3M54ojaU2zKU3h6JllQ3PPQy1jKNoMCMBnzNfAsZ8ttMlkvwomlXUtqBwVbcw
Message-ID: <CAKYAXd9UyBRrt4hC4ej-y0S+GhV-yX1VJ-5f8+M+6j1awnMhMg@mail.gmail.com>
Subject: Re: [RFC PATCH 00/29] smb: support SMB3 POSIX v2 namespace-qualified EAs
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: Ze Tan <tanze@kylinos.cn>, Paulo Alcantara <pc@manguebit.org>, Ralph Boehme <slow@samba.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N <sprasad@microsoft.com>, 
	Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org, 
	samba-technical@lists.samba.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:19=E2=80=AFPM ChenXiaoSong
<chenxiaosong@chenxiaosong.com> wrote:
>
> Hi Namjae,
>
> His email account is temporarily having issues that prevent him from
> sending emails, I will send the remaining patches on his behalf soon.
Please resend the entire series.
Thanks!

>
> On 12/16/26 10:12, Namjae Jeon wrote:
> > I noticed that this patch series contains 29 patches, but only 19 are
> > visible on the mailing list. It looks like the remaining 10 patches
> > may not have been delivered. Could you please check and resend them if
> > necessary?
> >
> > https://lore.kernel.org/linux-cifs/
> > cover.1797337087.git.tanze@kylinos.cn/T/#t
>
> --
> ChenXiaoSong <chenxiaosong@chenxiaosong.com>
> Chinese Homepage: https://chenxiaosong.com
> English Homepage: https://chenxiaosong.com/en
>
