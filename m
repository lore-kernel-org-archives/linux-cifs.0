Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590570;
	b=Yms+MHS49LlWouWE1vGs6+5PjLm1MaX5EKti2bggkVN0q3kyRs0lFlQQFT+otbVkTvHF
	 0mhvpC+GtFm3ATK/4irDoeW1ZDq5g5gg6FVplrg0rIeWJUGLp3UNyudyq60s69/gypGC5
	 s5uc418pJLA2bBlN9DVFJtc8MHtSFGZ8i8dDknQ7ZTED2AQzy1W/zNG3xtbp8CAPA2zGM
	 vocs4oT0axTcwgmQjWuXzai4EAzX4np/3vej74uAQNvYgyVlJ/Ha7+eQuecXGvT//2mBA
	 7bCiPP6wRUclzqcq+SiYaltcDt4cN4sCJ75OO2arQzXQxtdOHjy2kO0ARZwYpp3Ra2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ytDELVVurMb+lCMYmgzpdxhsKfsh7/dAUJ+yvv8AA18=;
	b=pBZYr/ShMuw30q7JG6TE8bK6RePovg1udrlt2piNc0NL+PrtuzqNSJVOwpXHsXwyHVn9
	 KnPX8r/EoKBDd3oGxhpzpyC5sP7D16RBF0HpUjeQrlNIAYbjd+62EyGwSl8TX9jEplH5k
	 BGi0rUU0i0UADx3URw6QWSfg5G8p53yFET09x2Tu3JPlQsJ/8/1UUBHuIookvnM3HQ3hW
	 pl+y2SIUocBrV19PvZgTznHAcV44/N6EmgTJwkd993tf/PMjRrRjT8JTeohZrgBdL8XoL
	 WRkGe+I8WZvylznpyL4rGoRDuHylxtaN0HDqfuBGSsiva4kTbyZg0h8yVb2vVBYsuGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1poSwtG;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C9C606A322
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 20:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C9C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1poSwtG
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2757618c88.0
        for <linux-cifs@vger.kernel.org>; Sun, 06 Dec 2026 12:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590569; x=1797195369; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ytDELVVurMb+lCMYmgzpdxhsKfsh7/dAUJ+yvv8AA18=;
        b=X1poSwtGcgIPYNWpe11EoLehrlZkGRrYHVJJBUPm2mqTdRVMYgZrGli9IjOOXHlXze
         82r4tW5nBwma7YMik9KtOFs64fcweVqLaqLVtHwBHW2ARJTSbAhqqk++9g/LRlY9eOce
         KY4PKmYSc5R5UJxEilj1UkiiD2KFaxXCyieaWnPuMGzbZ8uhl15zq4SAu8ug/JLxgf0F
         ousu6vds+Iy+CA0TUkhtuZVUd5edM/5RcAUPxnDnoCb+M/g9DoYkG2LSRF5HRKdJgVlq
         x5qYm94JXvnqB7dMrhjWGXruB6vKeZ3BfdfedQBVJZnDz7L8XMCELHLMGC2ENRfiekR+
         ny1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590569; x=1797195369;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ytDELVVurMb+lCMYmgzpdxhsKfsh7/dAUJ+yvv8AA18=;
        b=YHF/v5YieRIRt0/kpGWu/tjRixKtkKLzMT61/IdcwlEJ/uD/LAwZQ+Is0GZ/7gFLcx
         m8DU5pniMrJxMbg/x1xsWBahAZnCnuXDdJ4adaPXU0J9XOKgx88lCFH9Os4nCV/nH4eY
         LkOOvgBfLYcaKcB95yKNpf/mIQOKqXPIVMf3UhaDkvtILCy+kaHVhDn38yv0wpkppJI8
         OwfUYUoPauU73Qeh4oAHO8wJALshL+OUkWs8HWBGjYV7rCYUa/L5o1VuGDDbF1qj1Ot1
         GHwhadcNEvjX94FSOgCSBd1Wd1Rk1M8ivbzrPQ5kE5yL2HA6INiNScsuxmSW7chQID3c
         z58w==
X-Forwarded-Encrypted: i=1; AL+hErEUbhKr/xCOehJSrp5cEwTkeNAfBUxrO5KweaPxSx1ed0YATxQGVvYFlO5gejFh/xZ874k2TVs5ul1/@vger.kernel.org
X-Gm-Message-State: AB4q+uHFO/u8lWwxtnhRvu67QLyEEowjolxhDF0MVBAOixCW3P357v8A
	09HR1avrYWuTkYMaPgrbPaiB/O6AUPrf8/rLUmJhqXg/Jfd6KPX+R+pQi0baTeJ0
X-Gm-Gg: AZFdTZdQNrpqcrE0UaPJju7hQjZ88y2c7E7u57KMAwly1jxjBZuS06eU7f1UbUifkgT
	RImZeZRkT/hocx7tDR8Q6TOc8niprKO90mHGPYzzh6DzsjYsbgZFCy7Q51Zh8WiaKYiEdpNe6kV
	fEfRt/Cgb5cGIwbpdn28frAmMPJTcba3ygAY+DLB9iIZUAEcjyY7i70mPHtgmlcbLUedwERNUcR
	+t2mCiLqWNxd8w8UBj+b2c1WpbZ43M2Lwb6EsvXFIuOoDSERBC76u/sQOANAELz16KaWVWPK9/n
	gc+oepIHOxpx4oLNtwjARH+dwdKCLOiY7wYX8d5LY7ioRwsM1bE4rJ3rQ8tWTHL+wX9IjIJbkGJ
	iISn6qaos/TS3qJAK0r0n3hBTpxAgdAJfqO1gGfhLVwysAxJ9HdQpJ86LwLSYnAfBopNnB8o5a9
	Maj36xUrs5bPDyfXIcvWwVpJpec9Js9W5sJbACruA6iheeyvW+LaQzNj1vlefNC3u//MspZSNsM
	/LfJU+QYgw9cck/rQxN6e9zzTqYwOsX2EZx320w3QJj9FR8eOA4hz3isMB7nbzeerGFEGpp9QPS
	IJle1ES7qZZpxdQjG9s17AN367Ae/OgV+g8lFTKIM4VsoVcOUnWogUQ=
X-Received: by 2002:a05:7301:92d:b0:386:b827:de97 with SMTP id 5a478bee46e88-3875215c56cmr9284290eec.34.1796590569393;
        Sun, 06 Dec 2026 12:56:09 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm52870574eec.10.2026.12.06.12.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:56:09 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] ksmbd: do not grant FILE_SHARE_DELETE in smb2_set_info_sec()
Date: Mon,  7 Dec 2026 04:56:05 +0800
Message-ID: <20261206205605.1574119-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

smb2_set_info_sec() unconditionally sets FILE_SHARE_DELETE_LE on
fp->saccess whenever a client sends SMB2 SET_INFO with
SMB2_O_INFO_SECURITY.  This mutates the open handle's share mode after
SMB2 CREATE has already established it, silently relaxing exclusive
opens (ShareAccess = 0) so another client can subsequently open the
file with DELETE access without receiving STATUS_SHARING_VIOLATION.

Furthermore, because the assignment runs before the
FILE_WRITE_DAC_LE / FILE_WRITE_OWNER_LE permission check added by
commit 44df157a1183 ("ksmbd: add a WRITE_DAC/WRITE_OWNER check to SMB2
SET_INFO SECURITY") and before set_info_sec() validates the security
descriptor, even a rejected SET_INFO(Security) request returning
STATUS_ACCESS_DENIED or STATUS_INVALID_PARAMETER still widens
fp->saccess.

set_info_sec() operates directly on &fp->filp->f_path and does not
require FILE_SHARE_DELETE_LE to be added to fp->saccess.  Remove the
spurious share-access mutation so the share mode negotiated at CREATE
time is preserved.

Reproduced the share-mode relaxation against unpatched ksmbd on
v7.4-rc5-gd14d00a5fea1: after client A takes an exclusive open
(ShareAccess = 0) and client B's DELETE open is rejected with
STATUS_SHARING_VIOLATION, client A sends SET_INFO(Security) which fails
with STATUS_ACCESS_DENIED (because the unconditional mutation runs before
the permission check), yet client B's subsequent DELETE open succeeds
with STATUS_SUCCESS.

Tested against the reproducer on v7.4-rc5-gd14d00a5fea1.

An AI assistant was used to help draft this patch and changelog.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/smb/server/smb2pdu.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index a5601d170d23..867f41961d10 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -9258,8 +9258,6 @@ static int smb2_set_info_sec(struct ksmbd_file *fp, int addition_info,
 {
 	struct smb_ntsd *pntsd = (struct smb_ntsd *)buffer;
 
-	fp->saccess |= FILE_SHARE_DELETE_LE;
-
 	if (!(fp->daccess & (FILE_WRITE_DAC_LE | FILE_WRITE_OWNER_LE)))
 		return -EACCES;
 

base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.49.0

