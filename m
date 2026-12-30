Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609402;
	b=RPP25YAdJMIJJVEkvcrOnDydT205glvkQDwe15XNpTbeO4cVFm31iP8UVT0zNUrIH5Jx
	 ifkcEp+cDtS6aUkwULvq+JCM3E61OldPwzAtS9FuNKtzuVbkfFOvYJ0mMgogdAShIvCJX
	 q5ld4abhPYXLCdf/UD1HI/qVuugak5ZfsuHbK9CXl2V6e4hB4j3cagx6JLDAYyxyC8sSp
	 XwTzReNHCVN7KqmuxoXWlgdYNByRk+UyFkLyWNb+Lk2l586IWAjcKOv/viVCqfiVbTgMa
	 05ACkAfygOLW+K6aI/zJCCLe0UUpjJI0UoNobdxHew7pPkys4NORM3+ySBsEha8GD4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HG5cxcaLugygqI7sBTgfSitZD+nTcLW+NmrntE+T4Qk=;
	b=VLW7W78Gek/4WsyoVq0JcKuJsf6q58EfOd11kFqE80RfQIofRcuB+ldneFFEPH61t7h1
	 PoBv7Y5lXq2Z8IzOXtc4ddns63TnPo9UmVLGsDHBoR6QZHDzmg9z26ouMAJyvEq+PwcSE
	 X87hv1IDeazA9gW4Rag5Lf2wYedOljYA/ULmNWAEYXBTJ+WJd5CK6Y1BadgvOKlfdugxA
	 FHZOvtjVTT8CXBT5qjtTi0Xq5gN/3d1WRSx3BS0kM5TMky07UJBaPA+J9ZmDxhrMcJYVb
	 AgNuiyvGFXbBVl+Ihr6gceem1pFQt+xD/k2sjc2zW8hNn2oI9zAG6jHCvejR2xnxx9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFtCXQEu;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AE1606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 05:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1AE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFtCXQEu
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f7779e325dso16501185ad.0
        for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 21:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798609401; x=1799214201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HG5cxcaLugygqI7sBTgfSitZD+nTcLW+NmrntE+T4Qk=;
        b=wFtCXQEus9oGp2k0J1vxBSdHz2gQMh0zvxCSh/WnqwBomhgI3YrOhQhXcLmg5V5iG8
         nHKIj26tdvkAOq8YP64b9CzQNQ0PpmXaRJIIuu2Q6nJBQW4pq255Ll0F4vImZCVieV53
         QKJzhjCk4VUJkDu77krLxXlBxHP/RmQtBM5CpwWDAjZdMt7gzK77PsnB/bA0lREiZdnS
         5UBbxLXfioUPTtLUjtGiUwYEZvjur1OuvLXC+9FlqyLbUVktJ1KbARjCSUVXqm0W08UV
         Nh9pAI7HGoEJOT4chlAOEjgplsXTXcFMu7NnseGQgWq7rLP89BRk8988OqvU5nazRhbM
         uBfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798609401; x=1799214201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HG5cxcaLugygqI7sBTgfSitZD+nTcLW+NmrntE+T4Qk=;
        b=nZYwGs1f3GWL4WVdWv2N3CoXJRMQ9KwUeBQ3dDEq2+YHLOpT3SCuOFKM/SHyHaQs6n
         +7AexpPo0qwJMSgnWVfImIW8sBq1mDTmAyayCaz0zIcnQrHQyqkI7wdDLvjk0uYCB8WN
         0raMH+h+kcGqpa8UFPXdiPdsHbVoaSPpoGnvhhcJYVd5lk3vMg+DfJHMAmZxcQaXSJYW
         OAlRXXBk0rtj15ZHrarF6mvB87EJqXiDxlk19tbz29szis+AFcKiBP0f7qU1uzkz31kG
         PB3+4m7PRJ7LJgwYh7y7/z/5Q3/2doccOe2w0/oLiF/TOG0svNiRNcobX64YUbFLBGp4
         KdHA==
X-Forwarded-Encrypted: i=1; AL+hErFaWOD9hHxm8P7jAVr6D6Z6dyvkbc6JkF+h6kFvechp17gMFS4Vrlijm5S/kiitSapvLZfxbgjPMl+E@vger.kernel.org
X-Gm-Message-State: AB4q+uHqL0gvNvZDp8Jnt7CzeppoL0i5AKkjPb9qtpOu1wJqCaDbO25k
	lMJ1t5fMh0fsjWhExTToMUtZ+McsU4XDO1qnFFXDoFrC1SJHfUffpMDj
X-Gm-Gg: AZFdTZdfQD44D9mYrWaNU5XHitUSKVB2Ww9iXRecBCTOtMF14BbWjS9nOeWNRQema4u
	6fxg+QquoTPoqsIinsFBNcXA4M7sA+CDmK3jAyQ9yKZlVW/HgD9Q9UWGWd194FSgRh3RBxlhpl+
	y3/U5CG1nWtd0YrfA2s0CJF24w8Qceqm/Coa6uHJqaEV1oJtFRMLIQKDKEG2205ohP0mImstOc/
	W247OdCNbTb818N+RaB3p4SI/fkbbhjbUNlXGj9BJ34x66x4ezEmprcchKYFd+lSunVcEFJ2QC/
	aGBjQJW1Q5GpR8npoWC3zdTmVCEvLftkXB/pun4pzbVutRlkLEn3vRlayVitez3rDC50KZMMCpp
	hfxUMp3dNGJB9kav0BZUH4q2HevzuisNsMfPj8dbcL5S61JY/AEDDzEZwYToyABXUxD6gApDwYX
	Xmael2fr76vLjFTCz48gd1YwbHV6hBu+kgAN8E2FwP40iBB4B5BjhChz9ozeRhC4nZfyrKfIBx1
	NxiMwL1mF1IuOoTz2tq8iS6tilcWm3P43bxt8PKxzcGEdyBpVmdhySwkPpfRPZCrHTdLwdFzaYp
	R6/Q1xRJPEWp4DD2BsfsmjBhgifPqKBoj1XiRx0T5YU6GsbiqMpJ/R+QsZmiFQ==
X-Received: by 2002:a17:902:e891:b0:2f7:20be:acc8 with SMTP id d9443c01a7336-2f7722ff46cmr196297175ad.34.1798609401233;
        Tue, 29 Dec 2026 21:43:21 -0800 (PST)
Received: from localhost.localdomain ([111.55.9.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm219151795ad.1.2026.12.29.21.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:43:20 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/4] ksmbd: deny sessions without negotiated encryption when mandatory
Date: Wed, 30 Dec 2026 13:42:58 +0800
Message-ID: <20261230054300.204891-3-nanx95726@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230054300.204891-1-nanx95726@gmail.com>
References: <20261230054300.204891-1-nanx95726@gmail.com>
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

"smb3 encryption = mandatory" promises that clients which cannot
encrypt are denied access.  SMB2.0/2.1 have no transform header, and an
SMB 3.1.1 client can omit SMB2_ENCRYPTION_CAPABILITIES, leaving
conn->cipher_type zero.  In both cases smb3_encryption_negotiated() is
false and the session setup path let the client authenticate and use
non-encrypted shares in cleartext.

For SMB 3.0/3.0.2 the server can set the request capability bit when
mandatory encryption is configured even if the client did not advertise
SMB2_GLOBAL_CAP_ENCRYPTION.  Require the client capability as well so
those clients are rejected instead of being allowed to establish a
session that can only fail later.

Reject such sessions at setup when the global encryption requirement is
set.  This is an additional check; it covers the clients above instead
of relying only on the per-request enc_required check, which is armed
when a cipher was negotiated.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Fixes: 37ba7b005a7a ("ksmbd: set SMB2_SESSION_FLAG_ENCRYPT_DATA when enforcing data encryption for this share")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/smb2pdu.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index e399baf27..c38b6d65a 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1739,10 +1739,13 @@ bool smb3_encryption_negotiated(struct ksmbd_conn *conn)
 
 	/*
 	 * SMB 3.0 and 3.0.2 dialects use the SMB2_GLOBAL_CAP_ENCRYPTION flag.
-	 * SMB 3.1.1 uses the cipher_type field.
+	 * Both sides must have it: init_smb3_0*_server() sets the server
+	 * request bit when mandatory encryption is configured, even if the
+	 * client did not advertise support.  SMB 3.1.1 uses cipher_type.
 	 */
-	return (conn->vals->req_capabilities & SMB2_GLOBAL_CAP_ENCRYPTION) ||
-	    conn->cipher_type;
+	return ((conn->vals->req_capabilities & SMB2_GLOBAL_CAP_ENCRYPTION) &&
+		(conn->cli_cap & SMB2_GLOBAL_CAP_ENCRYPTION)) ||
+	       conn->cipher_type;
 }
 
 static __le32 decode_compress_ctxt(struct ksmbd_conn *conn,
@@ -2726,6 +2729,17 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	rsp->SecurityBufferLength = 0;
 
 	ksmbd_conn_lock(conn);
+	/*
+	 * A client that did not negotiate a usable cipher cannot satisfy
+	 * mandatory encryption.  This covers SMB2.0/2.1 (no transform
+	 * header) and SMB 3.1.1 clients that omitted the encryption
+	 * capabilities context, leaving cipher_type zero.
+	 */
+	if ((server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) &&
+	    !smb3_encryption_negotiated(conn)) {
+		rc = -EKEYREJECTED;
+		goto out_err;
+	}
 	if (!req->hdr.SessionId) {
 		/* Bound abandoned SessionId-zero authentication exchanges. */
 		if (ksmbd_too_many_session_setups(conn)) {
-- 
2.98.0

