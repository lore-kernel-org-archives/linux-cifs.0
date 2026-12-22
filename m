Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949857;
	b=4QnF58+MgH7C+DP/tQ35fmbVnxYi2V8BAf0bwrVEcDFYFQia7tTyygAoNXM5Kf1uQZCc
	 BqJlZYoCB8DyO8FOZmePHzTzB1O32d/ooD2YHdlfuR8/RrkCir9/pl1O2vj6Yvyn6la/j
	 42tiHOMmxKB/l1JTDXyEMife0nPdrlcrRKtV6VJn1143wRM+cYIR26Id9i1CLqbdxIFGV
	 l2az6NSbh0/gAAY/6Ce29GFfIarBLlsmfajJV6UmVLVg2A1BgOCF2CJTmGIgDTd//WhPT
	 bv4MRJYQYKOGDxLU5gpG9NGbg7ZLhFYPd2JMdxufSmXcINikDHn4hWt74+eLD5XiGRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4baAiiJnvd6YMDCliTSWgIRBZJw02fWHyiOd54f7KbA=;
	b=G9kI0rhabsCCVltjx1IW6fFxh5VF52/q+fGm3/SwbznmCUk3IgMyfYjsbVzowC6JcGkT
	 v/AtJNq7AyVR8JwuadkN3q7D4h8uExGuBzVHUMEQzaj8Sl05Q2p7QJ+4MNVU9auxJP4vi
	 35Ce01Rjg4URdxE+r5NquHTH/0lfYrvK8syuCL0/3JlEJ3QcuVxPfxoXDAXokScVOMCLD
	 2EjgVndoonGkMDF3FFnjikIJlF6xhc7qS1gu8x4xaqzhjTBb8zHDe76GytidZTSSxmLtH
	 wNW6WQbDwKXuJ8yxuRX1j9XIlYn8WmuJcA49jHx8DUqNhE4jotj1+EiehqzMkE+6bPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSxAgYoW;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7248C606A333
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 14:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7248C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dSxAgYoW
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso510645a12.0
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 06:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797949856; x=1798554656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4baAiiJnvd6YMDCliTSWgIRBZJw02fWHyiOd54f7KbA=;
        b=dSxAgYoWYd29UHN9+3TB9PgZlQbdQ1egXELhNcrO3VZEXTS46V9Hqilqv8Z9lNVLTh
         eRujE+yBRARU3oamlt9Vn2lQZQZBwvwU0R1IZEAcYaEFirsbwPqTLR8Ay90Me/AUGq5Z
         frSK94DPwMOumV6rZ47/jBHB9nVlgSEHeaxk82ZCsOCikEN0Il433lTpJtuRMzOliyzS
         6u+k2dPJpzHozKU3nMxnw6CBbAzSOBnCuOcVJjKUUQbNS86xHOB0WjZF9E5EMiSgngEj
         hFrpynIE0dmpbENfVdNbFJXlFCVAT8I94XmNkDwqyDSgVuWjsJfiIonQsHqBKJH2o0Ut
         vvwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949856; x=1798554656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4baAiiJnvd6YMDCliTSWgIRBZJw02fWHyiOd54f7KbA=;
        b=0bNYSebMsp81dWlJfRhN9uHPn+Rx/UJprH+fhiE9yY2ofjDi60gtz20PEzfoNuJOO1
         34cHDK8juMFb5cjPYaGp+OgL+3m8/iZuZcrncLE9OVympU31bnryTHhmbleK/IIRAb2u
         1Ld+Snu7CaBK86/FMiQj2EJvzatn6Zzt6Z33A8AadodspO0B7g7mgfhAeKuuPkO9qN6U
         9l+x8XRr4hsRIx5o4wcEYMM0j9RyvDVOrRA7iqumdctskBuj7qMbDu9IGyCn0YaONu33
         4vYoDoJk0MamdAXxdoKp2J3qruA4XhRqez7i7zCdL3bHLvrafoWAKzO3fBroOLclnJx7
         8BiQ==
X-Forwarded-Encrypted: i=1; AL+hErFYkgH/1DlW1B1bGerInli4mjfkF60Lva30fM/NpoyOC3M4/j0G/01eQZtKC0O9iUzPI8u99d04lHxF@vger.kernel.org
X-Gm-Message-State: AB4q+uFMlGRD0+WIBIwI0ag5ZSh6nYmDPwNEq9Qsits0YQjdDOo1kBNx
	sPLxgziSagsv7RTFrF0FDvi92bFHJOlhqGVv5MZnAcjf3Jjdnh3flmgG
X-Gm-Gg: AZFdTZfFw01xJEY6Yg/mHG2tWUkSorBfGHUDAG1JpfNiCuvE33OiJAzYceIRpQjWM0R
	K4q5m6JnBeze1gAR0jcWLH2hgeQ4su76mFDBzfYsso+MN+1FVFNJZrzARQytUpUkmGGjSQqZdQx
	zB0Kh0jEAcPesmYHo51byZrwrJzYpcsAFnkvRHvXp3dr4mJagXLlSXNd13uWTZlNLzEfKDwNinZ
	Bk4hMMSKIg5mxtDSnfnzKuJRwHUhhqqBgcrvfuF3NCHDVnN4Ja5Mge6F86Fu4DMwyyYRbcvyuCi
	9ItVbJCsJNplarC+kT/J5oGqRIwlbnGHBtcj3Adnhx3NRFrceFuXBxVNNVaAIXaXonc6Wv0EKoo
	Q8f1PBCqun71aqYr5FaNZYGLphaWfgOLHn9jF40COOCp7pjOvQpLDPBgm02uc5YOiinEjRg5+ew
	d9fgi6hugP5emBUr/1Jywu2rVJacs6helcdycQQzYKE/jXgIe1DTHkVjtc1IY4pIIdVmB9/gcG1
	vOJaXVZH2zWotBSl1c2SzNTHBb+VGjnosYUVzviuZc3Jf+fzrDAhJmwd4xk1X5l9yFph5+MQ+Wl
	PRjekA3scVrp/I0UhGFno0+6vpxZGIIXIII+ALp+7FNbN0592MMUaQcBFgrBlb8TbID/7AryHS3
	lNXfcMC9YXMGaJ2PSMZG3J0IQ5u3KS4sF43wdjXdxzjgjpYKUXHoT4Uk=
X-Received: by 2002:a17:90b:2781:b0:3b9:9380:7b5f with SMTP id 98e67ed59e1d1-3bbbb48b384mr1990140a91.16.1797949855396;
        Tue, 22 Dec 2026 06:30:55 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm1116229a91.13.2026.12.22.06.30.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:30:55 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v10 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Tue, 22 Dec 2026 23:30:47 +0900
Message-ID: <20261222143048.508-1-sid753855@gmail.com>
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

v10:
 - Fixed Fixes trailer: cb19d0ef4513, not 818336c6eff7.
 - When stripping removes all NFS mode ACEs, mark the DACL absent
   instead of returning -ENOENT from parse_dacl().  This lets
   set_info_sec() proceed and apply the owner/group the client
   requested via notify_change(), while set_info_sec() already
   skips storing the SD when type_check && dacl == KSMBD_ACL_ABSENT.

v9:
 - Replaced posix_open parameter with strip_nfs_mode, set only when
   type_check && !posix_open (non-POSIX CREATE), so the SET_INFO
   path is not affected.
 - When stripping removed all ACEs, returned -ENOENT so smb2_open()
   would take the inheritance path.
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
