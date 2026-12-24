Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076543;
	b=DiLtpHbFmubCiYgiEigaWjCl8YkBl96gZ3sh5FtG5SWKYRm8pdMzVJDM82F+PF9pHie+
	 /b0YbHNVD+iOtbXapmzHYUWI5YFeSmLFXCZnr33O1VpX2mlsUPXl9+wYikqArs5Z92qh4
	 lSMinxddFUnYQ2NTIeAVfDxlubZ5Kl5UYx1FnwlF3akbxCIdgBuVMn2oBACQ6EkSYaTYc
	 xtP8mV7LSNeMVmtLn4raj+cLycLR7obY3O8sVm0urQ8uCNxLGtiZjl9x5dMEcjIjv4Gyf
	 bzHBHcJHxq8MWL+IudtNr3BnhhB2R/o6JZgbrVNLm+ewgmzOb0yZCaeiPMAC1aatKRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pRST2+zARsfFvGm5BVYg+eOqgq0EEnr+0C2Lpcvj3dk=;
	b=fyDxPNQp/onfsS0Bpke+g1jVQRk0OVWQqIIsEJ7shlHO0WYlmezmwMUvxUaeC1t/l3eV
	 H0tzPF173r5Gak/pDKmgM3j+v6+GofoLI2VjXm5pml2qWv8ZnxRwPwfd9k9dntkulDere
	 loYEBGqdCpS9GND0knwzORTw9iKK+xhZzoye3gZfsqWfRc08l0ScqqVy1scDULixyGPtU
	 haXG1NoIpJr39TNPMrVsvuu14Y/i70Jcwc4KId4YfnFiyHAxELS4GKoX6vN+milFada9P
	 nSOULC4F5yERo1+6cVIx1ht1dUhCCo3Ybv4T2g7xwcVnReiy/9rt0wTZN4jNnCQDukw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D3P8VLTL;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BCE606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84BCE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D3P8VLTL
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f242854902so1582225b3a.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 17:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076543; x=1798681343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pRST2+zARsfFvGm5BVYg+eOqgq0EEnr+0C2Lpcvj3dk=;
        b=D3P8VLTL8ccsmsiPmZZgmGdZPTKwLEr5f6yQac1mWBIOBSaLc+K+l0JlJJTZrJBBFK
         h+UJkqQazvMu3R2v4XF2h2onosG7TLdnYcOoRc5QCkXZXIf/spm2812QsCYox62lt995
         KPHnj/FnjK9jwpj2f2Q8CAZRMRv1St3dNOLr0Uiv+6wkyXZuLzbF4YInYHnJwJhboadx
         pncybMRRrzhPoydsJKvI9uEvCuPupQJyKnoJGWcm2VOb1vXK7T7NRx55xh9/m8nOEJQ+
         OK/ulNMez/hSiHW/WASxBhgVl3goJOHIKsE+I4noRry2E75XRmHs/MWn9F/a2+hLbbCg
         Vrhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076543; x=1798681343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pRST2+zARsfFvGm5BVYg+eOqgq0EEnr+0C2Lpcvj3dk=;
        b=hdL0FDxVqi0QUAHoM0ZxAUgZGK0T8NBBFbNpa0WgGQb0HbD7esekGHpe6lSuPzKX+N
         HfbQe/wsxg2CbmIMyl/FAj2EguB6Sd0TZtcC1Klf4cHWIssVJnrvD8jEcMlFAn909wNE
         +/KRDRCZ5/DD5TdP5wd+CTSvDCiL3zOf0nY3xMQwv4UKLx2m06YQjahbIY9AFzMMGREQ
         2OHj2osRxGGLl2U8V+KvL/Fbd5UfoB8nqL7efW44PZuhIEq1LrWFd30gKQhuUQa03UbQ
         PQ+4vn3+SvzaDysWXtIyQbfMbB6sGFl/RmGzkyOSXhOzK7SF3GSS6+IkqNz/v0G8hKrC
         PTnA==
X-Forwarded-Encrypted: i=1; AL+hErGedZoUCdtRJoZk6XybCaCQ1553BbIOJTukmAGTYyvKqo9KlbH5vvt/dEXD+y/bw9EeUYtyv6gQLyIH@vger.kernel.org
X-Gm-Message-State: AB4q+uE+MW+B5LqT0OTNikMTqxtlN2v/gDlQAdbmt3tS5+SaL/+2HujV
	ajX06YC4Wli0gKY4g8b1Wa6HGyzZcVJIzWOKPiwEyChpXy/TuakO5+Wx
X-Gm-Gg: AZFdTZehYdNf+X/du/Rpp8C2xJ4sricsCUOgSBJTQ8jJd3DLmT/6SqEGVKXHyVQSkG3
	kKIfwdtNZWGuwFC9LiRaKeWpiUgIUAsJJq5bhDDDhP6EAZ3DId+ubtkEf4ARZOh5ZAMUqEpj8Qo
	g7zux4ijZjBqlSY+GrdKocoRrpCIcOL1tA46yc77JuQA+xgUHPlK2KHii5s6HpEztiGWiWyUPin
	Jx63m3lbF6MpuO0i/F7tU122h8rJ+j9FoJUHQjngCaFs+RQ8pB1sz/SiHasmPY9aXech+K44hyI
	3zKk9bArRdkRyRZC1mNVigyeDMQI6eMivTJGDZpDDV8xqcfImiRV17F90CaVLNBRSY/vXPgZ490
	eIIyB7OkhqAuDCC8eosSclDca/c3mG93zR1B5jkyxLiCX1bc/ki/0E4a6KzR8ltddUh30pNXoEg
	2uRoPx3bN8jiq0k8P3x6rjeVClsI4EIyrUWXOtjCgw7PEQ90eoohkj8MJDQ67HFt4pepG3BIzhg
	mRq3ZD6TuPT3uD3wsa2chkFP95pCF2g3+bYeTE66x18JS949wraxjbfrF9sQJ24V3nErLiHBAwS
	ctkp595lF509jcuJ6Lp4CWS+esPByOM6ZGPu/uDVxt/HhLCLj0wPYK29DBi4wkaNn8CRlwib4A2
	vAYwph3n9Wjx4wf40TVLB1UAkPSQzK5FNNXVo3wWxlnc04wTLpnhfMes=
X-Received: by 2002:a05:6a00:4f8c:b0:8f2:453b:5b4c with SMTP id d2e1a72fcca58-8f274ba7503mr6210456b3a.7.1798076542787;
        Wed, 23 Dec 2026 17:42:22 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm11982284b3a.25.2026.12.23.17.42.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:42:22 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v12 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 10:40:47 +0900
Message-ID: <20261224014048.500-1-sid753855@gmail.com>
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

v12:
 - When stripping removes every NFS mode ACE on a CREATE
   (type_check && dacl == KSMBD_ACL_ABSENT), return -ENOENT
   before ksmbd_vfs_remove_acl_xattrs() so inherited POSIX ACLs
   are preserved and smb2_open() takes the normal inheritance
   path (Namjae, Sashiko).

v11:
 - Restored smb2pdu.c and smbacl.h changes missing from v10.
 - Fixed Fixes trailer: cb19d0ef4513, not 818336c6eff7 (Sashiko).
 - When stripping removes all NFS mode ACEs, mark the DACL absent
   instead of returning -ENOENT from parse_dacl() (Sashiko, Namjae).

v9:
 - Replaced posix_open parameter with strip_nfs_mode, set only when
   type_check && !posix_open (Namjae).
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
 fs/smb/server/smbacl.c  | 64 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 61 insertions(+), 13 deletions(-)

--
2.53.0
