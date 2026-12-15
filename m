Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338641;
	b=FrHY9VROyIO7/yPwIuGNZcx8SwKPZoVoGiHToiRPMw0S0axrcSGl6BSs+I5imaJ5IBD1
	 z9kn9r83foBg3SSDIT7BHf/5Du8PJffCOtAvZ5u1QuL7yZ6LB3HkyBFSNB+URLE+KElMZ
	 K/LYID4oD9WIPNsLyJARrjFEAHUjHIRVTr9v4XrfCBqclSL22r8UQTTFEq9WN87IjGEmz
	 PDKJdIOq1CfPPWfjiPJdjyg+11C5BnofpTdvOt+KC7EgU2kAXBCmlJ3i5AEDUwAIb3EWy
	 V4KG6FgTAPCL/9YY49taAPkn2KNuyeibWD6cFubHgy4+V83k+uTBW84p9bq70Ci7elw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338641;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VjlwReRKgk+xHF94QZ0/qH0jHPPftP/E2gAx/Rh1fqA=;
	b=aWL3+IgBhNBc5MaO2nhsKeFpJ4WzByPiBPDbimeoZ1qx/iNwFbuSLeg4/x7lKg+aEovh
	 REleDvAe6IDbaZ6WUgA3UTDoomvw7nfPhJ4StAcR2983Dch9pdRvNco0fbzm0ZEKZK7BA
	 cuKeFArbqFzxqCVkXbZOoRrntUeBLYtRwC3Kf+qBt2mSwChVBwtD++WhDHwVMBLEuo44x
	 P/tLKWvEszByxUx34N2lPHGxGzMnqDYXCxrZ6eNn5wgHn84z1KDI0WyOyo0JFKo4fKVeO
	 ZDWolcc+3ABafcP0DBv9AXPhjUR359pwt1aj8fpj+qDvSP5X5NPSvqi/nBc5TFxW4vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 050E3606A322
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 050E3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 2c91ac56f88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ff8a854f-4da7-47a7-826e-a1da491ebe19,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:7db8b62,CLOUDID:0b673e8038ddcd05b363de73cd3cd1fc,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99|300|31
	0|350,EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OS
	I:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2c91ac56f88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1231161209; Tue, 15 Dec 2026 20:43:48 +0800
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
Subject: [RFC PATCH 09/29] ksmbd: restrict credentials for EA mutations
Date: Tue, 15 Dec 2026 20:43:05 +0800
Message-ID: <04860d05abf7506af2d313f2293e5d7e0007e555.1797337087.git.tanze@kylinos.cn>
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

Apply the mapped SMB user credentials without effective capabilities
when a non-root user changes an EA. Scope the credentials to this
operation so internal metadata updates use their existing permissions.

With the full series, mount a POSIX v2 share as a non-root SMB
user. Run as local root in a directory writable by that account.

  $ touch ea-test
  $ setfattr -n user.review -v ok ea-test
  $ setfattr -n trusted.review -v deny ea-test

Expect the user EA to succeed and the trusted EA to be denied.
Verify on the server with getfattr -m - -d ea-test.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7bcf1640d9c3..25700a1fd8d9 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3769,6 +3769,28 @@ static int ksmbd_map_xattr_to_ea_name(const char *name, size_t name_len,
 	return 1;
 }
 
+static const struct cred *ksmbd_ea_override_creds(void)
+{
+	struct cred *cred;
+
+	if (uid_eq(current_fsuid(), GLOBAL_ROOT_UID))
+		return NULL;
+
+	cred = prepare_creds();
+	if (!cred)
+		return ERR_PTR(-ENOMEM);
+	cred->cap_effective = CAP_EMPTY_SET;
+	return override_creds(cred);
+}
+
+static void ksmbd_ea_revert_creds(const struct cred *saved)
+{
+	if (!IS_ERR_OR_NULL(saved))
+		put_cred(revert_creds(saved));
+}
+
+DEFINE_FREE(ksmbd_ea_creds, const struct cred *, ksmbd_ea_revert_creds(_T));
+
 /**
  * smb2_set_ea() - handler for setting extended attributes using set
  *		info command
@@ -3782,11 +3804,16 @@ static int ksmbd_map_xattr_to_ea_name(const char *name, size_t name_len,
 static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 		       const struct path *path, bool get_write)
 {
+	const struct cred *saved __free(ksmbd_ea_creds) = NULL;
 	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
 	char *attr_name = NULL, *value;
 	int rc = 0, attr_name_len;
 	unsigned int next;
 
+	saved = ksmbd_ea_override_creds();
+	if (IS_ERR(saved))
+		return PTR_ERR(saved);
+
 	attr_name = kmalloc(XATTR_NAME_MAX + 1, KSMBD_DEFAULT_GFP);
 	if (!attr_name)
 		return -ENOMEM;
-- 
2.43.0

