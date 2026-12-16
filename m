Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396115;
	b=tFIU+VzG0tuVZit526lMYWhjxuYb6Vr94P+0MLUqBoqlue9zzAYHAK8JywwwqpuZTc/m
	 Z9AToqTKh5NrJWJkpTK6rTatosUdT2gslpsKi9FcIgb9ifZcmYD63UqGQTn7cu1yWP2zJ
	 NWs6CwA+t+/Ewku6gUtUCapt6jKvakmh1qNWbsVpsv5tvSX8QMkCsCK1luqhyB8NhTLeZ
	 YFcRLZix0yc0owC2pUu7bm0f2zQW3mFBb661w8Jif0JojWIXyxE+iv4Uja0+VgaZ46NzZ
	 YOz+6O9wHxYIxq7RHf47dpHRI4UhjL1HFk8Q9fHxcROeEz3NByZ3bCagdgqB62A5cQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396115;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FiCXjJpQEEmQzz8zrxUyVNsuyilEgUJlumDq3AYTmfE=;
	b=5Eo9IIgs21IX06+D+c49wieFctniEYzOYNUVoU7l1FxZkPfnIWxbgGLlGy6NHhEj53ps
	 3KQVdsnb3uo5aDaGrMGjPmNpsM8tCGGDKEYLPw2siTDMbqBSG2Qu2ZOY42s+0VaT6l4TT
	 iOG3W49gOvktDtjNb6EkDx6EqED3VNsO/ekyiZ5CEoukl33E9abqKMceBeRrK9Nnjsctr
	 uXAkUMnX5LbWaw5vOT7D0y0E+DR47PyQDCynxSAUR/FZXyBFtsrgsPGOEXzrfpWhCKRMZ
	 hiztbYu/Fv4TrgaK2OfThKBDuud6CYpXPV8zr0K41gfzuZlykqpp6Xg/mHWtJn2y2LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uM+5GkU2;
	arc=none smtp.remote-ip=91.218.175.219
Received: from mta0.migadu.com (out-219.mta0.migadu.com [91.218.175.219])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D4E606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uM+5GkU2
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OLHmPQbbZEdGx8D4h5wimx8S2cz4D43dqJ68b0rbwUk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396113; v=1; x=1798000913;
 b=uM+5GkU2mtMIn7gWtY6fE3gu05ii3zGQAt4PnqSo7ocqoIZUDIUIdQOcY75h4qshBI7BbOFl
 6Edt9UYZAaT2swUIJPThagn3erDDNw69csTQ94s9UVkKh1pl6GQkBfhckY24mFy/ZZljkHVi48R
 7Jxg6hEj8q2vR527XISeo+/o=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id aa5aeaa2ea9cbf86;
	Wed, 16 Dec 2026 04:41:53 +0000
X-Mizu-Trace-ID: aa5aeaa2ea9cbf86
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
Subject: [RFC PATCH RESEND 20/29] ksmbd: skip zero-mask deny ACEs for the NFS mode SID
Date: Wed, 16 Dec 2026 04:40:25 +0000
Message-ID: <1c5996304e3d01cee11a8d1a85ac7dd558ab9e55.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044025.qlwpY1464A8flS7VqPYsuLkHYKVm2rice9xDerpPf7Q@z>

From: Ze Tan <tanze@kylinos.cn>

With idsfromsid, the CIFS client can include a zero-mask deny ACE
for S-1-5-88-3-4095 in a CREATE security descriptor. The mode value
comes from ACL_NO_MODE masked with 07777. Trying to map this SID to
a uid logs a spurious -EINVAL for each new file.

Skip the marker during POSIX ACL conversion and continue processing
the remaining ACEs. Only an allow ACE can supply the POSIX mode.

On a POSIX mount with idsfromsid and without modefromsid, run

  $ (umask 022 && touch ea-test)
  $ stat -c '%a' ea-test
  $ chmod 600 ea-test
  $ stat -c '%a' ea-test

On a share with no inherited ACL or forced mode, expect 644 then
600. Check the new ksmbd log entries for the absence of the
"Error -22 mapping Owner SID to uid" message on CREATE.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smbacl.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 2d06cafbc878..d677f9bd65e8 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -439,6 +439,12 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 		if (nfs_mode_found)
 			continue;
 
+		/* CIFS can send a zero-mask deny ACE as an NFS mode marker. */
+		if (ace->type == ACCESS_DENIED && !ace->mask &&
+		    ace->sid->num_subauth == 3 &&
+		    !compare_sids(ace->sid, &sid_unix_NFS_mode))
+			continue;
+
 		if (ace->type == ACCESS_ALLOWED &&
 		    ace->sid->num_subauth == 3 &&
 		    !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {
-- 
2.43.0

