Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395416;
	b=4GoqyYJsQ2Eq/0oWGZ7B5v8kmqT2Clacd9CKbEbSGFftJbB4HmJ7QkBIMo9zKbpks6DA
	 E4Ly5WEWFwo/LrkKjCuzjJVtS+Fod5Y23DkG4kKO4X+iQZv4haPXoMNl8zAWzF6FVISPO
	 u2SlOtF04rZPIm2zzIzuxUCc/IQwIZWSFxt2NfEPqTM2YuLXSVyjbhBMiKbPPG/w8JpgP
	 e9g3Z7gslJLoKBPRc+eKZW+tANO1FRFrNXm3JB2fXqwKHPwFzIJRjxqnXtcvnYyzRQBoC
	 a7tHUYRqfAHcenYwwnoBdExX2TSMaLVngYjjbjL+7W1uLCSXLAQ+sCrSlv/m50/H23A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395416;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CJUXmgRlRd7/4ABV/BtECzIjulCEMD5LCJUKUZ/Si4k=;
	b=4u1pVs+RFX+mNixDlY/lnbGsg8LIUKgh2h2azkSUA3AH9pp95+A5EKPa9V2Ss8pWm1i0
	 Xxbq/qDWeoBUOsusk8TlI/XiIvZMkEmSiwpG6kIV6Oo/KeWVjztpduPss2PIt++F7KKBw
	 OsluWDejR754eqx2jTGXl3YD6h04fcLmbuLS+60Scfdvfk8lXDwLz8d4epFE8HdFau3so
	 +OlvlTJwvaFtOtzOmYTN6rbBE9w6Ce7oSDh3OA0YFVf7lPC+G5WQeNaLrtifdZZ5aArUN
	 pfFTVEk9kOddwm1PTJu5pSQixBIv04KxVcuIuA6apnnhpY+Yd2Xsg4O3b9K/fSnlxPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=pA+f9qra;
	arc=none smtp.remote-ip=91.218.175.74
Received: from mta0.migadu.com (out-74.mta0.migadu.com [91.218.175.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297B0606A321
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 297B0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=pA+f9qra
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QCI6/CWslSx8ceIutydaW3GziQoGPMVtJEv/OYddcKU=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797395414; v=1; x=1798000214;
 b=pA+f9qraKsvfII7fCOt2fw7IYjBa9Oc3OgDsdHqHLnt7tvjLWEuIqqYh7pUzDY1S2dwguth3
 bYxXjyXj4phNsf8/NeGaZKheS1eQ6WqQweNhJB7pFWR10i23iI32Gh38elUpuTIyXPwCVY+h6J+
 psX1yt2Vx7+ke1Fr6U6tPvMsA2FAFTT1av5V2fMQSgP1pHtfRUs9cIl+r9MW6HZhP2yEWLyhrhk
 mSMQxfACmiZcIfsREmwc8SyC8zht0U+ZfQphRY+1Lnj3ZATXfZ49q0BRpyha6wia9nGRb26nOl+
 uTCKDeuDbzCIBMBDRMEGSsAhS75bz68Aq32UD84jWHjrQ==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 02e254529672b6bf;
	Wed, 16 Dec 2026 04:30:13 +0000
X-Mizu-Trace-ID: 02e254529672b6bf
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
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
Subject: [RFC PATCH 06/29] ksmbd: bound SMB2 EA name debug output
Date: Wed, 16 Dec 2026 04:28:53 +0000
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
Message-ID: <20261216042853.Oqv77KGAPVzfsjO4aOP3Vzd5LBZclYw6f2XDHXdAv1M@z>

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

