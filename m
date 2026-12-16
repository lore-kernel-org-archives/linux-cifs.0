Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452330;
	b=Qp20bzhbVMKB0l6hX1qhPHC1nLfXIdqB/09AwYOZ/4+VBucJLND9+9xzaHDlryTO9PQO
	 iL6Ce/RzzJvyG6GUJ7MgbXmTJdoopqLMY5eCQ5XwHde03GBSK0gw3RUkRAlR8NgY2ntcF
	 C8WiKEVx9G0BSUTHt8SyMP6nDsGnwOW+uiGyS5pdzk6cimdeN0e6DLh59BQ4PbtVe8VmF
	 WKZtcrsPXsckRSGZmNBABtbHSwIAiYtNSs0+lxp59DlVmi9HArx75nDG+yLsdQOenMprB
	 zpsxXllgZCPy9Ihela6b65biGGhYhWj2GmtuM3bBXfPw5lN9/kzBlZ3ru60LMl/3SUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452330;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=MFQfVD472bp5s356qL7RaoP9bQDe3Lq91rYYkrw0FkE=;
	b=T6wTosCxv6tROzZR8SGdYhnaD+EebnVJhBIXFZX3RrqWTSY5OeSHYORJ1ma9+g7fyRej
	 KmbQuYmrTOZCHoGXFbpIJ3981LMV0S9BHeD/jxNeGiUBE0drfnPsElQ/OURIZ1fPF18jm
	 By+g78LpFIagLs++e0rWWV2J4TeNd/W1Xm2e09lvIB+5JiAK/bO3jEhf+KDBYpa5F/1yA
	 ADV1pSASblUMxrsSERzwRzfgzbZitHG0xjpHmKU2Z40kckjEP9a6CW+L1yF0lPwoXC6WF
	 jLNVYHbbiwLIO4d7CGVJarRZ/BNHBkqb1ILmfhg0Pz4RbJnFEiouxmn7VFLC/hVtP0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=FJLUZRZQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SLyeAqbe;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FF0606A6A5
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 20:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FF0606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=FJLUZRZQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SLyeAqbe
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id B48C01300189
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 15:18:38 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:18:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797452317; x=1797455917; bh=MF
	QfVD472bp5s356qL7RaoP9bQDe3Lq91rYYkrw0FkE=; b=FJLUZRZQ4eD5x80egx
	OC5hDrK4gfR24vdcRPbTSHa53PnBOGOTkrkZB/j7cRadMJfzP52J7z6XjQ8txXPs
	R6NP1Nn0gx5bnGAqsVvp5cqHGIeFP/VMv5ZToNmmvpO1yMXoC/Gqhhh+v6zfSfuK
	DiI0kNz4516dTP9X/PK1DOfEG2v0s/COkwasYo7xKZmaqvS8NEHeye26KPTrcMbR
	wq3hIcsBZgDnvdcqc2R+O6xD9w/c1T4PMBTk+ySLehbTFyNONQUVb5bg/XMuxk+H
	CG4UZdsQE0PylUAoAk6RbW/rKI0ec4vXKdEOR+qpXWE2nd3aHA+GzZnqBDqq4sLM
	O2cA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797452317; x=1797455917; bh=MFQfVD472bp5s356qL7RaoP9bQDe
	3Lq91rYYkrw0FkE=; b=SLyeAqbeCip+TxhH+Msx9RIQ4zPVwhT2oTX4TgnYkZT9
	6etViJyTH4nmkgjr+Nz4UFGDcTxAG24xR7aBVmqn+wjaFweBFwtKLMJe4CV8Ge1M
	mQnl21OuGVZwpgUi9nL6afv7PRbC19jkgCGoXpQ4YGQsTbTxE2JBzCAo/bjOnWhl
	Z9rudVeJZKDd0+6onBEOYftoX9OxKcWX5GzM8z5DPK83LLZ0W3/PisVCSMT5i+WC
	ypOgcR1P3PZvsWaovB86jQJDxQKVN2vpbSVEnRHiSxPetBO1W5IH96RGwleI99Q5
	ZJ70CfyNVrJ6BKdYnNiYGS6dY3d1PWfZ1Bu6YzHOwA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452317; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:M5shzSLal/W7Pq98aa/GcW2sbsDbKknm/kezVrTQoAQx404
	m2upG2m2KkzYOcrxyUBi5sGPIjvKJb2y1wvQpJQzD7bVl7lvvgPJyAMfU+NN+DW+
	4ze2N7pQZ1fAEtsrY7sFte0iTSRvtV7ZurSsUJNxEsd/QSqPKv5CZ2RhPwEX2otK
	ERMsmw5q+rL+t3Nv3xL4d63txjXhpcJlAgj+KWjkvEhUqVbbti7pOtuPP18srdgB
	jndoht/50TT/3GyIgz4WUb5wPScerCzO3a+TN74Qq5WMCcOre4qce9ov4UyTXjRc
	KO1B4LeGRJjcaaFJPcu6Y9Cot6U/WfsFbyqo6lQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:6l9aXkMZttPEQwH5wrlW4eyX2hMlLpnAANP3dw1sRes=:rQvUUu2i+8bdb/RzYFFfBN5rcHP7R1TYNwj2T966mY8=;
X-ME-Sender: <xms:HPIia6XmuEAlc5pLYRAd9PBXDi4Sd_g1kYHI4ts0-4yn0zZHpJnAng>
    <xme:HPIiaxZGnT8kl_GwpVqeIp8NjjQGrllNkLdeEIRrxTyXTs-7SiYVW3T_1CcuZ10w9
    G2LA5CneRuTVUojrUFEXugt7y9kttYOKZlycjWqU-bs4U1tIOyjNVs>
X-ME-Proxy-Cause: dmFkZTGkoruqqFU26QHOFpzoR4GCmIGp773fbcy+vpAQ/5LuIsGPbndDXo1TGb9alrV66L
    GtsmoMCkpFh+e/XHIYuMyt6xG+/zSPzOGfPZKngpU36gpFFNjZgOefsBlYYdunGEq8+if6
    XPzE4zAvThxDMfnvd0Dzl2C08lr7Ci3gibk7o9ScZ4+Rd53XOV0bFwekC35+m9w9+AxubI
    KW8jidPFmQ1gOCbZArCbkRETdWKZzRJinJO3GB3w+YDCp2JSNp/UKBcjj0NCrflbTqXTX+
    VNbfUdzmKs+awOh9kzsmoMr1gV8Ix7RN1KsG2KK3QHnpPHTmDOsdb6GM9aPJawz0tiOYlj
    CsCRQ5p5HmQah3THm74yaxpkeZDhofK1VbWNGDSEkTTukjqx/fAOQ5E+Q5NmG2LDRenuTb
    11uPDTe3WQKSwAjzhsLUP4zalxsUBFRofM6vKOTuMBfRcztqg0wl0qTuF4pws5ParcTeRI
    9wrS9sOfMvPuylLukcVqAzjYkHJFqwy8fpdfLjGq9pbFHDWkoL+6bKL1FbhHVvIzrcrd/q
    CfM10UDa+IR9C7pUPvYMjBlHMEq/7Veok9ZheMn+byFdS0gskFSwV+H8widtlLi5yUhuqJ
    4y7CKB5H1YzBBAHxM5FKAHW8sKqWiZnWGtOyq1kqxku09QVepZx2DtuC6sZw
X-ME-Proxy: <xmx:HPIiay7JnKg8ncPM3NKLu_xFZdnQNdy4LqPtrUDVBAOt8GHsTVg8gQ>
    <xmx:HPIia0ENW8TTXwq8Cen7Js5wfEZGRrYvsBED68jOgWSKZmDO4VZGTg>
    <xmx:HPIia9DME4hQs4OJwOGHjVhymXz7zDmHPjMW2kur3y0sTf3ewwt6VA>
    <xmx:HPIia5yaqUwK0HWsVTdyadu_XNUQ2jJS-FIWHpaWd-zrrG-n04RHqQ>
    <xmx:HfIia-3AnMm3owX0viTk_w1xBmRmntUCWPCiDhmXzXPcXRRLYBrAsK2Q>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id BBB0EB60070; Wed, 16 Dec 2026 15:18:36 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AXQw2x9TNtRo
Date: Wed, 16 Dec 2026 15:18:16 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>,
 "Alexander Mikhalitsyn" <alex@amutable.com>, linux-cifs@vger.kernel.org,
 samba-technical@lists.samba.org, linux-kernel@vger.kernel.org
Message-Id: <20261215-b4-smb-sid-ids-v1-1-e9abf0b19f3e@bacik.io>
Subject: [PATCH] smb: client: don't send the raw value of a kuid_t
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

With idsfromsid, the client sends the fsuid and fsgid to the server as
SIDs.  It uses the raw values of the kuid_t and kgid_t for that, which
only happen to be the ids in the initial user namespace.

Use from_kuid_munged() and from_kgid_munged() instead.  No functional
change.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/smb/client/cifsacl.c | 3 ++-
 fs/smb/client/smb2pdu.c | 8 +++++---
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
index fd5a0b72f5746..d0f6a55c61cd0 100644
--- a/fs/smb/client/cifsacl.c
+++ b/fs/smb/client/cifsacl.c
@@ -1086,7 +1086,8 @@ unsigned int setup_special_user_owner_ACE(struct smb_ace *pntace)
 
 	pntace->sid.sub_auth[0] = sid_unix_NFS_users.sub_auth[0];
 	pntace->sid.sub_auth[1] = sid_unix_NFS_users.sub_auth[1];
-	pntace->sid.sub_auth[2] = cpu_to_le32(current_fsgid().val);
+	pntace->sid.sub_auth[2] =
+		cpu_to_le32(from_kgid_munged(&init_user_ns, current_fsgid()));
 
 	/* size = 1 + 1 + 2 + 4 + 1 + 1 + 6 + (psid->num_subauth*4) */
 	pntace->size = cpu_to_le16(ace_size);
diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index 8d6c11099f6a1..ca9a8b25be96d 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -2767,6 +2767,8 @@ add_twarp_context(struct kvec *iov, unsigned int *num_iovec, __u64 timewarp)
 static void setup_owner_group_sids(char *buf)
 {
 	struct owner_group_sids *sids = (struct owner_group_sids *)buf;
+	uid_t uid = from_kuid_munged(&init_user_ns, current_fsuid());
+	gid_t gid = from_kgid_munged(&init_user_ns, current_fsgid());
 
 	/* Populate the user ownership fields S-1-5-88-1 */
 	sids->owner.Revision = 1;
@@ -2774,7 +2776,7 @@ static void setup_owner_group_sids(char *buf)
 	sids->owner.Authority[5] = 5;
 	sids->owner.SubAuthorities[0] = cpu_to_le32(88);
 	sids->owner.SubAuthorities[1] = cpu_to_le32(1);
-	sids->owner.SubAuthorities[2] = cpu_to_le32(current_fsuid().val);
+	sids->owner.SubAuthorities[2] = cpu_to_le32(uid);
 
 	/* Populate the group ownership fields S-1-5-88-2 */
 	sids->group.Revision = 1;
@@ -2782,9 +2784,9 @@ static void setup_owner_group_sids(char *buf)
 	sids->group.Authority[5] = 5;
 	sids->group.SubAuthorities[0] = cpu_to_le32(88);
 	sids->group.SubAuthorities[1] = cpu_to_le32(2);
-	sids->group.SubAuthorities[2] = cpu_to_le32(current_fsgid().val);
+	sids->group.SubAuthorities[2] = cpu_to_le32(gid);
 
-	cifs_dbg(FYI, "owner S-1-5-88-1-%d, group S-1-5-88-2-%d\n", current_fsuid().val, current_fsgid().val);
+	cifs_dbg(FYI, "owner S-1-5-88-1-%d, group S-1-5-88-2-%d\n", uid, gid);
 }
 
 /* See MS-SMB2 2.2.13.2.2 and MS-DTYP 2.4.6 */
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261215-b4-smb-sid-ids-544f949a91c8
