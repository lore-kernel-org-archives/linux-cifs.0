Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338646;
	b=lzjTq0I6IM44EbMJqFDRwXiDUPr9OSjlmPdOHN7y894Y7t/hrnfglsT7o1y16+Gn7r1h
	 aeZUdoGP7V0YJpO2tMZoT4rv6L+1G4zLc+3FKAqfiIt1QAFMyLADU1Ppmup9KbmMLFIFL
	 Zkfu2tB1nDBKpK0c0XAMq7cR7I0Qxm3vdWmjvFvbgi305Lhv3IktHdo6rW6q+Urq1myys
	 zXkq4iCNJHWXk9INuBsjNYHGh8RZsFed0ZSuugVRLCHvsxFg7/jJf5LIZOBZav2CrvWXA
	 sgVhzQZjfVMXxQlZ/WouybfkFa7l63VohW8FODiR6f2jVUt1J/uOTA0l/NQDNVYCTbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338646;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PuZHV3uGwDh72Sg0Wb4hseAtRUdR7onZBv7Tu0rHnsU=;
	b=ErY/PcZS3I8s+16GI6CJJzfLnDmKuhqCP9W/DZ4hJlI3zD+Qba1rMHHkFqSzyDm+aqEM
	 qhkYTZ6vg0X8PaqWYU9IeHLOIvGjddmr5oWeUZDnApYHMJbufE0SFOhrQFlWmnbUWc4w1
	 uJdmcwbMDmyjEwb55tRC4LfKLNiC76iNDlaeIcm8xHYBW5SWQCVRcdCV/YQdQJFmXYPcq
	 5GA7WVNn4Fw9U7WnLF+BFEBnO3nnEAC/sHAv5zhIJSeGmHUTMBC7oL5BSf2oyNvF2/fBH
	 cCBUoTkHtP06xiTZsqwG4IDAZFQdXHUJ3x1se9UEiyclWphnyYJym4bX5Gicj1zybMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA067606A322
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA067606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 3305a010f88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:4db1d126-a593-40f6-a5a9-0141c920a950,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:7db8b62,CLOUDID:f60f0925e6c5bbc37fa24c4b1c49e47f,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|136|865|898,TC:nil,Content:0|15|50|99,ED
	M:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0
	,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3305a010f88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 751598166; Tue, 15 Dec 2026 20:43:59 +0800
From: Ze Tan <tanze@kylinos.cn>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ralph Boehme <slow@samba.org>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Ze Tan <tanze@kylinos.cn>
Subject: [RFC PATCH 19/29] ksmbd: support Unix well-known SIDs in sid_to_id()
Date: Tue, 15 Dec 2026 20:43:15 +0800
Message-ID: <3ae9ba240827ab47b52ede282847b9a63bdd9bcf.1797337087.git.tanze@kylinos.cn>
X-Mailer: git-send-email 2.43.0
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

Commit fbe0bb2b75eb ("ksmbd: validate SID namespace before mapping IDs")
restricted sid_to_id() owner lookups to server_conf.domain_sid and group
lookups to S-1-22-2-<gid>. This rejects MS NFS/Apple well-known Unix SIDs
sent by clients using idsfromsid (S-1-5-88-1-<uid>, S-1-5-88-2-<gid>) as
well as S-1-22-1-<uid> emitted by ksmbd itself, silently dropping
ownership updates.

Add sid_has_prefix() to accept server_conf.domain_sid, S-1-22-1-<uid>,
and S-1-5-88-1-<uid> for owner SIDs, and S-1-22-2-<gid> and
S-1-5-88-2-<gid> for group SIDs while preserving strict prefix and
subauthority count validation.

With the full series, use a root SMB account on a share mounted
with vers=3.1.1,posix,idsfromsid. Run as local root.

  $ touch ea-test
  $ chown 1001:1002 ea-test

Run stat -c '%u:%g' ea-test on the server and expect 1001:1002.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smbacl.c | 29 ++++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 58a72e72b265..2d06cafbc878 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -250,11 +250,17 @@ void id_to_sid(unsigned int cid, uint sidtype, struct smb_sid *ssid)
 	ssid->num_subauth++;
 }
 
+static bool sid_has_prefix(const struct smb_sid *psid,
+			   const struct smb_sid *prefix)
+{
+	return psid->num_subauth == prefix->num_subauth + 1 &&
+	       !compare_sids(psid, prefix);
+}
+
 static int sid_to_id(const struct mnt_idmap *idmap,
 		     const struct smb_sid *psid, uint sidtype,
 		     struct smb_fattr *fattr)
 {
-	const struct smb_sid *sid_prefix;
 	int rc = -EINVAL;
 
 	/*
@@ -276,10 +282,13 @@ static int sid_to_id(const struct mnt_idmap *idmap,
 		kuid_t uid;
 		uid_t id;
 
-		/* Only the server domain RID has a local uid representation. */
-		sid_prefix = &server_conf.domain_sid;
-		if (psid->num_subauth != sid_prefix->num_subauth + 1 ||
-		    compare_sids(psid, sid_prefix))
+		/*
+		 * Local uids are represented by the server domain RID,
+		 * S-1-22-1-<uid>, or MS NFS/Apple style S-1-5-88-1-<uid>.
+		 */
+		if (!sid_has_prefix(psid, &server_conf.domain_sid) &&
+		    !sid_has_prefix(psid, &sid_unix_users) &&
+		    !sid_has_prefix(psid, &sid_unix_NFS_users))
 			return -EINVAL;
 
 		id = le32_to_cpu(psid->sub_auth[psid->num_subauth - 1]);
@@ -293,10 +302,12 @@ static int sid_to_id(const struct mnt_idmap *idmap,
 		kgid_t gid;
 		gid_t id;
 
-		/* Local gids are represented by S-1-22-2-<gid>. */
-		sid_prefix = &sid_unix_groups;
-		if (psid->num_subauth != sid_prefix->num_subauth + 1 ||
-		    compare_sids(psid, sid_prefix))
+		/*
+		 * Local gids are represented by S-1-22-2-<gid> or
+		 * MS NFS/Apple style S-1-5-88-2-<gid>.
+		 */
+		if (!sid_has_prefix(psid, &sid_unix_groups) &&
+		    !sid_has_prefix(psid, &sid_unix_NFS_groups))
 			return -EINVAL;
 
 		id = le32_to_cpu(psid->sub_auth[psid->num_subauth - 1]);
-- 
2.43.0

