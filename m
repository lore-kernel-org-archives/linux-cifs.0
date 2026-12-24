Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078883;
	b=10NdMmSRkq0mJpKun62dp6VR5BwDddqqhJOm7uWTAY5mRaT7TeYNix9feUNQB421VZbf
	 N8+yNKnF6GozJQvW1fkdkjEEBakOBhUuouVqVJYeUJuOYxkGsI1C7Rlu1Fs4VQvxd97H+
	 4Kit99DYy1CxFOQgV86LgcVdSuchaWkeBlYnxKuvthla1ciJxf3R6Y+Wt7Ljm1Y1Y/SZH
	 bbh/fs0AEFVwdOWytMMgkJ61i9pNL3Y0WlQArCNkeVOBmtMre0p1gyji+ln4gCaSwopHC
	 aBBMYGrOM6fN71jdi9wXGfKfmKXjDts5tmGI97w8mZq+fS/hXoEQ6gEybFx+KxOmGOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MXMTL1MqGAKm0QU4sl0FB+WxEyUolCWApEn1gYTn36w=;
	b=5Kty1kmA/giSkicQ/Nwok3yeYYTNwyjmcgnTw6iWOajgaon9sg/bnPrSTgYCJKA2Am4Q
	 xir4Qbc0IAwAny2nvcESRjv5GXYGQ08JNR+7aHU8xNyj7WKvnrGN+YmMAPhvPM6ao7BTn
	 YZT58yO/l/qWOLLSYfr1V/UBhOmd6cRl6h7BP85aH8jwOgGrd30YSAYoPft3hF1CcyvtS
	 NkxhC8t1OoU4ysw/Wr8CXOcuTJgusFungJQjECWSnPhXtSL1VK+eEaM7lvskxh/ReIGMN
	 cW4omb6DjOrsvSLF9PXisGPJcS3cz/9R7kra/dsfoId0nLGdxQpXrtvb19A5Lf9sKAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nifTFfm4;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9E2606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nifTFfm4
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f71330bc20so22323835ad.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 18:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078883; x=1798683683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MXMTL1MqGAKm0QU4sl0FB+WxEyUolCWApEn1gYTn36w=;
        b=nifTFfm4kqM0pTIw+jkYD/lNtfc49J8DFgDgfPKfHpKAleV3b/LGPqCyGcDLz/sVzo
         aKcKH7xA4yOyE6isfI8dND+aPUjyxcVkvOgAyrUpSgKR9/7ehdGpvUcIZ61LyMQbI9eD
         Imaw4xN94hG1wNIoqOV0tWdFPJa/FVfpJIeY8jZWMR+Z69kdR0bO9NhNlyFwrmruH7sZ
         oApPGhEiPC1S68vtLLnVDfMhyOfWrfPPnkDL4EdZwA5Jb+jVGh2vSlAz8Ksa0XQF+evH
         aougsy8gBGxTM6pIlSjqn85ckiIKP3hpTgZitFPYMVsGtQRb7rw+Pk+yUplue0FlduYi
         FfFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078883; x=1798683683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MXMTL1MqGAKm0QU4sl0FB+WxEyUolCWApEn1gYTn36w=;
        b=2NkUV+bpM5iHRFGIT1uyHP0Vn8CBZAGJRsNRJg7KRXoesOnlbS6nDhaS1Vs63puuLq
         GaJ7oBDpuzIaGAzxoaWMo5YTIJ2yY/m1ipufLlDOdRgp4dehM/it5hGNpOujAaqWUhiG
         gnLTJ0AKJDSL+6hXvnWNK8ichMKW/cEzzAeUXnFL4P+hH6vEPPlYbST+je/8qGbiGWHc
         pu4+iFay0g6yHmk632Gv24amk1vxZ3sxdFcq9bAqb6F6vJvCv6oHm5DM+AsO/bW32FGA
         v2ibIhcad3ARDP485lt9Hs0DTSn/hrR4FF0zeElJ1WjsXYP3E1rB963Pck56po+QAAAA
         MwYw==
X-Forwarded-Encrypted: i=1; AL+hErGu0QrLluCWM1hwX6fe+DT1+HZSgdoHI6BFTPJ1CWQcKTjUBYDmVuJspd3eK41Q1jd43xZX2mice/K5@vger.kernel.org
X-Gm-Message-State: AB4q+uFWqMfvS1UHuCBEtaAovM2PSRyQ0vASmc/DDkpBIaI7fxEgardt
	2y/hU7DnV1anctDpTZc3OVJcq56152lA3J1QGuyCP1b6dT9kTdCXeYAq10lEmg==
X-Gm-Gg: AZFdTZdyF+ln54P4jFIwlUSJRwx8vxH1RezNPuYXzbc6juZ/oBSxrjXZn/vfe3dQKp0
	6BDbOxO7UbSAaVtR9gQM9EH5z7pSA/h9QisRlRHZkxuJDYKFgpBBiAEPs+cSfHWrycdBIqc9e2p
	6vYV1F8OH+6dX3TEqctIuJM8hUHXFv4ecEthjntF8ugzj9TjTK0Y/jEMcUPEHQGlmqAmBSULW8y
	nWGhxBrW7V3Yb3+1HwjnlkfMWaN1mzCPXYyXWepvr7XZGrRdwuORc85f3tFr2iNuE1Vn/ePr5OW
	bc6OY4amrED6Fr+hkSvzZU9/5n7t62nsNo2p6Yr8gZNWMTIbjMeT4kU1fdswNYzqsyHVAovaEvb
	JCEgpCELimnEEN51y1g9wqdsTmNDkMeKBllwDcex+iUgsB26j+cscWHCwTBi10wKCbCX8Pgeqmn
	zTdgfeCvsMvtfstWfblWjeDkYN1YLfZvjDJdwZuI43ylfA6otu6p47BgwTyVmT+HWEsDsfhbMuV
	xnVEt0XLCrhWE96AB3Kq1/3XYUJKdkkzRNaqRCh2b0sW5sU1wPQhJEMdd0Q10MyY1/ao7mox20z
	ScBwnGt2afnAw6Ik/bC07Vx19WhIj/4YygZ0IlT5y5+eb7ctZ7QXPEREKkg1aAwqU5JgDGnVZw5
	cQvTay5VEHNB5jFHcMsGJHsBDNV/JPIYfJUHqGIcfHbPIYrINVDtKWbics19/VrnCTL6dmceNIw
	jC
X-Received: by 2002:a17:90b:224f:b0:3bb:8113:3f13 with SMTP id 98e67ed59e1d1-3bbbbad0a1emr6536771a91.60.1798078882598;
        Wed, 23 Dec 2026 18:21:22 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm8821194a91.2.2026.12.23.18.21.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:21:22 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v14 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 11:21:12 +0900
Message-ID: <20261224022113.517-1-sid753855@gmail.com>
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

v14:
 - When stripping empties the DACL on CREATE: if neither owner nor
   group was supplied, return -ENOENT so smb2_open() takes the
   normal inheritance path (Windows DACL + security.NTACL).
   If owner or group was supplied, skip ksmbd_vfs_remove_acl_xattrs()
   and apply them via notify_change() (Sashiko).

v13:
 - Replaced v12 early -ENOENT (which dropped owner, group, and
   DACL_PROTECTED) with conditional skip of
   ksmbd_vfs_remove_acl_xattrs().

v12:
 - When stripping removes every NFS mode ACE on a CREATE, return
   -ENOENT before ksmbd_vfs_remove_acl_xattrs() (Namjae, Sashiko).

v11:
 - Restored smb2pdu.c and smbacl.h changes missing from v10.
 - Fixed Fixes trailer: cb19d0ef4513, not 818336c6eff7.

v9:
 - Replaced posix_open parameter with strip_nfs_mode (Namjae).

v8:
 - Reverted to the original ACE-matching criteria
   (ACCESS_ALLOWED + num_subauth == 3).

v3-v7:
 - Iterative fixes for edge cases in parse_dacl() and
   set_info_sec().

v2:
 - Rebased onto kernel.org ksmbd-for-next HEAD.

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c |  7 ++---
 fs/smb/server/smbacl.c  | 74 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 69 insertions(+), 15 deletions(-)

--
2.53.0
