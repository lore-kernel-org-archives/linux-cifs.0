Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396061;
	b=y2BkM1sIGQrKQFfOmHR2cSe8GAWukxYWYrVC2PXYoSRb0UO0mvJFF/08E+XDa6MEjuQ6
	 ux2sQJODqhRYl7VbtxZAwcYcZGhXOPlrthhLWd9Samm9YYKkCbCoFjM5wbeRSr+lLsCC9
	 FxGfQDbmJj/C+gwihCgqStEv/plprj1GIf8dA0MAhsXrM/r+6qLm9q7bJFaaKJxGLgLiD
	 tm3k7gXCNm1RDFq+h/xNdsNkQY1gZnCTW56zID3JaIByUqZ4ismigtbk7XiLqIynnCW1e
	 VsFiMCVX7zDvOjagDe7GlhTiSEbxSlDjTBTXmXA+uQARURotYl8XdGl/HFDmPT8+hCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396061;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9sKTa7x6Zz2GS8Mk+6gnlAIwYPO8sfzX45eVaKBJa4E=;
	b=17IBUSKho9S0WxHKelWYXuX2Pnl72cKWya37uePhbIChxl2q+i4NZYwIeSxTL0AfOuMi
	 ad3LQpfK8PtsVGGK2zWsT0F89BlAMDtKB4H9AkPuVJfCubvDD7wgFZvKHBhJXA+MnQuYk
	 S/q84GE2zKwPo/EC7Lk/zc4E3opBdKQSl9nJZgAARdEKvv0MrJTrOZ18lrAKqe1krJOJ1
	 lv8s/w/mkr+QS1jhP0JoeThh2fbrlIhCF/6FCDazuT5yFLH/m/mw2NXJiBV8BW2Mm8m9e
	 SM9MnJrs3o0vl8XuLCmr3/yXpZHMujsMIcj53b3P3jbEf9RlWFzpRVnLXUvdlFetnew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MtI91h3C;
	arc=none smtp.remote-ip=95.215.58.6
Received: from mta1.migadu.com (out-6.mta1.migadu.com [95.215.58.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B108606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B108606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MtI91h3C
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7TjQ9PDBUhvQQUy8uy5LU55hOBK8AGe7olMeNFmAS7A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396059; v=1; x=1798000859;
 b=MtI91h3CrSSvfE2Vpf6WiMxyiN08M/gdZzDzDNhn2+mGbvfMn8X8q2weXDFnrtz40DmV0tey
 fIVi6MAL/8UzcOmPCxbH3wpuYufSBtufgUjuqRpGtEKmMA2gIdtf3Ht2mk43dry69rnDFRrR9y+
 8SYtpxdeXc85qaWDmEu8vBwM=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a8e5293aebbbf67f;
	Wed, 16 Dec 2026 04:40:58 +0000
X-Mizu-Trace-ID: a8e5293aebbbf67f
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
Subject: [RFC PATCH RESEND 04/29] ksmbd: match SMB2 EA names by exact length
Date: Wed, 16 Dec 2026 04:40:09 +0000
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
Message-ID: <20261216044009.VrmDmkSc_1g9O7NwnABxIqW87WnOd1kuf3HmpnQ-7ok@z>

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

