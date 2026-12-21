Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830199;
	b=TdenoRkiFXRvb3YAjgU+sM5YpWtLvWKio6cwhGk4DIgAYtspUWvkGRDGxaxnRaEgMWnt
	 OChozX8+cnhpHNwJOHmXq02TncD1SzU6PF+G9azpcbCJKVGGM8t0yekZsg3o1+pBVfGw9
	 KfqVSLfxU4xcTSIndIx89qODZIoniPrMlBW1gxXg4kJMAxE1oQ5JKgyLCABYpQ7aqDF12
	 DuQF7lhw1DJKWdTR44ptMBTLpuu4xTBcsAk769svawaix5cLSewY9yoroFrVYBbo/zqRt
	 qDPbBKqIuMCHcwqGVr0SAx0J/7AueyLAGC57yR7fkKoKpYmvnaAcWPUrbiDoJ77zbHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PT0EDuGVuvMv1n+YxFMajfX3RP1vJzABCcmVkwrkinM=;
	b=VcBF8K2MaP6aFnPfmvjYN4ozqJLkkaoD8V7Doa0HFQu7a//wZYRN8sI3CwKWezE/iCTl
	 2cfRsNY43ns2fwPaU+JB+/UUKDM9A1cPVfr0j5xpOxiuosDBxICe7eQcQ8e/o3EYF2+z0
	 d9IhBcq+lP1LM4MDL7OGF7yWYwWBQZe5LHINyBAe2ECYO2iS4WJvxL7s7+VHAWfG675EN
	 5OzxCzfYY6Of8WsSmAbjsjNuAxn/QsxqOvfRz9vC/eaHz69yDsr1hjRZNV5iqcIILxks8
	 jAvbqqJfJ5MYXAeBSrnKLMDr4uhFcJoJhFNOoA5tfSCySKzkZb9+/W652/K314oywaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XBny/R8F";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CF0606A336
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 05:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85CF0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBny/R8F
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f743644693so1934195ad.3
        for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 21:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797830199; x=1798434999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PT0EDuGVuvMv1n+YxFMajfX3RP1vJzABCcmVkwrkinM=;
        b=XBny/R8FRXrqAquBg0cXNakdiAHTaBblWTPKjP545FPqIyrACoKWJvl3B7DdtjTP3G
         BkGTnFydCnCeDI1XYjEZw+6t6GYK9zWVCyYYHYZ9Gn4AkpKBqxBc+EfdZdnEbH26AESq
         d+SytZ1YWY+NOkzFNvV7wrw6plGA/+PEf6ChgTworSsXktbq6sDeVu/qGi/eEGL4K58b
         iLe7MoVD1Byvwm0plE8QmnQB1crtXLzYwfkcDprvwg9+pTLfEqhU7wvVR2hyp+HVoVyT
         7CdnvzLTxrSsheu7/wGtYux3HlOdGXzaDytLSRnRZsE+nzXK/1HOI/hPf0yY4886/8ak
         Fm4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830199; x=1798434999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PT0EDuGVuvMv1n+YxFMajfX3RP1vJzABCcmVkwrkinM=;
        b=q+dULdyXoL6xj/aZtYi98bUelLWsL5+UVL9w9+FeDu4wTYphSLojacL9OSkfISl4bo
         GPMZuB8ldFy2hlhp0Rv6Erh+EIOpQkk9jAqpfssBFql0pRZFYZepaIxikVfz1Eq47iLn
         0Qivd92+TVCfYeLzCZ0KN++uiZlRDWcpGtw/Yngz6alLhNDN0HiNp2xfI7lONs5btvpD
         9uUHe77Hs/plcBAHBRxmSEbVGNFFSfoLCCnXUybXFVW142MmGrzp59pNeUexhv7Xdx4L
         D/szVWpC0g6q+pUG0RYhA92Ub1EcMvBB4WX6jBWAQwFvVptusft/LgLqkmsdLeg9KlVT
         nJ/w==
X-Forwarded-Encrypted: i=1; AL+hErFzUkY/b6Jod8GGePYslsUsx5tHkB1Bw+50U4bldzq38Z61pM/SrOyt5QiUi0XOVsc6k72Gr4/gFvSJ@vger.kernel.org
X-Gm-Message-State: AB4q+uG1TZUO59dg9k2mfEGalSWHlPn2rcSnpHJWSg2Udcl64SI2lIx4
	gY0JwNt415QAAqVx+Po+YktvuRMdl1Xs+9GKQmY+mFtK41Y3E0l+705B
X-Gm-Gg: AZFdTZdd0RNqixMPfMBDl3pyOz3WsX35jfZdA7aVkRrrkvUP7fecFOWINpELHYZa8+N
	yguHMtUNdrCNdMnu/KYrFFf8I4yOY7UPUE120gWJ0opnOYTTwTv1Ybd9sMZIqB6WaWgpINpdOND
	x3+CFWY833JoyKjLGWm/WFfFY7o82OoQ4UTEnSaqxCFEl62Gl6yhR5pUQBTMGP7Buibe7j/3XDv
	zUNBQ4Zv0URZU5D1U1XKeEtcLBd+VEiChA/jomdv56TdqdmjXcej3CNS/cUEy+SFZmQkocXIwzS
	CsZLwB1NBJmDeXZiiOqlW6WE34piA0SrIZn7aJp/xek5ZJeHh0cBfMiHNZNB5Nx4LwPgkkb+wDx
	5Ya6roUO6NUReZAXFrUSwSVaOTiDV9gHcl/2EOyXJXW6beRTIe0kwV2fe9nCsbMaslMz5rMz84G
	l8Z72SEFvz1SypS4k5nF5Q07kMcUQTkt5Py/pztq4xsEBZk91CZwKgmy2hs44tw76V9cZiF2nTy
	79ab16zvZf4KLlc5K3JswYLsLGUwO8Kt7vgswrhGyopgwE24OcRDI4lz7eo8o6DWJHJATr62Be7
	OOXmNi1sSpmdLbE8i23R5ZV+H2CkVCZrQ4QVKh/NowylqIEFgg0JbgM9pu9kGQ5Jep2tfXCDbnR
	E2OuNpFla8lGFlEtnZqwLWtY4yYa3LIGEK7hd1hi5kVqGXdKcys9wAeQ=
X-Received: by 2002:a17:902:ccce:b0:2f0:99b0:c5f1 with SMTP id d9443c01a7336-2f58cccdd51mr43604835ad.47.1797830198731;
        Sun, 20 Dec 2026 21:16:38 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19dbbfsm35830755ad.3.2026.12.20.21.16.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:16:38 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/1] ksmbd: restrict POSIX mode ACEs to actual POSIX open contexts
Date: Mon, 21 Dec 2026 14:14:09 +0900
Message-ID: <20261221051409.1009-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221051409.1009-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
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
(including S_ISUID/S_ISGID/S_ISVTX) from NFS mode ACEs. This should
only be allowed when POSIX extensions are genuinely active.

Plumb the actual posix_ctxt from the POSIX extensions negotiation
through smb2_create_file_acl() and smb2_create_sd_buffer() to
set_info_sec(), so the 07777 mask is used only when the client has
negotiated POSIX extensions.

Cc: stable@vger.kernel.org
Fixes: 818336c6e ("ksmbd: apply POSIX mode ACEs in security updates")
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smb2pdu.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index bf1f7ff1f..5d8fd3884 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3634,7 +3634,8 @@ static int smb2_creat(struct ksmbd_work *work,
 
 static int smb2_create_sd_buffer(struct ksmbd_work *work,
 				 struct smb2_create_req *req,
-				 const struct path *path)
+				 const struct path *path,
+				 bool posix_open)
 {
 	struct create_context *context;
 	struct create_sd_buf_req *sd_buf;
@@ -3658,7 +3659,7 @@ static int smb2_create_sd_buffer(struct ksmbd_work *work,
 		return -EINVAL;
 	return set_info_sec(work->conn, work->tcon, path, &sd_buf->ntsd,
 			    le32_to_cpu(sd_buf->ccontext.DataLength), true, false,
-			    true, true);
+			    posix_open, true);
 }
 
 static int ksmbd_acls_fattr(struct smb_fattr *fattr,
@@ -4664,7 +4665,8 @@ static int smb2_init_open_file(struct ksmbd_work *work,
 
 static int smb2_create_file_acl(struct ksmbd_work *work,
 				struct smb2_create_req *req,
-				const struct path *path)
+				const struct path *path,
+				bool posix_open)
 {
 	struct ksmbd_conn *conn = work->conn;
 	struct ksmbd_session *sess = work->sess;
@@ -4678,7 +4680,7 @@ static int smb2_create_file_acl(struct ksmbd_work *work,
 	if (posix_acl_rc)
 		ksmbd_debug(SMB, "inherit posix acl failed : %d\n", posix_acl_rc);
 
-	rc = smb2_create_sd_buffer(work, req, path);
+	rc = smb2_create_sd_buffer(work, req, path, posix_open);
 	if (rc && rc != -ENOENT)
 		return rc;
 
@@ -5598,7 +5600,7 @@ int smb2_open(struct ksmbd_work *work)
 		goto err_out;
 
 	if (created) {
-		rc = smb2_create_file_acl(work, req, &path);
+		rc = smb2_create_file_acl(work, req, &path, ctx.posix_ctxt);
 		if (rc)
 			goto err_out;
 	}
-- 
2.53.0

