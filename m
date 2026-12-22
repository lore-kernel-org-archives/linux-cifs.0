Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914345;
	b=biqwXYNPM7XL8P4fm4XxYP1/F/5u438MFheLRGYj5de9CkkvSTWTJ5kvNEeumJi38vQk
	 PEynjFn8YoqX/8PLFNDg5TPuUE+TUpgGJObksRVp5LWauxIXczqgSsCsVK15tJuL8jkCi
	 QpkLGnohPryd8pTF6Xg0pLMQCgzJRDtXiz13/1lkRr1hqyLvUP09EB9rXAlNpUv2NUUeZ
	 MiP7u4TC8eDhiAZSgqMaQ5C1Dbv6pHM22fydUPKsgdYPG0rnUOrBMJlP/Yw0Ug76YNsnC
	 K7wMxmqPshJWkWbLRUKCvs4GAHbCJlMfGIm6YVgeC4gq1hb1Xb6v0jpoqzY4LpzABwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oBrV8QgTgISc1HlXIlg5PlAT5sNKrsm0nzpCza3CmDs=;
	b=dgiBwAc86Tlb+J/niMasdSFTcVuBLvzTmr2IrnKknUk/uAcGZh8PkcnX/igRFETPLVZp
	 DkmrMoScOzJnefEGJjezxv47i2mVK9iFK2kVSpMByR/kb/1KbULH8vRXAE6/rCWIVsfb4
	 Cou10wFplRSu1MSUln3bKGrMp4AIZF8/s/NBc1zNo9deEOS1HKkbz9NmMvmAS8afW3kum
	 LhEM+ZRqMfGZT35Q4/iTY2FOmF9YLM+J14YTZ4/vlp4SdNZp5SAfChf/tWT1Sc4QVNnyb
	 Vui/IGx5iRTcUW577PL3NDntX+PxKGgJYSXdlcQ4/6ZEVwvbeOzhrNAK3zsrhwhxKTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=goho1Yfz;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A327606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 04:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A327606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=goho1Yfz
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so167909a91.0
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 20:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797914345; x=1798519145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oBrV8QgTgISc1HlXIlg5PlAT5sNKrsm0nzpCza3CmDs=;
        b=goho1Yfz9vhymj5l7es8b59aO7sWDjJYwgXlEyY/6o+RCQJ7T7KpOnKU6k7XMqMQpT
         sRHr5idgFWGpEkf91asPMAsDAu59Jtnpn2tYquRiYhUuPhkDLJIVzb9N9vcz7hEcdKo8
         1eHmNPV50g1cTyhIvYBHgu6WueQhsApSsKUeKTiig5/+RGc7OBRgrF+BUBP15JJ/PSer
         CCv3WG/VlyWzRfz7PjMeFakqQPSYddZjSkI0kz5iQhDK0laYdOrgDgbYilbtXFnazVKL
         8Zng+uUQTnlLxZVGZh5PEzA/0QdrVYb8azz5qpdGcuBDwHPioLFFFK8B5OI9nFNmMbiE
         58ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914345; x=1798519145;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oBrV8QgTgISc1HlXIlg5PlAT5sNKrsm0nzpCza3CmDs=;
        b=lHZyI6lCjbrbE9b8vePaWbDF0ua0Ci03AMFfNmm2Mb+cHDUsJfHLv+hTMEiIgSgADo
         udDbG/pAGd6mrdrELf2mqeo/wfBIvgMkLvOXxC76igZC2C5Rtwe9evaX4ci6vbnRNQou
         sWGxfWOqipKJ7N0O2PoMS8jA2pM5tEw3dnTX26NwIXpC3rj8azKFaAubbfdWIA4lEdT7
         gwDq1PhNhDDDLvqUcK9PQ1TwsVAwd9hD+YnzLo0u1lkFOgRFbDFrB/vOgmBfqZVzmFrQ
         juS2Sar5+A/n8/rjNlVfUSnQ0X749WKfjN8hW5LxPoXThoBdcw8DqBz6x3NnOlmZhXUa
         Ld/A==
X-Forwarded-Encrypted: i=1; AL+hErFbbtfxadEyaQ+Go+BHayx+j0L3qWa+mfO6UFsqfuqLj1GqjntmOary1yzaem6sq8fOBeyJl6o0i1bo@vger.kernel.org
X-Gm-Message-State: AB4q+uFPJENzcoiMnb4UwM5NKdd18pjy9LsDSkBuOX4bIX6aNIeOtR/t
	G4r059wJKeQiZDCYUQdQTxUo8Ia7xTlpyaFgBQGB0TRTiUQy19f82kawLL0lcDydAw0=
X-Gm-Gg: AZFdTZcyZoKBc/nAuNmDKYQpuW1pPN4b1r+jIkEK0J9uc7GiaswvJpyVBkCpwuO2Cm5
	vOdTD/mPGvG7khU8gjevdpYhTRddTBPifVgVra8NU291mrN3GdqYsOp7yaAvD7XMKOTqLtUPWMC
	I+xmA10xQc180Fczn7sDWEnSjsQ/LS7DdLasCKaqdyVD0o1GIxSJBWjLJE6qa2w3aYbYmj1FTu2
	cJ/00oLatjMfq5KQBHCzgsRnGuyir1YbMpc0v1JlqldwAeP+WaI2xfdTY7+OmWdP1ch+Hr1MDfz
	zuduiZaezAGPiT48ZxZpFPGXHemOcPmf9CJX7kj7mfJirfxeus35b/LIeVDQjVLXLm0DRs2GRH6
	+OpdDz9pmyc/VGi7cQqxoYjGz+AKXUunymLGJZZQ33NYPmZMC/mJQdWRtiXnK4CditbzWxLs162
	ZJyBBxsV+Fs/Ecv4qSnQPJbud9pnCx4hnW32CyxkB2BT0SMqqTuzcuVqwbGhZBo/4MXQtzs+aXt
	pdTGDJRVPbSDCPIqtVPmD1WYcB222ITRHyKeXVKYGy7sy+WiDXrf9oC5biZfD+u2aACZycBFwRS
	01yuMrD7UOJLfuXQL+3RqGERnqvV5b4WdFcvufpsME8yPdm1gtCyNYylnXAgtvKO7UbxMqdseI3
	7frwmwxqyvPr6TPzZZu6kgvxTH8TAU6FSgb0ltiRCHcobVm9XCkuX2rEr
X-Received: by 2002:a17:90b:4ad0:b0:3bb:734d:912f with SMTP id 98e67ed59e1d1-3bbbb48b4b1mr889822a91.15.1797914344625;
        Mon, 21 Dec 2026 20:39:04 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm5409705a91.0.2026.12.21.20.39.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:39:04 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>
Subject: [PATCH v8 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Tue, 22 Dec 2026 13:38:48 +0900
Message-ID: <20261222043850.2458-1-sid753855@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v8:
 - Reverted to the original ACE-matching criteria
   (ACCESS_ALLOWED + num_subauth == 3).  v7 widened the match to any
   ACE type and num_subauth >= 3, which broke ACCESS_DENIED NFS mode
   ACEs that cifs.ko modefromsid clients legitimately use for chmod.

   The vulnerability requires ACCESS_ALLOWED with exactly 3
   sub-authorities; ACCESS_DENIED NFS mode ACEs never triggered mode
   application in the original code.

 - Added a deny-all guard to the post-loop compaction: when stripping
   NFS mode ACEs leaves zero remaining ACEs, set dacl to
   KSMBD_ACL_ABSENT so the empty DACL does not deny all access to the
   created file (smb_check_perm_dacl() treats a present, zero-ACE
   DACL as deny-all).

 - Kept all other v7 fixes intact:
   * nfs_mode_found early return (instead of cf_posix_mode)
   * O(N) post-loop compaction (stripping only ACCESS_ALLOWED ACEs)
   * type_check guard in set_info_sec()

v7: (incorrect — broke modefromsid)
 - Widened ACE detection to any type + num_subauth >= 3.

v6:
 - Stripped NFS mode ACEs from sd->aces[] via memmove() in the loop.

v5:
 - Skipped NFS mode ACE in parse_dacl() but left it in sd.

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

QEMU-verified on kernel.org HEAD (commit 14be9d75aaad):
 - Without patch: SUID bits applied via SD_BUFFER (vulnerable)
 - With patch: NFS mode ACEs stripped, file created with default
   mode (no SUID), file remains accessible (no deny-all regression)
 - modefromsid ACCESS_DENIED ACEs preserved correctly

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c |  7 ++++---
 fs/smb/server/smbacl.c  | 52 +++++++++++++++++++++++++++++++++++++++----------
 fs/smb/server/smbacl.h  |  3 ++-
 3 files changed, 48 insertions(+), 14 deletions(-)

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.53.0
