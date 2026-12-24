Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075198;
	b=iG2FOvJ6i0KjlmIs2/gEg4ma3z3QXImpZ7SNm/tkh5DVenVtqI+TUR7qnOplcfqHl9pa
	 9LAU0+0+p2vfhjfqX4rBq19hxkeiYTaYT21dOiehwYQsRdMBffEr+pCFsXpEpITkRqXz5
	 fy0e1J2rD5Zo7GqdDEBNcHdVeG6VlF7dNcoYsQVrXtveEvoIVgEPFcuLjSEDoHuIpez8M
	 QHB40L/dXHdt0UYPOgd3MhZXQI5FYaAoOH8SfuUpr7Jj8U4OVNf7/jStuQb/v1TXFNAr1
	 Est8U+cGXBeXC7iwgviwPlgs4rm/Zm1xEvy5SdvYvTFOPpamtfoxyg2cW2tDmCBPAew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PKIhiMTI4Ky4tkbH/4t61AUrQs9BKL4hOvhofwpaVNo=;
	b=xpCuKek0AWqbEsEKoIVLzSsxraphT0e6OuTdGf1bayjRpPs+Fpwg0UJ6vz5Orccg4mKd
	 IAHYC8FZrpgxpkFJRr757zjGQVayZy6wjhl7PWIqUED1aj/RBTwoj5JBNONFvaRZ2q6u/
	 39CxuVjzNYZaclMTN+hZ24MgDuiIVSDRjuHsBbt4gVy4yf7hCTZP9GfJVKu2lu3XowJ31
	 c+8D8OwYm9u3+YGiSX1Oh4rWsMz38e6LuA9ZNSZixjGcwxThJBD7G15F+UfmzqLvf+lUi
	 oH/iMUnvZeAjxezfjLA6VWj5KLaGRTx2QMcPvkAesmNNa1zin2RdBo28h0i5kh0zKAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WRDXggVU;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F4B606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31F4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WRDXggVU
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38431138772so2851301eec.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 17:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798075197; x=1798679997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PKIhiMTI4Ky4tkbH/4t61AUrQs9BKL4hOvhofwpaVNo=;
        b=WRDXggVUr4jqIs16C9spYJIltyJwpbo+pN8TSqqVfSy4baaqtbaWiQeKxRQeD3mWh+
         1SbpU1ldDF4YMdwtRrkD4R/jzvSW8Ns+UR0gdSbUeKetcTxUj2/9dxtm6EUS5vdXvL4c
         HNSoEphLSlYFU2gO2oYeFj6v0wekJOfaqloRyqq0XkbOrj8J/cZqAgn/qOg87LreATVW
         /NPVGVQUGuKbDed+Wsbizzp2bOgX5GbniYHebZsLj8SvDxKJkcEaS1/koZUn6Ef+b+Wr
         MZQJskIMNv6ve5gvZ5d12LYKLeVSHSNmJEFc+nBLfty/BEV8slib+rsX0gWm7OlIWjem
         MH+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075197; x=1798679997;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PKIhiMTI4Ky4tkbH/4t61AUrQs9BKL4hOvhofwpaVNo=;
        b=TAYcPUCQmUwk9x+ksBrwCN2fDSL5o1mvhMfxf8WPTdnXNFoZE2VRNl5BYv4i379X4k
         XL6hzxIFvA1bzx5Rz5BEcylQ3g/bhrSu1zr9lcuO/491gS7pveRwZ1pM+G32qf74Z2Ib
         f/VKCLOx0tqz2kH444LoliLcfRxSNUrfU13gRoeEavq/JDicE4pVHXe/zbBWk0SYvCn0
         wmlCUJV3nNGdKZls5iRTTbDt22klfiJ4oVJu/vsx6frMFDXz6hIbAtvnK+9hRRy27WMn
         h9wFhRM0wSlT7jZltjDaTyVV0edQesdkrCfync+2a5iHFekQCypACRaa5bzTiiY1+dDR
         pfVA==
X-Forwarded-Encrypted: i=1; AL+hErGNaHncozR2rjww0NKxa4RGzo8+9UKuCMjI/KpnzwR4vtuGOBxQt+mTePoBR/ewWUV4ccEzehi9Uzrc@vger.kernel.org
X-Gm-Message-State: AB4q+uEpzXNy0EGpttQlDX5XzXB7zCfzERLfn4rK7cBmf4yN+aML6gRI
	ucYrS4dMGs07XLfxBooExEt7DpPVrFPnj7/S6EywGA/oi8BpbTKlQLNCU9/h+PZG06k=
X-Gm-Gg: AZFdTZdYPDFiblW+GEz9z19SOLvm6jWJbgpOIs8napv83bPfDnPhQGdMTiJMpdjpQZF
	u6VmuJZTTJPQk41h1ABo+uT4qJam5lj0mMci9qRiM/9w25+qaesFEU74iNeox7M1TREEwhZDIGC
	bm0R5AppGHeXn09FSim7zLZFdMKSY1fK38Df3m5xwjPCVvjoyNNjE2haVQKHIoSPku4A1PH4IDu
	muQvoO5MWFDrEwspx57gTeK6uL4EpIdhWrxvsZjxZqOCKKxXKt6Wk0AjD88V//K6cOk2gkoyCy4
	run+IjW8zHevQiNfUx9mc/lJc2KszO9NRLv1wo3ATEiN07uuBKwYbbfybbAwlxr4qQJmLxOWZAj
	cbbA/yZjsx/pBA3lEUumz29oZc7fzpeCKE3bizLL+eW+KSx5uQGF/obzNjS+hKgtt1yESGr6TZB
	hv+YptjTq9a1Qj16frS1TMClAughFfnJuuiNV2w0Yk8Lw0cbzDXELfhFPQg0YME1z0derjKMjzL
	oeTzfZxWcFkanbmq7zkU6Y4FwGEZpwfWkOsHOOkTPMJCTt0155XQN4NWBqRFDwxBR+gmB2bMyYC
	lKERyaBEcElo0dqz0NUuASBIALAqvjfRJ7yo1WXf/K8fx9FAAtaSifmKMwlQW8T20YJsIlgbjT4
	cMV8zq+9sAOUVfvrSGXmpeA==
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr9830800eec.29.1798075197138;
        Wed, 23 Dec 2026 17:19:57 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm46387809eec.11.2026.12.23.17.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:19:56 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	Jan Koester <jan.koester@tuxist.de>,
	Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH v2 0/2] ksmbd: match SIDs exactly in the DACL access check
Date: Thu, 24 Dec 2026 10:19:46 +0900
Message-ID: <20261224011948.750-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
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

smb_check_perm_dacl() still picks the ACEs that apply to the caller
with compare_sids(), which compares only the sub-authorities that both
SIDs have. Explicit requests are protected by a second, exact check,
but a MAXIMUM_ALLOWED open is granted the mask of every ACE whose SID
matches by prefix. An ACE for S-1-1-0-123 counts as Everyone, and an
ACE for the domain SID or for <user SID>-1 counts as the user. When a
DACL has such an ACE, a user whose FILE_READ_DATA open is denied can
then open the file with MAXIMUM_ALLOWED and read it.

Patch 1 uses smb_sid_equal() and smb_sid_is_owner_rights() in both
walks of smb_check_perm_dacl(). Patch 2 adds a KUnit case for it.

Changes in v2:
- 1/2: with exact matching, the second check in the first walk only
  kept the NFS mode ACE out of requests other than open_max. The first
  check now does that, and the second check and its stale comment are
  gone (Sashiko). Which ACEs are counted does not change.
- 2/2: also checks that an ACE for the NFS mode SID still grants
  FILE_READ_DATA to a maximal request, but not to an explicit one.
- Tested the patches themselves on current mainline, with more cases.

v1: https://lore.kernel.org/linux-cifs/20261223015804.18298-1-choam2426@78researchlab.com/
Review: https://lore.kernel.org/linux-cifs/sashiko-outbox-285250@kernel.org/

The prefix matching has come up on the list before:

- Jan Koester's RFC asked whether the callers of compare_sids() should
  move to exact matching, and its patch 4/6 compares the caller's SID
  exactly in both walks of smb_check_perm_dacl(). Namjae replied:
  "Please don't change the existing callers. Some of them rely on
  prefix matching on purpose. If exact comparison is needed, add an
  exact-match helper and convert only the relevant callers."
  https://lore.kernel.org/linux-cifs/cover.1793168155.git.jan.koester@tuxist.de/
  https://lore.kernel.org/linux-cifs/0af1c57ce139532dcc7604fea622675a500e93d8.1793168155.git.jan.koester@tuxist.de/
  https://lore.kernel.org/linux-cifs/CAKYAXd-LSxEBXu2P6S1PGid2rzzWELcCncP02guz6zMGkZc5VQ@mail.gmail.com/
  This series changes only the comparisons in smb_check_perm_dacl()
  that decide whether an ACE is for the caller, Everyone,
  Authenticated Users or OWNER RIGHTS. These are the relevant ones: a
  MAXIMUM_ALLOWED open gets the mask of every ACE they accept, so a
  prefix match there grants the caller what the DACL gives another
  SID. They now use the existing exact-match helpers smb_sid_equal()
  and smb_sid_is_owner_rights(). The NFS mode SID, which carries the
  mode in its sub-authorities, and the other callers of compare_sids()
  keep prefix matching.
- Ian Bridges' patch that matches SIDs exactly in parse_dacl() is in
  mainline since the ksmbd 7.5-rc1 merge. It does not touch
  smb_check_perm_dacl():
  https://lore.kernel.org/linux-cifs/20261126000500.1375459-2-icb@fastmail.org/
- 20bed0d6ff62 ("ksmbd: evaluate the DACL in order for explicit access
  requests", CVE-2026-143060) made explicit requests match exactly and
  says that the "MAXIMUM_ALLOWED behavior is unchanged":
  https://lore.kernel.org/linux-cifs/20261108182011.1888520-2-icb@fastmail.org/
- Ian has proposed to rewrite the access check with one ordered walk
  that matches SIDs exactly:
  https://lore.kernel.org/linux-cifs/20261126053456.1412092-1-icb@fastmail.org/
  That would cover this as well. I am sending this anyway because
  the prefix match is in released kernels since 7.3 and in the stable
  trees that took cc2f133e80eb (6.1.y to 6.18.y), where a small fix is
  easier to take.
- Hasan Flayyih Abdullah's series changes the same function. Its v10
  1/2 and this series apply on top of each other in either order. Its
  v10 2/2 replaces authusers with authenticated in conditions that
  patch 1 changes or removes, so one of the two will need a rebase:
  https://lore.kernel.org/linux-cifs/20261223150423.1323-1-fleyah33x@gmail.com/
  https://lore.kernel.org/linux-cifs/20261223150423.1323-2-fleyah33x@gmail.com/

Testing: the series is against ksmbd-for-next (14be9d75aaad). There,
the new KUnit case fails without patch 1 (all four prefix SIDs are
granted 0x70083) and the whole ksmbd-smbacl suite passes with it (6/6,
UML). fs/smb/server builds without warnings with W=1. The end-to-end
tests were run on current mainline (204d9a62039b), which has the same
smbacl.c since the ksmbd 7.5-rc1 merge and takes both patches as they
are. In a QEMU guest with a raw SMB2 client and "vfs objects =
acl_xattr", another user's MAXIMUM_ALLOWED open succeeded and READ
returned the data in 5/5 rounds before patch 1 for ACEs that allow
FILE_GENERIC_READ to S-1-1-0-123, S-1-5-11-1, the domain SID or the
user's SID with one more sub-authority, and was denied in 5/5 rounds
with v1 and with v2. ACEs for Everyone, Authenticated Users, the
user's own SID, OWNER RIGHTS, the NFS mode SID and the user's Unix
group give the same results with and without the series. v1 and v2
gave the same results in every case. A CIFS mount with read, write,
rename and directory listing works as before.

The stable trees 6.1.y to 6.18.y need a backport; their code differs
further (they do not have 20bed0d6ff62, so explicit requests there
also match by prefix). I can send backports if that helps.

The reproducer was sent to Namjae separately with v1, not to the list.

Yonghun Shin (2):
  ksmbd: match SIDs exactly in the DACL access check
  ksmbd: add a KUnit test for SIDs that match a DACL ACE by prefix

 fs/smb/server/smbacl.c             |  31 +++----
 fs/smb/server/tests/smbacl_kunit.c | 134 +++++++++++++++++++++++++++++
 2 files changed, 147 insertions(+), 18 deletions(-)


base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.47.3

