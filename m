Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913172;
	b=t5w30pQ0O/V3sU0cf18+MF88cK/sFoRGHjoRmAC8v5u0t84HK0ZiJHDhGUxHxeYgK01r
	 xxFatlsxLfKeGRkTQfrYw5gJuPqj9dIigqACiZAxReG1XHltBFecsUL/jJ7crVjmzvL1E
	 G14Bx3+ebJYwebhWL+7Ziv/kb3FJx7hlFg6L/aM2wG9JgWHJ/cp4V43nfIf8tSfTHEBPp
	 R8F5TGx6B8P2EPtgNO8z347PNV3C0lCpSw7Dnl1MO1cneiynZHOEAWwc1qlKtCNDyGaVG
	 0rFI1TK6AwUE2i6xX67za7cHDBd2eRAfbOUICbtetLEtI8tJGw/gfsfb2eRJQ0LJQ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oBrV8QgTgISc1HlXIlg5PlAT5sNKrsm0nzpCza3CmDs=;
	b=phvMIXURSIs9tQO6B/bEg3aI0ZrTvk3SH1EedH4FItDUJ4vTfzeZjs3S0YKwO87/13qB
	 n0nJam90yxOXX3YuBaNPjHaHSFqWhOL01wUxCT0m9WmWThANirvdzCRxg6Gq+Nun660/O
	 qleliIleQHF53zIJgbqX/3XHcrIws6vnJE2yGUIEOVP0ZEdxTVm/LPo7p2OFZ2ENWz7JN
	 8f7oZd/TNxZsbBkqiWsInoTlriILbxV+s345YI9VUa1MrPNk7aLWt6VX8N9UU0zRKpen4
	 VMajhkBExDFtD+0O5oQwEjsPCmX+hPrNelFcJ/x5ijq8qUxKIGUjUUWrTVmkYpErOuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTwiFUsc;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E41D3606A69B
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 04:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E41D3606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HTwiFUsc
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f5a104417eso3177635ad.0
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 20:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797913169; x=1798517969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oBrV8QgTgISc1HlXIlg5PlAT5sNKrsm0nzpCza3CmDs=;
        b=HTwiFUscozI23ibbO9yB4O0wRMHt2oAA/SxtcL4BP6dkApL6UCutxpQtQNNjZnjdzp
         RnH8PoRjGMgaby3I/4hfgMInMa3HXa0ReF3lae0XzmD0cgNkZoV4Xm2k6byBtJ0l2vw4
         gVjapish+7v4wKDuNh/AsGTfUXsxtyAyJd6V6Uk6DXepwX3sV95mUNG1AtZT5VAtqhf9
         qChuuHGqYZPzuSv8CEOwoGZd4UPE8j6LNfKYg/+ZfUGyIjrcVJUGk1CTX9buwOU+jWji
         c7gKRHZeuPfKSqvlCp7j8Im6bdxMSB2E9XilRYMKqqk4RvFJ+nv5MlhXgGdTrrw4nTmB
         LuBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797913169; x=1798517969;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oBrV8QgTgISc1HlXIlg5PlAT5sNKrsm0nzpCza3CmDs=;
        b=FolfedlzjssGANy2kImnHEvAHUWlehqb1MXBV06GI46IaxhdsVxlW3ymRjGI6GXTxM
         g4rRiJyNHu3TFI0Yg2sSwV/ycLq8AKSkC+ONsq6s2p8ml4i85tRrtd6ga5A0I8WI/+r/
         UxDF/5/yHtufZjXWJd8HOFS8/UHyTCbV90riCMG/XRlQXb4bJ42IGjJI4IIIDWkOjLhq
         bRQaRELshAtu0zIsASeAd8A3oOqVASSP1uyePdTf/0L4o4agBnE8OYY9B+v/JB/LWgLg
         b0CiwdmA9LYsJJIi2T3lU7xAG0btXK1q+L55kkgJBpA05bqSUEwTmOt0R+xec5C+DDpU
         A2Ag==
X-Forwarded-Encrypted: i=1; AL+hErGwe4hPk7oxrvBHIyG3D8Vc0kR23Vt8oMLYgMj11fW2chMWFvivSMLiB91kG92prfZ+Vd869NcyFbHl@vger.kernel.org
X-Gm-Message-State: AB4q+uH7auP8JUzQHHZmNe/EpxOw2UgezQ0Y7P4zbjR6AOFXgHpAoaUp
	Xuk8Q0Di2whzlc+bhHnOEUEuu4F0t8nfsdV2rHiVzXS5fC6rS5gQR6j4
X-Gm-Gg: AZFdTZcAONMgDP04zh5Ety0Xgje4qlgCt4nEZAMkF0OYEw7rhxvcCswEK+QiMGDZDbR
	5hEroO+2SyabG4vpzb697lu6kLtlTZfaupP+ReVnK7x6uHTfsIMlVdfkR8DfXXR1/aoQ5Q7GasB
	vxgGoxVXZk6y6jM7hL8RvSbpk22FlCaydoBxFN7jW60q8hfIuQYIeD3rwIQhVhAyO1rwJN71GB7
	aTie0+pEYkVxZG8WvfRc2RIKJcdlKsaN4lfZP9qrLZag9Wj/1/B47s/zx1bcyUDgMTJgrdps5wp
	9S5UoSTJ3OfJoVlsXn2BLqJZgxFdNOPrCHTGJthbYaZ18pRIeQ9lanz2a5sNjlyaBKK2dBgcLJo
	65ycRFaGNNO0gtKF6oaENgeJYKmCc9OD8uXgthOLzO2cBBDoziemS9QHmHNEd1wioz+ni5vehq2
	2V4GZkO2XMPra4MRyHOcZmMb3IcEDmGlhyPoU0mJiFz0PSxR5kvqv1nRQe02mzhP9QiS7FB6Mn2
	SOy26/FfamkEy86n0kLkUs3Sboxs1MNETqJOUWeen5tSg0ypNl3dyBRIRVI7akh4+oEu1LfNPqB
	ZFMsogEbPKMjQZPBdqqUrwt0SUJN0qznJZ7uL/3XomH9xyhSZcul4nPgsU7jY4qidhyUVPqCXn1
	fEqPECAY9cQHaONM/Q2mJXO6LPej5OGlZWU4bGRvtWdQZkn/IRESzrUiD0VMW86ATR79y4amQcJ
	RX
X-Received: by 2002:a17:903:244e:b0:2f7:3899:2b6d with SMTP id d9443c01a7336-2f765a043e9mr14426825ad.38.1797913169107;
        Mon, 21 Dec 2026 20:19:29 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f722b71a38sm40130435ad.48.2026.12.21.20.19.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:19:28 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>
Subject: [PATCH v8 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Tue, 22 Dec 2026 13:19:14 +0900
Message-ID: <20261222041916.900-1-sid753855@gmail.com>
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
