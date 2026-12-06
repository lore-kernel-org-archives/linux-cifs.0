Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796538673;
	b=hKbbumRcY0GMGhdw3baHDQ6L/2jZMD2k+BJNeTWN70quWpnlArYMOiOb6p8PN28zwOc6
	 FPYYPX58KbRQEQl637qryZbUgt74Xxsw5bRAA0mR36RFdhSxdMeChmU07R13SV7FJRrGd
	 sD71nC2HzILZTXjyiZ/ClVK78mDJpo0hG1wf2UlmkKYJ+I8dIdNRdDyZqZcFt3Cf7HBoq
	 f2J7mXxAVEcBj55ARnMhUD3ljKWoqrNmKVq2L9CDhZYOdqdWiSnlWfCJy0KYLhqYYKvtK
	 yMbqBXj23Kz3HgGsRsvStkkDG1cH/QKp/3//nx4ZBwvZsAt9HBV3Q8e9+pB85VOMX7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796538673;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=krM3fVTITRcal91cQAMM3tGbJvCaUavd8X2UbasAH5w=;
	b=iZF4RHwdTYmI2+ll1LjMRGw4cXo+NO203Mwn7Kv7fj+mVuS1EYJL6zc2c9AHwWao2+aU
	 3vFTKMpVPufXQShtgAChdqUb0di0U2LxHGe4o/KUmW6e4dzLIQcdpeoEGjpzYzcT21pci
	 RyM5OkXwOrC6VSF/A12721DnHTFxpM/z9Itwh4XjC6JjCMGqIFmVg51KYr4W8P/OFxB0m
	 L6rA/uo22tPJCO/MgnKbhUTL33rCvnrp30QSF1rWv+Mca0xFMv7vJoWQfTT6u8g/uCcsw
	 poT/Xwkgd89sLgsn0kdGTAlVjL+miUoNIBHkgWciuvzvFJL2XebIjcUTHGmNx2w0lhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cU3QGfjS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3751F606A31F
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 06:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cU3QGfjS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0C621F00A12
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 06:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796538672;
	bh=krM3fVTITRcal91cQAMM3tGbJvCaUavd8X2UbasAH5w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cU3QGfjSKKJlfSBRRxXgd4KWovJOLPwdXn1wBVuJ7Vp7tLLQHLLdT6GaoepyawyuP
	 wX8w6ievumXIJTGf7g/dQ7m1WQKj8QtP7A0T5BLq/oT/Ud9pjCXJS9znJufamLsY3c
	 MUdpY0hYvd54PnbjCyXn7W2TgbbIs3L6wnzeot5coNf9PpZUIwBDbYO1IvB5xZSBar
	 R3jqVJNHPuBNj8gyoMorfRjjR/HsZg/H8+75yKGjnt6dTWnFahtDxfn5gE2vIZKWUv
	 JMtDwq5PX7PrrFvzOBhkuK9fytP+Ncz9yVmSJJv6Wkmd2fbFB2oJFBonaeaatunFSU
	 +LshrCwwppYJA==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so2815977a12.2
        for <linux-cifs@vger.kernel.org>; Sat, 05 Dec 2026 22:31:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErESvWBBffckZljcOqtG8dYjdGvCnRk5hYjDDurq4xVlabrHPCDDNqD9xmuwssk3iXqehGqcqAWOxLVN@vger.kernel.org
X-Gm-Message-State: AB4q+uFbCzlnaYE0L+n4Q17vJ5AiJgplufGoioAw4dHzELx063YOibhn
	rM0icXYOQLDJ9FVOHMwe7g08qKgiMQ+IuP9CSAOnxMlZ/Ubh50WxuoRahYbfXVUB4wRQ6AtYR8x
	mrkwi2AGWdtYbCoDITf2/mf6uGgqZ5+0=
X-Received: by 2002:a05:6402:4598:b0:6b7:c9d3:f3d with SMTP id
 4fb4d7f45d1cf-6bcc0c584a0mr3856966a12.15.1796538671289; Sat, 05 Dec 2026
 22:31:11 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204211104.93304-1-dennylin0707@gmail.com>
In-Reply-To: <20261204211104.93304-1-dennylin0707@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 6 Dec 2026 15:30:58 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_pxKXt0a8QJxP6nrorbaO_dg_5bSePpPN5_1oNJ+fDsg@mail.gmail.com>
X-Gm-Features: Aa3M54pJZzVvdnFBD25Rm3aLKAtKHDkDlSzXi1ber7BbGcZGTfsIGhdviaZDv48
Message-ID: <CAKYAXd_pxKXt0a8QJxP6nrorbaO_dg_5bSePpPN5_1oNJ+fDsg@mail.gmail.com>
Subject: Re: [PATCH v3] ksmbd: refuse to open an append-only file for writing
 without O_APPEND
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	hyc.lee@gmail.com, lsahlber@redhat.com, icb@fastmail.org, 
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 6:11=E2=80=AFAM Hungyu Lin <dennylin0707@gmail.com> =
wrote:
>
> smb2_open() opens the file with dentry_open(), which does not go through
> may_open(). inode_permission() refuses write access to an immutable
> inode, but nothing looks at S_APPEND. A client that has write permission
> on an append-only file can open it for writing and overwrite the data
> that is already there, which open(2) on the server and nfsd do not
> allow.
>
> Refuse the open like may_open() does, when the file is opened for
> writing without O_APPEND or the create disposition asks to overwrite
> it. smb2_create_open_flags() also selects O_WRONLY or O_RDWR for
> FILE_WRITE_EA and FILE_WRITE_ATTRIBUTES, so these opens are refused
> too.
>
> An open with MAXIMUM_ALLOWED is granted the write rights that the
> permission bits or the stored DACL allow and would be refused as well.
> Leave the write rights that the client did not ask for explicitly out
> of the access granted to such an open, so that it gets a handle for
> reading, and refuse the open when no access is left. The maximal access
> returned in the MxAc create context is not changed.
>
> Directories are left alone: an append-only directory still takes new
> entries.
>
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Can you check Sashiko's review comments ?
https://sashiko.dev/#/patchset/20261204211104.93304-1-dennylin0707%40gmail.=
com
Thanks.
