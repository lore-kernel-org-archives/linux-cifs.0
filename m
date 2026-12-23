Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009060;
	b=UzXz3YQbjj6jcJ++3xHqOjp3Z52XNQHMwBFeJHzHiCQoQjZP+EJMTH26VpQFngq5jyLS
	 KXpafcPbGHhnhuu3NizW+pC1fHrjUYjrmdOeqVoyeY+WRMxFjJShLlGVh1ZAFOmwNf83C
	 9Tzf9klTe1+UA3MjzXgrkQjtZ40lcGeX5MFizcN19AMzTjIPNFkgGFSg8VWpDOZeyuHIa
	 P9g731806uwmF1j5dJjgNUcxcJZ4TJcLeZ8kjuO8eacTAnJBmKd65QTI41FsBFLw/PHhj
	 eaCDGaiUW9Od0oxXMRxnBiVgs8FV6zfjh88rJHSu2r9WiwtUBo0Ufw0mV34D8yaN80A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iYEyxFufG9w5WuSCHA23oRAOoMmH8EbpNuMDI9ZEUBE=;
	b=Uu/LUN4AfJtROkyWsEwZLfDcvR3y3IdkaVhBTYbqt1fvNSffRXz7EY4q4krAR17H3Rp0
	 yWsuugNc+PJPBGyMjCx9UMkVjNXufBK/HG8f4yc/QmZpoL6IMSIh6aRWG/ULQ5vKEE4s+
	 9mIbFwK3lwNi5UrG535VbIWbys+S9RgeG8b4MzuLNt2F7euF1uGYfMXK7ZX1VIoEXJxNm
	 hQRk5xTyxw/Ce/L4kz8ZtKgU11oYWBLgoL7zxhSxwtRQ4slBiC4Oye0EWZY15yuXUB74w
	 c3/yXeyQ+CNssbM4zDvwDe0YBlCtAne6VGBbePBgQ5CIdJGky4tbP6pY2oXs5ReXzhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=up3EI5Ym;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F820606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 06:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F820606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=up3EI5Ym
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so934864f8f.3
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 22:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009059; x=1798613859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iYEyxFufG9w5WuSCHA23oRAOoMmH8EbpNuMDI9ZEUBE=;
        b=up3EI5Ymgs5UJWwumQP0tDJliKd51B8nN2P8FBKedp6qmJ4WuvaMJUy3oCkx/uDLvI
         E3TyD32B2oH1I+FVWTaJCDdx/MIK5wrwjAHKOovLRPK1U+5MqqEdMPup5tZYu5g7wW4+
         xZymvzUyH0F0IKEEr/emVbpN6//Dmal+cF7DGDSfCbOi8u/8QbkqPBqmKUxzMTdBAl7/
         jou9Xw84kUfEdDnYmJR9+qj0hD1JjFWRXRYwuqQdbIXCYZD+49D2vWL/h4IBvPuSoUDV
         UPg12LBAhhiOKyS4dykmeGyidItj4RSZLQ8F4DIfvyy51O4JRm+VxYy1PjpX1+az066u
         3zPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009059; x=1798613859;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iYEyxFufG9w5WuSCHA23oRAOoMmH8EbpNuMDI9ZEUBE=;
        b=FCwB6zfi0I5dTdhz0MeZzXvdwWsE2ctBOqa73Eo7/7yX+ORIvwEMSJ8AwQihCYKBrM
         MRrVkmDdNhhyEw9iKLRpFrKZEQgDXN667CE/3dPhfKar40c/yxYtVgQ5Vt5Qg+LMKhT9
         gX6mZcm/w2ZDtUsc7s9u4E/9eJTIdOzIOeh7lT0oh2FBGpH0uGAR3X4Pgln/idOuwMyK
         ufQ+DoMc5kRkmQ/2Vu7XBr2ClvC792hlmwFUbhFIONRKUhe9XHcXPnkI67o8JvsuFH8y
         4/yLz8EAVbKrBZGkzqS0GOV/BX46msVjrRvADvr0Gf6V8d+0YylaZu7NjYmEyK9puA/d
         zvXw==
X-Forwarded-Encrypted: i=1; AL+hErHPod5rPMKiPAcy3G7S9ztk75ViddUIQTazirPT0ZYPPr5bY/7b1QwKjcW3NjLo0P0edaNg930UzRiO@vger.kernel.org
X-Gm-Message-State: AB4q+uFgIjt6J+EpTLSFwNQxk7JbjZEKjFCzqKpgpgJiHUzLVVbWmzyt
	hJe5dm/Oi1yjE1kexXNJ3qpEL9XCtOhN+/XfA91fGbcDRH5Ypb8LwpeB
X-Gm-Gg: AZFdTZcRYNtd74Fqoa8Xe2lOXJJwmReSF7amJYLMXSVP4ni3jzntQGCHpifs+FvEZ2w
	Zgr+Nu75dSodVuL6iATEcFaT5b/htksk9k+G/S+JOWZ6+RNo1h6IDQrXH3UmbTZl8LTNXV6vmS+
	OrJq7OcZFfdc2q6UNZfqdZMLIL7+HRNE6vVDPVrU0+irF9c8JQfL3v4Yxz+H713WnOzA7UkMSnF
	NJl0CPsRdJ+GXGKHxL9exely16RVx3d9bpw3I2qY2Xx6X7exTuVbmsj5i1Nc/B9t3h1sriu7auy
	XyIRogs/mAaGyh/AR3YsZ7xBoDzzzq54qY8FknnEt/z+6fvquY7INsIcplqeS8fLnyBf7eDs0NP
	IOzy2/phd+knUrFLae64XCvqx3eE4v6P5luDWgjS7iyJGyRxR8CTt6WBgHNlHJ80EBWTiOisRpa
	/JAUvwGOr6FQW3tpLm2va+1aCa9MkOCYDUpepT7L6dd3WjDu/W2yeleY+cR3JqFtG5WHspCp7rS
	hBEixRrL3ls+kkW6HbJHmR2B6YGAtJFVkib7AjhF+UoEj/nAObxgS5KqSXApaIQoMQfg0dxGeVc
	VbzrQtxcPyVlxvz3BCseuFWqbqAFzPObxI45eBHzoWadzTq4F/vFkkZTOGSSnmJhQZB4h3/3dg=
	=
X-Received: by 2002:a05:6000:4905:b0:4aa:2bf2:4d98 with SMTP id ffacd0b85a97d-4effbcc85a6mr8677178f8f.29.1798009058590;
        Tue, 22 Dec 2026 22:57:38 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([5.175.156.110])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm2164747f8f.29.2026.12.22.22.57.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:57:38 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v2] ksmbd: check the stored DACL for delete-on-close opens
Date: Wed, 23 Dec 2026 09:57:26 +0300
Message-ID: <20261223065728.1683-1-fleyah33x@gmail.com>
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

smb2_open() skips smb_check_perm_dacl() when an existing file is opened
with FILE_DELETE_ON_CLOSE. The handle then gets every right in
DesiredAccess, checked only against the file mode and POSIX ACL and, for
the deletion, the parent directory. They can allow access where the
stored DACL does not.

For example, a DACL set over SMB that has an ACE only for the owner
leaves the mode bits for others as they were. Another user is refused an
open for FILE_READ_DATA, but the same open with DELETE and
FILE_DELETE_ON_CLOSE succeeds, in a directory that the user can write,
and reads the file. In the same way, a user whom the DACL allows only to
read can write the file if the mode allows it. The file need not be lost:
a second such handle can cancel the deletion with
FileDispositionInformation after the first one is closed.

Check the DACL for these opens too.

A delete-on-close open is now refused when the DACL refuses it, as an
open for DELETE without the option already is. This includes an open that
asks only for DELETE on a file whose DACL has no ACE for the caller, when
the parent directory's DACL does not grant FILE_DELETE_CHILD.

Found, and the fix and this changelog written, with an AI coding
assistant (Claude). Tested in QEMU over SMB3 with and without the patch.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
---
Changes in v2 (after Namjae's reply that v1 cannot be applied):
- Rebased directly on ksmbd-for-next 14be9d75aaad. v1 needed "ksmbd:
  check the DACL for the access an overwrite needs", which is not in the
  branch. The change is the same, without the part that removed code
  added by that patch.

v1: https://lore.kernel.org/all/20261222124949.1663-1-fleyah33x@gmail.com/

It applies before or after v8 of my series that starts with "ksmbd:
count group ACEs in DACL order for MAXIMUM_ALLOWED". It conflicts with
v2 of the overwrite patch, which changes the same lines. Whichever of the
two you take first, I will rebase the other one.

Tested on ksmbd-for-next 4f1fc2af62f5 with smb2pdu.c and smbacl.c from
14be9d75aaad, alone and on top of v8 of that series.

As another user and as a guest, on a 0777 share, FILE_OPEN with DELETE
and FILE_DELETE_ON_CLOSE, without -> with this patch:
  only the owner's ACE, read: reads -> denied
  only the owner's ACE, DELETE only: deletes -> denied
  Everyone read, write (mode allows it): writes -> denied
  only the owner's ACE, directory: deletes -> denied
  only the owner's ACE, named stream, read: reads -> denied
  Everyone FILE_READ_ATTRIBUTES, READ_CONTROL and
  SYNCHRONIZE, DELETE only: deletes -> deletes
  Everyone full access, file, directory, stream: opens -> opens
  no stored DACL, read: reads -> reads
The ksmbd KUnit tests pass. Durable reconnect does not reach this check;
that is from reading only. Not run: smbtorture.

I have a reproducer and can send it to the maintainers off-list.

 fs/smb/server/smb2pdu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955..7d0e4bb 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5253,7 +5253,7 @@ resolve_path:
 		goto err_out;
 	}
 
-	if (file_present && !(req->CreateOptions & FILE_DELETE_ON_CLOSE_LE)) {
+	if (file_present) {
 		rc = smb_check_perm_dacl(conn, &path, &daccess,
 					 req->DesiredAccess,
 					 sess->user->uid,
