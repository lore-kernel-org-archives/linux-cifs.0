Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909324;
	b=kYEYnAc7Gln2ZghVnvEcgPgsSpsh45LkJP8FwgFGrUVv4KDbshCpk0p9PPboC/9Yfa+s
	 5XDHbW0uFrKETcI4oVohr7YqU/opp5l8b3x+kf2wYffvegGedVKfdVfNjpuqOcE+/ECvV
	 HlWCOgMh1h7nnyiPNgSv58GCXetrZ8zxcrRVTtVwojN9t586JTWbjuFy6XZ3oslPWuT1R
	 HzZQyaKvprhgSocCr/zqGiW6BqkPJCt/BN5gZYK9KOb1dke2u5pAYJ+c4hk8sDWLukn6d
	 /em81JpWGiBIFpz1qnqJpXOZTEGDpdPwYqGO6yXxc7h9RtfUaFrQKpEI7Bv12T1WapQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HH7ieOazvVbsi2M5JqwRrBdMx3UqmcuFWHUfrGrpWOY=;
	b=slUy5vvdx+1ngHrAptTZZ6amDEwzQWgR4geVoUU5XAsLG99DmRgu/qch8lFpd/7Q0QKa
	 JR1zRpHP8wUaXJ/z/Sh1GKW2CzqxxGoX1pJ4sOG93ILlTiPpTCnb+MhMyoaH1GrH+yW2P
	 3snV6XL4Cpszf4rmXTH6UUJ518bzt1xz3QsTH4bLRR/InQVA7H4G0ANpBImLRTT3y/sZW
	 J2KaL9uy8JCBOzSSACJtuKEWCpHebUwHymqAl/cA2EJQvHQJ53OlSyjqEI0BgyIy0KhPs
	 v2JlgWtl4p36Ffe79MCAnz8loHlJtYzt253BPhvImvEnxn6B+DMv98QR1ZYhz9bJq8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=afoMSyl+;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E82606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 03:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1E82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=afoMSyl+
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f5675d6bc8so3300585ad.1
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 19:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797909323; x=1798514123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HH7ieOazvVbsi2M5JqwRrBdMx3UqmcuFWHUfrGrpWOY=;
        b=afoMSyl+PPGDAOh6Nk9mCQkTxFbaimbBLNEwlZ1OUFQJWd9tZFrdGvpp4yJ7BSgNYD
         af2xj0WuYpNz2PqplFuYwt7pA/jrS833WwAbjUeV2fOTSCpKsylIej4z/DD6D97fznTP
         ubxmfNzV4yaUVaLpgtGD613D70HwBpV5bcrSSreRMr6jKTMrmcVw/ubdSp24TKpZfxTy
         JlWfwo96vTmV2/As5UcLbKdy9iHueo3ybCDw97eAM80N/9JDTYwu0ouC0SMTDP8LmGNd
         Pou1Tpb9ISBcBaTHBLRoTi3QCJcQlzPTOs+obMdgGCurojSveEJNN/BBsNLw3VO1GkGh
         pjjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797909323; x=1798514123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HH7ieOazvVbsi2M5JqwRrBdMx3UqmcuFWHUfrGrpWOY=;
        b=XOunQVyfxqNkIqhbVOh6W34EeOtf2iOxcl4z72pQVVxZF1kEqO4cgYgQRazruHgf1f
         FcA3Y1Nb0N9qI2+ZgOcjyriLngQLZd6BWD5VHqrg4sObxgsXRfW6GQlIQq6uVMtosLY9
         aBbWjWVlOgLyTvVoE5TbwGWOBhAD0U1imIT8P2vuidgGuCZ3U+1FE+shzX8JTBeBppTz
         scbwJLqy3y65kZ0DmxkAbP7JX3a8q4M4hJ/AceG9UmKPz4IXETY2S8smviLHs4DLdw09
         aAgybYXVKEANR5h8/B/TbdL0g0TPzV2DVZni1YbPX8+k5WosGMzpNobtPQ+tEUUv4/3B
         ZQTQ==
X-Forwarded-Encrypted: i=1; AL+hErHAPiYfqbWLSUHyhYY0bqMiP2rWu9xJqUHh7htb2sLGO+r+9lkED7IeSfQGnqmapRmGfVSLmKSSSsV0@vger.kernel.org
X-Gm-Message-State: AB4q+uGH+w87F3twALYK1bSzRq392juyVZVqeUG6v3i9UZv2jJFz5b46
	GuG1V0aj/SUToBKZvSP9hjg64T1aMBRBLOALGZK5Tkfz0puG60u+XrFhiqFk8Ey9KcU=
X-Gm-Gg: AZFdTZfdagRXDCvspuvHG52vs2O+vHZg5Rm/T9ZgV0WgQsUQkFUzwbZV65RvfyPEWiy
	VCvI7fDHu1fS7JIa0rIP6PC+kI0MW+AC3DaO1tUaq+2w+wLAQEz6Gmq82Tzdl9FUemvKNO2bOPw
	U1OaluF+Ec6cphqml4MMAGQ995Mm1jH+HT0nDj8WvyPUO67O22j/HSRIZjhCLtCOwAgt+C4VWev
	MSfa63E80SNLTzt/nCAcXvaerhKOEXc/RYPIZM9o4Xz0gxnzrYxFtt3m9Zd6+bf0QdVgAmRPRpo
	+eD5xgv01kkLcxj/YWhpaoZAG4AAZeB4v/HTPie5xO1vKJmAV0NbFtGYQNtz/TENJo09T06/6oV
	1r+tavKervyaUs3EavpwzXFsk/rUtXQcZWP2UXDLwf0F8LsPJ84POt+CZKs7j1fgL/iXcFroHvq
	YVSace03GRILCHPdEDYabz8DgjS6G8DBoxQiZtjY7D0xs8rit1piLFlgr5l7Y7pEaH86YuEV+ed
	bYn9z4NT0db+rEPZwFYzXjuljv+4YoLN/HPqncT+rQF7eu6E4zJV4loYsxMdKfKiy2iK5eo36sw
	IkoQlHHNNoOwiwHQ77CF+axGpIwUYI1wjN9hKoD5hmTDqKZNjNobF2Xj/78F3CF/liuQ/qk3YCI
	mj8uuNf4UPpCePro6CuKQCb8ChkHRuZUaDGvX6wFp/ETMOg70i76AA4980dW7mFl4GX9JMacty1
	dt
X-Received: by 2002:a17:903:94b:b0:2f5:492b:fc05 with SMTP id d9443c01a7336-2f77210e253mr5892755ad.13.1797909322865;
        Mon, 21 Dec 2026 19:15:22 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm53508555ad.1.2026.12.21.19.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:15:22 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>
Subject: [PATCH v6 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Tue, 22 Dec 2026 12:15:06 +0900
Message-ID: <20261222031507.514-1-sid753855@gmail.com>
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

v6:
 - Addressed both Sashiko AI review findings from v5:
   [High] NFS mode ACE is now stripped from sd->aces[] via memmove()
   before ksmbd_sd_encode() runs, so it is never persisted in
   security.NTACL and cannot be returned by build_sec_desc() on
   SMB2_QUERY_INFO or propagated by smb_inherit_dacl().
   [Medium] cf_posix_mode is still set as a signal that an NFS mode
   ACE was present.  The existing check in set_info_sec() now
   distinguishes the two callers: SET_INFO (!type_check) returns
   -EOPNOTSUPP as before cb19d0ef4513; CREATE (type_check) clears
   cf_posix_mode and continues with Windows ACE-derived mode.

v5:
 - Skipped NFS mode ACE in parse_dacl() when !posix_open, but left
   it in sd, so security.NTACL still stored SUID bits.

v4:
 - Squashed into one patch, guarded the fallback to create path only.

v3:
 - Masked mode to 0777 instead of returning -EOPNOTSUPP.

v2:
 - Rebased onto kernel.org ksmbd-for-next HEAD.

smb2_create_sd_buffer() unconditionally passes posix_open=true to
set_info_sec(), allowing any authenticated SMB2 client to inject
SUID/SGID/sticky bits on newly created files via the SD_BUFFER
create context, even without negotiating POSIX extensions.

Tested on kernel.org ksmbd-for-next (commit 14be9d75aaad):
 - Without patch: SUID bits applied via SD_BUFFER (vulnerable)
 - With patch: NFS mode ACE stripped, Windows ACEs processed normally

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c |  7 ++++---
 fs/smb/server/smbacl.c  | 25 ++++++++++++++++---------
 fs/smb/server/smbacl.h  |  3 ++-
 3 files changed, 22 insertions(+), 13 deletions(-)

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.53.0
