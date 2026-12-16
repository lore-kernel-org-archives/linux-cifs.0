Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395405;
	b=T5FPHMwOVP6MWSZAeBmVjydQc+PRZ6s+z6WkGS9C6NooCWTfIsyAYf12srZSZuensWFR
	 GKxo1GU/dKY6nI2TF0rgt8kgu2FdP39rOlVpozzOvbH/cJQA6whK0A0vvZ8CerP/Bg1qy
	 ocsHelSZuiwinCFfpgz3CfHsIkoAiMy2ASEmYo4ddk9NKYLoXtKmBCNgUxDmM/dKiWqiR
	 GDDArVMpFxoLCaHIhWEfmb/JhXNhCMbPAhYW8QwIXY0NkYv56ei+3KOLseDSlRAsWpMC0
	 bvBLXiuqB/U8JOUfOzisu9vCr0JcX5E12tqQR3dNFYFgGbJUp3RTvMbgyhNE9eMPiig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395405;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9sKTa7x6Zz2GS8Mk+6gnlAIwYPO8sfzX45eVaKBJa4E=;
	b=p64nQ0vYKv9uat+X5A8aRCCPpGQ3f0TKbvvqskHVkW/cXccbjklgdIeu4vHaEgXymGLo
	 GLid5uaQsNJxHHnbdaCLNPemiR+7TzmrnqesFb7I58h85+fDJHqj6UJIssTLD5WZHfREA
	 6me8Gnux617NhZEnLlKc2X/biOXygsjG0JYGO7xsgMqBa08ivoLjuqX0jt4yZhtZ8/UCC
	 8xprLcI1gV0Jw/HQJ6GUHW8xsauzgeObbzBO6/4uxnldaafH7OgrblXoASIOeVjDwDv6R
	 9kv7QUh5ORQh89sANA2nh0Pjesa+s/LtFSHXYyBHhxRvT9UE0jTtTQwwVSRITcw2E0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=uzFCX+dx;
	arc=none smtp.remote-ip=91.218.175.64
Received: from mta0.migadu.com (out-64.mta0.migadu.com [91.218.175.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50DF1606A336
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50DF1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=uzFCX+dx
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7TjQ9PDBUhvQQUy8uy5LU55hOBK8AGe7olMeNFmAS7A=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797395401; v=1; x=1798000201;
 b=uzFCX+dxC09mbXIDI5Wk4aDk4Gn1DBL/787gflcYUTtoVwFCoMXhHhLlYAIk44z5eNRw4dSY
 yOmYm7gMrCTo/6kJq6Hu7Z6WPU6IPUeALBZ4dO/s6cf4lCN5KNJ/bsh0FwYu8Qpd+Q/1SljTK5O
 tMFj7hOUEFcGOSRJf+4vaIP6eE0j0g+8YVUV6df/0UuOP48cliFmFLqnFuZgs/fkzd1tqhf5Ym4
 m4SXSj3lM6A38Ag04IIybcCRffU1txeZSC8SBZvU1a3Vox8/r2dzV3r1qopGx3SovCro3Ez54AK
 ACWoaNhrv68WLGBJk7CXGVXxEdcbG8PyVKDAFe9HLH1pg==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2d74ade90130de67;
	Wed, 16 Dec 2026 04:30:00 +0000
X-Mizu-Trace-ID: 2d74ade90130de67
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
Subject: [RFC PATCH 04/29] ksmbd: match SMB2 EA names by exact length
Date: Wed, 16 Dec 2026 04:28:51 +0000
Message-ID: <a26b0584111cd1f9b819c0960c8e8b8b4b288914.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216042851.wxOl7RNJo0JWKLyesmSvJYzoMVDGHsOGMrgdc9hNbcA@z>

From: Ze Tan <tanze@kylinos.cn>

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

