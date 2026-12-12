Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087978;
	b=c/KHT9RRsTkfBRzle+EYk+X+IJjDid07m1W1+r8nmnGMRxIjqxNX3lDfoLBPJYmfab/T
	 Cnaa5zx3WyFtkOsJ1OZi+0yQtTV4gOLTGcdHpMKVl6WlhFrZij3QoyN0XGCgtEblXZBCU
	 STOoTIDRz9abohu+wPUcq2K2uXE8+BoZlYscPsMMdoFsIuSkGsQUsYa8Y0uFCiIcGLYWe
	 aKYJCkhfreMHoosoQeKxS3lIKnrObgdir2Ce3/W2TFhgOeM+eM6E2nYHZi7SCjVBqY4rC
	 zXT6xcDqhM/XBpeS6WuFbsZdOUuUPZlKxV2aWBnns5019LaQkHkFwaQ89PaLM0DnPsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087978;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MZ3H1X4sbq+y62eS6GVHSxQL9TQXQuNk7ZXqj6c+99Y=;
	b=BoR8iZEucQTxsuzXocdVLj+m2/CkwMuwsM5MJrzi/9p9cI+9hUIghmJOyoQ/Bjqo+W/a
	 o/+kNDWtDpqXXpvlHWM1qQ9iTlka6hQd6fA81YkGEUXXjPTCb2iN4j3lo8pyHUut0LnnD
	 JjZybGq9p3+WD7I0VFKedVvVDn5KtEUaEunrAOaipF6NRc3S+L6Euh6dP8SIRUVjuFEei
	 rWBvKrL6i2ALQ/b2uwvNGRVQH2C4O3fONegmmHAyf9pSF70KNdXGDQ5kf1W3u7S/UzK47
	 rD02bnSSsUXhM6KX+ajR6Tr76rGxmftBP7JdjuJ+D39wpi2+VZawi1rUXcVEAtU2mWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=x0EDoLbN;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100FA606A32E;
	Sat, 12 Dec 2026 15:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 100FA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=x0EDoLbN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=MZ3H1X4sbq+y62eS6GVHSxQL9TQXQuNk7ZXqj6c+99Y=; b=x0EDoLbNxbR9A7PN2ZrbGIv49s
	rkq60OHBX/5XuTmBSRIZAOIEITQk6FnL6gFqi+lsrUYmPiXJCoPS0qjvCS9nWgb195TVGEEUnNGcu
	ScXn0jB/r7UlfClF63Nl37j+KzBFHKjSzPhLXbHQ80z7ulQ1Li3j/2RyctOxQKE2329+rECPr0kER
	sW5UjvUVzwvDsdGKKA/uQyawfSPvjNgmvdPg9XHhfxLAsxwjyxB6z3ZlvZfTAgIqlBXfGggUU2ac7
	9opwZ7twZsfRh7QgupE3E76sTwL92SqWTOtuqz8/8izeBuzOY5Am8Awv6lZbHnJH23RMVlWoxkVnt
	9vGT0yJA==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcOfu-00000000Kyi-3vGo;
	Sat, 12 Dec 2026 12:06:14 -0300
From: Paulo Alcantara <pc@manguebit.org>
To: linux-cifs@vger.kernel.org,
	netfs@lists.linux.dev
Cc: David Howells <dhowells@redhat.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Rob Swindell <rob@synchro.net>,
	stable@vger.kernel.org
Subject: [PATCH v4 12/12] smb: client: don't drop own exclusive lock when testing for conflicts
Date: Sat, 12 Dec 2026 12:06:10 -0300
Message-ID: <20261212150610.1422288-13-pc@manguebit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212150610.1422288-1-pc@manguebit.org>
References: <20261212150610.1422288-1-pc@manguebit.org>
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

If the current open holds such a lock on the server, no other client
can hold an overlapping lock, and the caller's own lock doesn't conflict
with it, so report F_UNLCK without probing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
---
 fs/smb/client/file.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 1e26c19b5961..6ec2f5e52eb6 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2310,6 +2310,20 @@ cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
 	return rc;
 }
 
+static bool excl_lock_same_range(struct cifsFileInfo *cfile, __u64 offset,
+				 __u64 length, __u32 shared_type)
+{
+	struct cifsLockInfo *li;
+
+	list_for_each_entry(li, &cfile->llist->locks, llist) {
+		if (li->offset == offset && li->length == length &&
+		    !(li->type & shared_type) && !li->pending &&
+		    cifs_lock_held(cfile, li))
+			return true;
+	}
+	return false;
+}
+
 /*
  * Check if there is another lock that prevents us to set the lock (mandatory
  * style). If such a lock exists, update the flock structure with its
@@ -2340,7 +2354,9 @@ cifs_lock_test(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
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

