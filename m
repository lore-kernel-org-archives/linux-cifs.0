Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728508;
	b=mlfFoK0mhI4oiXLrtGtR0ml93kYNXJ3GRE/F2F0ReRJEW2sWnvefJSLh87M5oo0q/F3y
	 aWpW7ny8chYUUn3kYgSb7YL1PUrLB/uLVQvmuRiA36e50F6PPKnEKokkEGKN2hg0lBnJj
	 nXgHAtAVNF0sVzzdCI0VV3KV1TEHfmv0VSQYn16SGnOhL9BcX/xcaO3TAa1y7YQAaWtbp
	 VmvS1A/v8E4gVM4e7wGIb8zQscHnXCUSlXlC7fZn98M+FGffh53iRJWsZwLo48yK8xsep
	 31ZPLsP/jPIOTwIjytbv5K9Gx1kuJS8+plMcQQFwS5X7yiy6mtoYC55O3kQijtgc6xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gD+cUuBToX1Pz/txx5qwuUp3aF+uYVTZ+VBqJCLIA04=;
	b=TIuhlOo8nZ4GFb0dBZY5K/hfDQvEd4AOEQCydbrhP2FRduGZrm6UKGhnqyV80bnJZ7YY
	 KJYroY6tt6tpzt2LXc45PsuMo8HkGZiRPw+bo/VMyKFfnqWaC0phAmlaKjOiMfbW6pjNB
	 I0wgL9VtNpBoUSEaBWhPo4Tu+ocozfmVml/gTPT+j2xu0swDl80IjuAmxHD4AAMFYlH7g
	 WyWoAphDN3XfKJY2CsBnyO9x7TbfP3u2rywF1QJkakwaQ3x++CswHn4j4d2n8QXXykoSK
	 5pWog21tK2DKwJr0AWvNbOGCk+ynIKWH179bCfsDUQF9UcXrK2LKt8UNV0ukzeffYmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sijl42fm;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33FC606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 14:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sijl42fm
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so2771809f8f.0
        for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 06:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728506; x=1799333306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gD+cUuBToX1Pz/txx5qwuUp3aF+uYVTZ+VBqJCLIA04=;
        b=Sijl42fmntQx4p8ZStMhoyc010Fbq73UC/7INQCgONe1ARFloSZFStY++HrV6bKiVy
         Svfcj0lqxho17t8WcufU00Cf9d1KEk8MVyiOkManOzBY/SzmhZjS5m4pUbtt2AdkDAql
         Zkt1z/UCS/9ECQSobujmqrdXQSEGj2xh7QkSCKFs7IXE56PILkPCHd5IympMIMe43CbX
         c6Wz+TZU1BENsHaJz8SVRSVb5U72/QzCIJtzDBpfGj2YG36QzxvbWLhQAryEpz6+LGfp
         Aq750gH3dPAs1rIovuqbuBD8YZ/BqxeSDeWFSSlkZuOOGatuYvuVaxBuoTRhH/W0pQgD
         wsYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728506; x=1799333306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gD+cUuBToX1Pz/txx5qwuUp3aF+uYVTZ+VBqJCLIA04=;
        b=uACNq5TB+8qUfQcPYMMOQYGU+I/F39gvJrd5AFVvQX+SBQYaK2TbNyaaPm7eC8BZwP
         2WGIVO/NzbK0tS+iaOqLUIoKzflUZTI7AJ1tkfWQ5Z/SgAxDDDjGFdy2qWLqTO/IbBl2
         A4vv1/cY3Mw1qqJnSkhrj4FWxnFYm4HOu6jIABE3De6QULcmR+V+PadBJfCu2xt5Lx59
         Od9mlBx5qMjy2gwWDEkJDLh0CK+GGsAJEtKwy6Qglijfp6QV1tyX1rWy4OBqm8xWV6Th
         VFYXzxn5Iak/lQUyNstShNwYusP8MojB5aonWl61TVuEb9Un34vTmpDtL5TGA/hsPzVN
         SYFQ==
X-Forwarded-Encrypted: i=1; AL+hErHNexZMEJK0zLuHgWMb1U7EJ5+TY3hvyoD190rBHwgfb16LydIXmOQKlkC/z5657InNegEyK/CpN2ML@vger.kernel.org
X-Gm-Message-State: AB4q+uGu8F/2gLm/7gXSJF6791Orb2V4ZoX2nLFAVmSAefXNufEQTGl7
	v539GheU09ZK0DED8HNhwSwICLScq/sBw4ptLgMY1EvdcacJp9DSQSPZ/aBgAnBjGlU=
X-Gm-Gg: AZFdTZfZ537DqstX9GxjnSi3oC02fQs0t2BOucLhm3ge3Kkqs0zOjs8ce3fvWoANv3n
	lJUsl5PmETWomXh+EDqto8aO6CANYj8JXVoYZ3f6bDOFdIbEgShKHAOPURmJ2TxZjejqjD7Nh3+
	9oIWornmiFBtYsq2eFwn1Iwd0hKt3HeNff8TlKQmj8Cwql9S/7fzqGdKG/XjJbI/n2t+Ws1Axgt
	IOH/oYP9e0OhK7w1BYLdS4tLe7HYSyCtkbVEPgw4GAgtn1fSg3um1kXgL2vGWFGLqoxeZd8Q4DS
	TM4wVGD3d4P8HUii4NKKznk6I2e7GxjwqJDrPCQDg88nNoAeFbWEWhueYllEWljOmTmQ1lineTA
	rCkvhx4z5lsDqDBHU49KMZou58x8Z1RlUssJyj4WBsuXFvotSuYzstgif9oRRweYnylcsnZ5llg
	tfcK22lgQQUT3CG2va5zkyA+oY3FZMwa4SnBCDxAdPL9Wsuu4Dd5mRlDKV8tW52vEEb14dBT3N8
	hO9WKgQE9xvG08PyTTYEy0lhC+OHMlV2AY+OOkPvC2OiZdf6Xc8LZGhwPhxlwdJXuQiHxept0L0
	NuV0R0c2OeS9nzbd0fT5Wt24yGmfDWfrcZIP46orG1kymWDZixrza2UNSfxVs+VURDsnznJfD6g
	9y3eO8C1IEmwRyqAStRWhNsHBeghsIsxQEYb4EoEAgs7BAep1cTyBtTiUD3w2r20JRqqb1jYMKQ
	==
X-Received: by 2002:a05:6000:26c4:b0:4f1:6db0:fc2e with SMTP id ffacd0b85a97d-4f16db0fe03mr19100339f8f.46.1798728506099;
        Thu, 31 Dec 2026 06:48:26 -0800 (PST)
Received: from blackwall.tailbdbaf1.ts.net (185-73-105-58.static.wolfnet.cz. [185.73.105.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm66897452f8f.54.2026.12.31.06.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:48:25 -0800 (PST)
From: Vladislav Lesnichenko <lesnichenko.study@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Subject: [PATCH v2 0/3] smb: client: fix ways around the permission check of chmod()
Date: Thu, 31 Dec 2026 14:43:47 +0000
Message-ID: <20261231144350.1122267-1-lesnichenko.study@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On a mount with modefromsid the client stores the mode of a file in its
DACL, with the setuid and setgid bits, and trusts it when it reads it back.
Without uid= and without a mapping for the owner, all files belong to the
user who mounted, normally root. chmod() by an ordinary user is refused
there, but the bits can be set or kept in other ways:

 - setxattr() of the security descriptor has no permission check (patch 1)
 - FICLONE doesn't clear the bits, unlike write() and copy_file_range()
   (patch 2)
 - the bits are sent to the server when a file is created (patch 3)

So a user who can create files on such a mount can get a setuid file that
belongs to somebody else, normally root, with content of their own, and run
it with those privileges. The first problem alone is enough for that, the
other two have to be combined. A mount done by root is not nosuid by
default; with nosuid the bits have no effect. Each patch can be applied
without the others.

Patch 1 matters beyond setuid as well, if the account of the mount may
change the DACL: with cifsacl or modefromsid a user could get access to
files of others, and with default options change the DACL on the server.

Changes in v2, after the review by Sashiko and more testing:
 - patch 1: a user namespace got around the CAP_CHOWN check of v1. The
   names that can set the owner and group now need CAP_CHOWN, CAP_FOWNER
   and CAP_FSETID in the initial user namespace, and so does the SACL name.
   For the DACL names the owner, group and SACL offsets of the descriptor
   are cleared, so that a server can't apply them. With modefromsid and
   posix the DACL names also need membership in the group of the file or
   CAP_FSETID, as the DACL can hold S_ISGID. v1 left that open.
 - patch 2: the bits are only cleared if the share can clone, and the
   attributes are marked stale on every error path from file_modified() on.
   A clone that the server refuses for another reason still clears them, as
   a failed write() does.
 - patch 3: CAP_FOWNER for both bits and CAP_FSETID for S_ISGID, in place
   of CAP_FSETID alone.
 - not relaxed: the review noted that system.smb3_ntsd_owner asks for more
   than chown() does. That is on purpose, as nothing clears setuid and
   setgid on that path.

v1: https://lore.kernel.org/linux-cifs/20261228175908.462730-1-lesnichenko.study@gmail.com/

The setuid part was seen on a79543c10b20 with Windows Server 2025 and with
ksmbd (acl_xattr set for the share) as the server. On the Windows shares
that I tested only the first problem leads to it: files can be created with
the bits there too, but without FICLONE there is no way to fill them. The
Samba shares that I tested didn't return the mode ACE, so only the other
effects of patch 1 were seen there.

With the series, and without noperm, none of my attempts on a single mount
gave an ordinary user a setuid file of another owner or a setgid file of a
foreign group. I tried all the xattr names with several descriptors,
create, mknod() of regular files, FICLONE and copy_file_range(), also from
a user namespace and with single capabilities, on modefromsid, idsfromsid,
cifsacl and posix mounts of Windows Server 2025, ksmbd and Samba 4.22
shares. Other mount options are not covered by this series.

"ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection" in
ksmbd-for-next doesn't change this. It keeps the ACCESS_DENIED mode ACEs
that modefromsid uses.

xfstests on ksmbd with reflink: generic/673 (reflink clears setuid) fails
with modefromsid without this series and passes with it. Of the tests that
I selected, mostly for clones, 86 were run with modefromsid, 21 with
cifsacl, 26 with default options and 9 with posix. No other test changed
its result reproducibly.

I will send the reproducers to the maintainers privately.

Vladislav Lesnichenko (3):
  smb: client: require ownership to set security descriptor xattrs
  smb: client: clear setuid and setgid on FICLONE
  smb: client: drop setuid and setgid when creating files

 fs/smb/client/xattr.c  |   47 +++++++++++++++++++++++++++++++++++++++++++++++
 fs/smb/client/cifsfs.c |   33 +++++++++++++++++++++++++++------
 fs/smb/client/dir.c    |   12 ++++++++++++
 3 files changed, 86 insertions(+), 6 deletions(-)

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
