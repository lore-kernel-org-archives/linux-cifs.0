Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935936;
	b=p2QdnClHgl+o/pDIgC2j8dEM2K6BxgZ1/cMLNg7S4nR/oj2uRr5K21OfPQ9BcwuRazVt
	 snWAwcFnDqaE2emeaKNvQNv+s156ucmYjzgQcG3UoTibRW8P59nvAk6OXu+o0fslD4pF5
	 qsN0+jsRgknxrNQ+C9eoX6QBpu5qZYsV0Kb+w13z2N+d+t7sZPckJFRiLtVOsnNPTBsVz
	 MnK3De+OhAUGO5YYrQq4qrZOg+hd0fBV9V+M5XPgo0ZzKoeBg4Qe+qRR/Epqi/y5IMuqc
	 di7v81XHC2tP+yJO7q+/Z3ab77WjeB983A47QBsW9GaD9TAGKDiURQ6DwP6LVrwGB6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935936;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uUfkraychNH/oE6bk5GfZZXoSYsgbLJpUEeltynYwmE=;
	b=Qbgi/xs6yFNzqOV/OOP6oF931g/CIgNrIX63BL5yrEhiUk5XugCvxnYOVkgKOsOAIMYZ
	 o+K6xGKVN9bJuLbQMQn1a3/blInzgJQn8AJCfB8bAIPgDEL9JepKFc7xJ9DyPGUPxBgTd
	 DmCbJOIe/xhAhHcX2z0y39l4xu9pjcV2cQLbRJBPzlI/KvtqkC4wRHGCICrM68QLx6CFl
	 C9Zt97b9k+wIDJfaMW8O4bNwvzXHV2ttu26niVevKgjVUYeHJe43EmkiQWrVp8NeuWscT
	 6G8jRzSanNYXR3sb6oumZAjZmCT4EavUHtVgLRaK3SXIFFmueFFvj8uZfFfPm3BV/CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=DhWzCiyE;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F53606A31D;
	Thu, 10 Dec 2026 20:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=DhWzCiyE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=uUfkraychNH/oE6bk5GfZZXoSYsgbLJpUEeltynYwmE=; b=DhWzCiyErBmjV7JMN2cRQ4aYNJ
	2Ob7ltgnGYm+eHXEsUhu9pqXSnhTHwsS13e2QTNX5SpVou2aF81w/jxT6IGtCAEnQx/m810pL/Qby
	MaRoVxqarX6G5kmY10FSNR/dX5zkGorp1f/rEyxMub+y0qZ0YvgKuzERkRK5fVc5lo1fsZ/zYYgxA
	cBbvQkJrWf5WaDhZVRNZwqMONVylSExCtC/J5yQmr9rik5GSNw0vLtV9/oxCyMyKY7FRemJnw+bxk
	7swUISkB0m18ruytHnwIKxiAnnrS6VFMdBDGM0609KOY+d1zvfTey4DoM1tQdswoMX7J3f0wW703j
	Cav+A3Gw==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xbl7W-00000000BEn-1iFK;
	Thu, 10 Dec 2026 17:52:06 -0300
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
Subject: [PATCH v2 5/5] smb: client: don't drop own exclusive lock when testing for conflicts
Date: Thu, 10 Dec 2026 17:52:04 -0300
Message-ID: <20261210205204.811155-6-pc@manguebit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210205204.811155-1-pc@manguebit.org>
References: <20261210205204.811155-1-pc@manguebit.org>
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
index b3d30f9a6191..2fd907012aa4 100644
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

