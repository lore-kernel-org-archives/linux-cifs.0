Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691287;
	b=4Zygjs5IlcdSU77krI35ELZ4hAmWlNdafPp9R/PtRpV/3EMjSOiZbzv8J21Juu+QvSgL
	 acfTh7RWwMlRZZ1mY/oibvyZiLHa52HIGII19izFFMgkvJ0x8SPm6g03uJpUnzOu5H1SC
	 zSiDEtYH5L/DC27VmwkjiXuDswWEztH38nnteynKjoGlCTQjvPnR0RahFVF7omOFrPgeM
	 i6OuvHhRd+rYwTgPx1iVQh1lE9fBrnUMJ1Dzcu/eEXIN1vv18ok46O8MGzOXP1PcPCY5o
	 H38eqvoLOLf3rWF4HCNC0Z+AidmLCFYCoytfWb+5mcuN17BMlLnb3k7JW1oI2aScAWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0x/zSEVcN1tLvMjdBZgTgqbXYrkzrD/fqEHKPcRz4zU=;
	b=eGfxzF8mhY8xnq4IWep29K2WgyLLEnF+RN0hEmRmy6+Rws4VPKi/rJPsFN9Et06B8uFt
	 IIvjyqyWuYDnhcUOr3RmrMvrezJWZz5pZt7FZVEfgYQ53jLFIBoErwcfHO24Cpylaos9S
	 knQeMZeBvw99yI8GfquppIE3dXUYPjXzVhdaWtcWnf6H02FD8cZpHgjshGh/day93v1At
	 WhXLf4+yHceXFwihGrx2noYL05GK+hmhB42E3XhYWOQigI+JDot8CEdgdmUTtAA6eIefp
	 T+Ewtg8OYBaQmX+rISfIQZ8aK46ysm6r8W29wwneg0Xm3ewhg/XJMVQBmuovY6W5hzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dwSrT8pk;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FAE606A681
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 14:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1FAE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dwSrT8pk
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so1292934a12.3
        for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691286; x=1798296086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0x/zSEVcN1tLvMjdBZgTgqbXYrkzrD/fqEHKPcRz4zU=;
        b=dwSrT8pkUpadPm1X5ulDg8SoWyxuh8zv6GAkEJwNRW+YidMyViorErXp+txWW7Rwii
         ynE2QvjkH07PPno6BP6jT36pUkKMW+ffVXA5xmltEB6U51x56SZ0V5QVB8bCvBeoRE+t
         3oD4f0xwHXjVpLudhbyJMU6Koxrn4LWcbmIi5oOKyyF1GVmaU6NMYrJ5nOA0X0K/ueEA
         77FrsECPRj8WRrvJG74gODtc7Cbj4YZDxZBwlSzGzD79zZ7OIo98pksYdHiYeObbfU4X
         QmeTN24CGCEa3QPz6Sfi8YO1vPcqi+LeqgBpZFSGqVtGo2FeahPmDf2WQqn8x8FRYWSP
         1qoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691286; x=1798296086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0x/zSEVcN1tLvMjdBZgTgqbXYrkzrD/fqEHKPcRz4zU=;
        b=rTZdaP3M85NNyW091tQtUBqQw2V8pHcayUmbl+svNngt7Bw/I4Zi7K3ubBXJF7UUuX
         +YjwLzpDP8wsR7YLtRE9Rw/JLD8ZTAvMMFNzew4qilMxpwxTIqYXeFKMFPH+lu/T+crF
         SePVfjG+7xGw/dzdJFnaZaA6EJ4/+wrV51fZqjm1DHpXchRHctvoFoZuLpjUdx36nii7
         x38b4Ll7F9B413vxL3yFYNGtIISfD+1t1ZHlgbykhavDHErpntzmaoo/lto3JrE7W+uj
         wRXOF0kJQsuAqOE/IMZfTQNe9ftkV+11eJy+CHqrPfJoJgo7d9WBaKWlCKcJADDGSc0w
         TDPg==
X-Forwarded-Encrypted: i=1; AL+hErH/mjpEu2UFau/IIJN/GLc1JMaZ7oewmtSK6QdNUAwJyS5XIIy8VLNlI/A1O5NF+7UM0PMNhRjB4XsG@vger.kernel.org
X-Gm-Message-State: AB4q+uE2dHn0cbD2AkQR9Y34KRpN2ZSfxW+n24BBd/wFFEUbkD2//ejH
	/ukKe34DiJc3tEUuLC3tVr5akD3wHBHV9kO/bx6Skd3JFbVKVMs5IJV/
X-Gm-Gg: AZFdTZfN0s7sAwTXDC5LShBvUJozLGIgYIRl9ORcZZ8aukh3hnZAEIVOdOh8PADv4zI
	8HytGA+3xs3wJMIX17XpJiFrtAQCuJdlS0ltw7se+SaDiRaI9LuUE/gfVG1tHejJODRXOuM7ylK
	QK7AXPQluyD4diXJiQP/sqYCBTQiDr1Xrqd+EwoC1gaI4TrW9hDCqRqm6QTKDE3kIS8/qmXl6TX
	k+MfigcLyXx1zeEzlpta5eXmx8qN1MVbx+24P/Z/LD/Nm4nuyWKitrcI/zx3rXTImAPPvc/Uc08
	MO3+OI+1FAYJ/Nt73BlXy0NwlE/K/dAFOWvGM3MyOR2fkGPb9sGEYBQrMERRoFQmYBMnVZA3M+t
	gn1qiQEpkL9bPOIci681lJ0Y6AZUQxoNqHnU/Tjvr49ey2CZZYJ7BQCvWVZwfuMhijO28JSOBRp
	eddKw2P9JCazwc75QlAmC1QzEDG3Qie3wmxqyzk9jYTZBUAKhwlvOVRc809HzL4IGIP7Ff+Myah
	jD1sHv+tpOHn+rtbZezqCiCY06IYZIxEEVfFYfyIgoo0Wk35ouMJT0wVDLk9RO6N+z2eU7WNOMv
	UxpJKTh/T//zwEkGuME2U/+5vAJV9KHG0wMOBW3o0e5NVfERY8lii02qPEXxT5P1nm+OhJ+peqM
	=
X-Received: by 2002:a05:6300:2795:20b0:428:2012:4ce with SMTP id adf61e73a8af0-42cb6ea4a79mr1162843637.44.1797691285487;
        Sat, 19 Dec 2026 06:41:25 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm1654957a12.17.2026.12.19.06.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:41:25 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 2/2] smb: client: discard unfilled entries in cifs_push_posix_locks()
Date: Sat, 19 Dec 2026 22:41:16 +0800
Message-ID: <20261219144116.3996871-3-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261219144116.3996871-1-zong.carry@gmail.com>
References: <20261219144116.3996871-1-zong.carry@gmail.com>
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

cifs_push_posix_locks() counts the entries on flctx->flc_posix, drops
flc_lock to allocate that many struct lock_to_push nodes with
kmalloc_obj(), and then retakes flc_lock to populate them.  The
comment assumes flc_posix cannot change while cinode->lock_sem is
held, but that does not hold in the non-cached state: an uncached lock
or unlock in cifs_setlk() drops lock_sem in cifs_posix_lock_set()
before it sends the request and updates flc_posix through
locks_lock_file_wait(), so it can race with cifs_relock_file()
re-sending the file's locks after a reopen.

If a concurrent unlock shrinks flc_posix during the allocation loop,
the trailing struct lock_to_push entries on locks_to_send are never
populated, and the send loop transmits those uninitialized kernel heap
entries to the server via CIFSSMBPosixLock().

Found with AI-assisted code review and reproduced on v7.4-rc5+
(d14d00a5fea1) with patch 1 applied, by triggering file reopen and
relock of 2000 POSIX locks while another thread concurrently unlocked
ranges: trailing unwritten entries carrying uninitialized heap bytes
were sent on the wire.

Unlink and free any entries remaining from el to &locks_to_send after
the fill loop so only populated lock records are transmitted.

Tested against the reproducer on v7.4-rc5+ (d14d00a5fea1): no
unwritten requests were sent on the wire; compile-tested on cifs-next
(c1a388a3cbab) with KASAN and -Werror.

An AI assistant was used to help draft this patch and changelog.

Fixes: d5751469f210 ("CIFS: Do not kmalloc under the flocks spinlock")
Fixes: f152fd5fffa7 ("CIFS: Implement cifs_relock_file")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/smb/client/file.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 6c5c4939b7a0..4bbf64cc053d 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2513,9 +2513,10 @@ cifs_push_posix_locks(struct cifsFileInfo *cfile)
 	INIT_LIST_HEAD(&locks_to_send);
 
 	/*
-	 * Allocating count locks is enough because no FL_POSIX locks can be
-	 * added to the list while we are holding cinode->lock_sem that
-	 * protects locking operations of this inode.
+	 * Allocate slots for the snapshot count.  When called from
+	 * cifs_relock_file() (uncached state, where unlocks update flc_posix
+	 * without lock_sem), a concurrent unlock can still shrink flc_posix
+	 * before the fill loop; any unused trailing entries are freed below.
 	 */
 	for (i = 0; i < count; i++) {
 		lck = kmalloc_obj(struct lock_to_push);
@@ -2554,6 +2555,14 @@ cifs_push_posix_locks(struct cifsFileInfo *cfile)
 	}
 	spin_unlock(&flctx->flc_lock);
 
+	while (el != &locks_to_send) {
+		struct list_head *next = el->next;
+
+		list_del(el);
+		kfree(list_entry(el, struct lock_to_push, llist));
+		el = next;
+	}
+
 	list_for_each_entry_safe(lck, tmp, &locks_to_send, llist) {
 		int stored_rc;
 
-- 
2.49.0

