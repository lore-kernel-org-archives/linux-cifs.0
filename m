Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394933;
	b=y1kWF//b1TQZ2S4bp5jcxGLVPsGl/7RZdYpB+gE6AZOHqVrQFyn+KXd7e1b8iEaY3Viu
	 XoWwgSKR4iNyhrDW4Pe0LCiPZkxJaDu6LTs6snDrg/VwAwFsCrKZBS7NM2CN3abduEpx+
	 dQjGjxaFKnkKLWI4OHllslDoNFsTKlwZRp6UNznhySvvM/Oreyc11DrC3V/ROQr480jVN
	 NM8tI84S4rCzQ8FGx02RxHW1JXIqbTAK83+pbI39QYMR+KMV5xhzEiMiLEwEoblF0nRTY
	 Mm634mCjo+Wahk7Bj6f8xze0QuYITks2mf08Xtg/+dgFsda7bAPWStlL0gOrjIficNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394933;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FiCXjJpQEEmQzz8zrxUyVNsuyilEgUJlumDq3AYTmfE=;
	b=s7Y7RsGzN0eDgf3VNqfJXb86ovSojPQZbljUc63ZuasyVgh+WFcAhneqwAl2qEoUllOG
	 2RIivHTDzJnCgmuqcYwOGevXXe7BlrES8plwGLUfaynOyUqEsubhXZgo7K5Z9HLQjPhE8
	 TgZ/421irXbLIw5zCBgzCOK4JzZ26IrGHOvlwaAvIwcGCeRK3W3SsgH/P3hkff865qZLT
	 hUVaIg45B+2C0Y9YZLGzV1XtmMUpR9yjSs5IkUf8O/MNNUXZ9LKtGQt0yY8R1XoUe7ijD
	 JCQmBVuu3Qdytg10H0PqVTarLvl92ToXBGt91gpk/4AiPGOFxR8eiWutuQSPv1n6CAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b="RAQZ/hhT";
	arc=none smtp.remote-ip=91.218.175.225
Received: from mta0.migadu.com (out-225.mta0.migadu.com [91.218.175.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51474606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51474606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=RAQZ/hhT
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OLHmPQbbZEdGx8D4h5wimx8S2cz4D43dqJ68b0rbwUk=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797394927; v=1; x=1797999727;
 b=RAQZ/hhTX5RHtzNG8e77bvpGVf9XiR4CPAVg6wtouuvDNG/BmAwJX6lKv8x6kbuEOWnQIfgI
 mW26BSJi+Uvgm5HdXp+kS35plBs0FwMONyfAU+I3UXcPfT3M3fdTzHN4b7oS4QKyXaaNrgorMhf
 8U5oK1RITiHDRh53EWeCsQUtTHYzY6hUgvcdiUs+Nh3Bp9/22dDBfnHlHHVeJw0pYFagCeQIJpT
 ZnZazpEex4bwqM5HHI/h/wLtBQPFRbQLfcQ/dBnENzhsZVKc3Ok6g9sqAHdCOdlhzHZHVZ3r+Z1
 vVkEwmWh726LM3K7V32siDefO3GENn0oRaH3t4UmKMH/w==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bfdcdf78a6d7a717;
	Wed, 16 Dec 2026 04:22:06 +0000
X-Mizu-Trace-ID: bfdcdf78a6d7a717
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	senozhatsky@chromium.org,
	slow@samba.org
Cc: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	chenxiaosong@chenxiaosong.com,
	Ze Tan <tanze@kylinos.cn>
Subject: [RFC PATCH 20/29] ksmbd: skip zero-mask deny ACEs for the NFS mode SID
Date: Wed, 16 Dec 2026 04:21:48 +0000
Message-ID: <1c5996304e3d01cee11a8d1a85ac7dd558ab9e55.1797337087.git.tanze@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797337087.git.tanze@kylinos.cn>
References: <cover.1797337087.git.tanze@kylinos.cn>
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

From: Ze Tan <tanze@kylinos.cn>

With idsfromsid, the CIFS client can include a zero-mask deny ACE
for S-1-5-88-3-4095 in a CREATE security descriptor. The mode value
comes from ACL_NO_MODE masked with 07777. Trying to map this SID to
a uid logs a spurious -EINVAL for each new file.

Skip the marker during POSIX ACL conversion and continue processing
the remaining ACEs. Only an allow ACE can supply the POSIX mode.

On a POSIX mount with idsfromsid and without modefromsid, run

  $ (umask 022 && touch ea-test)
  $ stat -c '%a' ea-test
  $ chmod 600 ea-test
  $ stat -c '%a' ea-test

On a share with no inherited ACL or forced mode, expect 644 then
600. Check the new ksmbd log entries for the absence of the
"Error -22 mapping Owner SID to uid" message on CREATE.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smbacl.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 2d06cafbc878..d677f9bd65e8 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -439,6 +439,12 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 		if (nfs_mode_found)
 			continue;
 
+		/* CIFS can send a zero-mask deny ACE as an NFS mode marker. */
+		if (ace->type == ACCESS_DENIED && !ace->mask &&
+		    ace->sid->num_subauth == 3 &&
+		    !compare_sids(ace->sid, &sid_unix_NFS_mode))
+			continue;
+
 		if (ace->type == ACCESS_ALLOWED &&
 		    ace->sid->num_subauth == 3 &&
 		    !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {
-- 
2.43.0

