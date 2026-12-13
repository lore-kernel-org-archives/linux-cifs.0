Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150894;
	b=s9XVMRrWCH06YZ2nucJWyGb21y9egrmxtmjPT+h72EFZ4ldDbaaVp2idU3xS15fSYNGg
	 W29JNKU31iZplydAuoZPTLOXoyG7CA6P5gDFh8fGJHKAktNn50DTNHggvUyEbcPUp0rg8
	 w/anoftQjv26iWU44Gafsh1YcM3nmuSl/Nt4gQ8gwNGnfFdhe64RxaBxq+3oObdbMqlKH
	 NFq9mQLW96pNp3XwF7zU79hhaTEbF9F4y5VoJznNkqlhUBJjZ1Ao/8D4qRTTysw7Jzkrg
	 Uzd2VQVsYCXYoFyNGL7vYBOYUOpxL76Bpcd3j18psArj8h8nPGijOPYfnS/J59AKKjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150894;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=93L4Tu/ODRbmHbfZhVeaBs2kLx5h8g9uxIDmrLlwotE=;
	b=1Np2qKxzgKaw1rTWPOqn+la5GzmVekcJ4FXkcKtx9+DuZb5RIQllQNmwRuhG/twqCACs
	 yeNwnWOyueDesYrk+JiLoV6aaTAPULXT2bGkHA7QLD4k1sbHxWJQGE3DqtthEJtkrrfdW
	 ge3elRvUd8pfWB4/ujsQfDPzcNvgSWYt4Q0QYFqeP7S3YlKXfF2o15LqDJlEZnRUmChq2
	 afIoKEXi37YjC84ogySNIz/eBicfGqEjMWQitWbheMsoD0RQFI4VMVxFS5mzPGxXG18Dt
	 7r4bIXvh5otn+SwFrGRWmZ/8+Qx5/r4LQ2TW44vCpSu09w0btZhoCkIvzsZwfDyuucA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=dj5ZiIcC;
	arc=none smtp.remote-ip=95.215.58.107
Received: from mta1.migadu.com (out-107.mta1.migadu.com [95.215.58.107])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB29606B29F
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 08:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDB29606B29F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=dj5ZiIcC
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2zlmZH18sQLKgr5nbAntiDYqwSPps1rn+EULig8FMEE=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797150892; v=1; x=1797755692;
 b=dj5ZiIcCuqjP05ilRyuV4tciic5R2uONbc2H1VMnvi29JyT2sytlb59V/g81R0Lq2w+hsEPr
 w9nzlEgHMhOimrePnLOyUBpbuSR5udEVsA4X4+Vbgg4CaHmJ0oxN/gdnH5yp4slbZDlEanCoRyo
 QUZqze82fh+IgRBYvS5AHutlaHpPIwijNZpTtu5zzWEXN3i7wWnZPGWIVWbAKG/DdV7DXWJXJ0i
 Xjz/77m1R5STm9PzxbfTgaElcKorukfZcGrIMwqhJcGV3obt1Y2C8L9jOQxs3QbNjz15/zgLN37
 ueUg7wmIj85loUNw+zK+XCop/t/8vODbnZJ5Gu79Ued9w==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ed595bcaf5d4d8a7;
	Sun, 13 Dec 2026 08:34:50 +0000
X-Mizu-Trace-ID: ed595bcaf5d4d8a7
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH 2/5] smb/server: use a small reply buffer for standalone security queries
Date: Sun, 13 Dec 2026 08:34:21 +0000
Message-ID: <20261213083424.422715-3-chenxiaosong@chenxiaosong.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213083424.422715-1-chenxiaosong@chenxiaosong.com>
References: <20261213083424.422715-1-chenxiaosong@chenxiaosong.com>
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

From: ChenXiaoSong <chenxiaosong@kylinos.cn>

Test steps:

  1. server: touch /$server_share/{small,large}
             setfacl -b $server_share/{small,large}
             printf 'u:%s:---\n' {30001..30017} | setfacl -M - $server_share/large
  2. client: mount -t cifs //$server_ip/test /mnt -o vers=3.1.1,nohandlecache,noposix # or posix
  3. client: getfattr --only-values -n system.smb3_acl /mnt/small | wc -c # 96
             getfattr --only-values -n system.smb3_acl /mnt/large | wc -c # 660
             exec 8</mnt/small
             exec 9</mnt/large
             hyperfine --shell=none --warmup 1 --runs 5 \
                 -n small "getfattr --only-values -n system.smb3_acl -- $(printf 'small %.0s' {1..10000})" \
                 -n large "getfattr --only-values -n system.smb3_acl -- $(printf 'large %.0s' {1..10000})"
             exec 8<&-
             exec 9<&-

Test results:

  Descriptor
  Size          Mount      Before (s)  After (s)  Change
  small         noposix    11.807      9.970      -15.56%
  small         posix      12.427      9.907      -20.28%
  large         noposix    12.342      10.414     -10.41%
  large         posix      12.836      10.470     -18.43%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 05bcb9d9791b..2b63c325cab4 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1150,11 +1150,10 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 		    req->FileInfoClass == FILE_ALL_INFORMATION)
 			sz = min(large_sz, sizeof(__be32) +
 				 smb2_query_info_rsp_bound(req->InfoType, req->FileInfoClass));
-		else if ((req->InfoType == SMB2_O_INFO_FILE &&
-			  (req->FileInfoClass == FILE_FULL_EA_INFORMATION ||
-			   req->FileInfoClass == FILE_NORMALIZED_NAME_INFORMATION ||
-			   req->FileInfoClass == FILE_STREAM_INFORMATION)) ||
-			 req->InfoType == SMB2_O_INFO_SECURITY)
+		else if (req->InfoType == SMB2_O_INFO_FILE &&
+			 (req->FileInfoClass == FILE_FULL_EA_INFORMATION ||
+			  req->FileInfoClass == FILE_NORMALIZED_NAME_INFORMATION ||
+			  req->FileInfoClass == FILE_STREAM_INFORMATION))
 			sz = large_sz;
 	}
 
@@ -8837,7 +8836,8 @@ static int smb2_get_info_sec(struct ksmbd_work *work,
 		goto err_out;
 
 	/* A compound response pads the descriptor to 8 bytes in this buffer */
-	if (!IS_ALIGNED(secdesclen, 8)) {
+	if ((work->next_smb2_rcv_hdr_off || req->hdr.NextCommand) &&
+	    !IS_ALIGNED(secdesclen, 8)) {
 		void *padded = kvrealloc(pntsd, ALIGN(secdesclen, 8),
 					 KSMBD_DEFAULT_GFP);
 
-- 
2.55.0

