Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795932341;
	b=nLpJlU9jmZCbtrniz3C+Mz9sVX5arfiRx3dCYe178MzD98ILvFUnKqwooDZ2OEZgW+gy
	 +w6gvbO8snoogdsXROdrW9rO3TVGLoJCmIwk5MNRGJc9X9rd2BYC44s4KFK8cwHKAYMab
	 rsin6ViXq4yPiaWBQ168cS1U26CQWN9Mk7uKlTCSMTOGNNtIaVHo6YPmS6OffnvylBGxN
	 wAjQLRyMQ1ySGpTjPhidV3Y01iQxQE+D/EvrokIQ1B/leiwJ+8M9IhE/JtFE3GFIcGHyV
	 uLaMMpSi66mUS5WKHkKO2Ro+cCGhcJMHI5mKSlPQunRMeyOfbxUQmaJjbk9kqdzLh9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795932341;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=uKNYLR4/m6I0Di2eHac47ZE6nOAZd5E9xa5iAraRc9I=;
	b=jbQRblm6Dx0hnfZaejmIjiAWLmt5Mc/QrRpEzCqQJ3wv/g7tfE3dfBpYu/L3RWsQImBb
	 wdfJEBcLctlP1iEwgOUu/P3Wcdiu7B/9muEARLqvGtkHnFiIqk4mL5fYuWFHkKV5jig+6
	 j1J8RBKxjQMfNlv0xj5SoQJizewVSvpFGqfDVUto+0JFKo0VYTc5OoRBRVqGCgBDgGjy/
	 4zKesiHhZWndwUiO002v2l1kcphvbvMjGkaGMgkCGeJFt8QChswO7iajI8k63md17tTCD
	 4R4+6QwQJ38QoC6usQ6VIzfdpv74mll0g79z63UY1U25Cns7Rk7G3GQyVREcZw01ceA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8v1dVHm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EA1606A324
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 06:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8v1dVHm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1AE61F00896
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 06:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795932341;
	bh=uKNYLR4/m6I0Di2eHac47ZE6nOAZd5E9xa5iAraRc9I=;
	h=From:Date:Subject:To:Cc;
	b=V8v1dVHm0ZcKnwQj78C5Sd56zPTMuQNEXPwcMTt+GW0ZK35VjB7rxWvNI2VA+i5F4
	 2AvTu2gnvJlMPfc51XqbFr6asG6xgTCNEN0s7sEOBDggnMgcVxxbCiA58d0lCfXUb0
	 FssnizY2PKP4eOSbbQmDw9iUxPcLl1naMgivnY6icbLftknutM4ejNniBetW69PBz/
	 12Qn55TBjoYxVlmybcKcElcH7tfzqKX/KEzLAmf28acwTHePwnEo/ouDmBWtxrfLKf
	 h6srgeJvOjrou5gGW71bv7oHWBqYr8joE5dM09FzGIvJMrkUdqALg6mFIG5oqG2jsV
	 UdKe4i6X3Prjg==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c51d016c75dso347638766b.1
        for <linux-cifs@vger.kernel.org>; Sat, 28 Nov 2026 22:05:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGyTunp9v7/TCNjYx3LtVkr0JO3pSl6V+l1sZmvcyC0X1hVTuAfksCTVF2eLeCw4abyY8cGKZgfYXTL@vger.kernel.org
X-Gm-Message-State: APuU4Z///dR28BqDUzX+vIYCtV618OudAWKxZznFNId4M4eEJmcXz7V4
	9GLWg6N0OJ8xWO/TBeFNuI0RDSNIdvWfh2AtnIosM/uLE3FIyh2pYRtyTBnMU6kcqdQvGIAZRQU
	ejsiA2PHf4nVL2yU/1PtD1bu7BZXanp0=
X-Received: by 2002:a17:906:4750:b0:c3f:dce3:20d5 with SMTP id
 a640c23a62f3a-c513a88a462mr1889647066b.22.1795932339640; Sat, 28 Nov 2026
 22:05:39 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 29 Nov 2026 15:05:27 +0900
X-Gmail-Original-Message-ID: <CAKYAXd95mTAm3tjsuuJvuxiy_fVC__CbQhMj+WgowwSJ77oWBw@mail.gmail.com>
X-Gm-Features: Aa3M54q5LneJVpYPprCibEBBK3FCJ4DSYbwx3pBfik-ouv-RntZ4SWJAnvpQMqI
Message-ID: <CAKYAXd95mTAm3tjsuuJvuxiy_fVC__CbQhMj+WgowwSJ77oWBw@mail.gmail.com>
Subject: [GIT PULL] ksmbd server fixes for 7.4-rc5
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, CIFS <linux-cifs@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

This is ksmbd server fixes pull request for v7.4-rc5. I add a description of
this pull request below. Please pull ksmbd with following ones.

Thanks!

The following changes since commit 23c62304dde29abe92013d85910d03a77dada35d:

  Merge tag 'for-linus-7.4a-rc3-tag' of
git://git.kernel.org/pub/scm/linux/kernel/git/xen/tip (2026-11-14
10:59:13 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb.git
tags/ksmbd-for-7.4-rc5

for you to fetch changes up to f2f961e0983c8f339f842e1a8c351e6963793868:

  ksmbd: fix negative timestamps being saved to disk (2026-11-15 10:08:13 +0900)

----------------------------------------------------------------
- Validate SMB2 LOCK requests before checking the unlock-only rule for
  expired Kerberos sessions. This prevents an out-of-bounds read while
  allowing clients to release existing byte-range locks.

- Align and sign the final response when an SMB2 compound ends early so
  clients can verify the compound response.

- Process the SMB2 CREATE allocation-size context only on writable
  shares, preventing disk space reservations through read-only shares.

- Normalize timestamps before the Unix epoch during NT-to-Unix
  conversion so the nanosecond field is valid when written to disk.

- Recognize the -1 and -2 timestamp sentinels in FileBasicInformation
  to prevent corruption of inode and DOS xattr timestamps.

- Use filesystem birth time as the default creation time in directory
  entries, with inode change time as the fallback.

----------------------------------------------------------------
Ian Bridges (2):
      ksmbd: fix out-of-bounds read in expired-session LOCK check
      ksmbd: ignore the allocation size create context on a read-only share

Michail Andreas Michalopoulos (1):
      ksmbd: sign the last response of a compound that ends early

koraynilay (3):
      ksmbd: set create_time to btime in ksmbd_vfs_fill_dentry_attrs()
      ksmbd: fix timestamp corruption on special values
      ksmbd: fix negative timestamps being saved to disk

 fs/smb/server/misc.c    |  3 +-
 fs/smb/server/smb2pdu.c | 94 ++++++++++++++++++++++++-------------------------
 fs/smb/server/vfs.c     |  5 ++-
 3 files changed, 52 insertions(+), 50 deletions(-)
