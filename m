Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904786;
	b=d4Pgo/p/b0jmVVK8v33ZekfUE2a+EUbPTlRZHNfeZV5EtPjLQQ42lRIdziRD9sQEeTG5
	 gHqp6Oy0gF/DMkXZulFQ9V5jVSMsWwUawn4xIzQt8yPltViAvjgYpKnUZmOvApVvylgvd
	 N1xQZxLyrjL7BZ7uYY3UPci8sbxD6vrggkB6hzqtOBaE0l58fLKu8mRNCzTMwum8uI5D2
	 aXf10rKqFs4u3VzfMDbqKl+B/gg10rYKJ7E255PtUmGss8xuMew+k15hkK6lKd8SbsWqX
	 JT42R+VN0NE3PQpcxzrt+b1WnmHcq2HaruheO+RF4uXbjo2ImZTqpY/0V5eMnYHOU1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c14TB1RodaggU8eOa9+oP3+A5RdcK7FsWeGyZXHqWcY=;
	b=IE3PL7G/TjmeiVZKRiDtAKBo5z+UU1F2J93CBoLUpdLxadpkoQN4U0xxxb6EtCFd6pWF
	 JI0LLR5YxDT8v66s3nrMKcW7+8lu8fkS5NSEewhDEBOxXZ2UzLI+VnPXztCRMYwshyCrX
	 7+qnaMb7ubIxw1V4VScfHKia/NPra6aWNvbXLOnhxRrGyheXnaHI0pY3waFUST5aIju0T
	 RSJ/fI3C0lCVPVCTLfIDeXOlxdrbEG27dc/IhZ/CEg+xgn+wRdRaueTyDRmt+X65XcjJr
	 nxB+lL4Qbd8Wco8Zq3MlY2VHeINnUhTD+OY5iccmazVOpt6yTvbdgytwKlGKeSuUBDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTivFNey;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3CE606A333
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 01:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C3CE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTivFNey
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce41378f809so213709a12.1
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 17:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904786; x=1798509586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c14TB1RodaggU8eOa9+oP3+A5RdcK7FsWeGyZXHqWcY=;
        b=lTivFNeygEH27dcZxAJeB2DwwQlV62JKHNKR+77D5n4n4VcJQjBviNf+e+1oPJwdJT
         qzJRNWV/5LhNQIYLDgAUqYAomfcFxDXa53Kwf08iEPg3BuxLudNMyw+QOhxll36NxNg2
         iCFZUakWtAXydRewDKhJeMeLS2oz9fnNyEkCvLLcD+Wa6Tv2OnD4Ij6Agp0GOrTf8iOl
         WFKgFA0lOb8rz+HAoRDZ64hvRKsSMuUBWmZQ5RqZm4EJuCWXZzyQCwOO3u8c/Szbrxoi
         H4OYGTpYHz9yq25azk4ssBEa0cTBKMAIZEE+gr++OFAYbHUgQqmI4YTr9D95FN4vi5FC
         MwTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904786; x=1798509586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c14TB1RodaggU8eOa9+oP3+A5RdcK7FsWeGyZXHqWcY=;
        b=zXg+eWtnPjG8fKNvESCO2vdQy3USfZFyYVigIJjuiTg9XSneF1MWbfF0NcBw3HcL7W
         DosDlwMDwGChT8jBygEWtTFqHmpjSiNpXz6gA5HBYwjLqr+7owUePqh7fWEiqwOzeDZ7
         5B4TwD2KJ1Oy3Xo2ZKkwYFHbX9AK3d1b1BNPtAjwmU+BCZiSR2qL5RsCt7QkxnHgSW21
         y6kki3zYeVi7lx/kDGHYZcdoUAsyo87KvE9xEDX7Ex2V/eqVGv/OoW/NbOkAE+OICxyP
         v8kZgThRx01pNrWAGbKnve/kBH3ZNRoleB3gV+nmCbfnizn9yY/rO78V/1npWSzjFKpV
         TGag==
X-Forwarded-Encrypted: i=1; AL+hErEXwtUjjPfSnN7PSQSxuIrIotN5dbofg0TOq7ovQNpEgIBaNpoQf4pgRe4N+KJbrWiOjNoNgbL/1biT@vger.kernel.org
X-Gm-Message-State: AB4q+uHGV2QJyCx47Djcy7b6Y3+8qpBbV7WhTqr6bQvPwbAkdU20eRHi
	osPAXo/GJOM6rtEQjSr6JiQwSYoR9FGbIDV43hVfCnN+GZEBlZcVUDj8
X-Gm-Gg: AZFdTZfQDhVbrZmmF6Bl4Ifs+5WjlDCjq1uAJ4gl9nfLBiPtIXPSAkiymJpkx3DMFs2
	GVd0dvKapzSZozzgvw3E7bTgF48toWrNUD1FrLvNDpoPGoiavoTBdTdqoU3E+aXPzVlMgZbuNyH
	/bKQHjf7PXBGFaXFSBNCQhT722aJ1CUnZ9MG/QF22Ju9I9EbwxianyNl18RHRzODklbtYuBe9Om
	5txkFo9D9MEsn6P6gf9ze2C35xFkOJ5OqUZmZVELnMEVyuD0PZjQrCIK3dltlXoabSiBW5CyiJ8
	SJ5wihif9XYRrIKIYP939IQJXjD4esHQJmtQUVf5O4aI87mUgppWlP+byd/eRG8rC6EIyrOOMH1
	z0mapQDFDXiD9VViGigX9yygMnO8EuevwRjlof8bTleX9XNVT536+CdnzAyRurlgwg+6ceWgqgo
	1/t+as3gbcDhrTfQc/0QmFelfMzi2aRmYIz8MXYSol084HqQTo/sFQtvIimT3iZRJ5GqryYeJYb
	UC31Jw+BzTOYNAY8GXSLKH7QjtgNbyKfPm/L1wD3z5lWsbCfbHsMGzYukuKz/MC52TglQFqudX8
	7nricHtg80UuS+PC/vBoCgDgatrOGIGEyLkXFhxMO3vECoE29JEsEkQcfh2blNRncCqzaJC+CgZ
	Dipr908YVaJDbGtzTbmAPV2xXGxLAsJWf34coqSBcqJXmSo+XuQqANlQ=
X-Received: by 2002:a05:6a20:e293:b0:41b:ec83:f423 with SMTP id adf61e73a8af0-430df6d0f3amr566294637.37.1797904785512;
        Mon, 21 Dec 2026 17:59:45 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm7205245a12.21.2026.12.21.17.59.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:59:45 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/1] ksmbd: restrict POSIX mode ACEs to actual POSIX open contexts
Date: Tue, 22 Dec 2026 10:59:09 +0900
Message-ID: <20261222015909.1215-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222015909.1215-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222015909.1215-1-sid753855@gmail.com>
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

Thread the actual posix_ctxt from the POSIX extensions negotiation
through smb2_create_sd_buffer() to set_info_sec(), so the 07777 mask
is used only when the client has negotiated POSIX extensions.

Tested on ksmbd-for-next at kernel.org
(commit 14be9d75aaad ("ksmbd: do not overwrite a delivered ipc response")).

Cc: stable@vger.kernel.org
Fixes: 818336c6eff7 ("ksmbd: apply POSIX mode ACEs in security updates")
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smb2pdu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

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
 
-- 
2.53.0

