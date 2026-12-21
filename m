Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867638;
	b=Doqpx90ImagKHyXJn0951EwYTtq3kidCD7Tt96XKcTDRfZDDrjGh+0EdPCT7OSeTTtEe
	 MruHcIzFw8r11EIPR2jnOxlbQN8gA1IeqJTKNWxf8p2kfXWtrHG1DDHQaEZi8pST6o8Oj
	 o/qFrYRtnfMfZ9XfJZpbYOKm4J3tsTiQCT4XKrZ3WxkDWjfFNHhk8v7ArJcDy3Qy4NKW7
	 QjpIz3PldzYYhRvWss4nCsGRbLINa2mJKl0L7UC2T3+SalKgDiUo4SD3Dpt/+8Kc+1UAw
	 K2gXxwa655DXeyGMVrg0dxUwUzpRvwOZCeAdkVRmd0TzlxKn3DEGv6IWnNOAcLwYOKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vsO6+q87nYVtrFkH//+3PC7WGATFPdxtuLnug+SeQZs=;
	b=Y/LkNrlTR/iBXJC9SB6PvfO4earxTtUyF6BYgYq+z7Li5KkMeov/as61CFtyiA+dxnMd
	 PIwKeIjrd7t+1FDhk2riTcDu6AVYXmPA32DbomfncBV2Dsub9+rH+mHZPpZMg+CLRi8xG
	 aHx7v7iqhFbdJLvDt/Ey38OwAknLOIOaobDZFuYGiapzXR6/wfrfjQx17Mp8r2UtlV3i4
	 scbh79Jm1tX+AvIYvmuZ85LCNi8WVztdA6/wxXV7cGqPfAw9BvPIfFTJDaejLjxiD47Ad
	 sYMgDso9kCFEyDWA2aHYe57Iut+ICzGoMYBME5spd/vXpn1T3Zzk0pohU5zM0e+I8FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWCr44vd;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B28606A686
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 15:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B28606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWCr44vd
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso45731011fa.1
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 07:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797867636; x=1798472436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vsO6+q87nYVtrFkH//+3PC7WGATFPdxtuLnug+SeQZs=;
        b=IWCr44vdqcJRF0c/CI+EKvvqlXNkLp11PX356BNMiFomTivWVKDxZ7cjGFL/1B4DYq
         zjH9A7PXaNeP+3ZHcPGxYCOKt5A7kHBgPEjcur0Jw1xVYMAQVSK3spvOGq8aHv+TkaCr
         DAsQZgZnWNB2skrQQQgEP5BXSHcizQf8apAiUjm98J3zRjSR9f1NREees97IlM6izAuH
         0CkyyRdLy99XpWmn9i5xI0XbpqpXvFcGT2KmM39DmqaJqRzA3kaC+d35OUq6PF9r0ooI
         rwg91MPdTue1k41XTbfMBUNttyPUNcxZa+OSvc/H4vcu/UslWpx0Wf5F9HHlVznS3qMN
         PhAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867636; x=1798472436;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vsO6+q87nYVtrFkH//+3PC7WGATFPdxtuLnug+SeQZs=;
        b=k/apSrVS7eXE6x8sxiHHCC/hupnwz2T35DyCkxMKqJWHM/3wbViDKS6DGYe3MWZJV9
         sOoDYbp1nDQbFvIYK/2hfaLXXNN4NaYhNcyo+30tSqqql0NhTei7cHlgr0S43VzmW4+J
         44b5RtIvb24OYGjg7gjuQrZnV1Vo6q4jPGP5q2056kIrO/HeGMjKTxiUUmRMgzpwtCDJ
         GEwaiqEQoWwqgMUvoYo+q23/tIugFZibH9T0fWGs8Ol5U5hL7XamuL5CGTzWg5PdL4X3
         3d4B7Z2MhFt/4hOJBO7z9pjzkVur08T0OBscEab75q6e2jyTiePQikN9RVAiwhzTcH5I
         YqLQ==
X-Forwarded-Encrypted: i=1; AL+hErH2at2c8GsksdhRLrueBviy6Pd8vvfsuxvBakL6CZrdidPfgG4ZGKSUjy0/gyAYNu4PClulXKa0Wj//@vger.kernel.org
X-Gm-Message-State: AB4q+uHBniFibKPEf9IrUID5KxzKcFriR207nEnEU8MUFqEZiht0D2I5
	BvldvX/khmUTTEdSI3oR3VXWYpLFBNDRHfbBdMgVzq4Ty8bJfBZ566Pn
X-Gm-Gg: AZFdTZesPucW1ZIyCaYIFqbj32h3VgV5vr7/1EdxSDhf0bSfZiqONuNAl5SBpsid82z
	k48rtj3iP2gP/YPkTthhFCkK95pgHzhnnG7rTItOfo0XPMUyegUT7dDC8ESDdHKseyUPoJbQFp6
	lZTj3oZVYtYUFH2p8HO8Mrnj7VE2FTKRO1z9+A2tkwXXlHgtXUiKgl69rW+I6+DQ9WJcLzNY2hU
	IqRDj2icstvgyX4ZQMH3sxzOlWLfuPysweQXPyx33v6FT7KsVNzMlmqQHRbGrC/sYJBhOI0rO7q
	OFCgV2GWXnFmZH1+J9hMih16gePMkzH5FaYPmTLfjDeL1EpcSAP503/oMiGJRxmuMeU6g0PxLrG
	A0tHSlK+GFH+IRzPTF40kfLlxThm5coWgrfZIov0oo+H67VVEvyG72C1eMe2IZk0sd4wsxf88fE
	QS1HKtesUBLgawoXawHyPPIyaJYcWF8gPuzy9yxXCLfYQIsWWo3njn8Q1IUYnRzJYTwl8qHX1kH
	M4m5hJ+gi3QUH69edYCebiTCAsSHUwVOygozwJBIniUM60xoCupQlo3/TwghaG1xck8hFYhObZd
	ryC8rnh1L6mowIIB9Em2k8jkOfnTTeYvjAD53Sjltl32nX6TaJNkzWsGliSGtwkzr7RI1rCmXD+
	tuUhQp7AT5fvRsKSCZOnuVq9o7P7bD403RWUtHjx5Oh+kHx21bc/T+klKeze6Du0LgmGNhdc+zI
	TM4Pnv5WjgjiB9rOVzuwgUkPWPQLhCdxYc/lXyUGepXdi3TitXSqIkBcSWZyWWS/m7FL6uIVY=
X-Received: by 2002:ac2:4e05:0:b0:5c3:a802:4056 with SMTP id 2adb3069b0e04-5c580a38a0cmr1569419e87.35.1797867635339;
        Mon, 21 Dec 2026 07:40:35 -0800 (PST)
Received: from localhost.localdomain ([181.116.91.254])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a85bsm1489110e87.72.2026.12.21.07.40.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:40:34 -0800 (PST)
From: Taras Yanchuk <fotofiles@gmail.com>
To: dhowells@redhat.com,
	pc@manguebit.org
Cc: netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH] netfs: Retry a buffered write if the source page was unmapped
Date: Mon, 21 Dec 2026 12:39:47 -0300
Message-ID: <20261221153947.57381-1-fotofiles@gmail.com>
X-Mailer: git-send-email 2.45.2.windows.1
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

netfs_perform_write() faults in the source buffer, then gets and locks the
target folio, possibly waiting for writeback, and only then copies the data
with copy_folio_from_iter_atomic().  Page faults are disabled during the
copy, so if the source page was unmapped in the meantime (by reclaim, page
migration or automatic NUMA balancing), nothing is copied and the write
fails with -EFAULT although the user address is valid.

generic_perform_write() handles the same case by faulting the page in again
and retrying.

This was hit by QEMU using disk images on a CIFS mount with cache=writeback
on a 7.0.14 based distribution kernel.  Under heavy page cache load, a
pwritev() from guest memory returned -EFAULT out of netfs_perform_write(),
with no SMB error, and the guest was paused with an I/O error.

Unlock the folio and go round the loop again instead.  The fault-in at the
top of the loop still returns -EFAULT if the address is really bad, and the
signal check in the loop keeps the write interruptible.

Automatic NUMA balancing alone is enough to trigger this on mainline with
plain anonymous memory.  With the patch the error is gone, file contents
are correct, a write from an unmapped address still fails with -EFAULT, and
one from a half valid buffer is still a short write.

The cause was found, and the patch, its description and the tests were
written and run, with an AI coding assistant (Claude Opus 5.5), starting
from the QEMU failures above.

Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
Cc: stable@vger.kernel.org
Signed-off-by: Taras Yanchuk <fotofiles@gmail.com>
---
Test programs: repro.c drops the page table entries of a valid MAP_SHARED
buffer with MADV_DONTNEED while writing from it; numa.c uses plain anonymous
memory and threads that hop between CPUs; verify.c compares the file with a
model in memory and checks bad addresses. I can post them on request.

Mainline 64d0b2eb8742 with PROVE_LOCKING, CIFS mount of a local Samba share,
VM with 8 CPUs and 2 NUMA nodes:

                                          writes    EFAULT
 repro.c, 10 s, unpatched                 646692     52711
 repro.c, 30 s, patched                  2088491         0
 numa.c, 60 s, unpatched, balancing on   8903460         6
 numa.c, 60 s, unpatched, balancing off  9978744         0
 numa.c, 60 s, patched, balancing on     8650522         0

The NUMA scan period was shortened to 100-200 ms through debugfs.

 fs/netfs/buffered_write.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
index 42ca521..f3a6bab 100644
--- a/fs/netfs/buffered_write.c
+++ b/fs/netfs/buffered_write.c
@@ -358,6 +358,14 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
 		written += copied;
 
 		folio_mark_dirty(folio);
+
+		/* If nothing could be copied, the source page got unmapped
+		 * after we faulted it in (e.g. by reclaim, migration or NUMA
+		 * balancing).  Drop the folio and go round again: the fault-in
+		 * at the top of the loop returns -EFAULT if the address is
+		 * really bad.
+		 */
+	copy_failed:
 		folio_unlock(folio);
 	retry:
 		folio_put(folio);
@@ -384,8 +392,6 @@ out:
 	_leave(" = %zd [%zd]", written, ret);
 	return written ? written : ret;
 
-copy_failed:
-	ret = -EFAULT;
 error_folio_unlock:
 	folio_unlock(folio);
 	folio_put(folio);
