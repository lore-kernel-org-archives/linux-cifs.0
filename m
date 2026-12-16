Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396068;
	b=okEpJNyNlH0nfV/sGT2iEDHdHK4jZ2dv5EhmSMAUNzs4EAi4VzcKg+8xdlCguo/LhJ53
	 LJLB0Jt5fTxkF13VOcnLTfgihDeKI/cI+Wqgd+QVKW+BSj2Iho6mjE9v19KgSf2BCq83y
	 RjElPLA21bpco2BfsM1lDDM0Xg9dHjNu3TQHzMwNHdWal1MryS+ZjpfcqodPaj+SZWQ3w
	 fFSC/L/XSr8BXIo+8FKsJrgh2oUIkQU6l0xm69eCH94kd9nGEXPeKFOR5htNmRksdhMs6
	 4GzZXGtER8sHVr2AERPCOxb8BK6EoejR0B3g+ZJlg8VVj51M8TVSLfVKgi7uanYnpbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396068;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CJUXmgRlRd7/4ABV/BtECzIjulCEMD5LCJUKUZ/Si4k=;
	b=KzwxvsU4Aux1d6VMERVEZZ82tC8u4oxY3fviw0R1f3IG+yuaDPU7vqFlMKB+wHKERLR0
	 llhlNNjcXTqT+XAhDOdeO+FGTA+DoZDfKceUxMDU6+BP8H2tXtqJRgIuW0ES5FxcIRXSU
	 iz4WWaHgsbKMGQHh12UutEB0arAtQyNopa4nhm/S7AK1Dtn+KrNRfMlE4DiipvZ5Q2l0i
	 fIEnaFtIj1+AXLuBOXcuMy9T4ETw8ndF8KNhhpeLsHpiLpENn7NWQdCagEC3di659Xqoz
	 JAH509yeygHeI5FJbNGFp3RWHW024dd4V7HcJKYj93KvcNDNniApvGHxTbF2R8h2O8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kUnyiyES;
	arc=none smtp.remote-ip=95.215.58.13
Received: from mta1.migadu.com (out-13.mta1.migadu.com [95.215.58.13])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E38606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E38606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kUnyiyES
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QCI6/CWslSx8ceIutydaW3GziQoGPMVtJEv/OYddcKU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396065; v=1; x=1798000865;
 b=kUnyiyESMrd1PQI7MkqC4gLVa58fX02aBXL5cH7hdjAGlxw5FDFTYao7nTvfCMWlFuHfKup3
 grxMnzIhUSdqvgGNlH6vlhsy6fhYXfn0B5ivtbvmQywFkEmTaxvN8cv+N6UnG2e2wGBYr7bi6iW
 pGTMo5d/IB0rq5hwju8Gio+E=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2fcb132438c31c94;
	Wed, 16 Dec 2026 04:41:05 +0000
X-Mizu-Trace-ID: 2fcb132438c31c94
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chen.xiaosong@linux.dev>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	senozhatsky@chromium.org,
	metze@samba.org,
	slow@samba.org
Cc: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	tanze@kylinos.cn,
	chenxiaosong@chenxiaosong.com
Subject: [RFC PATCH RESEND 06/29] ksmbd: bound SMB2 EA name debug output
Date: Wed, 16 Dec 2026 04:40:11 +0000
Message-ID: <8f782b330a296a52df3e81aee96be78a7bda42d0.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044011.8ZKozQvravdiWm3ZpHozYVzpaFwY81xCJj2piT53v9U@z>

From: Ze Tan <tanze@kylinos.cn>

SMB2 EA names carry an explicit length, but the debug print uses %s and
therefore trusts the client-provided terminator. A malformed entry can
make it read into the value or past the request buffer.

Use EaNameLength as the printk field width.

Enable the smb debug category on ksmbd. On a non-POSIX mount, run

  $ touch ea-test
  $ setfattr -n user.short -v payload ea-test

Check the server log for name : <short>, name_len : 5. The value
should not appear in the name field. Restore the debug setting.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index a363f5d6e34f..6c7de51fa774 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3780,8 +3780,9 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 		}
 
 		ksmbd_debug(SMB,
-			    "name : <%s>, name_len : %u, value_len : %u, next : %u\n",
-			    eabuf->name, eabuf->EaNameLength,
+			    "name : <%.*s>, name_len : %u, value_len : %u, next : %u\n",
+			    eabuf->EaNameLength, eabuf->name,
+			    eabuf->EaNameLength,
 			    le16_to_cpu(eabuf->EaValueLength),
 			    le32_to_cpu(eabuf->NextEntryOffset));
 
-- 
2.43.0

