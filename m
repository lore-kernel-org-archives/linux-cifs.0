Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081809;
	b=DDh3e4gja4RM4SDpOR8vtrgB3lU8g13p4KBRuGD9e4et3GkPC5E8uQicOjQBPTBV+3/c
	 nU+wzh3BGH2H3rPgfzQDdsOjVzE8qf+oAbecgxMbMy1zfceCSbCmEl/pGcz1nyrELhJUy
	 wirEyK2s9QqOI+NejplmrLa43XyZ6IvGzFyvUlw73pIdfy1RCbIKfraqu5IoOnROAx634
	 3wAxub4Pj7F4grn8OR3nRzwNVaB25k4d4YSNF+hJJlmD3vVsG7S5ZLVVuqYkj6Cp4Aqqt
	 WCX0bdDTs2+lQF06ca0gWRhFxPl7h52OFUbl1qT/fxfG4JR3hlhZV6OBMwnl7IKB+hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HZL6vIQINNsq1DRHxayASnS9lMC82P6psOLqyhSNaX0=;
	b=oWXmMDtn8aIYcgHeYlPgYJOUsmUwcztNjTSvFHFboQnrAnPMcI1Ijy24OrbrD1kXC7dH
	 I4binPU681E63hMSdiHVxJvKVsC1grJ83wxaAlYjtEB+Tc2lfVyPwB4QyKcj+9qvn+nVX
	 RC9V0HZnPXHKGcy81hNGD9rywAk+aUuvfvdRiasLsi3I40KQVrenltIMvhrKQE2utX00a
	 QfnamvdFy7zp0m8lxg22sQsIJLuG1EKGyr2Chl5jIzWYCapusTm7cn0DUay7yHmz9Arvv
	 yeRUTTCkNBURn8eo3xK41EaMdpQm3Iwv/ZTj/3JvqHCb8ZWC0aMjTd4Z5T7jObbpJQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRJr8bCC;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E071B606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 03:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E071B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRJr8bCC
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce3f051738eso1579070a12.2
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 19:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798081808; x=1798686608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HZL6vIQINNsq1DRHxayASnS9lMC82P6psOLqyhSNaX0=;
        b=gRJr8bCC6irfH74nH/r1TKfS1nNGAddwza1KDKpWx2HLFZLkEyW8di6+bth+OcaoLl
         t51MPmzDKEHbjYr13VbHkBjXAhuLblmhl7V3ZGJ59wsgk7Em0eCceKNzMEnnzyqeEAdY
         AC42QaVKGzZKd6GJ/7+uEiIoIhX1qDqYUKHtOoI6belgh43FnATTEUU5oIOl2tDuHY7n
         wL7Qs4nAPGltfrq6YYoWYWx/k5LudzOm1bGi8wIuT0GQaYZIOLT3UvcXftEiVMimrQvw
         OTmEg/GNUI9i0f1WSnWcIvaZmRc62LZsDKfhsE+z1rHnAYjikM3OcLji+ibXGPu8hJ8K
         IuVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081808; x=1798686608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HZL6vIQINNsq1DRHxayASnS9lMC82P6psOLqyhSNaX0=;
        b=boCRcUDGsE+Qm2041dLw3W/1iR2qB2hkmjShHsJp6YxGfXq/P6f0p0axT+BLnxA6Io
         Wkii9DUROGCu/shX7vOt7q6kceOzcmKHjeGRFQ0DbEFENdsaoavz0OGIU9dcdjipKg9Z
         1jU/0RdVS8fpcv7yvMvxrIdHj0+9ODVb6Me5M4ghDr9CPhdSW0aXTWuKu7H0MSZzHr15
         tgmYdLbwYfoeCwrdVXPS8uGrGO0OiPv045aeyQcON2K4nOMID4COQ8cWQcBXGLREyZ7H
         7clYqzmXKY56+OjCGFG1/kSyckhBGqvZ4WqxUJGv1EBp5C7YtpUnhC7cxQSsxOzqKS/+
         z/IQ==
X-Forwarded-Encrypted: i=1; AL+hErH8vbLjydsdjqGd2JeP1X23fpLXCZq+hcLjPDKjBRAD2Kxr/ys4TUq3A3w5ZGUWuhOedkpNfFhn2KsM@vger.kernel.org
X-Gm-Message-State: AB4q+uHU4/qX91gd5Z5JSwI6V03Z2DR6Nk1phqsktBHeK298WECuz1c7
	rA7/Mpoh+liq5cIZaz7Kdq3p6G9g8BK0JONZA8hVkSpgjo9Bh2t1U0ow
X-Gm-Gg: AZFdTZdHoAGEBvDk3bZl8m+uduNxnrNGOEyJftE3Gl1O7Zbcz5hR2GG0V7HAfnKW/f9
	BWvFvivIlFbyY3N32sHlzMUejkkOp1njCtuzCRZX7x01fZ9Gjw5kS9GOiiHi0Uavcosq7AhgMba
	bBOwv9xpDZ/sez6y6P9j5k3LmtZa/GCFjYtRuQgLvyZFF89U326M6WbleeVdxGyuYTDIpd1Smpt
	X0IO8OGTXJTLKrDUdDl7ghZDqZXsa6E2JIIaJAvnPxCDjwu6IGEtxezgdeEsmbKsPQ6tsTs0jvl
	Bw+qkdIVq/a6Dtkdiz8K830LrYVC/gUvX+mFvDClbCYqcJAI39F3bpay8nauZutAzb0n0Kp90GZ
	tOCPqG1nlV1wrqdlH7Rrb2JQQBKFfw/EakbanilBxWqmBnRJF/kWHen7bmY0E/gKMUhitm1WV9R
	7paIkWABB6J9ogMNP4ko870oyuPrT73+At1pX9qKu8Psp0oVXD9OTTG206N1mLX8Ly+QhOk1x0a
	fvZge3DRIgyurMj8N4CIB5jaUz7wiKdJzjd3LnG3goAGy8rOu1o8bVLHO9wMWHaXQHPxJfUKPCt
	YDbNiveCEfEuJ+5wyWqePlXyoCqDyR9a9T6TeUzczB8zm+L1MfOPevqQaX2hP7V2hVqPpYvsE4i
	e4T6EsXNL6Sd3MN5aXP4nPJjzwzI7aOLhJWiNd3h1RHuC5VCGt/CDaAc=
X-Received: by 2002:a17:90b:6c8:b0:3b5:c68f:3325 with SMTP id 98e67ed59e1d1-3bbbbbc88a4mr6137588a91.61.1798081808159;
        Wed, 23 Dec 2026 19:10:08 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm12190783a91.4.2026.12.23.19.10.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:10:07 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v16 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 12:09:53 +0900
Message-ID: <20261224030954.506-1-sid753855@gmail.com>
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

v16:
 - Skip ATTR_MODE when type_check && sd->dacl == KSMBD_ACL_ABSENT so
   notify_change() does not clear an inherited S_ISGID bit (Sashiko).
 - Fixed comments: owner/group apply only when explicitly supplied by
   the client; the absent-DACL path now also covers SDs whose DACL was
   originally absent (DACL_PRESENT clear), not just stripped ones.

v15:
 - Apply owner/group via notify_change() first, then return -ENOENT
   so smb2_open() runs DACL inheritance (Sashiko).

v13-v14:
 - Incremental fixes for the -ENOENT vs skip trade-off.

v12:
 - Added early -ENOENT return before ksmbd_vfs_remove_acl_xattrs()
   when stripping empties the DACL (Namjae, Sashiko).

v11:
 - Restored smb2pdu.c and smbacl.h changes missing from v10.
 - Fixed Fixes trailer: cb19d0ef4513, not 818336c6eff7.

v9:
 - Replaced posix_open parameter with strip_nfs_mode (Namjae).

v8:
 - Reverted to original ACE-matching criteria.

v3-v7:
 - Iterative fixes for parse_dacl() and set_info_sec().

v2:
 - Rebased onto kernel.org ksmbd-for-next HEAD.

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c |  7 ++---
 fs/smb/server/smbacl.c  | 93 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 80 insertions(+), 23 deletions(-)

--
2.53.0
