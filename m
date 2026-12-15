Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338640;
	b=wOiMzDgi/+jZgJDsn+Nqug80X5fHwg/iNHeZXrQdvVFnpyLL5WLhia/VgHKTKr3Lxp9p
	 wE25db91oMC6Ev/s9E1iQO7UVeP5vQ6dwOp+GewQnJ+xDbVK8bCFCyuQYRDc+zNpoPjWN
	 BrZocTqW6VbP+SMnfXmKRrBLXRbBHcw0Vq/FbVCE5Xr5OFw0xgBaPlm87Q7JUDUkpMmd6
	 GzrIb5MNXH2G7iftISezzv+jHWxBQ4/DGK6gyMGaDdS18KOZa3bSINuSZWPjYBmaUlMhO
	 4o8qDcAU54AMqPFcY3TnWVVN+JbgiaxH04ORAIT6o733wy4BivDxHaxiPM0Sm1kt8ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338640;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9oG0SbuB2rnFb4m3mjn21NR+XoKZrIcMp59v7/qu1aw=;
	b=0R7TidBy8pwgOBPBPgZq410WY2bVDUDeFRI8xnYjRnxVHT/D+zr94jc7Z8TmXnh1ddH6
	 K9Te9D4Bsg95Omm2Y38es8d514NxqHmsREbp0Zu8Xye+7AOIN3HA1Wgn35claKvd9AZjE
	 GFkDKewNDWurqiq/yzSC/VfflLGIZrJf2sLc8lthXpRi1bWoLKC9bnqQBYQvuIM1oQBdu
	 VyaQTMCDZ1LuhOA/OhZXghfeCEwXOjhkFbVBS+ercJRn2plD8fxkYvkkJEfKxrlturqeV
	 cvHehFyrW8P+UKZKIeOgGSn90ZbIr48u/GPH+i2Iztrxx+RueGKODH7RAv2n+Nf42Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4C5606A68B
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE4C5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 2e82937cf88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:adee8d1c-3f9f-49a3-9422-94a842bfdde8,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:f8998544820024cf7fa7a98ce5eb9b2e,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99|300|31
	0|350,EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OS
	I:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2e82937cf88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1125489662; Tue, 15 Dec 2026 20:43:51 +0800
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
Subject: [RFC PATCH 12/29] ksmbd: restrict credentials for EA queries
Date: Tue, 15 Dec 2026 20:43:08 +0800
Message-ID: <2885ca37d98567bdb62bcdd7b1616c57acbbb029.1797337087.git.tanze@kylinos.cn>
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

Apply the SMB user credential restrictions used for EA updates to
query and enumeration as well.

In the backing directory, as root, prepare a world-readable file.

  $ touch ea-test
  $ chmod 644 ea-test
  $ setfattr -n trusted.review -v hidden ea-test

With the full series, use local root and a non-root SMB account
on a POSIX v2 mount. Expect getfattr -m - ea-test to omit
trusted.review and getfattr -n trusted.review ea-test to fail.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 22e71b77bf4d..973d225f8083 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -7512,6 +7512,7 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 		       struct smb2_query_info_req *req,
 		       struct smb2_query_info_rsp *rsp, void *rsp_org)
 {
+	const struct cred *saved __free(ksmbd_ea_creds) = NULL;
 	struct smb2_ea_info *eainfo, *prev_eainfo;
 	char *name, *ptr, *xattr_list = NULL, *buf;
 	int rc, name_len, value_len, xattr_list_len, idx;
@@ -7555,6 +7556,10 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 	if (buf_free_len < 0)
 		return -EINVAL;
 
+	saved = ksmbd_ea_override_creds();
+	if (IS_ERR(saved))
+		return PTR_ERR(saved);
+
 	rc = ksmbd_vfs_listxattr(path->dentry, &xattr_list);
 	if (rc < 0) {
 		rsp->hdr.Status = STATUS_INVALID_HANDLE;
-- 
2.43.0

