Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396125;
	b=jJrLwB2ZjC/i4NHgzoox1MdXUfojdpLk5ZEQltHTa4rEmOi7or5PgT1pDoddh/8NyMeh
	 g5hr3eIuyA4nvMxJlAUbQberPPLqfr8FI3YdRpCxrVohO4Ay2M2/AKB9i2gvf53h+vM0N
	 Oe86dZv/NAWWuCrjDBB8FdgMopqifRc6iSCKZoqilesfJ1tLUP+EgWh5GOy7Nexfhb//A
	 e2uDb54O/HZQuBzeVjePkHDGUfdSiPdxEIOUoMOD+exkuZShB6OX9678qD1d2pOgeBtzK
	 H4JEl6B/dvVJXYWSnDhkUQZ6HX20jTvtk0DzhvzDQN1QoNWwcRSRFF6ohRRErXj3QCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396125;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MpMC6VHujBjtyqzmxPXlbIPv4aDhXr6dbpJjxxm53+E=;
	b=zc20QZI0cVsiBpnrMjQCbWd2LW+/PsR+veesOOWJSTxtY3JrgLOAQ2BF8i4E1YiWl4Ik
	 32/R/nGCf6BhQu08YnJ7woeNaq+Bba+d/rm6ZTNHx+euwpA2K/VB9xUseqkhvFb7ErcZp
	 ql/byYKma5PhV4f8/1X7rY/PLFGzbAz6J0LxLbhLhR6ecVqwTaQ9820tXnw7EHBl5BOTk
	 vUMy+PcOw5dZ/+lThnUk+I9Z2SOjGYkcZyBuXERedtcmtYYtUjxXLK+O/2Tzuqg8TyjAX
	 R+qANMFULgfuPZ0PcEAcKRURglFo/GTXsw1cZyTK8VbGWIomeOJfvLzFoz9bbjeVQxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YUhzk6bq;
	arc=none smtp.remote-ip=91.218.175.234
Received: from mta0.migadu.com (out-234.mta0.migadu.com [91.218.175.234])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DAA606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39DAA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YUhzk6bq
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LdtREma31ze1Z6xH6Tso8vs+nOhv+fxWYVL9a9Yo53o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396123; v=1; x=1798000923;
 b=YUhzk6bqzubbH/rat1VT1ngsjm98EZrPhYDReDhcAMPz6DNMlki9kT5DSu/tthrPABef5Xz5
 cmWML3iU1l+HUU8QZw48RBGYsDQO6ftMX9oHxAVM88QjnUNJQBx9IVfF/n7wJPNJI1osVuD/zEY
 VB1iWTBKhhRuhDY+WViQ1wYY=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 888b86597ed6dc1d;
	Wed, 16 Dec 2026 04:42:03 +0000
X-Mizu-Trace-ID: 888b86597ed6dc1d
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
Subject: [RFC PATCH RESEND 23/29] smb: client: reuse inode leases when listing EAs
Date: Wed, 16 Dec 2026 04:40:28 +0000
Message-ID: <9dfefc856130e88a8cd52a4f42b21a532c68539f.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044028.z5vnq-sgb8hKXU_UBx56Wl89JVMAXru9kwXgtDskQd8@z>

From: Ze Tan <tanze@kylinos.cn>

Pass the directory entry's inode to the EA query so the temporary
open can use the existing lease key during listxattr as well.

With the full series and leases enabled on a POSIX share, run

  $ touch ea-test
  $ setfattr -n user.review -v hello ea-test
  $ exec 3<>ea-test
  $ getfattr -m - ea-test
  $ exec 3>&-

Expect user.review. If the first open obtained a lease, verify
that the temporary EA open uses the same lease key in the trace.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/client/xattr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/xattr.c b/fs/smb/client/xattr.c
index 48d1b58a50f6..77028cca11de 100644
--- a/fs/smb/client/xattr.c
+++ b/fs/smb/client/xattr.c
@@ -423,7 +423,8 @@ ssize_t cifs_listxattr(struct dentry *direntry, char *data, size_t buf_size)
 
 	if (pTcon->ses->server->ops->query_all_EAs)
 		rc = pTcon->ses->server->ops->query_all_EAs(xid, pTcon,
-				full_path, NULL, data, buf_size, cifs_sb, NULL);
+				full_path, NULL, data, buf_size, cifs_sb,
+						      d_inode(direntry));
 list_ea_exit:
 	free_dentry_path(page);
 	free_xid(xid);
-- 
2.43.0

