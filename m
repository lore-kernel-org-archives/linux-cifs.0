Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782375;
	b=OlG9QaU+tURJh29lz14Y37QyMbQfnlNVKq1C+SVDHCDmPsprmnXFOcodmfEMgJVjlCe0
	 JXygEIFSavruqKHoLMZwVHOgkumcYB5ANdXvDuU43ya1qiOGRZUDH2hp6uzhjFGoRUuca
	 Cyk4AuXA6h9ANSGTMvs6lZtYkRIETS0qjBiUkJ+XP00COUHJaiVJfjFnfqjnrgLkGCpyT
	 /Ayvvi3Gtm3iuS9xa6+PRRClBhn7+Q45lHkvtB5FYMQ+SwLOKhWiPq0AROkUoPyUk4qeE
	 FglP4hxquytKXT5MR74ULRiKOVR8mT6FDwxChLgcZ+V3o8d0Os3ep6OjmYTORcsYW9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/4NUW9pCEnEN2dcon2h9v6yjz6KHQyYgs78RC6mVOwY=;
	b=wHjlMlbQYfn95g0Yqbd7ZSAuauZGF8c+InOXlJoltJw+zViPF2a7tgJtmjxcIJVeyPuL
	 XglevcfHNQdgLsVMSGEL/+RcngIlnrTZRUQeUlEk/fDa8AyQ7didrdYiEMWN0ZPMY6uzh
	 osYKGH9JkG9tHMau8GENuS8MPZag0pzoOUAb4EusDmK8TlhyhkVUyv0WcUVmPD09XsO64
	 f4dOGd8qYVMHEuA5r/HdOGjJnYOYu5XugzdJc4ksgjavI9ZnwQtE2MrMPmajgLFRTDV2X
	 S8eVMqIrlX88zZqNkL291DQhGmzgKl8MGjgjXu5LO65B3B7XseD1lnnTnBzqrjYkjYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0aNsqS51;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFD1606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 02:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FFD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0aNsqS51
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso2963045ad.1
        for <linux-cifs@vger.kernel.org>; Tue, 08 Dec 2026 18:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782375; x=1797387175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4NUW9pCEnEN2dcon2h9v6yjz6KHQyYgs78RC6mVOwY=;
        b=0aNsqS51T29EKtmi4+JVb6AbBsVpluwbksOl0lymObiE6otH2c3CfJfQ3he02nD5JP
         zc0CI3zMwSlXr6UeUVIKAn946zlFdC28BhS2S1aj5SfTehYyUTz+BTquc9wUa7txQQbV
         pYen+ZCEumD92aFpNH9IP2nSgmMGN3FBbp4pfECpjeZvMGhdXPdE0rTt3pLXfJOg1xwS
         hn4Cqi8Ki03BLqtJqOTkjzj6tDJX1MZXDxpNaTCrPFuueubwoW7uWCbs3/9OvxxAitL+
         /rk3vCFUVMeNoFPMmVxD2PsYkK/O+fy2a9TEeCSgtJ7Jfi+M3JFE5DtRW9+bCMBXxfO5
         Ogcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782375; x=1797387175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/4NUW9pCEnEN2dcon2h9v6yjz6KHQyYgs78RC6mVOwY=;
        b=CwwyC9cLc4qpAiYB796IxvITCQQKH2HqxGi34wB/4xXbImd55NiiNUMX5svm569WFu
         1kwKKuZ8RABRdtYWuR8Z81XSKcjCnkw8FbhErqZlT4fHpj6HuZ6J2sQihsy259a4Hqk4
         1v7/Ou5f6UBlYdQoAaNxwNKBn/fIUctd6aQ8eXmKfWPubEvyUpomfK0M356ZLHHkn6lK
         SDvX62wYlN45VnzQKX/arXF7NL+XvY8KgUhe4Z83Q/LRRSfzoXSwye3poE4F27o+ZJNy
         6G6oBAmKPaXKI3XDjLjWQ9rSzbMNyMEEGEnyxJ31IfFr5ZA7ch6aIdy8Uws0wXZujEld
         MfcA==
X-Forwarded-Encrypted: i=1; AL+hErEkE6xgGV6Yhs+4aU4/88jTVwqIrkvcqLvbhwJuYzYXlxWFg9oqJEWE9yFC8EEvOtpEbsNyW+SH6ZKS@vger.kernel.org
X-Gm-Message-State: APuU4Z/W69165trDdV2kYTBn6gVh65T4X9R3gY7hFHFIkNG4TuwMip96
	yrHDB68wMVGTokZZoUNTDRLahmZSWqI1fTpa4nTeuS4iQOXmr0I8nQ+1
X-Gm-Gg: AZFdTZfDQu0Gs/b+ASzzeo+zp1RUashpSDAwxY9f597S/Dn6lWLt17EJsERv0Gm2fSq
	mIW/ajFJrRhOwYSFf4bEaK1pnxL6JdT/RHAQqUI76ZNFkwuAtBm4u0qJ32vPminhPV3vzbBinrK
	+8PV6ZrW33pWJs7lljt7gggKUrNHD8Phlapg5PWKXvotPROm6mg2I7xq+Yo/45kgvChucq41bPi
	s90ROgatqxKnudAq7rrWj0SLe//pelJTFy8ddWnijMYM1C0E8QYVJ4gYdqxEdc+U7caIYdyyDb0
	SIBh0KkBZGSId3mZH3Z8+P6tZz+H0plAyZ2uNPxbrW5lAzs1pKqchutdtFIplJp2+/kIVxRBtQy
	YScRJN7K9lzp9hWkaT3zZBGaESRdB0wdU4wp+FSVVd0p2HJS8k35yubeBNGpPnrSLsDySdoEJUm
	zIqu+huFajGKFzcvmWqJK3LUkRkXrPqsMiTfz9d7YrM9yGDd81JNknnc36dgzmfNBhyi1uYrC8x
	JO5o7zy2yN+y6y4zV4xksBMyVCQKfykgsBv1wd140HxQDjFK+bkFfX0KOnOVIkqwlKytfackOY0
	6hLWCxRw/j2qidB8m48Rw/yekb9mMnD6UQC0F7s=
X-Received: by 2002:a05:6a21:8217:b0:3e2:13d6:812c with SMTP id adf61e73a8af0-41c5b2df6a2mr1701764637.32.1796782374792;
        Tue, 08 Dec 2026 18:12:54 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.72])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174719609sm436646a12.16.2026.12.08.18.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:12:54 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH 2/4] ksmbd: deny SMB2.0/2.1 sessions when encryption is mandatory
Date: Wed,  9 Dec 2026 10:12:30 +0800
Message-ID: <20261209021232.197402-3-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209021232.197402-1-nanx95726@gmail.com>
References: <20261209021232.197402-1-nanx95726@gmail.com>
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
encrypt are denied access.  SMB2.0/2.1 have no transform header and no
cipher, so smb3_encryption_negotiated() is false and the session setup
path let them authenticate and use non-encrypted shares in cleartext.

Reject such dialects at session setup when the global encryption
requirement is set.  SMB3 clients that did not negotiate a cipher are
already handled by the per-request enc_required check added for the
session protection fix.

Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/smb2pdu.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index f9c242caf..6a2bd76b6 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2691,6 +2691,17 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	rsp->SecurityBufferLength = 0;
 
 	ksmbd_conn_lock(conn);
+	/*
+	 * SMB2.0/2.1 has no transform header, so a session over it can
+	 * never satisfy mandatory encryption.  Deny it instead of letting
+	 * it run in cleartext (ksmbd.conf: "clients that do not support
+	 * encryption will be denied access").
+	 */
+	if ((server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) &&
+	    conn->dialect < SMB30_PROT_ID) {
+		rc = -EKEYREJECTED;
+		goto out_err;
+	}
 	if (!req->hdr.SessionId) {
 		/* Bound abandoned SessionId-zero authentication exchanges. */
 		if (ksmbd_too_many_session_setups(conn)) {
-- 
2.56.1

