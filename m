Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906865;
	b=4AsEj5D7pWORrK0yfwzCX8Nb5GT6ESVbt0zsTJ7A1RcDsaQBB4Qlr6IeeLbqoY+gSK67
	 tsZtGnfSY8Fb0qkMwHoQh8apP2OEUfyrZ888gW0x+U2A+7BygS7eNA3rI2TzdfmoSRj7F
	 Ec2Ylye5WURa/E9KZDtUjAF7vxvnLtgTa+6m5EQTcQrzAkHDkcrwSrKIrxkEoKt2LaVDW
	 uK3UD1xD+UGAn5iZ2RdtFTPav5YIKjfievuLI2yK0N8EkkeCIm0lFenHnOSRihVPkEXLe
	 TOXaRs7+cHOCPpRQ6IPQSR37vCQg6Px2GxnxqF5X8FjVceb6MYB+bDUkw4GhdweAhPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1yVHzd5hxznr15dRIUBVBRcEUZ5BRr183RdHRVvtYp0=;
	b=mEzSj4IWD5e3a8DnFLU8gNLIiWAjZVi7/duSEod92iiv60rIsPGROk20s1fIHKfJz5Ve
	 xTFUtP14T3pC9WZeiXLOIkU+pgCS6R0T3gjCFgiPpL+8r3EMUQ3EmnVvryL+CwHxpF5Zi
	 Wq1aUciEv+Ve8C5OZaB+0gw6Br+TBIMDtz90a1Dke4J8Qkl0o/qIfCqOTNBIIwCLnm/wr
	 uma/qf2QjItw0tZjBMPXnoTBYBleTgCM22EXjG0wExXf3Y0cBCWIh0eT2zK5pSX0wBtdc
	 +EtohG8rp1Qq6cA1GXrDxsblmgZv6KfcY110ZVtqy3NufzMx3Y5Hb6UnmhMGVIR54Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jgG7XTlX;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D20D606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 02:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D20D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jgG7XTlX
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f775b08c86so473025ad.0
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 18:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906865; x=1798511665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1yVHzd5hxznr15dRIUBVBRcEUZ5BRr183RdHRVvtYp0=;
        b=jgG7XTlXMxUni+YYFi9UaYLwy0AvoCSQcWHj6mocwbJjRKeUSE4GpXZBnifJhKZHKQ
         62IVWAuKZxDjHrgzADG0y53rP25VrtvspG1l8l2rnmwkVP83X46Dqy1Qw7ayeFkLAmOD
         vAClycME2XqZ6bJsPGhfLQtEaYCZ5fGYBJolCLVaCkoetTvZANg0vN0PIJsl7t27cL6+
         CPMKkGU6C8pitaaRxfSh73JjBOMEdiUVB0ncy7z+Lpl718obwa13aUzQGr6LGkj18Mzb
         +RABTAObtp+BLbW2Ai53fOHasIOtUG92BhX7nIsc687C5PxqVJahGzaqTSSUOKvdCYLk
         Z85w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906865; x=1798511665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1yVHzd5hxznr15dRIUBVBRcEUZ5BRr183RdHRVvtYp0=;
        b=SBQyOjLFL0DoDgy1S7fRq64s9T8BMFHTdxcxtehOXx8H+OQDTbH17cHcyPTq/7FN6O
         OzTrT6O7wk7abnMv9c+eW2nycuIE9IbLm4QjQriX3ZWQbX7pKHN8Ji9nF5F49jjVd6JG
         DHDbgv1mQ4Envbkd50d/ANXc0KqZIV9gv8wuXJmDNytpjn8Qfs9yb9mete2+O9F5YNgZ
         J6ehG+5q8/EJtHeExDWF5gPZU+re8nAicLdp3ARxJEftKcaPpkcs5/fXLaN4JOLy07wT
         5KwNk/vC2XsV3CXbFn3FR+SI4UlIdNrk35etHWprDlKLD71hbsWGPY5pVjkT8y2VWVIm
         V2UQ==
X-Forwarded-Encrypted: i=1; AL+hErFWm7axe7iwXuy6CfnH1kdYQvnZMLUwD6bQIc04PYWWF29qIgQwxe4mF7I7LoY4BdWrOKzjVOtxt8zm@vger.kernel.org
X-Gm-Message-State: AB4q+uHARgD9Off/7uMSlG3Xwn2QnnBPcqUmL2hjAhWyr++5iCZJRmAz
	4/owRTgFdfYmkCOg8Fqfnkt2PiMf0+NowTxXrTa0sw+bpBFYqtjHdblr
X-Gm-Gg: AZFdTZfSO4JRQV0k+YNIzkXUjq6pjpwzsxb5ZSvA9kupPGG8uXJAIOrLYRiJPZYKe/h
	Zme9kCW8Ujor/+to0hwH+U6M1OyDsNo3Zuh65HbXmuYzsrsK4EeBo4YV+hC5Pn7cE3LxqKv2JXE
	tJXNWfvRBFpJZ2OyAMBPt/egOKHGsVNsMmES0l7ZG2Da+Jqttg2d0DPMWl0u3HF2xMBd9FAXdr8
	K/lo3N+tPO6xf2tD/nbc3FYEX4mFYgf5ZjhrwFzuwC5bEcJPRlHsX8u6an2pEa3WmrgCWm6tEX0
	PS1cKo0e4qft+gylLUz7emd9jK8ha1UbFV2kEPEA98RJI/3lXC7DOTfUIiE65oQ0+LPryeEuYoo
	w+EQEL3CaZ3Cm8iDZmt/I5T2DTaIZwvMWise0XTDK3J+hCX6k9QG5ETtJyc69OiA9dZSPyYlttq
	JqspBsulWCU9be1rOkAc4U1PPt26bU1w9dCd/iz95g3S/Fg6H4S64iV8i4k2Z2lSImnA25+Jtrl
	ZSSqbW2fNjLUctQpbRYA2+yVgS32qCliwLJ8p3nqUvmZIRcC2e21Y+r2ETLHI1iP088vhDnGLUP
	cxQZAJl5FaaGJULAG+iAGuetpIuAPQJ75kNtOnEX8CvbrO9iYxF30lkGOR13BHEfHUh6uw/acAI
	40F4stn5V+KzRHIL8LHkmXGrIemq7aCBmOGQn/sy5j3hwVz3EWv6iBa0=
X-Received: by 2002:a17:902:f650:b0:2f0:3123:8990 with SMTP id d9443c01a7336-2f7723a532bmr3847165ad.50.1797906864477;
        Mon, 21 Dec 2026 18:34:24 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50dc98sm56246305ad.42.2026.12.21.18.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:34:24 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>
Subject: [PATCH v4 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Tue, 22 Dec 2026 11:34:08 +0900
Message-ID: <20261222023409.496-1-sid753855@gmail.com>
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

v4:
 - Squashed v3's two patches into one, as Sashiko AI review pointed
   out that separating them creates a bisect regression window where
   patch 1 makes set_info_sec() return -EOPNOTSUPP on non-POSIX
   creates, leaving orphaned files.
 - The fallback (clear cf_posix_mode, mask mode to 0777) now applies
   only to the create path (type_check=true). The SET_INFO path
   (type_check=false) keeps the existing -EOPNOTSUPP guard that
   cb19d0ef4513 intentionally added for NFS mode ACE changes.
 - Fixed Fixes tag SHA to mainline cb19d0ef4513.

v3:
 - Addressed orphan-file issue by masking mode to 0777 instead of
   returning -EOPNOTSUPP on non-POSIX creates.

v2:
 - Rebased onto kernel.org ksmbd-for-next HEAD (commit 14be9d75aaad).

smb2_create_sd_buffer() unconditionally passes posix_open=true to
set_info_sec(), allowing any authenticated SMB2 client to inject
SUID/SGID/sticky bits on newly created files via the SD_BUFFER
create context, even without negotiating POSIX extensions.

Tested on kernel.org ksmbd-for-next (commit 14be9d75aaad):
 - Without patch: SUID bits applied via SD_BUFFER (vulnerable)
 - With patch: mode masked to 0777 for non-POSIX sessions

Hyeonwoo So (1):
  ksmbd: restrict POSIX mode ACEs to actual POSIX open contexts

 fs/smb/server/smb2pdu.c | 7 ++++---
 fs/smb/server/smbacl.c  | 8 ++++++--
 2 files changed, 10 insertions(+), 5 deletions(-)

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.53.0
