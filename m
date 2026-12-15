Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338630;
	b=csURkvKFJupirff9ehDSWVC+OvSP+b8i5+54l3mx5A4GSKopI+0vngPS4n7lGHn6Z6/a
	 WWR0cE5aXfc+jI6mLZSjtLucxrlUSU2TeBmwxrDYcrxrZdUtuMkw89t1U5DEssIkswD2h
	 6AWCRb/GJXySWAE4jGMVVKPuYSfx4NMvGhih1YFSAJwbs5OKqZIRR8QiHrfudOAKqQWpz
	 Wb6Dfm5P9tWq0Yb1Voj52RpRi22w5dmBFfXkStRmJ9p3Z02W6Z/+6rO05odkaytRu3I5t
	 Dfjm4ZPYc7RREM1N4FxbWWab0+TFRIi+XntQgdocWjv94wtKDvqGCsK8O0Dy91YLwjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338630;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0BiDfwR4DQxWzDaLP6a1B9iL741R+iC2poRHoZCMRiI=;
	b=Cfps2ZB9LNURrR+RLmhw3qK+aNdUsB/DGJi3HSnah6AAbgwa37Ijz5+vKEVzNHWfF14M
	 6ibGydGAq0a4YW7IsIZ2iJGEwp2KWVeNVUvTSIJ4Seg4s/psLkule5Y2g1Mlq9yvZyr5Q
	 9BpaqqCE0Zn0UsObHo830kr2P+Zu7XsknWO82cGApZlIvBB/FxHEyW+m4etYp0EvssgG7
	 nza5+wXKpQbcHCJmpnVdY1ARXoTzWLIuIpz01LXMrJ/4Mo7hpa0QGgWmtTN7GZn5lfp1+
	 Rk3Z6ZuRsZR5ECWiPd7e8shuPWvhzuLVwciTMLYelUlb2fygBcdexOGqI90g9gFohPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBACA606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBACA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 28ec9f5cf88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:b7226615-1dd4-47e5-a8e9-7ba5168dc665,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:9c4b74f768efc7cd504a85ab591a9785,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99,EDM:-3
	,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV
	:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 28ec9f5cf88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 290291640; Tue, 15 Dec 2026 20:43:42 +0800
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
Subject: [RFC PATCH 04/29] ksmbd: match SMB2 EA names by exact length
Date: Tue, 15 Dec 2026 20:43:00 +0800
Message-ID: <a26b0584111cd1f9b819c0960c8e8b8b4b288914.1797337087.git.tanze@kylinos.cn>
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

smb2_get_ea() uses the requested name length as the comparison bound.
That also matches a longer EA whose name starts with the requested
bytes. Compare equal-length names so a request for "foo" cannot return
the value of "foobar".

In the backing directory, create a file with only a longer EA name.

  $ touch ea-test
  $ setfattr -n user.foobar -v longer ea-test

On a non-POSIX handle, send QUERY_INFO FileFullEaInformation with
a single FILE_GET_EA_INFORMATION for foo. Expect STATUS_NO_EAS_ON_FILE.
Query foobar on the same handle and expect the value longer.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 96399b5db071..f876417d3343 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -7468,7 +7468,8 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 		name_len = visible_name_len;
 
 		if (req->InputBufferLength &&
-		    strncmp(ea_name, ea_req->name, ea_req->EaNameLength))
+		    (name_len != ea_req->EaNameLength ||
+		     memcmp(ea_name, ea_req->name, name_len)))
 			continue;
 
 		ptr = eainfo->name + name_len + 1;
-- 
2.43.0

