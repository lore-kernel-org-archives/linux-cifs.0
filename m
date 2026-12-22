Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905979;
	b=xOOlB1e7jvexZkp8V5d8+zuYAKUxX2504rGaiTHcW9SHU7cZWlXULB68/uH0V+yKicnf
	 CSQkuxt767ul6Eg0XYmf9f8SXlLnvi7AQLH52x1Ya9oAU/xz45K2dT6j3PGepC0yWvT2C
	 zS+wmP155n4KB7U/7R/ijNVDBSg/2EaX7ezbitzbm+lEel+olDW7hvy3NwWk142o0JQBX
	 8+B35NO+B3rPkdjtz50Q67giOnA8UW98mZ7O5XY2orO+9O3crMb+vI8LfJ8mDYItpFzrM
	 HkzsU3pcMcoxvMsU+rTELpFKqPnPiJ+QP8l8dhA1Ryuhpy7at4aif0ccrdD+lnHY+dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OgwWK5cld+sv9Bd3yDgBbe1umNn9v7x4byzT7BLA4f0=;
	b=4Yu+rYCPgVhlz+Iof7niT0uORg4Ko/ftB5b5c1fIRKLrYi9G4DWpTuoQX1GUU4uLfIaK
	 KIg71myOXi43U1xukOUlWcObjKzK+fBHncoatO2KYlLddeg44v0rga5zQHf6H5QormVrS
	 wLIOOiLvsdFLBOWngSI0656wsy3tht+VbmGHqra9y7rxX6/emFye02X7sJ5uHoDsEVzfr
	 yDgWdvjJijwwPk3UtBakHV7CwESpOLIw2P0bHR8XD5904VepF6ngY20s2ex+s7xSMlPlc
	 FzshR39I/cOmjp+744QZCzFBYWkbZOVV9jElQjeE4TEWbA/BDyIO2bfbpeNyYAPJjbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qhjk+EXY;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA117606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 02:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA117606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qhjk+EXY
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso144993a91.2
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 18:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797905978; x=1798510778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OgwWK5cld+sv9Bd3yDgBbe1umNn9v7x4byzT7BLA4f0=;
        b=Qhjk+EXYQNEmyFzkEH3AMrnwiA+FmtK0TH6D1WyF9j1vXwLgv2l4R4B/SVeTgQFQp3
         PPxBwyAed9s7+4JOTX1NgqAzu9s9AzruqQBLjrpoSMLfh4meZkzo2x3dSuIV5+r4KsMl
         jN/EbsQEVVjDyt3FaJKHoNjZr8CdIJIHMbWPlpT51gwG1C86tLcGm6nrnRRsCdEst9Lb
         9CnGf1mXsey5Virxh2gG5FZqCVp3scsoEcc26hctfB6qkickl95kaLl/iUr21l/iFfNa
         pZJSy2U6BfsL1vd98140S5QL/JXQyeyIb7A8Vh3UtbYBzfWCe7TAvDSDYdOLptIK6Vjv
         1o6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797905978; x=1798510778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OgwWK5cld+sv9Bd3yDgBbe1umNn9v7x4byzT7BLA4f0=;
        b=jWjt08UYZAW9MMBSjT+qyV9VfabsHc1KrmbUlLHATP86DsiJqJsm0SmUTJQRTR5Rir
         h1NgEzh3bYjK+0N3ElssBMbGb8JoPxxoi8KvH/HvMEMRajRCsV4zek/KSJZ2myYqcXNp
         RwJMZGyJGy5yK/Ml2GqHi9ONwYjmeUvfU5mEZKgLQPuJoWhfMHLRJbArUN5LDHH6KQ6n
         CLC9iXGO8hMQ4ozHqEsYUZovIPRYOvs/xBxwTXfAYYyVX+FrPsHihP4zFGrqij9CgPM5
         Lc+9CMGTcUQlBOlLCp0fwdwOpBkJ0dcTzjaDLmngBHulONnm5AxtOuffFAfL6SvQXak8
         MDeQ==
X-Forwarded-Encrypted: i=1; AL+hErGN2d/H+xZE1d7sh1UH0zu3j2PaKUrJHqn08f7t3Q7faOsdBf7+jmBpQBsmWnK3RoyUap/Bcp8A+r3o@vger.kernel.org
X-Gm-Message-State: AB4q+uE0OqlrTePY5mg0eIj4YwO49xUsZXSWIoE+qjjYcN4MDyq1DcY3
	a8ag/In9Xkey33TNmSEBMe3DyhPlUMZ+0kuHAiyK7S2mm1ttp9ppreN7
X-Gm-Gg: AZFdTZfrWtKtFI6OqD185hY0ksyNZjqRDotvnZyho7rn3k/TJ0Hg39Cq9zQyvkP1bck
	nGvBWHvmfRMTP+vxWOF31NfOTA02MqOhApWYg5m82vW0Aoeg42Ggr6EWIxptiASNzTTHLhfZNS+
	zjjnaSH+Ogs3BPjxe3a//sZHloS214ZgHQ/3TJc7xkByt7a3qgz4pghsKpgqel1f0c/wv5CHPwq
	mBxbwFX47o+S+vHlu2v1GNnl0Bn5uo0WeyYy8KO5UMonWvI2LeM1StzchqniTOo6opzwa3O/KP9
	oNo3TJGw/By2bcEuQSIaVHUSaIkIowjMeLk47tSFAMpGR5xMs6ObkzM4nHlqdp+43JxQroSu3zj
	Fwfj5/BfGs4pIh7OZxnq2WFZkYJzS5fEZAoIfpESoeP1etJoQD1aMmdSrSq+7A+IZvAK+w+leUu
	LZVFlFXNZFVm3hI9qJRQmwCNZQLSLvE3X+7pTL3zOALd6gn/srliBEypBHgW3glzxiR5Q/ufggU
	8Y498xbr8heP5PUQiYGc1g3eYI2SIHGeP/kGcEZ49gig7P/ojrqLjIqvwmpuAhSVnFjLqcvyu5N
	yjDOy9okscqMVNMEtb7VXx3iwpz6x3d3PEnsXMuIYgidVcTqYWDWfJkEzDOrPaorMzLBaCVlLS6
	M3VcRMChUrdSfDiwpJC4jiQCdJUQaqyZMZS7sqkoMj+T2L7BSrFIniiHfnXIVaO6gBAsrZy9vZg
	JI
X-Received: by 2002:a17:90b:3cc4:b0:3ab:afca:1d79 with SMTP id 98e67ed59e1d1-3bbbb43f71bmr601524a91.21.1797905977894;
        Mon, 21 Dec 2026 18:19:37 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm2173930a91.4.2026.12.21.18.19.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:19:37 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>
Subject: [PATCH v3 0/2] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Tue, 22 Dec 2026 11:19:24 +0900
Message-ID: <20261222021926.503-1-sid753855@gmail.com>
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

v3:
 - Addressed Sashiko AI review: non-POSIX creates with NFS mode ACEs
   no longer return -EOPNOTSUPP (which left orphaned files). Instead,
   cf_posix_mode is cleared and the mode is masked to 0777, stripping
   SUID/SGID/sticky while allowing the create to complete normally.
   (patch 2/2)
 - Fixed Fixes tag SHA to use mainline commit cb19d0ef4513 instead
   of ksmbd-for-next-only 818336c6eff7.
 - Now 2 patches: 1/2 threads posix_ctxt through, 2/2 fixes the
   -EOPNOTSUPP orphan-file regression.

v2:
 - Rebased onto kernel.org ksmbd-for-next HEAD (commit 14be9d75aaad).
   v1 was based on the GitHub mirror which has a different code
   structure, so the patch could not be applied.

smb2_create_sd_buffer() unconditionally passes posix_open=true to
set_info_sec(), allowing any authenticated SMB2 client to inject
SUID/SGID/sticky bits on newly created files via the SD_BUFFER
create context, even without negotiating POSIX extensions.

Tested on kernel.org ksmbd-for-next (commit 14be9d75aaad):
 - Without patch: SUID bits applied via SD_BUFFER (vulnerable)
 - With patch: mode masked to 0777 for non-POSIX sessions

Hyeonwoo So (2):
  ksmbd: restrict POSIX mode ACEs to actual POSIX open contexts
  ksmbd: mask SUID/SGID bits instead of rejecting non-POSIX SD updates

 fs/smb/server/smbacl.c  | 4 ++--
 fs/smb/server/smb2pdu.c | 7 ++++---
 2 files changed, 6 insertions(+), 5 deletions(-)

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.53.0
