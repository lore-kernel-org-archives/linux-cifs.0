Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087256;
	b=BKu21dPNtbuGY1PS7Qsy0kRPeB36sykwP2fy0l9FVhsLGdJs6/crfIVvJxSMUVMcHKr+
	 tmltmQdAcOr/ILWBlxQo4G9NfPlCI8sINITai1JjOxVRJxEkoMBzGu1GWEAsIp7zpzV2s
	 Pu6IwZNH3oXmZR8wMYyLFaxBYI9IPixy//TAJVVjeLLAc0urL5weNfXrTC6+/qEdZU59p
	 B7X9T7ShOWJk+ANy/u3EiYLC5OvXWbGSL1RRUL54HZeonvcB5s7PFUs4H8AildgMDN2iK
	 CyH+I3QiwEBeiYPMaO3pLUVAHlq+gNhR3jZsmDGB2+B8b+F2anYYEdtEmrvm1poOCtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c59L2U9RrVDOf0NYQuzHthBJqyiE68tneWWN1mlqkt8=;
	b=lr8eEiQ2DJGPcC6l4D27rJ9mUnPPq8cIyW0XEaCpGCTgHI3Bo9mJJB5Ek2+nioQRvTzw
	 9/EHSt/GUyhYv+wlYSEkbGQ5LWkvICvRkwy8HdT5n8H6gXs0an9cTD2+oDwA6plfiDVT8
	 xR3pptG6CybA2uAh3MoKj8N2DABtmiuMnCxdxYUCQgoB2ceUMUIbPNVgIxVtTosCS8P40
	 I0K4OkqhFWxtpWvQcbj/QAHb/5YBpaRcEHzFOXk50QFG3AAj5sWAXcZ9/j8x4wZAr9M8c
	 juQvuC0FRr3YG1whnNNsovCNto4DhEE4F780JJNnrysYiuu76OU5ErYCcTVUNzNtcGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2yHzX7g;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D01F606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 04:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D01F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p2yHzX7g
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso1545832a12.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 20:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798087255; x=1798692055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c59L2U9RrVDOf0NYQuzHthBJqyiE68tneWWN1mlqkt8=;
        b=p2yHzX7gqp3HMkwqCI2eTjtY9qOTRH1IzerIaEvAxSwvZCsfXF8QrLVxLxumd0+WrF
         84bgrqQP7ouJ3FqIrbmqLVqITQrCYTEl36k3NHh9iy6Lu+JaVDy8FnYRpa/HksFVK+gz
         MmmIHl2jsqKWayll8Qk7K8uG1s/q1LksI74xYEwKDshxva7YlDlZ3FVSit/jPg3ZmYAR
         7KXT/vEWpGShE/CzFqIIW04IRiaypEZ4IgmltUxPNEwh+IdHNH4fMMbB3ib6PhJ7nMJN
         qNhZDUQRFXdJXyQgvelqqfum1JQIagA0NwO2472LhS6UaPy8bN4Txo7D4eaLe+g2RJRp
         xZqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798087255; x=1798692055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c59L2U9RrVDOf0NYQuzHthBJqyiE68tneWWN1mlqkt8=;
        b=zZwTms13LxAv+L0B05II/Yk8IV1H0mZJI+p/4UxI2/3UYmjvDXrm0VSS20w0Wk6i9N
         HKKkJcNVhDkmUuEeIgICrha9ZjpGa/Msrp9w8ALHbTwcMByvYNNwvr6zzvvf3LVFc14R
         Q3OmorMdOawMSD40bSkPwAhhvPg3OuSlDQwpl13/JeFQCRyaVcmJmYVjC2hY7teFA3FD
         Vr4r1oCgIgQnV4F8tBcj69mGVviht8qgVIjK/XsqJDjifSaNRpECGs6z1IBnG1ov4z6i
         hd7fjb488X0SxaYksQ+ntvsYirKD8lUR9sPI/gFMcHs2LO/X+rnEyAFAbdrCWo7qp2yY
         cQpQ==
X-Forwarded-Encrypted: i=1; AL+hErF2xbyX3t2W55dNCzBDbRw6VtOQRzhuiav+XpTN2ZXyCijGOT/UliQ2ualgu0OTWAKuyn/NwztvKgYa@vger.kernel.org
X-Gm-Message-State: AB4q+uFK3WDpJd3vMXjebE0ny7gSUEBefpuIFNtN0MmOgVkskUz2GV5C
	a4hdjg1kVHjYpjRE9oIk7fU9JDabb0P7ze8hDDT8sVbXYkXrZrCQ0taL
X-Gm-Gg: AZFdTZdbid/T+tGDeo1BMBwe/VDSI2zJKDgrzT2CbcCRMJ/RwU9X7P5PxPRapyYcGii
	nYIZtJwA0SiED2jVn2Y16ATzB0O7AkYwoGdrHFSPKi6kJKOxlvB7vIJ/scGOs7Co1Z+4iTTMMPm
	P4tmGUU1zMzM+M09U46CPuUQdUPmpzd1luUj1yJTQRW16+qmYWY0ku73kzFlpVBDTGdcYYYjsPH
	3kmhyej4auM2PE9keVkudu2RQ/rseXrYOJw3ef+uWFvWVPPI2Ihl3aiwemKvL7BiMN3lu9wbFdv
	Q0OeOWYF2INR49QzJWQNe8RjrcCgF2UPYQme8MJrUDQScbp4MOzALmUUoktifj61QBwoXpH+nU0
	bSzlZJovDUu44gpo/hbC1SY0+CKPtT/OTvjwYCkP8s3EnLyf5B8oOX2IM53ekL9J3YNn5zXacYM
	DqznTwh9hmQZUkroUnOitOoX4idWfsczQpFLj1wmDzHSBR+y8F5Rtvv+jsC7Xu0b70/I6AOxAIE
	Ay6XZBDEcCSt7UU0i7PokYm3YJt+v3oZLUeGjw1GTv59QGOe0qYYqppL9epeX7qkwErdx81HSZ3
	si169xK+MkNfyY0qIGlnbDsWTcJ6VnGH8SeyyBe4dhN54OnqBnAyRXlxgSPSTjJtY2RQwLM4L6k
	W7dQulPaoobs03j4yH06pHqCXEyvB+D+fyYGf3H3h9vcFeOd4rj1pXz8=
X-Received: by 2002:a05:6300:218f:b0:424:1a72:1e02 with SMTP id adf61e73a8af0-430ddc0bb35mr8326032637.53.1798087255476;
        Wed, 23 Dec 2026 20:40:55 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm13029578a12.21.2026.12.23.20.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:40:55 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v20 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 13:40:44 +0900
Message-ID: <20261224044045.511-1-sid753855@gmail.com>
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

v20:
 - Fix smb_inherit_dacl() UID/GID types: convert kuid_t/kgid_t to
   unsigned int via from_kuid/from_kgid(&init_user_ns, ...).
 - Remove shadowed inode variable; reuse existing declaration.

v19:
 - Pass inode UID/GID through the mount idmap to smb_inherit_dacl()
   instead of raw i_uid_read/i_gid_read.

v18:
 - Preserve DACL_PROTECTED when stripping removes all NFS mode ACEs.
 - Pass inode UID/GID to smb_inherit_dacl() instead of session UID/GID.
 - Updated comments and commit message.

v17:
 - Rewrote the absent-DACL handling as a single early-return block.

v15-v16:
 - Skip ATTR_MODE to preserve S_ISGID.

v12-v14:
 - Incremental fixes for the -ENOENT edge cases.

v9-v11:
 - Replaced posix_open with strip_nfs_mode (Namjae).

v2-v8:
 - Rebased and iterative fixes.

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c | 14 +++---
 fs/smb/server/smbacl.c  | 96 +++++++++++++++++++++++++++++++++------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 97 insertions(+), 16 deletions(-)

--
2.53.0
