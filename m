Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083294;
	b=jIIrLKULeTFXIUILwHWFxfzQAoSUSLvPPJbNw9rWyEu/fKdo4C7vxiX9HYE0T6fP9Hxb
	 aM5buwzPZA2YTQbLEoUQJLecYA1+t+bSgCM+t6r1Mz6YGqfjl8hUwhWq+HUnATvgsCCxb
	 gun8bZieMhpDg9A096PF2WaK16jv+HvjNvdeclY8lTH5mRmEzfviu2mZHbIxoKg9oRCoP
	 CXu06TfN3kXXPKPsQHyS7MbBtCFk+LVOz/V1p9vPY3W7xEayW2GcphbPg3asckgFXP8kv
	 u30sSmcGXyUnjyC7bG6FwgmNdNKlVgd79p8yq2lKysaEf0zizIG2ZnfQOZTS7MOxQ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SykJe88oN7ufMvhGtY9z/fEbWtUNtrkUperewZs1VcA=;
	b=BeyuUVj0QDaBYuR4X+4Dum2LrpEIlpYIIrTuwsOuV7xujml3KPQ47sQTMu4PAOiTquZJ
	 flprjNH8/iXkEAVc/fxQkp7nhuBRSJzwPs7vyfiI2B6RXPg/pBIlW2zIqX5XDcA2KL3AN
	 f3o8laWDHJibULkp4lMS4q+pmxUyP3h5Jc+815n3Ufc6mGz6wJO01mGe3G6Zb2ef3RusD
	 Lu0HZWzG8/bZP5rKHiRhJYoX6HfkbfDK4NjhX+jQqdfX2H04Xfq1X/bf14oqPQPlUhvp7
	 UO02G4Ly8oTLo3W65NOzfok0qT8ksJLzK/+5GM6uTDu8jHED6VacWjmvwyXGAi6sU5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMoU0Vdm;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E013606A334
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 03:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E013606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMoU0Vdm
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1242974b3a.3
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 19:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798083293; x=1798688093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SykJe88oN7ufMvhGtY9z/fEbWtUNtrkUperewZs1VcA=;
        b=oMoU0VdmCcOaiU7y95HN2JVIhjIZmFrH5b6yg70tR4vHkRm2rt3m46HbG1N/ETvsCB
         UNmIrjMsm4HarB/FjdhcUYFf02ySgqbmre06ye18IXipeWoza9P/E11DDWinZ6H7Yigg
         tTGe3uyuWzxkK4HurisauA3AzdfVP+SmPpJ+vdKQwjOWbcHu7PvG65t3ghZTMvClZ0QB
         h9obqMv3aGs/gKn42jSACIx3EtRpyI+2CGt4e2mD99HPu6LLOJFfMvjPtoKU/q6eIdhh
         CTpqJA+Qu6gETjG8lbhO3eGb7qH2CRfHrMK5ns25Dr7CoHUX93qb0KXdXAB8Ar5Iz0GX
         RtRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083293; x=1798688093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SykJe88oN7ufMvhGtY9z/fEbWtUNtrkUperewZs1VcA=;
        b=kvEKp9ZMuSvEh/jCmL3VhC2fSU9psPQAwkQzABDPOABZXc8eEqKar/utS9yFqlL11X
         6PBt/7i5RUGU3iFKm8LPaXRbTVh6BhaBqep/9O6AKzLnmpdBgkyVneSJzIHHo1TpYzQT
         b0owgVDdvZ4FvCXD148ijdCnuCjALEhNg8EpHxCp0rxXQBVeFjptZwmAax2TrZVLEmm3
         P4rxJogBRU1HiaR6T0I0Mz2xnatqH81XnLE6hZwDBv1TGmrIlKzE63wUSFreFca08yJE
         UCsycFh9LJyg5dRW8BZ/d2db1KTleOLTDuBy7r7B/jbwzxcyXY+a1S7YFpRF1FRNHBrT
         ewjw==
X-Forwarded-Encrypted: i=1; AL+hErFruDIZXXXv2kclmZuure8JpcLe4nn3FpO2HmI3TnQWYksjJhlbNQ5EivkZNd3E11domBVwzK44hUXt@vger.kernel.org
X-Gm-Message-State: AB4q+uHBXnzZToCAMfcTcNTxSNJnP9ivR8/+ZbTfjoeZDVAH1tBKO6iz
	SKqiK65hVszyfuiGxXD8vDWL5hS/w7gE6HNeh4Sl5b+us20NGnZn+y/lfS5vPoJm
X-Gm-Gg: AZFdTZe/kMtNDpN1neTPJfmnOBVYEtEzX9KZV4ZgRqtZUCKwhQ+PXWNpMDHiyUwQoAu
	ghQ+f6fD3UTUQydP/70dbB/bMnwY6uniLzBExfNsfn9UsS04Wpw57Iq6yFNtBD0zvuYTsKfsH8H
	OHLJ2mcdWrrhFTb0VK1Ag8bRwjC3+EzIaJ2jcL+xxg8NOxpG/yHTCgdlovtsp0AiND5SnUK6Uca
	2ULsRBLFHL1WcsDji6SlnRdlkCfh9zdigydGnkfi7fi8yfvn1/zyLFiesvajfrg73oAH2BSebJU
	v2cmWDucbE5FH+e5BcXaI4DH9vNpjwfBKrXxmnl4rH1WrYk83F/2qHOLysvZ0sLuwFMzl/QudJs
	Q2UUfbRIZBmRFckpGAXiDZ2ZWXrbbrPh0pDsUsfXfKErXnVT6xGw9uGpcPioevuachlPD+xe5IX
	lB1WHbeCOBj7+5sTvL8BlJK4fdd6fFex6MjMhOuQ7mpPkQ2sbRfruyG9VFPmuPpg1TGMhSad1YG
	xQCIuE1rjdhP3Jb6QM1RKUPX6L2H8yS/lhNFVqsZccydwCXS6zNuI38kIkaXzy7wbWu4hMymA9H
	GvaTgKHAaftqtUBYAXq8BOUj6HAlnmdM+zqDfIsq27F8XWGfc3q4YxJiXsmR1V8tWK6LcwxH3pA
	6t4m8K2asTgl55/0tjyYRlstyMlt+vq42a7OyvqXjeD/3kCJY2e7HfcM=
X-Received: by 2002:a05:6a00:b41:b0:8f2:283c:92db with SMTP id d2e1a72fcca58-8f274e3543fmr5887511b3a.59.1798083293459;
        Wed, 23 Dec 2026 19:34:53 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246273c8dsm11955325b3a.41.2026.12.23.19.34.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:34:53 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v17 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 12:34:39 +0900
Message-ID: <20261224033440.507-1-sid753855@gmail.com>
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

v17:
 - Rewrote the absent-DACL handling as a single early-return block
   that is completely separate from the normal set_info_sec() path.
   When type_check && sd->dacl == KSMBD_ACL_ABSENT (either because
   stripping removed every NFS mode ACE, or because DACL_PRESENT was
   originally clear):
     * Apply only client-supplied owner/group via notify_change().
     * Skip ACL removal, mode changes, and SD storage entirely.
     * Return -ENOENT so smb2_open() runs DACL inheritance.
   This preserves inherited POSIX ACLs and S_ISGID, and leaves the
   normal code path completely untouched (Namjae, Sashiko).

v15-v16:
 - Incremental fixes: return -ENOENT after notify_change(), skip
   ATTR_MODE to preserve S_ISGID.

v12-v14:
 - Incremental fixes for the -ENOENT vs skip trade-off.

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
 fs/smb/server/smbacl.c  | 89 +++++++++++++++++++++++++++++++++------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 85 insertions(+), 14 deletions(-)

--
2.53.0
