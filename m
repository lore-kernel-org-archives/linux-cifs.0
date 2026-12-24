Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084609;
	b=GTaXGjmPQjNhvOfoZWy63yx4w6nvzupwYbMd4YaOi7CaZeB96mwQlwnpzyocvLJcPSGy
	 qGkZpPnAH4i4/g1C8aedFZuqSIOJzx/GGwxfFAf/qLCt/k2E5D3yIwms7axF/6RislV/O
	 nshfc49XZTIfqp9EV6n8nGTaaLf34NSIqWP+nEdejmJDh73jjdx7F/NrwjKJagnD2Kwtp
	 j60+rbqy+Ag2/yoVlUcJaNb0U280j3Cz8+fiS2FjU0iRUkDncPgkTN2r55DD7ghTMUzgY
	 NmdWFvw3f76tBxFi+YJybvTHW0GxSRyi9SQ+VrbWJV1MlSKLaaFQOU4EtoZlI2DHUAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=msmg52NfweoM1NtuPN3y+rBSGgaej61XIQC0Z4W4L2k=;
	b=5DNJFAHi+Qj8kcntlla51PimjJKRetu8xBrcclsrD+fqrN9g2mei/PNijqiASJc3ZOwD
	 uOHATtJ/VD3WckWGaHGUyP5RFYRF/IYg2UyqGHED5ljyMi2rdryv5eenDm/Boda0WwzI1
	 bUpdWJbvef8HGPcR3X4s0tErfzaCzU+upCLvEDtpZvD/cv/zkn6qTJoPQoDqPj9RUQvFO
	 HHF4e4HzD1bUN3+Pi4bJCDwBfAG4qN5jWRw0p2TGiXRkSP8+fHPWh0aj2QtBofYCQSVWn
	 5T0KyPeFL2fHmFOcj15zEhZo88WMo5K4KYyAR2Z35J/XoruDQ9c6+z1YwKR9RpbTSQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PENeMEnJ;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B58E606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 03:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B58E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PENeMEnJ
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bbf844da7dso454318a91.3
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 19:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798084609; x=1798689409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=msmg52NfweoM1NtuPN3y+rBSGgaej61XIQC0Z4W4L2k=;
        b=PENeMEnJV9Yw0yf/nB8r1DME3SSwuUo7CYEhH/ANS12HsG2s4UePXsXHcNkt5vmtwL
         Jl17c3vAeD0sZrR9i/3zvMbcds0p4ivF0bgYJuB+TEYrzI/wKv9hlAjqifEb3inQ42Y2
         YXRwokw1c7ldetJ16DdIe0Sc3IeV/7ybJ0uh+hKHsrFSuHm4AJE3pPTht+dsOcig5sUr
         zFyvjFEsosdugpmraToNh14sOxpd6+Q5zvju+twUO3yQ/I5QtZ9eVBYLrIH2jj5jhdYS
         0llYn8VxMW9D7rbMzFVmQ9QQs3897PGs1f45bYcPY1cOeXg+AhNIXxPNPM9qq/UZekaG
         z0HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798084609; x=1798689409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=msmg52NfweoM1NtuPN3y+rBSGgaej61XIQC0Z4W4L2k=;
        b=dYqyCMCjTmgBY9y5HSFQu5O3QEvtXyEsR0ZMY47JWBKqi7NhaPI2YhMNVYov2+TZcw
         P6KWVTcl8WKUO7OKJ/GGc//cXwg4R2flUgftqTIdnBqm4lvoewsmJ/sIeB2r+jeJ71jq
         OQ9K1jyelpOKCV1Y70kOYl8ZTk/xoFuIU6amHC43iubZM7kLH79N9poG3GtUENliWI+u
         3hJgWLDOVHScVwbFe/C81J+5T4tRzBePJ0MVASyF1lWUswl97N4dj2urHxTrYOEFJvGo
         BiTmYBKMmgsfhIz1tP2gIuQ0wL4T6iDycdiHWGUmKrzxnOLuiej0oTInwbh6Ovbc7C3x
         OCIw==
X-Forwarded-Encrypted: i=1; AL+hErFNOnVZyfOwcujbFcgu/aKTRXwgpOEXpYR6hoq3YPk9Pzxq4p5h5YU0WaNoUoJu26f4VrZbKq3RMu0B@vger.kernel.org
X-Gm-Message-State: AB4q+uF2XfKmCI4W9xvo6DSK2drkg2XGnoT1XYhBn6mPOuQiBLdsZLkV
	kQOIBKHv/56Wb0t2TE4vrMTF24u/mK0HRe9JjR8wJ3tN8W3jWpskMt1d
X-Gm-Gg: AZFdTZf3BpJxO6TlIlPgur/HU4UkXjPF/kgYPwYFpXxqtdeEL5raIpxsdYjmYonCZgF
	1dsi4N7zo5GGN4louJ3dZNGjgvyoCAU0TnadvISD2AjDeUQs3GWGdb4xeJJ5OBr720zTsW/pA5I
	X75YG7zfh3vo1wa6CCzRN+GEBCNhR8n1u3Ca8A1FQdWchpfH3JuOkgrfdtk3qCcLTVVgsai5qBM
	qjRxPsFkcaCF9uOp5sCDZMk9cZwufu+54TePHewq/AcuKpXJhH0IZ/YyycwH8Ah9bUNKQRsEt14
	wlrrzgOmJ1Mq5Fhi2HGNwyH8sB7/tXvwnbVtd9oPlQHqKyWPT3YpfBTE2Kz2T9uy7Dem2a64K6Y
	l5DmkBFm3yAy/5uHZiSnD1Drj3GuFoPT63EgH5EZ0YLtPEj02JaqQG/40u9g4WoUwWGmJPrSYTk
	/DR2Eh/y5c9pgOaMkeIODgv9CLgwEWb9vZAvzJDDn1hosj1GbxGQ1X0bFgE3x+caoKJc4JzZrEA
	uSHFnTYxD3NcTXnkKRuJj0FquMOLOc32MsXe4nd58lYjAC24GsDD0vqGKNog6y6nbhvuDi9OnCO
	oBedo+vR3fqONj9Tjzbr/OIjDDGQwX5DoCuIIdUhMvgnz/Dwglv4O9i7dEXv0We0DS5X805/i/4
	pAekuGIEMB7NcY0xg+oPWBv7kzN0DjK+biYFEXZwcYyseYN/CPHqFhLA=
X-Received: by 2002:a17:90b:4a89:b0:3b9:be45:8265 with SMTP id 98e67ed59e1d1-3bbbb4a3bdamr6911586a91.35.1798084608598;
        Wed, 23 Dec 2026 19:56:48 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm24253211a91.12.2026.12.23.19.56.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:56:48 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v18 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 12:56:31 +0900
Message-ID: <20261224035632.501-1-sid753855@gmail.com>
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

v18:
 - Preserve DACL_PROTECTED when stripping removes all NFS mode ACEs:
   keep the DACL present (empty) so the protected SD is stored and
   DACL inheritance is blocked.
 - Pass inode UID/GID (i_uid_read/i_gid_read) to smb_inherit_dacl()
   instead of session UID/GID (sess->user->uid/gid), so inherited
   CREATOR_OWNER and CREATOR_GROUP ACEs use the file owner/group.
 - Updated comment to document behavior for originally absent DACLs
   and stripped-to-absent DACLs.
 - Fixed Fixes trailer to match actual commit title.

v17:
 - Rewrote the absent-DACL handling as a single early-return block
   completely separate from the normal set_info_sec() path.

v15-v16:
 - Incremental fixes: return -ENOENT after notify_change(), skip
   ATTR_MODE to preserve S_ISGID.

v12-v14:
 - Incremental fixes for the -ENOENT vs skip trade-off.

v9-v11:
 - Replaced posix_open with strip_nfs_mode (Namjae).
 - Restored missing files.

v2-v8:
 - Rebased and iterative fixes.

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c | 11 +++---
 fs/smb/server/smbacl.c  | 96 +++++++++++++++++++++++++++++++++------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 94 insertions(+), 16 deletions(-)

--
2.53.0
