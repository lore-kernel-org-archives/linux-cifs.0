Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041468;
	b=IAbK9HOx27WuA1NUhBo/pUad6OKb89qx3so9hGdXlWWA2XRRtkd1+3GEr4ZUhH4me/ax
	 uHF25KkZ0SlEjnBYniq7rRpHNI4/DUuemgatn/tHAnNBk0IawA/q0dK8wMmBEqUobrYRh
	 fPmJBsn3NAIMpcjjcCq4MB7GUQLougcmPobnXVd5xpEa6P4WYkOF5yoCHxn7f+ufRVVU4
	 SQ3ee9oPNLo8gqzR3GCrX9p6Iz3frwpzWJ89HaTGsYptxijKCf/Rk3z4EK3E8IbSXhC/Q
	 5hMDME71nWYGomZ/tKi+NMXQVjLMgbP6kLMJ3bJ2MejL1LAusro2k3L8BNgx6eOtfMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Z1hxtUfDYTfIMajtdvuT5sobMiz6qSIuet+vgdj/nZw=;
	b=JVKwMm6+j/qtQEUqeN/3RPcRrvYjBWoAlAmZD9pvpyv4N2N17BQtuu931yO+BKBactsL
	 V1l11wvgy5GDpD8MztKkz6Voi7ZRA6e1Q2e4gG/8XM8QZ5YqzdqeRh7t7//gYmtxaNgwi
	 oweRzVblxw/qy0EC6CTBoGqZB4BCb9vir0p2uSVzJ4/e+FTn5PTsmHAQlIM3CouX34Whl
	 YUUQ67IjH2Che0jbEclCwfxrWRADJM0xqj65Ww/SjfbuMFjjlcKVaAr8VGg7wEkOiG+Bz
	 dVUGoMslegwFMEHvQdkkCS9LfUNI4Jc0huOF2W1aR2LphvSkbVsyZoJERYiZD3Yz3oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j11ZsxCi;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC55606A333
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 15:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC55606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j11ZsxCi
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so912604a91.2
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 07:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798041467; x=1798646267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1hxtUfDYTfIMajtdvuT5sobMiz6qSIuet+vgdj/nZw=;
        b=j11ZsxCiSlNAMAuSv4C6+qJYT6uPNUMCUYGVGDH7AN7A4xSj1h8YqH/O7gXuVCs86V
         +zo4YpSF0OXRysBdwXDeYmKApTcuMWPnMcXhpyekiqLXz3zHplvzLbzItSQ/8aAz8L1R
         wQ8YPRPovQcrz8UkS7OOzmMK2o8p0BuU7OBdcdwzAfJ9Q5JbUUFtFLkMf3AuGpI1NFBD
         czMjQhni9pjztxeu/oirtn0XfK3fU5RnzXn3J9zGtY/+qNuNVhj0qY+Jus2Hk65xL96L
         zbi53RT6TkF9Tw2B0EvadK8d1Ltmht20uEtJo32p4/WQL8PTl56ix6c/G55TIWvtwwJ5
         78Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798041467; x=1798646267;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1hxtUfDYTfIMajtdvuT5sobMiz6qSIuet+vgdj/nZw=;
        b=hkjl/JJMhcfuSBApipQG9zPPH0saVVIlkX0nphQcf/PS1SomM9RihU61BYRq1Y1hO9
         XMLf7LAhJF2rAOkx5RtvdZY5BBTSkoze5ZGMiRzuza1RaUOnRpZfEYbTzVwTPCB9UEog
         iMTcfQhi3QT2Rrp6NZ8Qb7EX1gyRQvs2GNdaJ1dwX13aQcS/+cNlBHHV/n48pJa+QSkP
         8oeRGwBq13yL94SvyXyhpAitS1rr8iNwhnqjju1R5BuXCy75PBpzNIehFWUEFz1gR9Jt
         VMynOSXcU9HP8uMhafl8UdbmpafsRNUNP+qCBNVgBY3k2NuuMKNIqyZ3oVexUPJkdg1Y
         lV7g==
X-Forwarded-Encrypted: i=1; AL+hErG8qDV1Z/N74gHUQuhVkEy7enXOoGqmHouLNYvrk4AW9HtF9qcs0KtwnRLJu93vzQNHy1bhe1fP3srC@vger.kernel.org
X-Gm-Message-State: AB4q+uHJX2U8wuY8Hg34HolkG2tDl6a7mCGvHSm2e/gBZtGIo0xFPzZX
	Hal/edHpY0nZGn3srzOEQ221DOTO0rOIU7u6PzQSIbWWskHEtLSoNX4c
X-Gm-Gg: AZFdTZdC/1rIrT3RP3+2J1tq0AJkt2Mp/KjxZ+PGLe6ZqTOJsPThh5hRIQgDjv3odOm
	nia+gbCzUaEQplqSVwGKqvr6N5N2OX5l7rnWx86vpJuBWwQiOyjO4a39gha9q85gHkaQnEjTaHS
	8lJUCkpFKhamHagr+lJmHUz+TkL3Jlg0YJyCCmolqdgM13Sz8ecH/WTlwIwWf/jzD2I/ahWIiGD
	r9apuAWcN5YTXqNjE6zVaVk/3HgVq/TyVcdtacfPdzKsIJYndCFqykzuERwVcP8zTFgiDvue7d1
	/kGb3/AUzfck8/H5qng5WuQajO+1sXBfrYD4dqrGeZ9bi0R4u24PEoWSs76Ir8edxdyhQJ68lCF
	KewZ3jDwXsvds6Og36kduQ0r3wKJ7FZsTvfp3jznoWjUCh+TO+frMAwbBMyaRVSMPKcsGvWgW7E
	D2eVvNxSZhUMKb1Iia6dpT+Q1UxOk6SrUF3UBjkVOxYXxGzvR/Z3oqMYzEgZ4NUjk+0doP03bpx
	8in77h2rVv0wjwvmn6mpghRYbnjIfkb78H9bgrTLSxNBSrneA0P8YM3Pp5NoQ5n2FHV+osV9lJW
	1M2p7AaD/zXy8BdLZ9qLd1SCJBzDNcLFa3dlJBge/thfKQpk2Y4wn6aX4wCizz/cGWQCZDRmag6
	kgHmHzzgXb6aVluvNoLp9fWq4NA5z9PkU7XVd/2Y9QSqwPV+xk/AtvrMT
X-Received: by 2002:a17:90b:4ccb:b0:3bb:7763:d245 with SMTP id 98e67ed59e1d1-3bbbaed31b6mr5133881a91.5.1798041466969;
        Wed, 23 Dec 2026 07:57:46 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm20756723a91.9.2026.12.23.07.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:57:46 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: Re: [PATCH v11 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Thu, 24 Dec 2026 00:56:59 +0900
Message-ID: <20261223155659.519-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222145309.519-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com> <20261222145309.519-2-sid753855@gmail.com>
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

Regarding the remaining Sashiko [Medium] on v11:

> When stripping removes every ACE, does set_info_sec() still wipe
> the inherited POSIX ACLs and skip DACL inheritance?

This is correct: when all ACEs are NFS mode ACEs, parse_dacl()
marks the DACL absent, and set_info_sec() calls
ksmbd_vfs_remove_acl_xattrs() before checking store_sd.  The
inherited POSIX ACLs are removed and smb2_open() does not call
smb_inherit_dacl() because smb2_create_sd_buffer() returns 0.

I chose not to fix this in v11 for two reasons:

1. This scenario requires a client that crafts an SD_BUFFER
   containing only NFS mode ACEs with no Windows ACEs -- this is
   not a legitimate client operation; only an attacker would do
   this.  The unpatched behaviour in this case applies SUID bits,
   which is strictly worse than losing inherited ACLs.

2. Fixing it properly (returning -ENOENT before removing ACLs)
   conflicts with preserving the owner/group that Namjae requested
   in the v8 review.  Returning -ENOENT from parse_dacl() causes
   parse_sec_desc() to abort, discarding the owner and group SIDs.

If you would like this addressed, one approach is to skip
ksmbd_vfs_remove_acl_xattrs() when type_check && dacl ==
KSMBD_ACL_ABSENT, but that changes the pre-existing behaviour
for the SET_INFO path as well.  I would prefer to handle this as
a separate follow-up patch if needed.

Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
