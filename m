Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830197;
	b=RXiQDljcWMy0VxPJfX6o7l6CO6NFa/B8XN2dNO441pnHkj5vI5m+zgGGYcCZhacXrfC3
	 lUrlSYdenw2AoLhQIV1piz0a3v5F47Retqik4Hg3dCTGMKUYLskBtzXas0SCfSUoYfiAt
	 8V1Ci+QpVasDbxnj3C9nOMn+JkLnn71Q26AgwCvhYf0QdnUCn11Y2pkkb69BBbF5rPYHD
	 AHz7/IZx4R3up0q8vOnY7aFh1Vp8Zj5dk48GipnmwGzcCkQIukxgLwP4eS9BnUeSo0Y9d
	 8eObSkGRoRwPBEPQ3DIn9VJWxfoxLg30F8JYxIW4+c3fKITCwR8bGzy34yuKXMJcm+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DfyQrTGylFOlgvPdvXzenirggL0Wrr+Kd0Q0TbxWxac=;
	b=lsO0lVjBRSw8CqKXk0cWTTsh3FSrWTSTG0Oc5B6NkOXC4gU2E4XVys76+hiwcZH9l2Jy
	 gCF38oArS3fXuvs5qPYN7cwP6RRbF15NNEXcUGYZxl213z+fiZp+xBI+HPJhiqbj11bzX
	 ZIVyxMAwzL4Mz/hnfhUm1qFFpe96v1JGkrnqDy55mB2c4ttv8QQccELLfc3eAwXh2knnn
	 vPsQzf7gaLpDrnSlW6CwMnIPZVNLFFggdOg28rIlGPTV62PWY3/94kGCzHAhlkm+NHc6m
	 L5Fjt25hJACKW+10QgrlvimZZPE9MYMF+6F5JtQfdCmDTmsmkFw8cSaRShVrZpwW7/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o87jQ48M;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933E2606A31A
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 05:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 933E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o87jQ48M
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f738ca2c22so2104295ad.2
        for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 21:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797830196; x=1798434996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DfyQrTGylFOlgvPdvXzenirggL0Wrr+Kd0Q0TbxWxac=;
        b=o87jQ48M73QbcHSQ3kaLYzFsI9UEgkxeGaJ58wPvxBHBSy8GwbLEkrwzvsGNdFg2c0
         qJPeOwfuHefuU1q7THv+FXAZncPMPhjR84A2cyQY0yfLvmG+xo1V64okRG2YSZowLjqf
         7ipxdZs5OyLxqiscKIGlNmc+PRG7pY1betDwO7ELOYBOf8mjJ3xFfKrhODAXOPESi11M
         bkl0HDXGScILvHagNro0j8AGfin89hGa/xbI28sny3lBlrOa/E7xubRuHp/BFHHISUIx
         i6bftrJoxQIj/HMv4j4DOeXHUI8HpQcbMJ0XG+57z1YTLs0wN4hCma9C3ARMgp4g24m0
         z/Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830196; x=1798434996;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DfyQrTGylFOlgvPdvXzenirggL0Wrr+Kd0Q0TbxWxac=;
        b=JgKp8v8QYt7UB5J3E1EcguWU1gNviunauGFzTyuG4qpHSq/goIDoSOncahzuIBEC78
         pQmy1JA25PlimhqlZLyhW3jeEGkbx2TEr0WXh3zaVyqlH/i3rduJmDWZw7Uw3ozJ+RG/
         9bMDvcLFLOg3OD3HNcWpKjdOjQJXWPDvB0BUAMfx9/pcTy+s+199mmWAYBauoLq3eSQT
         J4bPDPZMdoBlzTRK2O2t4D6/j8iPbfp4ZbyKStc1dA7aHv7Q+dQKyQCvLzRXigNcT7m3
         dSPYKlvA+e9dX8HZViqU5d4d9Ki5XyB1dmAbnElip81RSBxIvFSv4s00dzxH+ZETJA0T
         SrfA==
X-Forwarded-Encrypted: i=1; AL+hErEpCUCk8D5zgiUokT4zuR1334EcAEjS7TjSXFe7fj3fWvtvBNUr379CEijWgcTToZNEn5ao2sy++4/i@vger.kernel.org
X-Gm-Message-State: AB4q+uGCh4c1vguwI+vSw/ijgw9MQzqKKv/V/WxKOVlZ8GQ4mZDlKs05
	05XGUSqADtdaJHE4Hrs/cxVaL/vt9q9KKhpe5z8eNZal5PmjER0y42wB
X-Gm-Gg: AZFdTZfvuDhoKjbjkgfvpz6oh8V+DhkkCom/gG50DyGyvRvq4JEl9hGQzwqnG6qqWtO
	CwQrp3IDXZfeHtovWBtiXJLUhB2joq7sVt6Kol+iVD9TDRHyGUuZlxv2ZzIxxIHD2wGOCT1pizP
	ky0GIWF3C1y8LK5PTFH2qhaX4VNgvXb/qujQ0nOPc0AZOYyZ35KTyOU6STVlp/sufJXut03nyC0
	PV30CqDPwI4deSPIESzzRa3M0znsm4z8FcPrl0TkRCm0zRk8T+HZuah/4TBczE7V8G2g/PV9faA
	ZJo5l9KLjR8e3E6OaGCYn1vpyMsDDLyA0RFC6GcUOm4yGuk8iW3V6ZEca3GGXywUywCScQzRTJR
	tzGwiCNElM0c7APaRg5Y8g/fYKWV6nOcPLLneZo1KkzVlC4VW5nv4v+qvs8AORxyRtE/kaHosXs
	gdDgcyrv5zwpmDeM8Gwo8jcaidRFxOXXh3ahvu05M1pd38FwG2B0dIX9tlWsnOhYa/81o0lVfjM
	7hlORI3tmVoWQsXsN7JEy5wIteCyaeCPAuyNQRVkeOY04OjkwCRENGLiBfJ0JrvmawS35JdUgfP
	D0bIRSijgV7T4MEU9Zt+un4PpFmH4c88L+n+BTS4WCxPVV1ORHwFe7WnYHGSGLiGQWTK1+wh3CT
	VQaPrqQY/OcFrSSLqlrOTL5p/XTV7blFZf6rpTq/CgAnLCeAOcCfuzgY=
X-Received: by 2002:a17:902:e848:b0:2f4:659:860c with SMTP id d9443c01a7336-2f58cca1450mr52905955ad.12.1797830195862;
        Sun, 20 Dec 2026 21:16:35 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19dbbfsm35830755ad.3.2026.12.20.21.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:16:35 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>
Subject: [PATCH 0/1] ksmbd: fix SUID bit injection via SD_BUFFER create context
Date: Mon, 21 Dec 2026 14:14:08 +0900
Message-ID: <20261221051409.1009-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This is a new, separate security issue from my earlier d_parent race report.

smb2_create_sd_buffer() unconditionally passes posix_open=true to
set_info_sec(), which allows any authenticated SMB2 client to set
SUID/SGID/sticky bits on newly created files via the SD_BUFFER create
context -- without requiring POSIX extensions.

Verified on the current ksmbd-for-next HEAD:
  GitHub:     5152a39a1ef6 ("ksmbd: add ndr for quota handling")
  kernel.org: 14be9d75aaa  ("ksmbd: add ndr for quota handling")

Both have the same bug: posix_open=true is hardcoded in
smb2_create_sd_buffer().

== Vulnerable code (smb2pdu.c, GitHub HEAD 5152a39a1) ==

  return set_info_sec(work->conn, work->tcon, path, &sd_buf->ntsd,
              le32_to_cpu(sd_buf->ccontext.DataLength), true, false,
              true, true);
              //                                        ^^^^
              //                            posix_open=true  <-- BUG

When posix_open is true, set_info_sec() -> posix_acl_from_nfs_mode()
applies the full 07777 mask (including S_ISUID/S_ISGID/S_ISVTX) from
NFS mode ACEs. This should only be allowed when POSIX extensions are
genuinely active.

== Reproduction ==

  Kernel: ksmbd-for-next HEAD 5152a39a1
  Config: KASAN enabled, KVM, 2 CPU, 4GB RAM
  QEMU:   -net "user,hostfwd=tcp::4455-:445"
  ksmbd:  tmpfs share, user "testuser"

  Result on VM filesystem after running the reproducer:

    $ ls -la /mnt/share/suid_test_cc76b702
    -rwsr-xr-x    1 65535    65535    0 Dec 21 05:01 /mnt/share/suid_test_cc76b702

    $ stat -c '%a' /mnt/share/suid_test_cc76b702
    4755

  SUID bit (04000) is set without POSIX extensions.

A working reproducer (Python, uses impacket) is available and can be
provided privately on request.

== Impact ==

An authenticated remote SMB2 user (without POSIX extensions, without
admin privileges) can create files with SUID/SGID bits set. If the
shared directory is on a filesystem that honors SUID and another user
later executes such a file, privilege escalation is possible.

This bug was found with AI assistance and should be treated as public
per the kernel security reporting guidelines.

Please let me know if there are any issues with the report or the fix.

Hyeonwoo So (1):
  ksmbd: restrict POSIX mode ACEs to actual POSIX open contexts

 fs/smb/server/smb2pdu.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)


-- 
2.53.0

