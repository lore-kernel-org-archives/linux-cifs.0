Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544632;
	b=0ghlZd1jYvkXCOwUB1QhI/gGyZch2eIBFvuE2cO9yIhe09mJz+hdnO6UMYbJEIe+r+6m
	 AHUav8mFv88nVTYZLaA4E5RjbaU9qQlOyCppisPA3UvK8/TWcmi8NI6Z4bZd/Anx4y3CT
	 lwO64d7VkBXgy/37YZCzhnrPQ/qtPRCXr5r9Zhuz5csbCi3zpB2gRybLN8toM3xGHOm7r
	 UfyqjGk+TnA0cI6vE/cfBPuZPMXLuK9UviJIbcy5ENKbxF8iFOGN53iyMixmNuXcI9nWL
	 p7ZuMAjcPV7ONFVQn0vevESVNlHdIIurWXBmvZriNFZOd+Om6iXUW2l9hMMSwpsVvxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LUjYdoSC0dPZS9zEKgT3BkrTb7t+60RPkdoLG0eUb14=;
	b=aAgThpHps0NewDBW17LY6NN2MRhgziBCSBqLvhMd3xoENjtiufqoFuNBihRykBZGGQPp
	 Gbdza5F43DDFx8vnLI84e8g9LRSNMI6lqJhJdnd0B6c61dOYaTdA5FcC++fN1vCFFYRYa
	 GZKu0n2q4oT4WNTYyVmDnsjGT0NaxpCqwIYQXD0I+OHQPFn4qk0ZDUI/vZQXOrZ0cF1Ac
	 wy+xBCWGMwHXhUYUVEY2SgjE/HeSZLD4bQ4+Sqcn/PcAJQoCTBXSNPpntyR9cgDuTaOmr
	 xmxotcebp/un23kx0VsL+B52LUXr7kUu/KEpuLqTe4Kg4wdMXuGrEIX0eJbM2U+Kcrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FqWVQxjJ;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2F6606A335
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 11:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C2F6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FqWVQxjJ
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bca4bb8f23so683824a91.0
        for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 03:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544631; x=1799149431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LUjYdoSC0dPZS9zEKgT3BkrTb7t+60RPkdoLG0eUb14=;
        b=FqWVQxjJiVe6pZ54+kfMEBlZNvTOhoyZJcM1SP0+K+i+SH0mJSOVXu+kEkCBDGF9yk
         juYVFYOPOuSpnmNXy0V7swQI8X4QOf9HvmUHdrG6Q0YtljHJK8lhHWeK5rX5yOJnNX9g
         iyPlLpEbsgLm2e7Tw8wF+krqsvqcS+nFcRf3sCM4rnzdKR0EIkDu6TDPupZ5jjpHx7l/
         FBNEqw3ao9ZDm9QfmL6lKNmw+C7XdEk5jkO9waM4K5tbCR+oUGS9LBlzzoo7B2TzUgWA
         /cGAtKWVF49djZ/Wo1+XUlUKlrYFakUgKZdM6Mh6ud4AChR7La7m4OWJ+uXHCqLIngBY
         d4Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544631; x=1799149431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LUjYdoSC0dPZS9zEKgT3BkrTb7t+60RPkdoLG0eUb14=;
        b=FzlzCnfFJQdUTxsf7AR9T6pG3ZRTUFLRRCOF49DATJID+CdRAaNqVp9dmfLUYYx8fB
         ycQ0HIxkBv8jAxlbz9izz55hmaOwaFOEnX1TXHVoOobF9GZBN8sjJQg/5jtfT2HSjxBZ
         rPFbRssPUXAnUfyrhT/77jKY1fLOXtOHtF7qXLI8ZZl/2GzQym5VZZMTxYFrPzaorC57
         NJKzQCQHNeS9TjQS9iuyfjUl9cNsLQ/2Ah9wOiOg5Cqug165EF3lxzOPcURUZkH36tWg
         +0vahiZOWsilw9FFzwSk4rjE+plgamK9GzuidlAEiOVlP9/BIPyfz5aEVuwsBZIOXpzU
         QOzA==
X-Forwarded-Encrypted: i=1; AL+hErEUudj6wdrhZDjELbwkpwh8GOhEaKUeTDAcJ4KmoLZ6H/xyDoOAg9Gpc77z3KXLBsVFEWKx/cjbaW5d@vger.kernel.org
X-Gm-Message-State: AB4q+uFOLz3GuQ4fwTxJmJh3++MQy4LhjrWPCY+X8ks0qWbmtWKAB5Ap
	qNtW1oD7d8PRNw90vPl04nh2HSSgaunQ0XeEeboSNtLYqCfO6+YvEUOR
X-Gm-Gg: AZFdTZekneMf7EmlETVQveFkMSkkoEGeE/gVWz4g8y5k4VR9YZVpluH130q3CSUjKM7
	PLHZwd0qPLdb2q+9Fte77coXiypIF9ky0J4GdgR7P5DAmvOj/i9VTHRFt4pM+vZtlHUf0xMnjfB
	TOCsC7JqZx+gCGLrf7qgo3xkAXVadoraAzmru/gP39E2Dn0bzzFntL3oO4h1bGhqvAKk7xBjXGY
	XUWdtq1JZnJs9hW+U7h71GnxMr45XoU8dHlBjo408+fPzhertdpMoPi6oJCtVa/xtOmlhBPvIwH
	hm9qLqOpWrkhRczrfKePz28alwAlTkSGXWdk1dpBnY0xy1yd+pldimTkH8Di4FK7AHO8/RfOFV5
	Z+Prwxvyhha6gTlvbQLI+jWBU/pdhQnDRVvSwFmYefcN6384BxO0F+aYM0TSDt2X0Ac1p+nIP+p
	1RLoakfXNqbCSutFhbmNhXj9uxM/SBnbYTt5bPPlMycF6GI4jivkoeg8hP0oXWtT3SYUI5oHEYO
	uYhvw+S8z3bfBlTJ2ybI9Xpy31pTJb90nMZs4rHVjj7DD8gcR366XYa7Eya47GDkfkmWgXuDElH
	OdcJ9cXqij02uxxlKx0pkQ9UPh0x7GmeIvQVum9ZXfV0D6xPu16jJraXPnN8ciolM2/5gf7YYkU
	=
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr12686338a91.10.1798544630550;
        Tue, 29 Dec 2026 03:43:50 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm50839630a91.10.2026.12.29.03.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:43:50 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	netfs@lists.linux.dev,
	Peter Graham <petegeeg@gmail.com>,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] smb: client: raise netfs zero_point when server EOF grows
Date: Tue, 29 Dec 2026 19:43:45 +0800
Message-ID: <20261229114345.695032-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

cifs_fattr_to_inode() only initializes netfs's zero_point when the
inode has I_NEW set.  For an existing inode, it updates
remote_i_size and i_size from fattr->cf_eof without raising
zero_point.

If a file grows on the server while the client retains a stale read
lease across a disconnect (cifs_mark_open_files_invalid() marks handles
invalid without clearing cinode->oplock), cifs_revalidate_cache() takes
the CIFS_CACHE_READ() shortcut and does not set
CIFS_INO_INVALID_MAPPING.  When a subsequent open or reopen calls
cifs_fattr_to_inode() with the new server EOF, i_size and remote_i_size
advance while netfs's zero_point stays at the old size (for example 0).
netfs_read_to_pagecache() then sees start >= min(zero_point, i_size)
and fills the range locally with zeroes instead of reading from the
server, persisting even across fresh open() calls while the handle
remains open.

Reproduced on Linux v7.4-rc5+ (d14d00a5fea1 plus local KCOV
instrumentation, cache=strict, ksmbd without durable handles):
1. Client A opens a new empty file (receives RHW lease; i_size=0,
   zero_point=0).
2. The TCP connection is cut; the non-durable open and lease end on
   the server.
3. Client B writes 700 non-zero bytes to the file.
4. Client A reconnects and reads the file (including through a fresh
   open()); A sees size 700 but reads 700 zero bytes.

Note that Peter Graham's pending patch ("smb: client: act on a pending
mapping invalidation before caching on open") handles the sibling case
where CIFS_INO_INVALID_MAPPING was set while no read caching was held,
but does not cover the stale-lease reconnect case where
CIFS_INO_INVALID_MAPPING is never set (and stale write caching across
reconnect needs separate follow-up).

Because zero_point means the server has no data at or above that
offset, any non-readdir attribute update reporting a larger cf_eof
directly contradicts a lower zero_point.  Raise zero_point to cf_eof in
cifs_fattr_to_inode() when !from_readdir and cf_eof exceeds the current
zero_point.  Raising zero_point can only replace a local zero-fill with
a server read of a non-uptodate folio.

This does not invalidate folios that were already uptodate before the
disconnect, so the tail of a cached partial EOF folio can still read as
zeroes.  Fixing that needs the stale lease state itself to be dropped on
reconnect.

Fixes: 3ee1a1fc3981 ("cifs: Cut over to using netfslib")
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/smb/client/inode.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/smb/client/inode.c b/fs/smb/client/inode.c
index 2027f951d..d72140565 100644
--- a/fs/smb/client/inode.c
+++ b/fs/smb/client/inode.c
@@ -234,6 +234,12 @@ cifs_fattr_to_inode(struct inode *inode, struct cifs_fattr *fattr,
 		clear_bit(CIFS_INO_DELETE_PENDING, &cifs_i->flags);
 
 	netfs_write_remote_i_size(inode, fattr->cf_eof);
+	/*
+	 * If the server reports a larger EOF than netfs's zero_point, raise
+	 * zero_point so netfs does not zero-fill existing server data locally.
+	 */
+	if (!from_readdir && fattr->cf_eof > netfs_read_zero_point(inode))
+		netfs_write_zero_point(inode, fattr->cf_eof);
 	/*
 	 * Can't safely change the file size here if the client is writing to
 	 * it due to potential races.

base-commit: 19a5241d15ae20c422520e241d77c6bf4ce1f675
-- 
2.49.0

