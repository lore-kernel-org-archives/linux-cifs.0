Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986016;
	b=XPs8B9cGhRcrLBVJxmz3Pp7C25B1ua5SZEQt+KyofjY5ILrcJnQDyR2Uu45p9NwXn5pA
	 MGUMqq4MiBez9JplwTJB0iKr8ZtUE9y3864GtCU2DBMyccD64Z2JRxTspiaFUgJ5jq2qk
	 d7FpqOZbauhfPlTSvqIJutcqQkCjSprpJZgPQ1NCkXWJC9043+h10hP5HeL1WGCFeUjvk
	 riM5JMZoBc+lb+eQ+ihkWLE+8CxO+6cSeUgoZJts7Bl+ms8MKjHkujFYQYbQZ5kcyGd3L
	 tdEhWwWhCs94sDetwutJ9Tr3PZwUp2cfGrL1b49CPm9Z5BAout6Df4hG+W635So3C9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986016;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=i91re/llNn/v4RBHye8fF3Mdmy0/TC0rTkkow27mxNA=;
	b=EOzc1YMBoZ/Z6vgfCGZRx5n/PekdJG3dAy3kToQh1EDHn8hNTykIWu3mY3a2dcYSw7HM
	 sddVCSAhxjUBWUooJv6+zLv75dm/iAy3kOL/eubs/6rHx/kUmzG9SaNMqYE7HHAmR95/f
	 /pEadcbW57ue7QBeMWAzwPcEU/lw4JZjYy/ujqMR/kVv4zsltMdTIDlp8wttUX8v9A6mX
	 1Mu5LL8+SHAeB/pNLiq8Kd2deq+HX9eAeMpRYhoNfQ5in5owrNi3vxPok5xmqTlOXDbVK
	 h9wvaWWEemKmAuvoz8JqQc22B7AUNR95N1Ockro49mnTbdM3ym0KKhrTC1zdIoa9YVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QL1lTjX5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14725606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 00:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QL1lTjX5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B05FD1F000DA
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 00:33:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986015;
	bh=i91re/llNn/v4RBHye8fF3Mdmy0/TC0rTkkow27mxNA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QL1lTjX5yaI4BU7kz56UqKpVmPhplyRd8JQbrO1JWqYDr1S2spyPF/bXf1bkTC6bS
	 qssL35kN6VwRyunYw3HyGGVujvN2cX7AlySWGFuEgAc30NhOCDg7qYFTjqfHUq8Syj
	 6SxMmJql9yCZdW7Ula9Lw5rEC1ZrGujGbpOFokMdabtY1SdELmwgzdrcTC3y9CwQmJ
	 57WR2096Fbgz4Fu7n4L9zbpZG++lTiOXQq/zT2dS0jVLt+I3pE/DK0T07TevFw9nnC
	 Gnx48yidpTeekmz+4OmnTucVtFa1TaBk3vSx7lUroGLEwgey8S2Pn3+e0ecSW+d50n
	 QH4vusGVL0B6w==
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so1605210a12.2
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 16:33:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF6pRi+RFKKSrRo3dFy+UxlRE7OsLkLx3Gouk2IJOqbTDT71kSSyu6cxh/T5TZXUksFKU6s9SL84wqW@vger.kernel.org
X-Gm-Message-State: AB4q+uEpmDDYK3il08E0kB927TsRJhWRq2dFvC4b/HKS+aTgDpYnpeMz
	Y2Xdf7DSes/7MTTj2IUesiWL7oFyNXR4tG82Jzvbcg5bDcg4G7Un7aOHegr/mcZyRPRVMpHuvSL
	+TB3uH00IB6jSpNc2h+Nuc/RQr+hrJJc=
X-Received: by 2002:a05:6402:c9f0:b0:6c6:7d64:4bfa with SMTP id
 4fb4d7f45d1cf-6d2ff5e6d67mr2231281a12.23.1797986014416; Tue, 22 Dec 2026
 16:33:34 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222124949.1663-1-fleyah33x@gmail.com>
In-Reply-To: <20261222124949.1663-1-fleyah33x@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 23 Dec 2026 09:33:20 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_njPvXr-BYXd6bs5hkoN3UKnNayF2_E3JOiJ2jf5_8GA@mail.gmail.com>
X-Gm-Features: Aa3M54qfQzrMPxbKPdrzKK6OHq8MW2ZnRpdgdbHeRW3Bf-ATkjgyWuDdpqbYhw4
Message-ID: <CAKYAXd_njPvXr-BYXd6bs5hkoN3UKnNayF2_E3JOiJ2jf5_8GA@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: check the stored DACL for delete-on-close opens
To: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Ian Bridges <icb@fastmail.org>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 9:49=E2=80=AFPM Hasan Flayyih Abdullah
<fleyah33x@gmail.com> wrote:
>
> smb2_open() skips smb_check_perm_dacl() when an existing file is opened
> with FILE_DELETE_ON_CLOSE. The handle then gets every right in
> DesiredAccess, checked only against the file mode and POSIX ACL and, for
> the deletion, the parent directory. They can allow access where the
> stored DACL does not.
>
> For example, a DACL set over SMB that has an ACE only for the owner
> leaves the mode bits for others as they were. Another user is refused an
> open for FILE_READ_DATA, but the same open with DELETE and
> FILE_DELETE_ON_CLOSE succeeds, in a directory that the user can write,
> and reads the file. In the same way, a user whom the DACL allows only to
> read can write the file if the mode allows it. The file need not be lost:
> a second such handle can cancel the deletion with
> FileDispositionInformation after the first one is closed.
>
> Check the DACL for these opens too. An overwrite with
> FILE_DELETE_ON_CLOSE then no longer needs a check of its own.
>
> A delete-on-close open is now refused when the DACL refuses it, as an
> open for DELETE without the option already is. This includes an open that
> asks only for DELETE on a file whose DACL has no ACE for the caller, when
> the parent directory's DACL does not grant FILE_DELETE_CHILD.
>
> Found, and the fix and this changelog written, with an AI coding
> assistant (Claude). Tested in QEMU over SMB3 with and without the patch.
>
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
This patch can not be applied. Please re-create the patch on
#ksmbd-for-next branch or the latest kernel.
Thanks.
