Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579789;
	b=U6aenPO7PdOZCcfuJvRvjEesDcsCpWALmGtIimaqbIkDagGNFnreT0HkWFFvOISTsvNM
	 nj1mZ4zX9nqadetO/cuG6mWvCXJCDB/LY3MhSplNhjX3wwGQxMNxniMjwQydh7EzrdIHr
	 UfQrLJIYtWX6Qpy5tzQZ6/8/RQZRpCCnInvs3LIMXfp5WpQCTmKyCKl9YR9Y/JHz92wZC
	 0V1aReQmDF3j7jQhgoG918cmpXrtAN+C8AqDgrOoLJsZUSPgyrq48fPu7x2ldcQlQdvt1
	 /ogP91Ms1hqvjluJ0jh0Sd0lk7NUxg616s1iWBaQmvsaZPzr1JF7/hlqdExgRt/mslg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579789;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=A7oCAIKElnOZuJRwSp35kTvi2dXtwazPTH3R+Dq7ANw=;
	b=ExHFvujhQCn8mkpIeU9BMO7EY8kn1n16GlOIDQO5pz1E+qJtnnwP3gVDYvZy9Zay1csx
	 6+g9v+2vhoOaXeD35syslV+MlND2jHPlUod2+49I1SRMWeV01zAlq1rehQxeTdznDnZ56
	 rwdoneIaTLIJUhbUKFzhJig83ikSoA2mBoYDJUh9mRh/X0+wFnanx+MFkpkIDLR9MPQpl
	 aWFWwQE4RPkHDl8s2vChbWF+IORIC7LBscBkcfu8RG2Q3E2P7LkVtTlzrHLwHk1lcTWBg
	 HSjBqPWQsjSjpKtAPrL0h5hiPIUJD99nv92k48rZmDv9O6hTinkQGK1xCkwVRpKS3AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UGcETfFT;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7375606A32D
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 07:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7375606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UGcETfFT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=A7
	oCAIKElnOZuJRwSp35kTvi2dXtwazPTH3R+Dq7ANw=; b=UGcETfFTH1e3QNvbbj
	n6ihUI6WL4dXf/KrWbaBFu994ZbCVNwTb2E1UPdpvlX6BNUDK2y1xjGPV/OjL1dP
	IJU/rtQMl6kzDDAakbPzkP+NN+dIN41kBEF6Ed+LHtvpgWXkLer70Z3mDhzqxN68
	9rQeo0xoT0CzwFCtd4C23mzyY=
Received: from shaos.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgCXXdnu4yRrMHzeLA--.7557S2;
	Fri, 18 Dec 2026 15:42:38 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linux-cifs@vger.kernel.org
Cc: pc@manguebit.org,
	linkinjeon@kernel.org
Subject: [PATCH] cifs: propagate DACL validation errors
Date: Fri, 18 Dec 2026 07:42:36 +0000
Message-Id: <20261218074236.141045-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PCgvCgCXXdnu4yRrMHzeLA--.7557S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJFy8ZryfXF18CrWrKrW3ZFb_yoW5tFyDpF
	4kGw1xKr4xJF17Gas7J398G3Wfur10q3y3WF92gw4SyFn3Jr4kWFnFyrZ09F4fta18J3W8
	trWYvF45uF1UGa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UzrWwUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8g4YJmsk4+7aHwAA3F

cifs: propagate DACL validation errors

parse_dacl() validates a server-supplied DACL, but returns void when
validation fails. parse_sec_desc() therefore reports success with the
mount-derived default mode still in cf_mode. On a cifsacl mount this can
make a malformed server ACL broaden local access; the reproduced case lets
uid 1000 read a file whose valid DACL maps to mode 0600.

Return validation and allocation failures from parse_dacl() and propagate
them through parse_sec_desc(), so malformed metadata is rejected instead of
being treated as a successfully parsed permission set.

Fixes: 0a8cf165566b ("smb: client: validate the whole DACL before rewriting it in cifsacl")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: Full x86_64 QEMU baseline/candidate CIFS client with a local Samba
    server and a proxy that mutates the returned DACL; valid-DACL control;
    scripts/checkpatch.pl --no-tree --strict.
Related report: CVE-2026-31709 fixed DACL traversal in chmod/chown
    rewrite paths; this patch propagates validation errors from the read-
    side parse_dacl() caller.
Reproduction material: https://gist.github.com/shaos26/cd30aa6052ea795178c3bc46522076d3

fs/smb/client/cifsacl.c | 25 +++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
index fd5a0b72f5746..363bdb3cc461d 100644
--- a/fs/smb/client/cifsacl.c
+++ b/fs/smb/client/cifsacl.c
@@ -920,11 +920,11 @@ static int validate_dacl(struct smb_acl *pdacl, char *end_of_acl)
 	return 0;
 }
 
-static void parse_dacl(struct smb_acl *pdacl, char *end_of_acl,
-		       struct smb_sid *pownersid, struct smb_sid *pgrpsid,
-		       struct cifs_fattr *fattr, bool mode_from_special_sid)
+static int parse_dacl(struct smb_acl *pdacl, char *end_of_acl,
+		      struct smb_sid *pownersid, struct smb_sid *pgrpsid,
+		      struct cifs_fattr *fattr, bool mode_from_special_sid)
 {
-	int i;
+	int i, rc;
 	u16 num_aces = 0;
 	int acl_size;
 	char *acl_base;
@@ -936,11 +936,12 @@ static void parse_dacl(struct smb_acl *pdacl, char *end_of_acl,
 		/* no DACL in the security descriptor, set
 		   all the permissions for user/group/other */
 		fattr->cf_mode |= 0777;
-		return;
+		return 0;
 	}
 
-	if (validate_dacl(pdacl, end_of_acl))
-		return;
+	rc = validate_dacl(pdacl, end_of_acl);
+	if (rc)
+		return rc;
 
 	cifs_dbg(NOISY, "DACL revision %d size %d num aces %d\n",
 		 le16_to_cpu(pdacl->revision), le16_to_cpu(pdacl->size),
@@ -960,7 +961,7 @@ static void parse_dacl(struct smb_acl *pdacl, char *end_of_acl,
 
 		ppace = kmalloc_objs(struct smb_ace *, num_aces);
 		if (!ppace)
-			return;
+			return -ENOMEM;
 
 		for (i = 0; i < num_aces; ++i) {
 			ppace[i] = (struct smb_ace *) (acl_base + acl_size);
@@ -1017,7 +1018,7 @@ static void parse_dacl(struct smb_acl *pdacl, char *end_of_acl,
 		kfree(ppace);
 	}
 
-	return;
+	return 0;
 }
 
 unsigned int setup_authusers_ACE(struct smb_ace *pntace)
@@ -1417,8 +1418,10 @@ static int parse_sec_desc(struct cifs_sb_info *cifs_sb,
 		}
 
 		dacl_ptr = (struct smb_acl *)((char *)pntsd + dacloffset);
-		parse_dacl(dacl_ptr, end_of_acl, owner_sid_ptr,
-			   group_sid_ptr, fattr, get_mode_from_special_sid);
+		rc = parse_dacl(dacl_ptr, end_of_acl, owner_sid_ptr,
+				group_sid_ptr, fattr, get_mode_from_special_sid);
+		if (rc)
+			return rc;
 	} else {
 		cifs_dbg(FYI, "no ACL\n"); /* BB grant all or default perms? */
 	}

