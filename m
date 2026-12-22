Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947506;
	b=Li50gewdZBGmttWbj8GV1gQfC+3vMZFlBBPJgOBJsze5Jy9jG2RPbLNMoBkbwiovlsJ/
	 S9hSMvkeZ05rGAJM4d6WPfd53sR+rTfrvCDALSzXFpo57DijvtEVmE2jArG5hxq9Hh6ME
	 7QcweCCDr+gsj3Ch2oeD1eqpVUkCl9V8XgqmjX4zfoMyIVUufBaL68So3NFAfqsSkAk1g
	 7gXFvJw5c4+g83p4iFt9WTtOETpdPASWa+pVsN9OsWsgk5aoMfB3uBpPV7bcz0O4avTIF
	 XebQ0y05WFdL211ZOxEEVXRRc45mTgyxFc5M9kjVQafcWdbG3pVNfz2apklnaWsOixw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=P+Fs/DsWw4JD+OODTd0w+duzbpAqfNWm3iTOdosRrQQ=;
	b=tBsixsfWR1MUT1E3RG3HoqQmZCkPQ8K5hapfXVQlCDpBh6Ru44a2F1zfz/K43duVAu4j
	 TcwNUOY/Sj3hXk2nIA9ZrScCgqSNjymv4atby/yEOpnmXX8FitSnu799tcgUf3u08T3ZI
	 ZNM/yncuGxtzfWILfWoPxFu0gkUC4oqdHDPi5g+MTM8MgeFvQ/8UUXPrMDY+BqWmwkIju
	 n2ja4idW/YQwy1OFQ9ZWfJDD38Uel8un6ccK3HM4o1Z9PvZR5oHN9bUFTIu/A1bUii2SH
	 kOM+TzPDNFFMrlCWPvbJoKMTvkZXj6eMjxxwwmu698iGRWM32TpeOKCFHdu3fNkXI6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ec6E9Ru/";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6069F606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 13:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6069F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ec6E9Ru/
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bbd771b6edso11050a91.3
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 05:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947506; x=1798552306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P+Fs/DsWw4JD+OODTd0w+duzbpAqfNWm3iTOdosRrQQ=;
        b=Ec6E9Ru/gcWguPnLQ5DHLDlzmQPqAZuJnMF3j1AsDjiPG9F2txct0RiJ48RoYbbLB7
         bsZAIbgS4tWFJSY5ABKRmY8vfQoOuc4miwt0RFtrss7juMlD+ezMcRpDXi9Vf8FUjV25
         jpSzBLkn1RTLuvV2aCFi8QonLPJV11JJlGRqOTxRPxLFNhHaOJ1U3oZyvqWJlAHldwKO
         GJg4d5fmU5DTFTAUKFUIgzaKnRXkV6mUuKCFR7DdrlSPBwUELkRouO9hmIT2+lFjdCW9
         8/cLQudvWJqaOnC+AjEhYPmIQQnmUpCMleOENfZcawNiLCva+vLBgkgff9T0Zr+rFASf
         BPmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947506; x=1798552306;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P+Fs/DsWw4JD+OODTd0w+duzbpAqfNWm3iTOdosRrQQ=;
        b=fNJ12Jf9SKzE8vIEUilJg9PXTnz3KUvlM0owbaMj8v/dfZofEf8ykN4xQdRzNkQV8R
         6sp6JCauqAdpKs5bSTRXuDybSzso1fsF/JoTRb+99nXJb7T2YPwnkreLW86cr4BLtBaB
         NrKkxWIvbwWRcW3GrAdYEMQ6wYePNBfcjYIrtRpcJdV8gifrZkubCFpmi7pyekF4JsrQ
         TwOkkRgOsfseZGzJlcz/J0pY5XP37t5PmTrZ5T55wf2+Au97zfrukzQD6kuGjYQIYkd6
         TtBS/GFn42x+1WNhSyCYg1Drv4RcpbSU03yUU1a9gfeZGov8bWCzkIlEJe0F0it3UVWr
         jEHg==
X-Forwarded-Encrypted: i=1; AL+hErHmCyaCXAgCKR8tTlV2dNWAGD0//0/diupul/Cn2/C8ly9P/nVAtpYMwdkJUChiMBgnmYH2Ns+613PW@vger.kernel.org
X-Gm-Message-State: AB4q+uFxL+52+WEvqo4zeG3jv2ZeB5u4g1P3GQq2NS0p3VTYFWuCqmYx
	z5nHxVwcFoLUH3ePu/ucH879MuAGgbHEcDf4Ltt7rv6Vex3EUGz2cREvNlZs+EPJ220=
X-Gm-Gg: AZFdTZfC3F+TNVgL4vl5BcKQqfQgfl+htGAGuCpGjregFjsGi1ICbZ4ljBimVLjt3vw
	hbxebh/rR05+oZ0jgcRvDxuk/TZYA547A+1dWgHbf9o0rj5ibWcwrdxe3ZCgTo1T1qQW8UttgHL
	uoTWst+CB66Rv5venc0ZoxMg6qwy/C4W1e//qxCSJbx5lfYxrovEw+l4U44LMCXej7N01kG5XTL
	oPCzCrdJU4O/SHlM/FD2qmNrsUpyWqpw/ta1f7ecV9A3V0ba68NePp+ebyxqnF4b2Ji5HK85NFo
	sdMr5S3pgBXHf+dB2fGL1LE5tNLIJwI/hnucv5Ey7a/dz1tKhfPbKTlYe5DQ1usfwpnr7AQc/li
	gfm5itwjVPlZcEgpJamSsszlQwmcwnU2rtB7cnXECuyLAtTmtni/HpJW/A6G4zNBW0LY4h6FJ1I
	gHLFNs7u8yK3VORjIFJU2SAxB+sFaSnLrmQ4a4Fd/9n9oOLCaAfARYCwe42yQyd2caSfL0MD/ev
	Q+p8S72SesMOls2tC+uwoEcFU3hfHz9XkDOgh/70fLH8pH+3as6B6J1Pi3WgrefPDmnokuXuSN2
	9WE/PuvYhirJ5IvBqf3MdFD/DpVv44nP/RCshLLHITsx5AUkSOL7HZ/LklFCiqFxxPCrGBli5an
	7TO3oS70p08C0Qi5chAC71pI7JVVsGC7apTKde/Y54PuHW/fRL9vNbdM=
X-Received: by 2002:a17:90b:33c9:b0:3bb:730b:45bb with SMTP id 98e67ed59e1d1-3bbbb499e85mr1863158a91.39.1797947505595;
        Tue, 22 Dec 2026 05:51:45 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm9193220a91.3.2026.12.22.05.51.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:51:45 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: Hyeonwoo So <sid753855@gmail.com>,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v8 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Tue, 22 Dec 2026 22:51:12 +0900
Message-ID: <20261222135132.511-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAKYAXd8FOJaw_c6RfYSto444Uj1VXUQ=46TFzM5-iHQn3+iYqQ@mail.gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com> <CAKYAXd8FOJaw_c6RfYSto444Uj1VXUQ=46TFzM5-iHQn3+iYqQ@mail.gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Namjae,

Thank you for the review.  I have addressed all three points in v9:

> Could you pass a strip_nfs_mode flag down from set_info_sec() and
> set it only for type_check && !posix_open?

Done.  parse_dacl() now takes a strip_nfs_mode parameter instead of
posix_open.  set_info_sec() passes type_check && !posix_open, so
stripping is limited to non-POSIX CREATE and does not affect SET_INFO.

> parse_dacl() used to skip building POSIX ACLs once it saw a mode
> ACE.  Now it can build them from the remaining ACEs even if the
> client only requested OWNER_SECINFO.

With strip_nfs_mode only set on the CREATE path, the SET_INFO path
(type_check=false) passes strip_nfs_mode=false and behaves exactly
as before.

> If the mode ACE was the only information in the SD, could we return
> -ENOENT to smb2_open() before removing any ACLs so it takes the
> usual inheritance path?

Done.  When stripping removes all ACEs, parse_dacl() now clears
cf_posix_mode and returns -ENOENT, so smb2_open() takes the
inheritance path.

If there are any remaining issues, I am happy to revise further.
