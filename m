Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797006048;
	b=gmNPVtwMggKIomzlJHSxxX425Cs4VwISC2p/AlnpH0840unZBQsM+1PIgc64nmDIY325
	 o8cRTt7aV2KZ5KwVPxWVuXAsa3Wxe3VpIYHvxKSdME9cARexEKxI5ZwWByXxF2DeYYspE
	 G07qoR0iU+jsRrP717ZZhmGQnIdQDCWqLEWefMgM7qauHOZu5Cp83Kg2n1FJR8x8Pwp70
	 TmuEAHryy+MFT8ouN9Sfgh8b8AONVlPVD81HMfvdg9r+gff2lfyHDyeiZfJ2jtvnzkKKN
	 nCnQqJDnlUOMVR1mL/sVVKigUwk8VcKGM6R+EK6vKP8srlTJ0qbkoGfNCJ7Ch/1KoOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RPqbOZ4EivwlhkUFwww+h/tnoMEydUskfeB1jA+7TVo=;
	b=Nkxik4hHqxcuh1DV3g39PmCV2jWJo01ukBGd4HCtpnVPcPlgfG411jg/hXZAfjRyXzhh
	 mLM4MEQ9Ehz2omPSBWMw1QyJ30PMU0ZGg8zfmShA6NwCjpkby2/VREdvR0ia3eg0z6URi
	 x4YzKsT9s7KWwfAiIDAf0yHfdWUgR/9Ds3CdDTHVg4o1okgLbq3XExEENIGuVlqnaWZwQ
	 yHVx/Czw/+H+bI2Q2F7kwA2tLBM8kMac05DO93WOvaUjfFIZ26F7iIm5c0LJij3CkwHuF
	 bk8WIwrMSa7tpgeuXBQtRDm19g0Z2hqsse+J3YFbk0I54JOJTlz1sRIw5X91A+ttulg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKBzHp6P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA69A606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 16:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA69A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKBzHp6P
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-483d290f398so447493fac.2
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:20:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797006046; cv=none;
        d=google.com; s=arc-20260327;
        b=BaUBX1jeKjgm8e04OnbR6occq4E4sNm+ENo/7aNmS6yNBj/OBTj+31ieNy8n1VqShp
         HuWRZUWKi57nxKCDDfb48yRS9kbWva3RuIXJ5uR//JxIVUWav9+cbgamLYaoSWKyE5ji
         cMHvspneb05gnyFZKVcABSsPAqo7zEZ/qRRDN/ZvxnKL0SrLbqNQusapWcUIRxs6c+pB
         XELldF/FYBAbEGtj7fZsCWFe12DrrqP8MFmE7P0UQOh8xl6MfStVyHFgaR4D6YgkHG5K
         Rml3/gMMfxdYHhqHIfQ21Oq8RelnkaHLNg/r9Jy85ypkI4QoSwQO/vC6AYx+wHEa5h7x
         Phhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RPqbOZ4EivwlhkUFwww+h/tnoMEydUskfeB1jA+7TVo=;
        fh=qrKS3uIBB5kVtiGY/P3d2+pR1f+/gbEgAkO+VeMG8bo=;
        b=mdB/++hBJaqbHhmceWuuVGS7T0JKGsjEe7KBjAK94diLmaL0EDpIMceRFn/J0k895C
         UnQexClsiJ97RCCELUBPIqt+SMdoMDK5z3VPRAdnyF2I9uxe9FEoFbHo9xvcTqI2h/pz
         unzOgcasnW/d6b34k00wQzm+2pNtPamq5xs3ysBWnLG7pZUQpjqFpUk3IFMkHOTegBB5
         CN43vvL6i1CWUqTf9BJMQ0LvQlDHfFyl8QvQPowE+IvW/Y6etkCb4Dw8R+rlXR6tEIhh
         OfFWy4tXR9Sg4wA/pGxM9afiJG3mvXX79rBZjH7Y0c1s3qPXonbRNDRpNjY6QXFXKdRd
         NPVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006046; x=1797610846; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RPqbOZ4EivwlhkUFwww+h/tnoMEydUskfeB1jA+7TVo=;
        b=fKBzHp6PzkzYSqIePdNGYiRKVlIKPzDH083PRUyrV0PbPsOMNYXQItPIlsV6FGFvLP
         /4di0JgUTZjOJ14HHoI6HBljrT73k87bV06mLT+I9XYssSX+8YhmNcUZc/yIpRPHYOHn
         XQEt54xxOdq+yj/Tsow/4M43poYK1e/RHqUeh3mHoOb5nLDcNTMJBlG6vByUgnKTUEub
         8/ejKJJO2Td0QajjoqyyIrwiPaVWGDhuC5zMphm3fHLyeCMKxCQiO2tAZpi+YC/9NtMN
         ruvY4U6T82zpOcBpr7s72vQWTKFW0BoV4/eX+VzqI3hhog4j1upFSOaGN1OyywtfzGKF
         vDDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006046; x=1797610846;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RPqbOZ4EivwlhkUFwww+h/tnoMEydUskfeB1jA+7TVo=;
        b=T0RhwsKuLY71nuhtCU7SXGwmf1uSHUNrsCnj0tEJRH88bEYhPtZ9oJjnJABXhDmkXb
         B7OUYj1Gm4Yy7qaTI2poxPw/9W+I3FZCL+9NHtwtBAcYo+Zg4kgNQz8FSawpHTr2UTIv
         CZ5G/+XvIbomHrNb76IoeRWW5Xgt39tLRNE681YkNqg7mU+jEoFG4qhqkvovcywAwXBg
         ENWqDvuUbOIvxcV6KBHDfJ0yHwdnlKxR8AXPtyrKfJKwNs8sIfTU9tP6S/TUGPdcr2nV
         lKanrOQ/zSj23is0VD0BvCY7/OLJTD4hpMQ0E8ZJmzOy84Dn7NL+xyxvLkhAMaVywKvx
         bAYA==
X-Forwarded-Encrypted: i=1; AL+hErE6HQdUdT1Peqa0lRC2jQ9wDZvHye7mpzbH0WPRtk4O2dwVkg2a+2nEa2ij3gsZcsjcRWQRQJglmafC@vger.kernel.org
X-Gm-Message-State: AB4q+uE9SzNnX3CSwibFKkxnzw7ZHAZmGf8xUeM0sCtLxV6d3dwJh+gZ
	sLsPIOiB8fF9vTOJoWXLrl5UdMh7ZSP2AGE+Ok4heUKrz15j7Ex2Iok92RB6FzNxr6upMD5eDH/
	r4IvZK8P+3ivugFt7ooS5yPcP3rnHai0=
X-Gm-Gg: AZFdTZcaz/ExRvtYS6YEV3f71MnLeEa06bqrSJhRHaq4mm8rTas8SQ/HJ4P8V/ECMzW
	Dwwz4S6K+dpGHXH3WeNdelvjcjczcn/F+7nfz+gJ2vIAA16NMA3rwc2ZdAiJblmSIbyY67hxZ++
	9bHZT/sWh9Amhc/WLsSjbu/Xtn93WkSuRvw6GbzpYQtvGrYDhoSfVgQxFDN3lpvG04Nj5v26+9e
	EWps4sM/cX7mWor6GPlw90mdwyJ1q8dx36YUcBOsHXtge8st8FboxyBv2Jmv6GkUfpZLj9vruVj
	sut6+d0fzH1FRIMuVFRwH6OGR8Zm1QHNHrFnspYLE5RtHiigiiAbe6p6uyPawNgcQDxvdQFWpjx
	NGcPyQ3VWdG+UUH37MM46ExOa4c4BMNscnio=
X-Received: by 2002:a05:6870:e0cc:b0:4a7:4ac3:882a with SMTP id
 586e51a60fabf-4fabd47f226mr2803919fac.6.1797006046406; Fri, 11 Dec 2026
 08:20:46 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211120745.1171-1-fleyah33x@gmail.com> <20261211151447.3401697-1-icb@fastmail.org>
In-Reply-To: <20261211151447.3401697-1-icb@fastmail.org>
From: Hasan <fleyah33x@gmail.com>
Date: Fri, 11 Dec 2026 19:20:34 +0300
X-Gm-Features: Aa3M54oSgJx6LpAaUkr39a8gTAMugMxPNb5_QKU5BLgbaGAgLVQN4If6Xh0SBbE
Message-ID: <CAMaoWPchdgYKyBvYhVYvs9A8omo01=cmmCBiGSpcgmii-vrL+Q@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED
To: icb@fastmail.org
Cc: linkinjeon@kernel.org, senozhatsky@chromium.org, tom@talpey.com, 
	chenxiaosong@chenxiaosong.com, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 09:14:47AM -0600, Ian Bridges wrote:
> Could you test a MAXIMUM_ALLOWED open and an explicit FILE_EXECUTE
> open on a regular file where the DACL grants the caller only
> FILE_GENERIC_READ and FILE_EXECUTE, and the caller may read the file
> but has no execute permission in the file's mode or POSIX ACL?
> smb2_create_open_flags() does not request MAY_EXEC on the file, so I
> would expect both handles to have FILE_EXECUTE.

Thanks, you were right. On a 0774 file with Everyone read and a group
GENERIC_ALL ACE, a guest's MAXIMUM_ALLOWED handle had no FILE_EXECUTE
with v3, as the VFS gives no execute bit, while an explicit
FILE_READ_DATA | FILE_EXECUTE open kept it. v4 keeps FILE_EXECUTE on a
file the caller may read, and the MAXIMUM_ALLOWED handle now has it:

https://lore.kernel.org/all/20261211161535.1372-1-fleyah33x@gmail.com/

Thanks,
Hasan
