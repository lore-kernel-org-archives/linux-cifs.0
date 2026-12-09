Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833440;
	b=4zN0kX0JjDC9BMGMX39ZbE9zBhjtuxXU0x7vGuW8hmcFBPid8pY3yDg/FxBBOBtHQUUT
	 Zpm/sChYgqLDHqCYjS2JQnJbTtYT+UKeZHwW9vyEiBFIk89RhOpUuN9WiNCTAGjdWL9T8
	 fQdqJEIJ3mdB6vjtPBNLT4T9vgJevUvQBP6/+xMYDVSINUiVhlxQ1GndnMwS8xy7Wh1N+
	 r6ABtjO8l8U8mnR/TB1tB6fUq+a/wxZsKlg+woYJjxTtngKBz6d4WwXra5hhTkGLAMSUi
	 hmF/Dy3YgIBj76nIUIuKufkP2Ti8jk6HbSefwI/7scmjcewFXS5GEn+kevC0Htlaubw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:
	 References:In-Reply-To;
	bh=2k9pJSe6wUL9gUhTYLLW0cUoAKx3Mjo7B0ga3z/8y2c=;
	b=q8EsdzgCXTo8lah58nln/+gSiRk6yYVxmJ2k4r88BpCRrFsuN78bB0C4PmYvgSCnYIJ0
	 Y/xufRlPH46i1uTN4GqxIU58g8yCMF2Ek6JZJRAS/6O/o5s4HnoFlcyZbX3ItLo7Hdmgx
	 kD8Oq5TpF5HwAiSSoVij+HqDfT4/NhAWpBqdtXZwH9/z0eU0Kui6yyWLTZcya+5Hyojdl
	 LGx/rq4bTOHvFPI+zTQ1yl8GhB4v1jSeQQPdLfKbwMvzGtqmGnGKGfy0o+audd6wRh452
	 0UMMKZ1whpaxhYWBIuY965D53ag40TlA0/bSFNdE8unSKH7IGYuKCvgHSkkuDKWCing==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwxaKbcg;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF84F606A693
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 16:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF84F606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwxaKbcg
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491846221ffso1158706f8f.3
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 08:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833438; x=1797438238; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2k9pJSe6wUL9gUhTYLLW0cUoAKx3Mjo7B0ga3z/8y2c=;
        b=xwxaKbcgNsdoV0ttnCYPuE+P4Y0lDLzVVUmwzEu5xuej0dG2HXPyt+ut8AFBHvB6gX
         1Dp27AVUQUkKjevE+hMpftOjZR9Z5L0K7kGsQYYIkq7x7aTha4cBfd2kN5zavFBB4Qg3
         0s5LsiNSSPRomppjv0RNU8k8qz433LZCSpr/SBNVlSnbZ0LU8rVtjKLH/j/UaVdqbS56
         WDePJwsuaArLrRXj/kl0Z24mwF+dnujDStrtsVlaSaYOFznZeTJbEi6YYztovJrhPEP2
         bR7noIDbSC3+8KOdhIbsOdUNZQ1cj1RS2SfhHzx9uIK6UQ1lhw3YAHV2IC2iI/u+lXDO
         8PYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833438; x=1797438238;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2k9pJSe6wUL9gUhTYLLW0cUoAKx3Mjo7B0ga3z/8y2c=;
        b=sp5MjW9gCSUAHfYvedXd9Zgd0IsFYcpDD/w8Xy8+OSbNobKsTclZbzOQ0GBMvixUqH
         AYaWtM9AV+AMDVlTYi2jD1LE9b76bR5o8lCNxL3oak/4MhFAcq/lQzWTbcVcmI/Dv0SP
         iBXAYjUNp8NbiLEfdN0MldAP0q9+Bu1C1WFapQuvyNdDoc1zDTU0eFozc0WMrDsuOQVB
         AIq90bhGPsu68FsrbI8EpoOCj2E78jr1wRSr+Gr5ohJc7ZJAC0Z3ETzlxCuUmKb6AVTR
         LVgpKaMzC2twci0ncP//UsbrgIZi9Fs/QRhudLrOcgxPZJ3dICnB92eNNQri7IDyxQQx
         zNiQ==
X-Forwarded-Encrypted: i=1; AL+hErGxYM5iRWPAw3bE33J3nUCk9OyhQGxuQcMOmxnzd26gMb+kY0RUJCG4is3IHMkdY/28YLD6wpyzLXEb@vger.kernel.org
X-Gm-Message-State: AB4q+uEXESMDYByswqvsH7uNFTgU0fEqWai1+oSz+sU7en0bf9Daqkuk
	kdkzMMCrP6UfhVIZROye2medfXxyni6xNwXw/UTx+PehRMCN3fKFaUeR
X-Gm-Gg: AZFdTZfbHl20o8ufwtYe17AJxVO8JKviN5r+3LSn6KAulV4luoraTddHv5y6IzPxsWe
	zlk3yzx1ZwsluntvRfCVRknYpQylvoxQhxAL6VrvrLQ0qUHoyV6S0eMYb1wWwG5WkJO6S655MKO
	hWIhMR1zNXQ/rHBbeJckdbIssPSIWxPRHSGALsol4FwVpFAjhpDH8msH61CLT9STY0neRlENC76
	hVqo2LRrPjw8OSOrnGwFYAqipRvHR09rFaMnuXNGCyoqTjlg/AA+QbQxeBI9N0c1+Am43x/Otqv
	Gkc049T/kcY1oxUTH9jzvLrF1+wPksLKYZf0E8GlbRACPABP14C1a4Hac0jzyR9vAxEC1k6aWlB
	uIYP4ehnzyD984LEi+UQBfyCoXhfz2zWGTnsgaz7LiyiUltaPUxCMEhCy/o5Ez9t0Bidp+u8vPa
	W+GzfJRCyq6HkESFZAUJlfIxY2SvzBvNpGSNsIV+e6RCYjhKfzYNGJ0XmgyjBvqSp8y00aUD/J9
	bneURLPf3hDxbBVViJ65l+CaNnFNel3S9B4FEwDOi5YUfhQmvZmG7AQknE8iQlRbaPhz8WeTuxz
	I/GrfleE3waD7LZTjZcHdBByF/IGXiwh3Cc9akQO3r1U67yI
X-Received: by 2002:a05:6000:2c13:b0:4c1:4d45:f5e6 with SMTP id ffacd0b85a97d-4e04adeb5a1mr5922464f8f.12.1796833438001;
        Wed, 09 Dec 2026 08:23:58 -0800 (PST)
Received: from localhost ([130.192.98.149])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad703sm7056162f8f.47.2026.12.09.08.23.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:23:57 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Wed, 09 Dec 2026 17:23:52 +0100
Message-Id: <DNGCAJF95Z8V.20AQS0J7XWI04@gmail.com>
To: "Chuck Lever" <cel@kernel.org>, "koraynilay" <koray.fra@gmail.com>,
 "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee" <hyc.lee@gmail.com>,
 "Paulo Alcantara" <pc@manguebit.org>, "Jonathan Corbet" <corbet@lwn.net>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner"
 <brauner@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>, "Miklos
 Szeredi" <miklos@szeredi.hu>
Cc: "Eric Biggers" <ebiggers@kernel.org>, "Theodore Tso" <tytso@mit.edu>,
 "Jaegeuk Kim" <jaegeuk@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Jeff
 Layton" <jlayton@kernel.org>, "Jan Kara" <jack@suse.cz>, "Alexander Aring"
 <alex.aring@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>, <linux-cifs@vger.kernel.org>
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the
 fileattr API
From: "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261209143951.211723-1-koray.fra@gmail.com>
 <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
In-Reply-To: <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>

--a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Wed Dec 9, 2026 at 5:11 PM CET, Chuck Lever wrote:
>
>
> On Wed, Dec 9, 2026, at 9:39 AM, koraynilay wrote:
>
>> (NOTE: the v8 and v7 changes are just copy-pasted from the individual
>> patches, so please read them there)
[...]
>> - put FS_XFLAG_COMPR in FS_XFLAG_RDONLY_MASK only (keep FS_XFLAG_ENCRYPT
>>   in both FS_XFLAG_COMMON and FS_XFLAG_RDONLY_MASK);
>> - update ntfs_fileattr_set() to apply only bits selected in
>>   fsx_xflags_rw_mask;
>
> These posts are getting to be a nuisance.
>
> The size of the change logs above suggest this series is not
> ready to be merged, let alone reviewed.
>
>
>> 2026-12-09 14:39 [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>> 2026-12-08 17:45 [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>> 2026-12-07 23:51 [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>> 2026-12-05 14:23 [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>
> We have a standing policy on linux-nfs@ that states new series
> versions should be posted at least 24 hours after the previous
> version to avoid overloading our reviewers.
>
> Each time your series is posted, it triggers a bunch of LLM
> reviewing agents that consume tokens someone has to pay for.
>
>
>> Documentation/filesystems/fileattr.rst | 496 +++++++++++++++++++++++++
>> Documentation/filesystems/index.rst    |   1 +
>> Documentation/filesystems/vfs.rst      |  20 +-
>> fs/ecryptfs/inode.c                    |  13 +-
>> fs/file_attr.c                         | 392 ++++++++++++++++---
>> fs/ntfs/file.c                         |  98 ++---
>> fs/overlayfs/copy_up.c                 |   2 +-
>> fs/overlayfs/inode.c                   |   7 +-
>> fs/smb/client/cifsfs.c                 |   4 +-
>> include/linux/fileattr.h               | 136 ++++++-
>> include/uapi/linux/fcntl.h             |   6 +
>> include/uapi/linux/fs.h                |  38 +-
>> 12 files changed, 1090 insertions(+), 123 deletions(-)
>> create mode 100644 Documentation/filesystems/fileattr.rst
>
> It's not clear to me why linux-nfs@ is Cc'd on this series. I
> encourage you to trim your To: and Cc: list to include only
> those who truly need to review the proposed changes.
>
> Please be courteous.

Yes, I'm sorry.

(I kept nfs because I had it in the first version, but I'll remove it and
trim the cc/to list.)

Thanks,
koraynilay

--a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRJ2XvJtXGwULYEerQ0bnTtJTDoOAUCaxmAmAAKCRA0bnTtJTDo
ODDZAP0X1/n3LPhU5i1r8F+74bdO+yONlTFnULzzcH0aNAEe2QEAz4+aAa6C0x48
gApHXuTfusafbbzyi2ytXq0vWmYYMAI=
=TPi/
-----END PGP SIGNATURE-----

--a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d--
