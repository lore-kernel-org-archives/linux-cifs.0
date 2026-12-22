Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908207;
	b=SZNdX4oz3BYGC2pTM5+wmmATSHdKAu4X/zHYe6NkCUzXot0AgILV14zbqJRp4hymbPga
	 Q/ArJJ84tOsIDe5K2q/8pVj5z+zIyg9qYrVcwrSRjJoiYPgQSYGF7w3JFCS0suEkNoss2
	 U+j38XjmkJu2mXlwOndCZ71P5GVJYRocLrkNwBDp/P//fSr3bNDgMJrj16QOBMYcS/DbY
	 tTwKcFeSoI28/SnymCueYKo81PfWdU8GtoSgVs/d4Q74qrDOf9zncRQ8qu4lENI6m/1f+
	 pLJQk2lrca3N1SzPL+b2LHROlyayp5Vy0S3hcQE0Mshcdf0+rQJI44W5otyJA1FZf3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jv+uq2ZYHUZz8lpkaa9AOzLT+w5kFe7xtLlUft1brA8=;
	b=1818rKB/HekZ/zxeQUCs8ULPRfXPnjNPZRQbW211adhZVI3duz0TuEED2kvF3u4F4T/P
	 LAIt7J9yBpIgiCGmg5xG+jRo/qxtKKZZZYhmlMUXiCq6z9owtMgTYVDwbztssosSs6y6b
	 gdp84hCaqKi/8pQcNhMvEZePxa6MmBrUddgub4c4gI03ACMTsrtYtmZcmlWXvXn6Q37rT
	 9DASonysDXKN0+pWJWTytVZix/wJRzMtyh0iJdW15EogzsOju4s5aN5nscAvtLu122kzV
	 Oob1vF7eRanfj+9WD10KNUFRF5ZYJNPq7GAAl8H/BL+X16OLBoX/KYpm2AducwHKsTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSetfeJQ;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348FC606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 02:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 348FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSetfeJQ
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso132011a91.2
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 18:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797908206; x=1798513006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jv+uq2ZYHUZz8lpkaa9AOzLT+w5kFe7xtLlUft1brA8=;
        b=hSetfeJQPzS80NbPEtVMsaxnl/T7zJ30FWV9TBCSnHLRjHrCt5lrNi7cWzJYojKnT4
         9FIxnB7gSG4nJkXMJQImkWyhHeGotRCiIjeet2HYTS9nIbP8GviGJVJm/dmAxeb2Li2w
         a+KcfP6i26H6NitdHUAUs+nGlrZ/Eqt+H22KS+ihbuwUxd7zTC7pyGNs80m9oiV/PgJM
         gQ6+MylRo3EQglhuGuNllFEwd5qwkrwX7r/vDMeyIdzbgpf3xiseWhND4zEYuthhLic0
         HRonkegidGAA3SMGiUnXFDCCGRrRG8upMPfaFue1N+oC2JffZcQ6qB4MyloSAyqpBTHJ
         U/4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908206; x=1798513006;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jv+uq2ZYHUZz8lpkaa9AOzLT+w5kFe7xtLlUft1brA8=;
        b=2F3omGo6XWeo4QqoSKaKCzZw1fA/myM9nNxBJnacht6gGJjMm3OwvR5PBNL8zp+e2k
         H4mnRxPqnDCaYoBy4TznN5+3rQmLmiJ4I+JJs1cp7p6iPWSvXQv8JtuC/LbEO+6Q7ZEQ
         xOFBVMyJpXqv0iodTyQBJg2sD/qr7q8PHC0TGfFV3QA08id2AvSHmhmB+YpKdLvcXE6T
         aU/k7U98HTsBWxr28e1Ag9z9lN+HJriu7KRL8Z++KRqciZAiDrvEF92CLRMiIjJTUK7Y
         RafThIdtpBpxM+UYiYHC6Zd4QpUy2uGI8D2H7avMf0/K7qoPTtf/wahiehkUQ7KJM6oO
         3rvw==
X-Forwarded-Encrypted: i=1; AL+hErGapM+QLoVhBIQ/OHo1V/4gmh+osZoGzi8l36YDUtxLVvwS/u/oe1RbggRy9VPnaPopUE7BdzRACq5F@vger.kernel.org
X-Gm-Message-State: AB4q+uHO1mkKTM4vj1IW+aYwm98BacFg0OQ9R1bzPlblJStGkl0dxn+9
	WRlw7mkDZBKp78JrqMwbsFeQRqHWv42btOCoLCMhLu1f8CIvj66SDRVuHVg4c5V6AmY=
X-Gm-Gg: AZFdTZdmwTkoALKdvGIDzkWVngY9f0Y17IQDOZwPAoV8EnXvAKTHI+VPa8YHNROQ+q+
	lfbh+xhbeiNiBw6+RyaD0VGq20VGEFcf/X6UADwvbEFt9jaf9OmZk2WOgTLjP4Ezdvqm1T/S+vF
	GU768z7qERLF7BW69uaI79kr0UJIz2Acq49ijqac05sCfikAOKHtcKDrJVTIEwxAElV1SPz6Sm3
	THs/r8aUcnUnEh+KpsZnnh3Luq+ZQGh+Loj3yM/3T1HzPiX+xema8e2Ov/XQBWFnr9Cv30WOiC/
	KtDWjurfXLDLLTPVJbfTDq4IsiNEy1ghPX1LsfPXWF4g4+ykSoKo+aUbZFaS6OoTXCU//Irgcfx
	61R4hfxJcTdh1jiAeJVvo7CTfdzCNLCX9v8OkqoNMJeoago+P4x+RVDiR37f9J347MCIvI3Hu0d
	Aj9pcwDMA1YCshaSbuYhhGLdA3y2ga7nww+g/7BgtqxYvfDnhpbDxxET/lSbapsaR9No0IwBfkQ
	M0NadZH6SP6UdpoLQq/G/00tjdcf7guEEp7Jz0ASOPfNAV3MI1mcAdiSZHNM72e7w/i/DaHGZHN
	XmWgO7qN91n2HVKXcX01v7wbave0BVe91dFApwhAuwY9dNUcSxHOu5rYvFIUn1+jPO7XMhgZPnN
	J/AVcoot83z/fNCHYMoWC/NpJOPzXgqpUAQqM7oqaaSNB+ntgDSvsBhU=
X-Received: by 2002:a17:90b:2703:b0:3bb:a05c:1195 with SMTP id 98e67ed59e1d1-3bbbb7ca402mr612402a91.35.1797908206224;
        Mon, 21 Dec 2026 18:56:46 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm11852317a91.9.2026.12.21.18.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:56:45 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>
Subject: [PATCH v5 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Tue, 22 Dec 2026 11:56:35 +0900
Message-ID: <20261222025636.500-1-sid753855@gmail.com>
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

v5:
 - Moved the fix into parse_dacl() itself: when posix_open is false,
   the NFS mode ACE (sid_unix_NFS_mode) is now skipped entirely in
   the DACL walk.  This prevents three problems that the v4 approach
   (post-hoc masking in set_info_sec) could not:
   1. The NFS mode ACE caused parse_dacl() to return early, skipping
      all Windows ACEs and leaving cf_acls/cf_dacls empty.
   2. Inherited POSIX ACLs were removed without replacements.
   3. The unmasked NFS mode ACE was stored in security.NTACL, letting
      a modefromsid-mounted cifs client read back the SUID bits.
 - Threaded posix_open through parse_sec_desc() and parse_dacl().
 - Single squashed patch (addresses v3 bisect regression).
 - Fixed Fixes tag SHA to mainline cb19d0ef4513.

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
 - With patch: NFS mode ACE ignored, Windows ACEs processed normally

Hyeonwoo So (1):
  ksmbd: ignore NFS mode ACEs on non-POSIX opens to block SUID injection

 fs/smb/server/smb2pdu.c | 7 ++++---
 fs/smb/server/smbacl.c  | 19 +++++++++++--------
 fs/smb/server/smbacl.h  |  3 ++-
 3 files changed, 17 insertions(+), 12 deletions(-)

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.53.0
