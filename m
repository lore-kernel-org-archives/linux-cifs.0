Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906868;
	b=AI2UInkSjRV0QgVjDRKYuNa2P1ujYbw6wjflhQV3SoBPgDfgXfrYFj4FH2oSq4RX9WH1
	 3zdrKpKwQI+VARCG8o+Vg4njs02A5yvohWgVeT1INgZlQOLhVGHPFi99eCf1li0vZTM/s
	 Xiwz3/eQuC+HXSUa69VOUsjD//xZ2Dj3kxB2NHNHJs5z6k3KYJ+q3JXbSCfS4eXY1vyl6
	 mczbtCie2RdnfLdFe1tZgtfSilbnHvOKKTc/iwd3iGw73QFAY1hnuV9luJ9bNQlkll4QY
	 QiVZpSFJyQWjPXzxNgWhf+ChokXsxQqJVn74Zhb7NjWq07QeslWeqUOLLAyhw4yugpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=966z5AgaxYBOiReioA/YVh+TkpCX6NCEM69ZRzHUXBc=;
	b=o5eI06EyG4zznxGMjA1sxDioTRbdESoOsm9hKM5Wke/Na1rmlCRruLXspp6465d9rXiG
	 MaO1e8ahmv7wSQC9KDJwWp2ChNkq8nApMrKgs7W4RkYxJI9/WTU8/a6VugsJLTLiOBPbj
	 XaNmZFUvP/IaPgA8wEcpWKJ96tSVn7ZIqyFmltQrVXB8lgNMkOF8JVcf4Y9GQcfAbXuoC
	 qy1bqUno18EC8IPMRmyxkdbypQyeo7fnz5Tmrt8A8fl5xob9yIzGW4brEChgMjZ8VlNJn
	 1oOJqCkcBHvZaaHMT8Mde3o0mVcMHii9cX4sLwoEQxrU3YOzxUyxsDclsLX7Bgyvqcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bygOZ7qa;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FD1606A337
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 02:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19FD1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bygOZ7qa
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f721f49a7eso2104815ad.1
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 18:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906867; x=1798511667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=966z5AgaxYBOiReioA/YVh+TkpCX6NCEM69ZRzHUXBc=;
        b=bygOZ7qajPEIs/UFtaA2LrRwyw0dMGmgde4KsXjWdAIaOshJepaXKQfTihGwZ3dVmm
         2u85u3m5xpI4Gibe/oWkIBxSRBinPLsZ9QJdJWGGE+PL4Vlug2U0UDtBD486DTrUzC1E
         6c/KQwsLTmzJ/EC4P+ssgW06mSa+v0lhRKTKrsyhJie7MH/C8zqMNggxHbzRhuerDbZL
         a0Ngc+C3i/fYzqURWy8gnjmCclVJbCoRjTjULjKNmm0KszINavLsBjXRSFcq6I7AAzWn
         xQt94/CCueKjH5y2jMSXfGe8T3iB0l+N+LhwUmpwMgyN1ckRcn/fNpuFd9E60na+dpLQ
         XXFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906867; x=1798511667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=966z5AgaxYBOiReioA/YVh+TkpCX6NCEM69ZRzHUXBc=;
        b=JXrpu1p7hbA99U8DiUYghnBtmkjQa/IIlXHHyYr051gGcCM4aaletscAo6NHJgpb70
         ycbloEDHKGti8XpVxAcni/Nkqnfrxe237jIh0rgWJBJY+3boOeWrHpsuXZtPVztgfiEP
         bKzBH5QJMXDOsGnmd6HgvJPfHk7Dz+c7LYQ0zb8lKwpwU/dV634wB9lx1jkh8BNXPrY8
         DU20rYGpwRDGfzFtf9tYU+rIQzDIRdlSNhR8v2q4/pxhUPhGLM2HKd8xmrAv4DwjhbJc
         N9Dtlkq5i866R27Cs7H1uHQNmjKwIJM3sd+dcFZZFbFLnZq+V4Nwe9xb3E4wJjNHtbyJ
         WEyA==
X-Forwarded-Encrypted: i=1; AL+hErGM0ZqX66C4kf8+9plIcpXKO9xFnTaYzQzH3ue36zf3DmBMPX1VRPEfWtXClZnE6NfpGROPnlwGyMDm@vger.kernel.org
X-Gm-Message-State: AB4q+uGJaxgGJAFmSNCRTPUyjhC7uAbak0Uyx0m0E4aKVCnhxyTWX3tP
	kPIRo0LLtuKvuBux6VK74AGMIAIWPl4JIRClhtCQ3kjnmeOIvG/emfQd
X-Gm-Gg: AZFdTZfwuxwS5FXHZK3J1awAZpL2bxjCNqWTjx6ptp75QqazUqe2Yq4yEosZ9ZUxnOX
	jSa/JDrwU57ZdeUhniZkEEzgMhZJCo1/pNwGbT00vZvX/VcV71ds/K/v9TY8DAXERUhVwTlNISh
	hpxWKE4WoAAj7IDMI8IP7NvpsbO4d2dEmggHiehh0UB5RPAE1O+e/F87x0vV4PB4H59ympRuS+I
	qUyP4xg2CVtylMLbUhui1HxQjPyscisGGw+QzC1v4sn1GqeMPG2OQHt5fIixnbYcYTSTKb/+eYh
	6fLfqwpxKDUEhXDYX9/HzWiuEtPNCE1yT3yPu6RVQ6Rm94pbBD91rT+cDOdqHqLRXpFZK9H35Ih
	Oyj1ctpsWGQKBAsdXo2KPw3mCXLx91moaUL8JqNEM04tEcVBrooKNYBgWLkkKg4W1bK2p4OLD7D
	kUgVCRNYGd/ixtSl8jZORWx9XQQTHEc+L2x3xsQl0MlmtA2gXYVQiWp5SBx9YbG0bslSlVuFE/s
	gX5QrteXMGbNCK71/DCZg64H81x/NWVheM96PUhgrHOfZaQ7sIlCD4lCmjuSyl+RovMJivC3GZp
	Z9MJCTYH4+oyIv1CzHvdSlpWQiDLVIgMCxYEMbzZQmzv3yIvc0tB/Lr+iuTm10pDaiLVYasu/TC
	eOKfs/wOtHpWTELRyl/eXKkPqOZ4FKrsTrjT/P1GdRqHp6H2TFDZ5k70OQPukldXKLSlfLocUdt
	hA
X-Received: by 2002:a17:903:234e:b0:2f3:fc8e:25ba with SMTP id d9443c01a7336-2f7723f3afemr4143505ad.71.1797906867421;
        Mon, 21 Dec 2026 18:34:27 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50dc98sm56246305ad.42.2026.12.21.18.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:34:27 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 1/1] ksmbd: restrict POSIX mode ACEs to actual POSIX open contexts
Date: Tue, 22 Dec 2026 11:34:09 +0900
Message-ID: <20261222023409.496-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222023409.496-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222023409.496-1-sid753855@gmail.com>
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

smb2_create_sd_buffer() unconditionally passes posix_open=true to
set_info_sec(), which allows any authenticated SMB2 client to set
SUID/SGID/sticky bits on newly created files via the SD_BUFFER create
context, even without negotiating POSIX extensions.

When posix_open is true, set_info_sec() applies the full 07777 mask
(including S_ISUID/S_ISGID/S_ISVTX) from NFS mode ACEs.  This should
only be allowed when POSIX extensions are genuinely active.

Thread the actual posix_ctxt from the POSIX extensions negotiation
through smb2_create_sd_buffer() to set_info_sec(), so the 07777 mask
is used only when the client has negotiated POSIX extensions.

For creates (type_check path), when a non-POSIX request carries NFS
mode ACEs, clear cf_posix_mode and mask the mode to 0777 instead of
returning -EOPNOTSUPP.  Returning an error after the inode has already
been created would leave an orphaned file with default permissions.
The SET_INFO path (type_check=false) keeps the existing -EOPNOTSUPP
behavior because it was an intentional guard from cb19d0ef4513.

Tested on ksmbd-for-next at kernel.org
(commit 14be9d75aaad ("ksmbd: do not overwrite a delivered ipc response")).

Cc: stable@vger.kernel.org
Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smb2pdu.c | 7 ++++---
 fs/smb/server/smbacl.c  | 8 ++++++--
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955cc29..9a3f673200c 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -4128,7 +4128,8 @@ static int smb2_creat(struct ksmbd_work *work,
 
 static int smb2_create_sd_buffer(struct ksmbd_work *work,
 				 struct smb2_create_req *req,
-				 const struct path *path)
+				 const struct path *path,
+				 bool posix_open)
 {
 	struct create_context *context;
 	struct smb_ntsd *pntsd;
@@ -4148,7 +4149,7 @@ static int smb2_create_sd_buffer(struct ksmbd_work *work,
 	/* parse_sec_desc() refuses a length shorter than the SD header */
 	pntsd = smb2_context_data(context);
 	return set_info_sec(work->conn, work->tcon, path, pntsd,
-			    le32_to_cpu(context->DataLength), true, true, true);
+			    le32_to_cpu(context->DataLength), true, posix_open, true);
 }
 
 static int ksmbd_acls_fattr(struct smb_fattr *fattr,
@@ -5480,7 +5481,7 @@ int smb2_open(struct ksmbd_work *work)
 		if (posix_acl_rc)
 			ksmbd_debug(SMB, "inherit posix acl failed : %d\n", posix_acl_rc);
 
-		rc = smb2_create_sd_buffer(work, req, &path);
+		rc = smb2_create_sd_buffer(work, req, &path, posix_ctxt);
 		if (rc && rc != -ENOENT)
 			goto err_out;
 
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c5e66..47ba692d31e 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1486,8 +1486,12 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		fattr.cf_mode = inode->i_mode;
 	}
 	if (fattr.cf_posix_mode && !posix_open) {
-		rc = -EOPNOTSUPP;
-		goto out;
+		if (!type_check) {
+			rc = -EOPNOTSUPP;
+			goto out;
+		}
+		fattr.cf_posix_mode = false;
+		fattr.cf_mode &= 0777;
 	}
 
 	/*
-- 
2.53.0

