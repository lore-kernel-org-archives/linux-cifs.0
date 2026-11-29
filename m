Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795937801;
	b=je05/NEKXGvB5xIoZeulRyc/WE8f0/ysRbK32C81kl+kS5AlF3RBkNkqnzJMdOzsaaeW
	 NElFshl9IvC5d/j14P9QRGAmjQ945G9+B2HyAWAa0rr7G7RbqzMHsV9iS+7/GJVK/9SYa
	 66NuOn7Hy6itE5fM1fH0pU1PYYd9Hv24f8fq6W5n+QY+sRCSLL+VoOwg6rZRmZ+ivLQhV
	 N9bSMFO9eLP5QQHVJzI22QImChLpufDwpUd9IGlMEozlMT4P86bGByZ3bjq9T9xAbzX1Y
	 46FzAX3+TtZgHYjLT1A3mMXUsA4sV/bc0ZpH3r8/EKhZefncjI6+jfhUWrSGCHXbU/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937801;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MH9JcPQkAeZp1kIFyd3A3sIAa9HFBeVLQ6bp1bqfyIQ=;
	b=fd5ndDQt/d860BeG/Ig0aQkmLUT41IAX8I4H3MMarGEXE26Jhq8hL0EF8HUUTh10mxEg
	 w4xF79QW347QrN4XP/FUTeUzUETnFilWMzP9b/537ko0xO8mGgA0ssmJ1V65qTcmmlMQe
	 S+lNUYKqW/qwGC6uoOFJGAoyVfySCjtXs+lp1h216FdtCzKQSxSXYz1xuNV5CmmY+rOEy
	 nOSMcriQERgDTRnfNngpEdMWEhH0GlucR1fHyrVdIYnGJ/3J+Nbif3VfJmqO/OGbReQpm
	 zlmL+tDFJtbQIugXC/3XSPIkMP/duiaKSF6cjNIrkX8UkmwdXUak+iYmegYYF3JZSBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBGFJbvS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C87D606A31C
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 07:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBGFJbvS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A7351F00896
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 07:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937801;
	bh=MH9JcPQkAeZp1kIFyd3A3sIAa9HFBeVLQ6bp1bqfyIQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PBGFJbvSCXo0aQgTc+I2aA3LdyvmNn7l602l8otwSWE/CiwGUodt9o4vOVaNfzgny
	 cvZmfOFjwKa2re95FA+fMl3NXnKrwtDraEVsanZSoILDRWH0FfCRZUGNh7FAh1v0Fd
	 HVJ7AvUA5gxixOXNSFSngZwubWMeuaSbZX+o/oAOaVCl2Vt2qekIV0HGqwkV05dH0g
	 NgBnyHSJdclCQbF2QGBdzf+vLh5pEuRByIxWYfPoHwd7Lr3szRuequuaK+slD6AVoH
	 u91yZoCKj6hyJzC5o6/9IAYquipoyx45BZkxruTicgjpNR2BfCKgVcAnIK6MY1PnxJ
	 AecWXNdz28FlQ==
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so11188220a12.0
        for <linux-cifs@vger.kernel.org>; Sat, 28 Nov 2026 23:36:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEagF7Jr77tOe2/wPjxo4Vy0EBvbrBMqJ9KxFFgF+qIVWGWdI06Sn0+8HF7gF8urb6la8YDFQMxeN6T@vger.kernel.org
X-Gm-Message-State: APuU4Z9835dKqs081ow/UUooxA4vJTLIzeitlKj9teNTqC6Zp+zNV0YE
	9zVtZ49S7N4ddsvKfXAIjQX/JlxPxdnh+43la79NCnxZTy56hEXdqayyRawngeTjjBBm3i3WECY
	tb5cdHysa9RlBynbuieKa5XIm4oChYzc=
X-Received: by 2002:a05:6402:42d6:b0:6bb:3e3f:2cc5 with SMTP id
 4fb4d7f45d1cf-6bb3e3f2f7dmr9640039a12.3.1795937800045; Sat, 28 Nov 2026
 23:36:40 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125133430.1177754-1-icb@fastmail.org> <20261128160901.1790415-1-icb@fastmail.org>
In-Reply-To: <20261128160901.1790415-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 29 Nov 2026 16:36:28 +0900
X-Gmail-Original-Message-ID: <CAKYAXd94FRX88W-Uo2raswNaVgKyWSA+Mdq=XjwRmGEk4PmxQA@mail.gmail.com>
X-Gm-Features: Aa3M54qW4U9ml43NvFAn3XWoBvNX8UuZsbP6KOEgPzD3F5uzg8UdDqZuKnIqxiM
Message-ID: <CAKYAXd94FRX88W-Uo2raswNaVgKyWSA+Mdq=XjwRmGEk4PmxQA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] ksmbd: decode and encode security descriptors in
 one place
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 1:09=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> On Wed, Nov 25, 2026 at 7:34 AM Ian Bridges <icb@fastmail.org> wrote:
> > 2. The decoder accepts Revision 1 for an SD and for a SID, and
> >    AclRevision 2 or 4 for an ACL. It refuses any other value. Today no
> >    walk refuses another value, and the SD is stored and used. The
> >    revision says which layout follows.
>
> Hi Namjae,
>
> This rule has an effect that I did not know about when I sent the
> series. smbcacls sends AclRevision 3 when it builds an ACL from the
> command line. With the series applied, a set with -S fails.
>
>         $ smbcacls //server/share file -S 'ACL:S-1-1-0:ALLOWED/0x0/0x1'
>         ERROR: security descriptor set failed: NT_STATUS_INVALID_PARAMETE=
R
>
> It worked before the series, so this is a regression for that tool.
> -a and -M still work on a file that has a DACL, because they send back
> the ACL that the server returned.
>
> MS-DTYP 2.4.5 allows only revision numbers of 2 and 4 on the wire, so
> from my perspective this is an issue with smbcacls. Samba's server does
> not check the field. I have not tested what a Windows server does with
> revision 3 in a set.
>
> I see two ways to handle it in ksmbd.
>
> 1. Keep refusing revision 3, as the specification says, and I will
>    report the bug to Samba.
> 2. Update ksmbd to accept revision 3 in a set and store the ACL with
>    revision 2. The ACE layouts do not depend on the revision, so this
>    changes no bounds check. ksmbd would still never store or return a 3.
>
> My preference is the first, but it is a regression for that tool, so it
> is your call. I will send the ksmbd patch if that's your preferred
> route.
I prefer option 2 to keep smbcacls -S working with existing clients.
Older ksmbd could store a DACL with AclRevision 3 in a version 4 SD
xattr, so please handle those DACLs on read too. Use AclRevision 2 or
4 as appropriate when storing or returning the ACL.

Thanks for the work!
