Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912695;
	b=Qg6pz1yfNCWUwaPcWLBV7WoJn7HeloKCsmQUWa5z2V/tI1CfUvAj9/QWR0Gx/JUpmClU
	 ZUtecI7DgqO56ATXc+yLEtzK1vIKyPCxr2DnBbsSEFgsL8+0jPCP1jd8JYrz6EiRpLsw2
	 kM6D/hkEzGCMBlj5JTRDhpDmb83OcV2xA3it1HWYkN1yZyHprSezsJde1vBdXz+Lt4BcE
	 I7zWAUe7XXOQ/E+TOeT5lDQrYbejRATko2XrVoQ+TenLJPrASdPj10NB9FpYIwKfiHtUE
	 W1hVxFyw0bB8sI+E1LPeBzAThtUAoFpBU9Hh00XFHzbHLuII4QBfqdk5M0fH7UcFh8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912695;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DyLbq6XXj2fBFKSCebpwsdLIJ9Sm104/QiVfVn9eviw=;
	b=N8A4iOrsoS7h3cdt0mNfnZUrYbEZ2opSCGaUFH4RjMRKCjTviAzod5snbmZv7o0It85b
	 ujCoesmT4IC606M2nx2iXsNG7Mqh8IxxHIfVdV9SGpb+T2R5J6g14wSayuN7Oo4JqY2RX
	 JhW72/O9O8JiAoYcAzRnDSUoH4INSA5GjLlAuaUl7pNSorC+0qDSBbNlAUSXECEi+nIwu
	 I8Xw52EdNb10sAKFrKcUja3W+Qh1pgyYSvisIQt+lamwDwlacdrm9Vi+n3UrozrpTgkQV
	 L31LAaV4klG/mE9qDXZaODmhHMntkG2j8kjJl43JjcKwDHDes4At9CBp3Je2nu8rJ6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=whV2zw09;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC08606A32D;
	Thu, 10 Dec 2026 14:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC08606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=whV2zw09
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=DyLbq6XXj2fBFKSCebpwsdLIJ9Sm104/QiVfVn9eviw=; b=whV2zw09i/hiY/wx9KXo3Wfro5
	sCIoLj0hbcpch5uAKG4X+tRycp5X884bMXoqLf7upv77eo49jd/B+tRBh56EwfF7tjQ19a3ygVLcl
	A422nYCeS+xrlYMzcujk3lqCBH6eSgYQchnSM35DgOuIc5DS7p5xNpAHP1V7S28BtG8ltpdvu4HeT
	gYxqve0hl87DAJrlJ3Gczu2ccQ3gdkA3K4Ko60FKn/VG7a+B2DD4y/HhHd/9mEtZvpMn5wfysqChw
	JMEuMqKIbaiAMb77RmaeeM2fBxZespZ3FvR67u9b82ZYZ3ESf3SY4MEPZAoIvUr2HJwyC+omaKj6f
	TeO7y3cQ==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xbf4k-000000009XA-32OD;
	Thu, 10 Dec 2026 11:24:50 -0300
From: Paulo Alcantara <pc@manguebit.org>
To: linux-cifs@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Rob Swindell <rob@synchro.net>,
	stable@vger.kernel.org
Subject: [PATCH 5/5] smb: client: don't drop own exclusive lock when testing for conflicts
Date: Thu, 10 Dec 2026 11:24:48 -0300
Message-ID: <20261210142448.733335-6-pc@manguebit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210142448.733335-1-pc@manguebit.org>
References: <20261210142448.733335-1-pc@manguebit.org>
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

When no local lock conflicts, cifs_getlk() probes the server by taking
and releasing a lock on the tested range.  If the handle already holds
an exclusive lock on that exact range, the shared probe is stacked on
it and the server releases the first lock matching the range, i.e. the
exclusive one.  F_GETLK or F_OFD_GETLK on a range locked by the same
owner thus drops that lock on the server.

No other client can hold an overlapping lock then, and the caller's own
lock doesn't conflict with it, so report F_UNLCK without probing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/file.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index c359ad5f1be4..70a16860ba98 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2244,6 +2244,19 @@ cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
 	return rc;
 }
 
+static bool excl_lock_same_range(struct cifsFileInfo *cfile, __u64 offset,
+				 __u64 length, __u32 shared_type)
+{
+	struct cifsLockInfo *li;
+
+	list_for_each_entry(li, &cfile->llist->locks, llist) {
+		if (li->offset == offset && li->length == length &&
+		    !(li->type & shared_type))
+			return true;
+	}
+	return false;
+}
+
 /*
  * Check if there is another lock that prevents us to set the lock (mandatory
  * style). If such a lock exists, update the flock structure with its
@@ -2274,7 +2287,9 @@ cifs_lock_test(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
 			flock->c.flc_type = F_RDLCK;
 		else
 			flock->c.flc_type = F_WRLCK;
-	} else if (!cinode->can_cache_brlcks)
+	} else if (!cinode->can_cache_brlcks &&
+		   !excl_lock_same_range(cfile, offset, length,
+					 server->vals->shared_lock_type))
 		rc = 1;
 	else
 		flock->c.flc_type = F_UNLCK;
-- 
2.56.1

