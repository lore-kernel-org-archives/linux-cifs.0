Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940103;
	b=dW5IiXAmH2M1vwnX4ZUoW9u+EOmgDREWzB8aoDo3q/QefKkjLRonZ9ZouDBLd8vLL6Jf
	 fjgiOllo9RHjmtv8oH/UP+qzgMi7iYqQ5Bzqnf2Nk7XrUYM0Oavm1uTMemC9SgagSnjwu
	 0sSBBUvnPNlCSz6md6QLzotpuPGS6TzqmvWaUxx4GeN4wzuNq8TSlX4PAegJt9dmVsl0/
	 0AFHSP3Oz5rhgIjGybgGVbypeYhjl+0+kJYyORnVzCLW6XDOzToflZdNPCelENvPc1jV8
	 Wi/LtWsxhxdCtWXt1/s2VlJDPIi5kWyMGTwuvd0WD9fWXG7Q7wTeMpdvGwD1+QtAbaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z4qD2RjjT75El5qH004lO2F7wqIktrYvu62M8rFhRc4=;
	b=saeOBpcsOZC3Ydeoi/JXc6SncnL8RAW5ioWCrTeEC6/5Qi0dcVKyZcR2z1yFgxTPLav5
	 knGlm15emB6KWQq6j6soI8ItCOZzD3le43eY/3oYfgMS8NFPWd3CFtaF/LHORALBqLBrX
	 HwTEyUdPcGPiGkNAY2EC4lfAnLvcECSgn7gRwtIKqVVnkd+DiU48eYhYWVbLMBffVqk7r
	 fIGeF+l6d9FNJhxC1BMBQtgSXuSzi7EWRgARxAgK+UNt5Hwg9Tt5BP8rjAtHFtddWiuqn
	 l1koNJUqltwoJ4ENd5J7pR/7nYF5DT/3QUuC2n0eJ+lJJiYIRH0rTiW74n8nsrXDpgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CHzcdi/W";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A90606A687
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 11:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08A90606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHzcdi/W
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so7519255e9.2
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 03:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940098; x=1798544898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z4qD2RjjT75El5qH004lO2F7wqIktrYvu62M8rFhRc4=;
        b=CHzcdi/WGHw0HfoIL7nNYyaNkvWxm7JcQ1dBsXXSn5k6qy1gZv92Dj9ILGESsH2Sx9
         VzsJAoiKJrQ2WLCu1Aq4rJE5JGZOX2u/qZRWTYR9/Iu82MrYq+LaczEBpdp9IJfM1WoB
         /Hz9ir6zcKnucFaWrhgXkdS0d4pkphDJ3QRwjCQXjX86Wu3V/WX/qpkwerGLwCjXA8of
         D+z3kMMqOKA2/knih6HcsLBA0bEX3G8OkDTICsFoObDJkfeH2mHSxoMk+67L0cq3ZtaT
         IDVjNT4/xkU2huQ/ULkWH97df62DRK57SFrOJF7Jc7eQy1wucvvTP5uo74kmpKSu1XDC
         XtoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940098; x=1798544898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z4qD2RjjT75El5qH004lO2F7wqIktrYvu62M8rFhRc4=;
        b=oK3+N0m7qCnEGaQVMyS3wgsRXlLKpbVvhtc7M2ccWqZRudiJF63yzFs0zVrU1RCbue
         bba9LA8ay3UfWuIiuXcquGaIAEH/0HDvqyx2xof+5j8tpzJX94zeaHfRngDoHX6fVlyW
         ud+LVKvlqN9AsVDh4e9Dvm9KEm6vY6GW4jYjj8JmtAiSU0jf6s9ZofcmpHLf8DO5Yh6a
         r9QiFCoTfkFndB4BxDBLDf7NX5syjfYTjUbTInMKhGyfhQ9tNTAG807jSppo/y4Sbij8
         EDLPP55TUU82Q7S3c60XNT76OoDCDJ9xY0mn8YWhqZvNv7OC37YUqugLMTyEbNgi9wmF
         TOuw==
X-Forwarded-Encrypted: i=1; AL+hErHUolTu5xnN6Wyo9vxuqnmlcuoAFqaOqDtDPNG1KGh/8rhYSNVIuZzRabstbKT9SNVOeuneiIvP6ZG4@vger.kernel.org
X-Gm-Message-State: AB4q+uHYPeYfkBNpyrnfv30alRdRoOjiw3p8CJMwIoaV7qPJyf434RwS
	y0RNIkLqtqHX6/3OzqOtPphgD4HBOaeX+yhlKVKStkLxCuFPBxhIY3iL
X-Gm-Gg: AZFdTZdjlLlk5mLy9B8sBJpN5UJHIrCqBR0KOA3nK5kedcBHOye/RabQtGZexyHNSGo
	9Tp6hUUDv61OaTEwBr0APNKz/nzL2//7sFKWYy3sUJ7wWx943dZRI9zvkVv8A1rlY1rZpfVGqtG
	W0pfzNCnKSk0kEmPdF+CdDPualVoQTzlUVsxMOQ90JqNgLjd2etuVWjLcITUeXJNBX1RSozFZDN
	clfilmHqn1wfD4ltfNED5XF2qvvs9YPzaeOjOfQB2HU5D6t7bO16arz2e9SLB4gFeiySzKVjmLT
	TwkrVvtHS1by4LaUXVT+x1O4Ka0HP9pwdPj4GwE3qAnzAgiQo8Wt5f++sryrb6dsRRllj3C522T
	IcSjKCKzn8C4EjGyz6NHVCymTPhHPKf59rRffoyXSRFGYS4wnW8ZYGEk89XAD/MXsp9SGImpUWw
	am8lam8DcJE9lRLkmtAA2myRS03lqwx49isZW/BL3pH2olTKsOJ006MQUHJQ7iibaAxNeLpbi17
	QwuAvr30VCku+frtlR5LHcWsI70IFeOyj1g+blOQwSYWTNZtJpKb3/4m2MrhQYxycnLTdAFdnLo
	iJwr1MMA23DUkhtTLg612iI6mH8m8Fek2yAtqVH9XL0xeUBHM9+zF2JWEDfyVuoOiEt65jLB0g=
	=
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bdcf8c5864mr30236355e9.33.1797940098242;
        Tue, 22 Dec 2026 03:48:18 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([5.175.156.110])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm183359215e9.5.2026.12.22.03.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:48:17 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH] ksmbd: check the DACL for the access an overwrite needs
Date: Tue, 22 Dec 2026 14:48:08 +0300
Message-ID: <20261222114810.817-1-fleyah33x@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

smb2_open() checks the stored DACL only for the access the client asks
for. FILE_OVERWRITE, FILE_OVERWRITE_IF and FILE_SUPERSEDE also empty the
file, but the disposition is not part of that check. The caller's right
to write is then checked only by vfs_truncate(), which uses the file mode
and POSIX ACL. They can allow writing where the DACL does not.

For example, the DACL can deny a Unix group FILE_WRITE_DATA and then
allow Everyone full access. A member of that group is refused an open
for FILE_WRITE_DATA, but an open for FILE_READ_DATA with FILE_OVERWRITE
succeeds and empties the file.

MS-FSA 2.1.5.1.2 requires FILE_WRITE_DATA for an overwrite, in addition
to the requested access. Check the DACL for that right too, and do not
add it to the returned handle.

MS-FSA requires DELETE for a supersede instead. Checking that would not
help: for an open, smb_check_perm_dacl() adds DELETE for any caller that
an ACE for its own SID, Everyone or Authenticated Users matches. ksmbd
implements a supersede by truncating the file, and the sharing checks
already count it as a write, so require FILE_WRITE_DATA for it too.

Found, and the fix and this changelog written, with an AI coding
assistant (Claude). Tested in QEMU over SMB3 with and without the patch.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
---
Tested on ksmbd-for-next 4f1fc2af62f5 with smb2pdu.c and smbacl.c from
14be9d75aaad, alone and on top of my v5 series that starts with "ksmbd:
count group ACEs in DACL order for MAXIMUM_ALLOWED". It applies with or
without that series. Unpatched mainline 07aa4b02beee has the problem too.

An overwrite or supersede that asks only for attributes is now also
refused without FILE_WRITE_DATA, although ksmbd did not truncate the file
for it. I have a reproducer and can send it to the maintainers
off-list.

 fs/smb/server/smb2pdu.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955..a5995fe 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5253,6 +5253,23 @@ resolve_path:
 		goto err_out;
 	}
 
+	/*
+	 * An overwrite needs FILE_WRITE_DATA even if the client did not ask
+	 * for it (MS-FSA 2.1.5.1.2). So does a supersede here, which ksmbd
+	 * implements by truncating, although MS-FSA requires DELETE for it.
+	 * The handle does not get the extra right.
+	 */
+	if (!stream_name && file_present && overwrite) {
+		__le32 needed = FILE_WRITE_DATA_LE;
+
+		rc = smb_check_perm_dacl(conn, &path, &needed, needed,
+					 sess->user->uid,
+					 ksmbd_user_authenticated(sess->user),
+					 false);
+		if (rc)
+			goto err_out;
+	}
+
 	if (file_present && !(req->CreateOptions & FILE_DELETE_ON_CLOSE_LE)) {
 		rc = smb_check_perm_dacl(conn, &path, &daccess,
 					 req->DesiredAccess,
