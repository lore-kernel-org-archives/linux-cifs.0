Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951200;
	b=XFGZ4nJdB/wLUjoxHZ7tbGbVdlMJjN06ZbplyMQmaxzv4og3QEtant7iKbJETgqCDi/c
	 ejHcBb69pDnYeJfnD1ScZjELnVJG8yS2E4KuZKGU4vVsl11ri5Kcs0VEtcaRqJCzl4EpV
	 w9WvqkHFVGGq3SbvgjhWwbtTVjXb/g7ZeqMIC36XS+B8yYtc+38xzAWeqR1Amn+Bp/5T0
	 BQgv50LdmACEeoPSWhgYEK4Ubmi3kQDLGLI2ofdV4j0/Nh+C1NuvK7TYdD+wcD8WaMYwc
	 M5lR8MQV/nyZy2zvDP2caXtlxa/vRhLHiOE7XDjkaj8J+EMOzN8/m3ev73Q4ttXb6LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XtKh7ngnwocMiO5H2X8sY1dkMzNt8tMUUsJGeLXEHqs=;
	b=HVrG1Zs5iE9Zp/v7vO0/lbZN18LPI0qaUWYNRagUQoWe76OhXyoie1D8P6p14ivaB5bS
	 zXzFZ/gM+pfe2f+j/NXOz6B16G14rG6+H2Osycxdh5nY6vvv1wzRo/JDPDe+Kn9c2tkby
	 zVq6+sH8C10ztNDKObMm2H3koGZf4D13/2qyRe0tsh+1W3EasZgYwXM/JwVY5TqEwOLyY
	 Fu2Y3TnWeJSLlLHFQd1QPlKmTM4pFUkPU0UitPXt/GlUDbI0a+Caiz2tk9zRsiXiREvFp
	 zhY0FS9gEZlyiRoXA4AjJWNw2bBiDv6X0Y97aijklU1cUDN/GQsQViMrJYODHT07Udg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3nBMQnv;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6947606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 14:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6947606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3nBMQnv
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd69954c755so778292a12.3
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 06:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951199; x=1798555999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtKh7ngnwocMiO5H2X8sY1dkMzNt8tMUUsJGeLXEHqs=;
        b=S3nBMQnvaQw4yXGygc62YaiDWMsjlZDYG9srklYjbv8gCORlOUOXbgtIos+A5hucOz
         xFfYauM3dUC8lzvTkIjtp9KWjhkrCAytYCy+pvFB6usMDFYlzvL2VpredKvQU1DpKuyG
         fb1wGSxo6UEnJ7jO0hqgj67ObPDvxWNqKL0EVOH0eCdgXipOvIBOL6QpM9WQMMPapcUO
         AZuJjv8+Rxfee6168Qd770NpoIRvNFBgrDq+D3vPE0sAIq7hek9ITrwvAQ0psoWZCBH6
         W7m9bQaEfHy7oQJEgUcxsXfO6XChB0BkiLLLgC/A/BukiEROKFSmMJIapLSZHHSipHXg
         5ikg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951199; x=1798555999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtKh7ngnwocMiO5H2X8sY1dkMzNt8tMUUsJGeLXEHqs=;
        b=ag6SwsjpY53tKi7fNcGUmYTY3k17qRE8ZaQv+Ne4TVuQhQsWB8BZr64XauFSynDgEv
         /abG2JmzkTIxfJlzLpM6ab1mv81EyrfVN9E6HAGJ6IjNAc76nB1a6arW/14h3x/aZ5wB
         BZzE4XGRbid/P8IKuyfh860hyYjaBiySCAMY5EFwWjg7Fbz+WF1mpRTjgTJVjpYvRf4o
         8oVa6VT8AZLXKCS5XvAFfMvNqDzsmncNX56/Pf5pEyre9MxFrFXVQtpX4ogXh54pKZQV
         vIm8w9mADDhbzI/f8axP22ev7/PERwuD60bGM7UGX4f45Azj2dIdiXw5J7nNJsR7XZrs
         K9pQ==
X-Forwarded-Encrypted: i=1; AL+hErGXIj3DHHGaAdfi24aPmYwV1/XU5KM/RU5spf/gOszfgAQEbI6i919CRbQ13b0bn4yx6/NjSySW1MWs@vger.kernel.org
X-Gm-Message-State: AB4q+uG3pD0dQFFDH9B/URjIG4odruurxN2gD86zyAjvrktuz38uUYKB
	TcDzZsYXUyY4HBnexg9/F3q9IVTJ+1b6IjgeRV7ckjzmzw4GqIfHs3he
X-Gm-Gg: AZFdTZdWA09Bh2ANEEx3p/HJMGNOx811ZZNGZ1Xwlhxp4RnDED5orr7hJOXBQPhhcPq
	eji3TAAuEauUAdNUC1BDMeWlJm4AomlsKhgHnHmJWlq5KlJGu84/23nWn0Oi8bzcl9zikol+n6J
	0/JdbLh4b9mwV77+z2WRf2G6Me7oECfkkJOacegtflqe0jIjJPCUPaxU/Ysh2UOn2kFSLH/uNK9
	tcV5hEV0+NawVC26CS9jyty3sFU7ZpiYPEAsdn2VYjSVc8rFu0BHnO8/6zBAF8pxAqMwFiDS0G0
	q25XpSlmkpG/zupM+SS8r6Muh21UdGxu0rSaW5HyECg6nr3v2KQIil8t6Lbbo39ElgMFpWwTqF4
	pAmMCIxuLhUY7VIjVDDUEONQgARVqshG0twttDQD9eZy9TpBEgfvTYIoWoyTMdCbihPYsahI+x4
	Hw5IHkWHniiNDy55+fACWgGktvvOZHtezZ0HjYlzCtfIFCZOjRvkLyMtQuTu38EBE7W5qBUEglY
	99qXJRAxNkRwV8vkBi+9jStJILL5avAhmi4JW83sef+Fk3gprlk0mWAxGaFLujrpLWtiKieCKI4
	gx9y0Z78Yh2rhsuhV3osav8o36fI5hg3RkJr/LopGy+J7yxJR6mU3CCsGLZ47MPoMAKh388olHp
	Z11gAScR7q6bEESFA8vzKc5y2nKNLbzTTxuONY0GWljm8ECWcFk5pLDS5WwI8beTekAV4mglokf
	ad
X-Received: by 2002:a05:6a20:e211:b0:42d:e5f6:571f with SMTP id adf61e73a8af0-430d7d4b1admr2447923637.0.1797951199022;
        Tue, 22 Dec 2026 06:53:19 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d361551sm9173083a12.30.2026.12.22.06.53.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:53:18 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v11 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Tue, 22 Dec 2026 23:53:08 +0900
Message-ID: <20261222145309.519-1-sid753855@gmail.com>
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

v11:
 - Restored smb2pdu.c and smbacl.h changes missing from v10.
   v10 included only smbacl.c due to a rebase error, leaving
   strip_nfs_mode as dead code (Sashiko).
 - Fixed Fixes trailer: cb19d0ef4513, not 818336c6eff7 (Sashiko).
 - When stripping removes all NFS mode ACEs, mark the DACL absent
   instead of returning -ENOENT from parse_dacl().  This lets
   set_info_sec() proceed and apply the owner/group the client
   requested via notify_change(), while set_info_sec() already
   skips storing the SD when type_check && dacl == KSMBD_ACL_ABSENT
   (Sashiko, Namjae).

v9:
 - Replaced posix_open parameter with strip_nfs_mode, set only when
   type_check && !posix_open (non-POSIX CREATE), so the SET_INFO
   path is not affected (Namjae).
 - When stripping removed all ACEs, returned -ENOENT so smb2_open()
   would take the inheritance path (Namjae).
 - Changed early-return guard from cf_posix_mode to nfs_mode_found.

v8:
 - Reverted to the original ACE-matching criteria
   (ACCESS_ALLOWED + num_subauth == 3).
 - Moved the stripping pass after the ACE loop.

v3-v7:
 - Iterative fixes for edge cases in parse_dacl() and
   set_info_sec().

v2:
 - Rebased onto kernel.org ksmbd-for-next HEAD.

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c |  7 ++---
 fs/smb/server/smbacl.c  | 56 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 ++-
 3 files changed, 52 insertions(+), 14 deletions(-)

--
2.53.0
