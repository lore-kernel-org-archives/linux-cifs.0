Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572384;
	b=4BOdzws9BA0nflRTYk4o6w2oIinQacaBf2JDYzTe8+ePtpCbYak5IR9PKTKvdwLFlhaR
	 ezmC+kAjAHYoD2FYV8BVzZqvjJK66wg24kL8/zHgLi7i8zWuCXC1iuYEC0Yi9zCj9IvTh
	 7WMWm+jYQbBfboT6mATJot8rJ30YGPNk9z/NGVFZkUI/Lr6Y/2YZTq7nEryzSCfNT5JnF
	 vd1yXVNgllarF+7yf6LTqmFtzLv/lgTBBXhH7Sc20lfmCWmL41suylxez3CMJckmpYoKh
	 FrKuS3R9CDeRbDcjTv0v8HG99ATEmTf0QO5oLrvjszjNFkS3ZDiEKSXb5Bg9agYZgkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dLOsAGMzlZdjFc4PSFUcIx5evH1mAfu9X4mBAFJ2xkc=;
	b=oXc/NdVlZ/yPiNuxo5kZgcTMwce2IA8nNYt2992YobIH6Lxk34DDp6ojjr/riOC384XC
	 nAhfn8gsSkwuqhAuKbbsPVNtgofKqH42rtfBAkneW5wAm1+lngsgUQdJJ81ZZusf0GQNu
	 9fdie0jQr+xitfESgqzGqzCmjUTC5zM3GpAE8RyfYgNNe7R3317mI6/rX6bmIZUmB9oZv
	 mcuB2Pl+iNXKaAMBuj8Odo4+1f1EMQj+QPcwnfI1a6+tAXOn07FMCEkTA7Qub2GGGAqJS
	 J0mi8IPEgwUb7pe6vP4mc8HhGWSB/j3WRqAAbZmVc88+0ls2F8Pt/t5xpS1NH1xpi+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWIzJG24;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05404606A32F
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 15:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05404606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWIzJG24
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38991f2f4a4so177968eec.1
        for <linux-cifs@vger.kernel.org>; Sun, 06 Dec 2026 07:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572383; x=1797177183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dLOsAGMzlZdjFc4PSFUcIx5evH1mAfu9X4mBAFJ2xkc=;
        b=JWIzJG24UtybpLNrOcTmqDWRqMKKPW17zLc51Y94t9TfKuQrx61orIHgS5Cg62nFA3
         pZqpJSScqoyCcQGyPvSn6xo4luPDxr0hQgS3Zj17geMzCV1DpInArJ1dbGhmFucv0gF0
         Q5t/NIkPoKNdO5ql9RJXyvB38BpqD8HUUN4KUiH84COCkGpf1hUnFhQuPEMT3a5u2c6N
         LguTT9+3l7MVlFzdHu6xtRF+Pw7zs0HF3tqTm6YHKt30gHKqO5VXu4xTyxL1cLQuiqJg
         x2L7FS2ZgmjcUS3d7vA6pYVRMeay1ISQVxiSx9576cFyZD1H557t5A/A12HLvdsUqm5s
         huLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572383; x=1797177183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dLOsAGMzlZdjFc4PSFUcIx5evH1mAfu9X4mBAFJ2xkc=;
        b=SCv6bUJCV5FTYOBiUjOKoKRPvBWUTsopQkvMKTqSK9wQBEjTmX5aBboiF+T3tFSJsI
         t59htoR8X76ZX8MKDixLqCTKxGwNkoRxnUyGtrnMzy/D/RxgsYwifcdz/ZAgt+73YYKe
         MGVkTs7sHsX8/3FIOTK37N8JhvpqL1V7Uj6dOxhgsDsW2EMPyC/frjOD83URgcoylhRy
         omQM4BvZpQLqHYeIawfjQxETI65wPKF4KzjZbBUj+BfvOYzLSUR03zsvbHUJG8dB6gE5
         1HSdZwcwep5c6wQJHTSPT7wk0ez5kuALO5ql77kOsqKfBIA24mMYAbk5wd5KUKXdInSd
         JDig==
X-Forwarded-Encrypted: i=1; AL+hErEAtVQ334M8VlipOqe+8gTmDhoYhvQ+xq8+yMYrGi34NEzdQc9K40KCT9JzlZxnvBQ72ENKRb/elIxN@vger.kernel.org
X-Gm-Message-State: APuU4Z+VEOjLiTpiJNHqTK/LY2KCh+6uNAn2OeEpuFOq9vDpVStUmFiI
	W0aT09pMilxWU6G74nsMMqd/Pss2gioaytTG7Y6M0C+3B/adCTKrhjjV
X-Gm-Gg: AZFdTZdE0i5TD30par20zJet94QZpLUTp9yb1TKF+IIReYq3CYAxN4EEWC4B4Trb+R3
	GU2V+gxlENhORGysWOSg10qN9hf0i5AzFfYwilczlALM3ia+6vslSMAbhGWYsWzlfx4mv1R0y4j
	uUGg/oQoSQiuGkxxnISfKoC9WwTYJ36f7U9cQ5F8kCO8Dy5q3C6QJQJeM7X4mjV6keC7h1uwaEz
	n3uMe5hBvzedPVemeiuoF9ifPrva94XlPCNq1oDK+HUGe8ffgyg5tYrinsd87uO1arLCK9dIcEL
	qfeZ/+ZtoJbgSI1HZpRBlrld5FgEBAggza9UlP9U73z37klf1O32se6sEw/3E4NkzFMZp24TvrL
	xiooQZPOZ5lT5ANd0SRmO/0bYPpYb/9MjJXV/CzH2bkDaiuRCcFFrbLehz6thzFhUoWEHXYvNqU
	GFPFMJLu3Nv8zl2R66rgohTemdAUlqnZy7IWxozSFUdGSMYcn6Zh1lMNAS/JSW+PoEL/4WuAVZh
	MigWcULcCBlz4SYfxjnOfSObsrfI/cG376CsJu42kRf9vviftKsNHlGyki0agZlQ8YewMTOkT7/
	9ba9+Z6xTsqnC/4evyl6jPl5XzsL5EBCkPC8t1iqzxdnaY8eSdL7zs0UQb4gqstM3Yt4+YlyCg/
	U62ARrh+oaaGZpDPDXfMmmoPFE/wLkR9WABsUPIrc
X-Received: by 2002:a05:7023:a5b:10b0:1b5:92d7:4c38 with SMTP id a92af1059eb24-1b5d726ec1fmr7047323c88.37.1796572382963;
        Sun, 06 Dec 2026 07:53:02 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm26652715c88.2.2026.12.06.07.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:53:02 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	hyc.lee@gmail.com,
	lsahlber@redhat.com,
	icb@fastmail.org,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v4 1/2] ksmbd: require read permission for FILE_EXECUTE in maximal access
Date: Sun,  6 Dec 2026 15:52:53 +0000
Message-ID: <20261206155254.47001-2-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206155254.47001-1-dennylin0707@gmail.com>
References: <20261206155254.47001-1-dennylin0707@gmail.com>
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

ksmbd_vfs_query_maximal_access() adds FILE_EXECUTE to the maximal
access when the inode grants execute permission, whether or not it
grants read permission.

smb2_open() does not call inode_permission() for a MAXIMUM_ALLOWED open
of a file that has no stored NT ACL, and smb2_create_open_flags() opens
the file O_RDONLY when the access has no write bits. smb2_read() accepts
FILE_READ_ATTRIBUTES and ksmbd_vfs_read() accepts FILE_EXECUTE, so a
READ on that handle returns the file data.

A client can therefore read a file on which the session user has only
execute permission. A file owned by root with mode 0611 is opened with
MAXIMUM_ALLOWED by uid 1000, the granted access is 0x001300a0, and READ
returns the content. An open of the same file that asks for
FILE_READ_DATA or for FILE_EXECUTE gets STATUS_ACCESS_DENIED.

An open that asks for FILE_EXECUTE is opened O_RDONLY and needs read
permission. Do the same for the maximal access and add FILE_EXECUTE for
a file only when read permission is granted too, as smb_check_perm_dacl()
does for a stored DACL. Directories are left alone: FILE_EXECUTE is
FILE_TRAVERSE there, and a listing needs FILE_LIST_DIRECTORY.

The MxAc create context reports the same maximal access, so it no
longer has FILE_EXECUTE for such a file either.

Fixes: f44158485826 ("cifsd: add file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
New in v4.

 fs/smb/server/vfs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index dd0b4ee549a6..30a1c9c7a879 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -140,7 +140,8 @@ void ksmbd_vfs_query_maximal_access(const struct mnt_idmap *idmap,
 	if (!inode_permission(idmap, d_inode(dentry), MAY_OPEN | MAY_READ))
 		*daccess |= FILE_READ_DATA_LE | FILE_READ_EA_LE;
 
-	if (!inode_permission(idmap, d_inode(dentry), MAY_OPEN | MAY_EXEC))
+	if (!inode_permission(idmap, d_inode(dentry), MAY_OPEN | MAY_EXEC) &&
+	    (S_ISDIR(d_inode(dentry)->i_mode) || (*daccess & FILE_READ_DATA_LE)))
 		*daccess |= FILE_EXECUTE_LE;
 
 	parent = dget_parent(dentry);
-- 
2.43.0

