Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991100;
	b=wXCXKvnF3IykkboY/UE2DSQvcFRXy42fGx0llIVgcc7AwsyDeQTgJMUtFbzqeYEDgFPR
	 aWjnZsU2ujyYSDTySRcOLbXDjMb2KOSWHSndpHZ7skebQP/i/0HaIpgfEw0TCjy+O+C+o
	 EVLgdl9RM6XJ3L/APOVN7xGCP0/KoVCc+JvQ+sm6QDbTJ1wF5FDZ1VORvseXMeT1KiOqb
	 USK5ZT2yAi6gp+dFhfZgGQPe2fuW7uXgXHzc61ccWpFZr7f2yUhi8mvAHg0k6xCBcfo5a
	 BdnVtG3d/d6pf6yOhjo02ik5suHaMsZ5B1/6wUoTlEA6fLMa68z4goBVCmJyTGB0Jbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=no2ip5ufwiGyf3VgH12AxO/N7Qwn/VklzlvO1/oQhYw=;
	b=U1rVGRnvIM6o9sAGl4833Aek4ObfWGMAiqZ7Axg08JlnGM8OjTT2Rd2kPkqb148xV48/
	 J9OCCi8GvQftHsDwA6RmLYvZl9o4jG3HEWvPk+IauTTbGug1k5ApeM1XtogLiNJu3H0Ja
	 DAXx3CH5MrB+FXWHDqsn+6EooU1odeonrJcwJHZ+2UKAM2PJsBYHjau9kUbrJSN64wipK
	 tPIwhwZBPGVohAQoaeuXGj6anFgnUtz4sJIVngungke4clwKQvQPNIppELOtjYEbtEae5
	 60r7mANBHnN8qOexKHDWcfxuYUfpe4vAUet4+n1xZfrEYZayAZ+7VPYT5tRoR5gndyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="D8y/97Yv";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897C1606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 01:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=D8y/97Yv
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b589050416so1339639c88.0
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 17:58:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797991100; x=1798595900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=no2ip5ufwiGyf3VgH12AxO/N7Qwn/VklzlvO1/oQhYw=;
        b=D8y/97YvSw1tGl0Vut1Lgka3VMXWvWmsKAPD87O99qHRb+Q/8W8L32CAC7K+7YkIJ+
         0h0EuPONH+2h8yP8fPoKG3xNt6yCD1DILtNUJ45OZT4ielntLA//0kSgy11Nm23tByjS
         5qkJNSumHAuD0wvzrAYXlsvZ4iqXVwCuYB/CjtUPgwHW5WbupN5aVTXe7g2UiUG5Ombc
         j2b4VTVIXsBAdqnUmpPYErk2So2uSlZktnFtaR4ptSl6xUtkf7L8ZRyUYXaY1JddX7A0
         yyDsG+7Cu0YEqc8XjZvBEWYrn4ac+0K4amsMHZ9laNUB5IMY/jyEhw2qCTnNQ/PXr5ST
         hmvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797991100; x=1798595900;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=no2ip5ufwiGyf3VgH12AxO/N7Qwn/VklzlvO1/oQhYw=;
        b=qcIhRx4Q5whO9a8z3unoIe7bu/GE+49xpisgAb+KqdgwDJuNul7BKE5Up0LHzCnZRc
         tCvcKR7MruuQGfKeuVGQPCMdl3gZKra8f8dJgDGFGmWaTSYEBiy4ll0q15LxgcNqVspI
         +99jlouedgCeUTmxn9n2ANzGPiFt+yEW1eiDaQItOBxnzNDSWTW2VthLijSplMH9YO7h
         riukq3Y1JzdmbsaW1DNADPX0D8uV8c495Xyd0SWH7del5A/mzn8QdNLLHVkO4yQOpymS
         FNvKojGLPF8FgNFiiiIrHz1QoAeuxo1o2GWw7UBxHFGpoTYM1uLhp399xQXurp2y+oRg
         B/zw==
X-Forwarded-Encrypted: i=1; AL+hErEshKMXyVCTOo8oJhg3O9qvBRZQzuyO/bnVORNvMpn0BsDBkM6T9P8WA1IHcW5DPTJNfdGsUZkUOMPf@vger.kernel.org
X-Gm-Message-State: AB4q+uFBLUaPeSnY6KXvnw/iJgmRcjEW5GEJqY6z6XVjRVSrP2h1+oS0
	CVTGX+QzGuxpKtcsfznDIvVZLBXlh1CVgIkMbZz2SGs+9qgLwrNLMK6itKD6zpl6Edc=
X-Gm-Gg: AZFdTZdwpG+0k2gUevaAKqMJ+6ygwl1cB0fGWDsajTyW70I1yMh/NmJhQYYk/JGf23F
	PmNBtN5xnk3oukS3+AeznhP2PxKf6jpM0RW4ETIFGlWjYgveYZ2i9q9wmelykjHXppikg4v+TDW
	47fN7GsiM0/x4tn9WUdmuPWhZUIU74p4xP0FEeDQc1d8/QcKg/A9vHZDJOZv3gmVhCyM7CSiIzD
	JAlSG8KSuDZau3bqfgQHDCH193983eCk0O4loiIr+xByYlgVxUgGuimXAXVOKaALEHVGfcLgvvX
	Hnf9+c42tUIaPIbs/JMJVcDanmRMQJbtbjnMWEqdzht7k8h1J98CilA9/UeeU9WmbyGqQ5dhcBi
	WScws9oZSUzeH2qMKhiKnK2Hq5Mta351+KvOpqto0WCItMVkbOMlUQ8U4JYxc8yHU+gspacISuP
	lCf+1Ywpc/JHH9ZbpzON8wCDBp87/DVxI/wZevpGzqi7+gawMvkdgOwWAWqyn0Cx2WKDnjYquRM
	QLCFLjS071/aGw38JJk2AK7KZovz9KSb8CY8YD527QgvWr7Zry0IgMzVjH95pngebsz+TN/BPdC
	kHw6a9RzIdXYu5kNourxDwQXKSX9BmuqLW7wOT6sbHzGr3bU56gHrmm9oYwkqM1NaJgUGR1gtil
	8RZL/GVwi1pLPVgpE463erA==
X-Received: by 2002:a05:7300:6d08:b0:38d:13b:21e5 with SMTP id 5a478bee46e88-38d013b264cmr3997062eec.1.1797991099512;
        Tue, 22 Dec 2026 17:58:19 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm37531270eec.20.2026.12.22.17.58.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:58:18 -0800 (PST)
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
Subject: [PATCH 0/2] ksmbd: match SIDs exactly in the DACL access check
Date: Wed, 23 Dec 2026 10:58:02 +0900
Message-ID: <20261223015804.18298-1-choam2426@78researchlab.com>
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
- Hasan Flayyih Abdullah's series changes the same function. Its
  patch 2/2 (latest posted: v7) changes the authusers conditions on
  the lines that patch 1 changes, so one of the two will need a
  rebase:
  https://lore.kernel.org/linux-cifs/20261222131647.1441-2-fleyah33x@gmail.com/

Testing: the series is against ksmbd-for-next (14be9d75aaad). There,
the new KUnit case fails without patch 1 (all four prefix SIDs are
granted 0x70083) and the whole ksmbd-smbacl suite passes with it (6/6,
UML). fs/smb/server builds without warnings with W=1. The end-to-end
tests below were run on mainline before the ksmbd 7.5-rc1 merge
(db76e4b3b62c), with the same change written for the code there.
In a QEMU guest with a raw SMB2 client and "vfs objects = acl_xattr",
another user's MAXIMUM_ALLOWED open succeeded and READ returned the
data in 5/5 rounds for each of the three SIDs above before patch 1, and
was denied in 5/5 rounds after it. ACEs for Everyone, Authenticated
Users and the user's own SID still grant access. A CIFS mount with
read, write, rename and directory listing works as before.

Both patches also apply as they are to current mainline
(204d9a62039b), which has the same smbacl.c since the ksmbd 7.5-rc1
merge; I did not rerun the tests there. The stable trees 6.1.y to
6.18.y need a backport; their code differs further (they do not have
20bed0d6ff62, so explicit requests there also match by prefix). I can
send backports if that helps.

The reproducer and the test details go to Namjae separately, not to
the list.

Yonghun Shin (2):
  ksmbd: match SIDs exactly in the DACL access check
  ksmbd: add a KUnit test for SIDs that match a DACL ACE by prefix

 fs/smb/server/smbacl.c             |  20 +++---
 fs/smb/server/tests/smbacl_kunit.c | 105 +++++++++++++++++++++++++++++
 2 files changed, 115 insertions(+), 10 deletions(-)


base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.47.3

