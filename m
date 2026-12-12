Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797093555;
	b=ykqM5CaypSObgJ1cAOBZRDMLi95ld85VvZ/NN3I+fbBULRF7R6HDvQyAbVyfVjmeVhuo
	 zEFp/8W6N+45fvlxDacB1SSKYI32GnuPEpTvbMZgLNFFHU/GQ+aLCOzDXc4K/C3t1ZYtS
	 LY8R1AZ2SRNu0fH0S+3jmr2fWArjTZvIWW/6D1lVpfNLOmL4VrAEKxRvJxFDO/07rFEFx
	 owIcFWVswkGdjkCwmXyZbEQjIIyN+UxvrbadqbjU2DI+yDQNrLXHUbiQjbFivz5BQ7l/T
	 bjzOQrpdfrjIw/ppQ7N4IqHEEzEc8pk6C77lceQlVritQR+6LsXXUycz5dJE3X43INg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
	b=14zkfLPO0WLKoJLBP9OTSTmSvCaofJgCLbOYUiZylxpK+s/OGzIF6l9rPHcC5Z2dt89E
	 7yb+y/4QV4LBNoCz7WvDPDSivzdWVhptYrtIqIijDzCqHIc0qwy1d7UsHn8M+WvWajm6K
	 mSMDDz5j1DBz3QNbOCajbV7DvzSRkHwBbgd83tX4QpzGD9eCsFAJlsbrJ0HnsPdPuITYT
	 Wymr0Ps5AhsTcrYRc0Elu7D7SRMVkxHxdv9GeNi6szSv3alzOhPe5GitjEVnI+r8Tj3Wl
	 AA4UQWkzX2VHLj/lWaii2c10XxgtNC4oHFmc+v1gT6yKH8LTMRf50+4ijS1+I+pYuEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C1B606A327
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C1B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c413d329e7so240574a12.2
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 08:39:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797093553; cv=none;
        d=google.com; s=arc-20260327;
        b=pc3qEfp1i28gM/g/8OQ0aYI0Bg4ank9umLR/VIYsEHzevXrZwIAShNIvXFPTmhPFEN
         X6gBY+Wp+bn8R1yPTDlJtRCE99l7nLeipCPT/BuSzPOtTkUBcq+lOY7riITARhGeatpW
         GPyKJsoHUaBsqS62dhmhfgUnMqGc932NetXNJRoDaIxaQyj01pwdGKMmmlq/vhxHcWX/
         HZVRXwn8AABYUooNGU4+P2G6txWsXz3fqPguF15Qj6aeFetEyh1sbtFWmHI+SyUf/8VT
         pI3oDCTp5fi+cVH8zpph4lVLVTLvo+tcjsTCtM2CZU7CyDoPOgJaS67syNNYkfFDg26c
         qqLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        fh=l+iU1+VPJI0+z+2drnAW6sg9ys0YC8e8pLLglKLUBQE=;
        b=eqvfOHInBF4d5WLr6xggFY6K1MjD2/P8QDJZg6+2UCtBR/0DiSswMXLPfuKhB+tmlM
         qfM+bAwMQISfO2HE5gzoovy8XxwtohZR7VUAgDjzKqf/DQMG3hFvm50yZfXNbS80gKbT
         bjvflZeqYcjapwkNKoiq6yYzxsRzIdJxchoqT98J+WjJce9pHSWCVGibpvQRBuHjBI+n
         yUFKC29CgQDd2z/mongKbPpvn6rbzvr9f1MAMaeIoLpDFDsugy1wSg3vMxdVhTOL0kzO
         icEo+ql2PQ+lwcThPx1v/m/cGZUZ1XzW/Jiup9ch2Us9rXiFJLVh41bMtagIbUF3Ytr+
         MuQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093553; x=1797698353; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=la+ZZYwSoNSySr6wWppABvj6LMfu4WWn5NnxKjlRM0xQLL+iVTTSDYKVBcMeDXvWBM
         bz3f+BctxMLJk1rXiARz0TRSPlHY9O5xXe9d3vuy6Xs4SWFtICPuidowZ0rwnX/J+r/6
         1TwzykM8osBA9DdDAi6ICUwM9c1rz7P5mTWLe8LSHpt2kPt5FMGaugsO+PrGfoSpX4b0
         zvYJXOnTg6X9bNnSoZr/D60Q2AxmMTfOuy0SMKbVESPx1ZzI44gDwloGwUn9alDgHnpo
         fJ5Tp2YNAKOVPPnLUvxkqVC3V2qIL9T5GjgbAbNoPlC64hlsHU4xV0iuKK1Sl2dRnqru
         ZOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093553; x=1797698353;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=MH16Ooy7PKTnUuneQRV9Mowx+Kp0GRtWsyJvm8zhPTezm6hvnLvtpeGxcHYcGO3+7z
         8xygQ8kTOV59gT6u5IsBNRiDSE7TKpV/4sykdOueDqh/dsmaBtAyqdQ4b8pzEjPmhLNI
         5vFL+03jJM/nhqOnp9syFIrBQhRnp4baQV7DKLrhUFzHdqhSn5jlM0BLR4ItYLIbB1pm
         Kf9nrWm7l7vuEFlQ4UPG+YHP7aN6DudlVLfNxWahlZSyocYBVBQMUnRY9CU2dYPCg1Zo
         F0grAxZCPfWQfHI0Sey+aX5t/bU89BWcHYa936EYsgCK2Cozs7yaubhobNjzRPkaWAc7
         7i7A==
X-Forwarded-Encrypted: i=1; AL+hErFigIq8kiOM6F8Rj5pkisOTMDLVTbIlrir1Wgi6uSMcvmbxPlpEaDFt8Ydij2rHKE0Bd7XuDjbK/14s@vger.kernel.org
X-Gm-Message-State: AB4q+uFl5jOcHmlbsEnrqf/e+GCpucAX7P3U65IpcxcJdqhgGP2Rbv0B
	tUNoJGQjHrpc8XX9kCBIvnEERpU+Cq5zDNS755mgq8Yt4JUHiP7HsjpTrqlbDtGyP57gHaXUrJq
	kWMrop7EWbRj+bn4Sl3JOBNHn9tFKMpw=
X-Gm-Gg: AZFdTZdrVorB/ASGOZyV0qNxA0mSjqQ2Z0aaI58rxK3gaRPmvBH7VxK0iY0WFyBp40Y
	2uHb72UOIABa9UI92+3tW3T8VRD7ryi045bQ2dEO6K4f140sTZs2eutGznlZjSl6t7tu0Zx9KPs
	xXTZRI+PkUg2+Kc1pOnGUdgTMb2OY7ErRDstAwZgHolihoxVVhA/BdA0NilSU9XqP5+qjGwTxTV
	5kw5x8ME4o6VTKQvDyv3ILb1AjlWbnbMRmw5E9tovv8nFp4aMFwFp0VRwjf1h6uwb6+g3P2aG8i
	+QXXe7EKRx2pvZlV+SaRdG2cjtp+UutbycTlSrYNUWUGnJXaW15Lu1Dz9H9YusoqMz5l4hU2mAb
	RDn1cTogVc0v/vh/3di9EDAnn+8CDDOGmppIEn6wnTqy5zoo1aTt+iIebT5P4lOCC3Q44UQ==
X-Received: by 2002:a05:6402:90b:b0:6b7:b872:27a0 with SMTP id
 4fb4d7f45d1cf-6c3c58fc3e1mr638174a12.21.1797093552760; Sat, 12 Dec 2026
 08:39:12 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
In-Reply-To: <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 17:39:01 +0100
X-Gm-Features: Aa3M54quFMqeV_uvHpb82bOvzbqTD8kjieoRRmgl3VYHZKxMpwonLI9AT0-cEo8
Message-ID: <CAOQ4uxi5Y3_jgt35JiVkAFOEmKnL0e7Q4Z68_tTkZRTdRBDoEQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
To: Chuck Lever <cel@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, Theodore Tso <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> These posts are getting to be a nuisance.
>
> The size of the change logs above suggest this series is not
> ready to be merged, let alone reviewed.
>
>
> > 2026-12-09 14:39 [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-08 17:45 [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-07 23:51 [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-05 14:23 [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
>
> We have a standing policy on linux-nfs@ that states new series
> versions should be posted at least 24 hours after the previous
> version to avoid overloading our reviewers.
>
> Each time your series is posted, it triggers a bunch of LLM
> reviewing agents that consume tokens someone has to pay for.
>

Hi Chuck,

For my part, sorry for not noticing the linux-nfs spam, but for the most
part, I think this is definitely fsdevel material.

I did ask Koray to slow down a bit and do some offline review cycles
with me on github before getting back with v9 to the list.

I do have a request specifically from you though.

I have prepared a cleanup series to sort out some of the mess around
the semantics of the api and the new CASEFOLD xflags [1].

The main point is a change of behavior I wanted to run by you.
Moving FS_XFLAG_CASEFOLD out of FS_XFLAG_RDONLY_MASK
so that ext4 etc could set casefold also via the xflags api.

The fs where CASEFOLD cannot be changed already deal with chattr +F/-F,
and now apply the same rules to the xflags api, so a user trying to set
it may get an error rather than having the flag silently stripped by
the vfs.

Below is the full commit message of this change and a link to the cleanup
series.

Do you see any problem with this change?

Thanks,
Amir.



    fs: make FS_XFLAG_CASEFOLD writable via the xflags APIs

    Commit 3035e4454142 ("fs: Add case sensitivity flags to file_kattr")
    added FS_XFLAG_CASEFOLD as the counterpart of FS_CASEFOLD_FL, but made
    it read-only in FS_IOC_FSSETXATTR and file_setattr(), "keeping the new
    xflags strictly a reporting interface", while FS_CASEFOLD_FL can be
    changed with FS_IOC_SETFLAGS.

    There is no technical reason for that difference.  FS_XFLAG_RDONLY_MASK
    is meant for flags that are read-only on every filesystem.  Whether
    casefold can be changed depends on the filesystem: ext4 and f2fs can
    change it on empty directories, while on other filesystems it reflects
    the volume or mount state.  Those filesystems already accept an
    unchanged FS_CASEFOLD_FL and reject a change, because chattr writes back
    all the flags that it read, and the same applies to an xflags request,
    which the VFS translates to ->flags for them.

    Remove FS_XFLAG_CASEFOLD from FS_XFLAG_RDONLY_MASK and from the flags
    that are kept from the old attributes on an xflags request, so that
    FS_IOC_FSSETXATTR and file_setattr() can change casefold wherever
    FS_IOC_SETFLAGS can, with the same rules.  In the UAPI header, replace
    the block comments of the case handling flags, which say that
    FS_XFLAG_CASEFOLD is read-only, with trailing comments like those of
    the other flags, and mark FS_XFLAG_CASENONPRESERVING as read-only.

    A read-modify-write of the xflags passes the bit back unchanged, so it
    keeps the casefold state as before.  A request that sets or clears the
    bit, which was silently ignored until now, now changes casefold or
    fails with the same error as FS_IOC_SETFLAGS.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes
