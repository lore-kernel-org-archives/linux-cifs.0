Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006469;
	b=WnPevIXfzxYjk0XWAx7QcOsSttHOm6B93MeXjGil/UjfGj8VP7W/qGgcZ6j9DgbECYkl
	 p068rE6LswkJSf2PwWC8kPuFrrEDtjGwbcj/yGVsDebpr579nW9yFVrwcluKO+1rzJF45
	 3ZdLCrC81s53gvpS0BqjhBluNogbsR9CEKUsqY+khR8sAxx5GSxXuHb8FBEojXBZawHM6
	 JLB6rwqATdF9s+/etn3VlegDSqCANadkIe7K8TFHI3pEfHtd2tHc17BZw4v9bWHGpnb6C
	 VE5p/aTOV3l4EUtQzg4EaGkKPC67P8wWprqLHDtURuvbJGVPVTttV6mjdnI4E7pdP8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006469;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sCDTC8ji7u8b+yYbwAdURgkT4pd+D8yR7N3sRK2F1l8=;
	b=2CcH/dnNEuxq5YUSyIRpovQRq6ndPQlcE+1qFANhI+eMciHKPZ+1ge4+ZbiP93O3z9HE
	 3hNM+SW0yhsqpEQHXbcI9+LA7/IeY7CqPuA3aNC552o7V++qCGQL+dN64zcCNVCMi592q
	 4doLnlEh1LQkXTtMRxG9V58R7mWWIMsjEXcLlZNoHTz8y+MkEWRNoxEBNrGfbCH1A2tRR
	 Os2od9C4zDfMSIsQl8zmllmToFaYYrr710XbETGvl7hq5K/9PXcODmGlGCkwO5OgERPxl
	 azA35G8De778GB2DFqTKLkDKA4sn4YqgJF0La2g4WPOeMey+EQfEIxvlcvKEmSZDv1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=1aoEIj39;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6427606A33A;
	Fri, 11 Dec 2026 16:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6427606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=1aoEIj39
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:
	In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:
	Content-ID:Content-Description;
	bh=sCDTC8ji7u8b+yYbwAdURgkT4pd+D8yR7N3sRK2F1l8=; b=1aoEIj39+wCpax+kyhnMQGZJhd
	8bH8LlrbAhZCo08UCIypfw4FFpX7Q1CtjnaSHfLiudV91/2V4Lhe3/M8i1zczD/WPEmBhcMTebobB
	cBqckOI++CZ8oSCrvL3doXDPJW1jrdTJMXaJjKsuOlWKigNH0mOySQeCjNW0J4+c1fmz1pWm6LETD
	Bbq4zFbLdaZ6zOulgnwyjEJrFfgM/yQRiw82F8q9Zd1fFYy8R3So7O0oqccjzhH1QickemBHMVbR9
	GGIMgYqk1Er2XNAVWA29FxkZRDO0DinklayPCEu7/2hZbfxBH8zIiaQMMKyVyMq/mClAkeH7YeRNn
	r9jsF9OA==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xc3TH-00000000GMQ-0iSC;
	Fri, 11 Dec 2026 13:27:47 -0300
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
Subject: [PATCH v3 10/10] smb: client: don't drop own exclusive lock when testing for conflicts
Date: Fri, 11 Dec 2026 13:27:43 -0300
Message-ID: <20261211162743.1077989-11-pc@manguebit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211162743.1077989-1-pc@manguebit.org>
References: <20261211162743.1077989-1-pc@manguebit.org>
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
index c03a11544a61..68780cdfad06 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2253,6 +2253,19 @@ cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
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
@@ -2283,7 +2296,9 @@ cifs_lock_test(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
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

