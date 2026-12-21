Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847947;
	b=3LOr9jwoB9JR5OdW/KZVO1QSjufkO7MBdk9MsQVXY0i/XrxUpP/OrLV51SWu+WSw2isO
	 hBqd9WB8CTvdHo1F7iK9l7Z895TJmYXGFwtMzY4bWJKIlepwcrlUqmzdQtPTgLryUGj3F
	 lprhafYlRLTSu9f5sTSIbHAEnU2GWRc8dA8r6XdMaXJETSwGttHsDSqrf4tDrkDLVulqV
	 nBDKSwu+wXE0UM5HyvYHCpFVgY6ZniYOr9xILeBKHONB25IezJkIlXZfAMU/uHJOEg50W
	 9fh3jYsz0byBOL8a06bhY2y4BcbEB2+gHnETS+SZiC4em1dF1AeP5UvGyCHw5qZQibw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e1QYOZx+xmHD+r0W/GYB9w2DvWBjBpMWKJ3nnmoJuJw=;
	b=w2s2JK96l4jBpeCvv/Vg6ECMm8TlEbkl5bUsI+5fcrvH0fL6DxnGh4fPO7tbX+dtaInB
	 PGlgFCiTLjCLNH4WyoUqAd37Pqmun/lqn0iuZ9l9+B1UxJsJ/SlW0t9PFQd0a5F/n4nvy
	 scKsUcYSOEmuycROm8pcWy6m3XO7N7A7lOUM3YD+SMnBD7C4ycfy5YRH4C6xJ0dVrGjsi
	 CmafcVmVx8XsF4rziwDFednkndOS/DIBv51rZ0/Vw4t8lnl5gRFOtMl5l6WNXqJoGqmiX
	 Lbk891c4aoEBpb3VZdRdisZtA9CI9idhnHJFTmGK7mCUTVPGKzd82T37eaKHYIkQohw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkcSFuPc;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB36A606A31A
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 10:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB36A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkcSFuPc
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso390484a91.2
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 02:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797847946; x=1798452746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e1QYOZx+xmHD+r0W/GYB9w2DvWBjBpMWKJ3nnmoJuJw=;
        b=TkcSFuPcTFcehiEcZr8O3+QIFlfg/bXJVfZzEYicBF3fjC7orm4qJDHSLb6/XfaYX4
         Wqkz6FIhr19PIcQ4N5+HWF1KFqNseJcm6rE2qu7bUeB+8lt9u/P9QbyGTAIUNaXqFDpM
         YMcdU/+2p7qoVQ8om0T+ExAXiHDyjJokNDTI7ejgkrrRFPHh9irELzK2mcBUtQ2B1K73
         uBuwHPZfuVuCa9pHyWl7G5kBZX1y3m/maTZKTu+HJQOz2hgb53Jyf3oy6CJFtsMVpFOg
         lS56o33yCA6rd0eGX2WxkMEFZU/JMvFH8iGfUBdU+DUWW0WfVCFayyDF/Lky1Y7dcpv0
         3tHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847946; x=1798452746;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e1QYOZx+xmHD+r0W/GYB9w2DvWBjBpMWKJ3nnmoJuJw=;
        b=KwlGCS3IaC/h2ZOemY7AWWMbez843ivQC7qeYjkEl6hJ4VAJ/Yfapo7wJ9fWuez0CW
         3y+JgKopmkiYeF62C9yuzfO5qOhq5DaHFZpO29o0iIHDAb5h9YGGxYER4WI8v4fRS9hR
         ClpLiAwAlR0NM25ERfL5y4yRJadg2e9DT+3drrLPbyB7U0iPcsHwP0myFmQyQ7nbQhUX
         XBG6SFOplk0E6wexy40Y1UWmHqZd+kHctx6HhgYdopNR08q4OZOyadMSpUvBytKfivF4
         zfmT3Tn+AKv+yIO7o0EECKCW1KGPg4k3wdaLdWH0o3rXXDs3S1V3js/EVinLxu0jEUOu
         xK6Q==
X-Forwarded-Encrypted: i=1; AL+hErH1L5RwLx2sMjR56aAKpeVu4Ss8vHWFAsbmofmHIdJTRM8Qlw3ywjrp6fmQoeBZiQ0nP7fTuy6CLsll@vger.kernel.org
X-Gm-Message-State: AB4q+uEIY17SZFzqQs+cZ83T1CEubkBmPm4naqmMhUrpTKW+CT+dZKOy
	P9Wlq3R591Pj2S6o2jTu/6DjpSeLeMANBezN/apFjmBhlwS9EiXa+McF
X-Gm-Gg: AZFdTZcPGGc8rcbzk6MIQPxIFSBg2Vi2XnvgnACpkMzoEN7CCQzdV1YyfcWp24U7s/L
	ZFYEcbR30RZK29CO1P2sJw16LfEi9k5beggErRu1uYtPGAqJoE/KxP8X3G08pk7ZnMDZtGCftzF
	EhLFnPVrJ0YkM1Cn3eTmHFmQ0dOyWA74qOVZ9Qm1VX8T7DqdgnsP6op27gMVpoC4lbHdlBRgDU4
	HeujEd2FsI8rhQdmHacUW7TuSxW+ShjRWDVZztKQgF+EAf7Q2wRb5pE5c5zNR76o4Jju16IDw06
	qrgK/h9yC+4jThIJ5gMOlSM80ahHVLTvHvtNZmDe10oaAtJ9Ykncz6FcfmPFS8f8kXxMSaKWl1q
	KMQKbY+jWNmTbu71fj/QoPUR+myI76J4i+mFcCD+WUxWyeFmzPvrRgqaTVbkPwtU5slL9xFJ3em
	GTHxaNPaV7w7Ncs2rS3DM/H8jxay5SGQNZD5hrIcHIg8AP8aPAdUlA6Mf7OYFucUkW1lPodphmg
	KtxnzYwP7A+psxdwVTPYjtPhoe+GhpRiL16JvHnRpZ5oI2NkKesKy/ueaib0Myr+85hIHVeroOs
	4RBxANJV8QMmNXwmzkI+ubgOoLhcP/RE4b9GgWeaMPuNhe137TCv6voGKZtg9rEjiPHcF1Gw+Zn
	5DflkZLewoLayPYtSy7zkntXRcmqycQgm+AACO/+BgV39zHFEk4Dmvyk=
X-Received: by 2002:a17:90b:3c0c:b0:3bb:aa61:3bf7 with SMTP id 98e67ed59e1d1-3bbaa613c9fmr130345a91.19.1797847946100;
        Mon, 21 Dec 2026 02:12:26 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afba3asm11781057a91.6.2026.12.21.02.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:12:25 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org
Subject: Re: [PATCH 0/1] ksmbd: restrict POSIX mode ACEs to actual POSIX open contexts
Date: Mon, 21 Dec 2026 19:11:27 +0900
Message-ID: <20261221101127.819-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221051409.1009-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Namjae,

I have validated the SUID bit injection issue against the current
kernel.org ksmbd-for-next branch:

  https://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb.git
  Branch: ksmbd-for-next
  HEAD:   14be9d75aaada119c6bf73595816040417a742dc
  Makefile version: 7.4-rc6 (updated Dec 20, 2026)

The issue reproduces on this exact commit. An authenticated SMB client
can set the SUID bit on a newly created file without POSIX extensions:

  == Reproduction (kernel.org HEAD 14be9d75a) ==

  $ stat -c '%a %n' /mnt/share/suid_test_a52720df
  4755 /mnt/share/suid_test_a52720df

  $ ls -la /mnt/share/suid_test_a52720df
  -rwsr-xr-x    1 65535    65535    0 Dec 21 10:08 /mnt/share/suid_test_a52720df

The same result was confirmed on the GitHub mirror HEAD (5152a39a1).

The root cause is in smb2_create_sd_buffer(), which passes
posix_open=true unconditionally to set_info_sec(), allowing the
full 07777 mode mask (including SUID/SGID/sticky) for any CREATE
request that includes an SD_BUFFER create context.

The fix patch I sent earlier applies to both trees. Please let me
know if there are any issues.

Thanks,
Hyeonwoo
