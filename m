Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098702;
	b=VfaJKdiU1kLOyXGKQujTzwvDLjYVBLN6d1vLYsX8GefCC7eYtJgf5PJcV3jgoSX/dZtK
	 Y0d0+OOQgqDWhem4x42t2ofEU7+FJ3GgKUeSudlWxq5TfBOQ/BHT/8E/Cm8DnXr0DaWQ/
	 BMuqDTrs+LqEdQBZmNIcXqHy5Rw8VhOeIRYe/AoqPUoXSbiIhb0w4LdYdUB2DqP5A4a/p
	 +VZn8KPQRpxzO2eBxTfQ7/ZcWdPWc1a3qshhVvh45PCb1vC8ieDvKnPALmC0upFdBpEYE
	 3+7OTBlsCqqgVOdzOZG9odh61N/88vOAHby3VyzgftmvnVdfcCatxfnUbR1P6EUzMgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hoy8DjPYEKw+7oh8vRCicyvlyLGo+MZJRgEqaRrA/tw=;
	b=rMHy4BoVwqOlN2DC9L+A0JhQHoOGPRcsNEVwntgFf7aOuW5Gr6LfVaLR5xl638GM+BS5
	 rAgK2D1xbOHKgik4e4w/+ycd5uPKv3nsmr4/6vyC2ArZGJxbOvPYL1oj0BckJbHlxldCS
	 LgN+kDKdL5tOdsPJhcejr1vAw3Flyr1ftTvTd3pPjbIiCdmAfzmOorpgvU5PV6HZRc07p
	 RnjYgC4eLl0t3VE9WLKO6g+pMfAEBDyrGjjcPueUk3PU8E3Puq55AIGJN0q/O4BzhMvn8
	 pEVXvDzjbV0RvXK0yB5+BFwbu8UM84ZhMRAK4y4JuU1S7YPPSRd4/1V4JzaZmWkLFMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5g3WNsu;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995E2606A31D
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 995E2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5g3WNsu
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so998823b3a.0
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 10:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797098701; x=1797703501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hoy8DjPYEKw+7oh8vRCicyvlyLGo+MZJRgEqaRrA/tw=;
        b=w5g3WNsuVfHHqjDouCvZTLY+bxksfiD30AU2EbZP5fgV6gNOT+0PvREtfP//6/kkxy
         wN1EpQZJ+utKeyEHXeDpX++5fKXxbXEs1hdjWTYVKsh47DXo1Qtqy2an9TrRoS+dbTsw
         LD1BFAX8EqarqBI1WJb4na9kUJrh6HTa3rMjlX3OlBe/Bju3+X5T/hazu/1pYpBnSIOS
         3TwgQ+5fbC85OlZM2ain5p84gDT2E8wMIL6gnPsn5IZBffWThC02sNFHrql76Qal4hwv
         z49x7j+OiBnKx7ng0DCjnejgBrASXMj9f9MyVdTw9H1NkRUyC8aCZpQeGHcLWdJqvsTt
         q2Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098701; x=1797703501;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hoy8DjPYEKw+7oh8vRCicyvlyLGo+MZJRgEqaRrA/tw=;
        b=CfZb/XyxJiT/4KT37nBveAbYFY3E+EffTsTycFgN/R4hxLK86K9LdJgmLU9BF+Y+Zo
         NQrVL8EkcD9R84z+NIAUT5MlWW7HjpCtB7eTcOGx2yyB2P0Srfhy1uKXKYYwkUy39GFE
         jkKBO8NLT635p2moR8xPx0sqM5xO0t1Qh5QWCWcr5Zoq3bM9fbWUAb494XAWn21BJl+m
         K5Y4ZtAJliTK+jv3fnrYX9s7qM/t2Vd+of+6irLjz8pnntQnGtrLVOLTKgrvL7I0j9Xq
         TMzDa1gtMSqTwa98/1KZmpOhRPczc+tQq3pwgaguaWIiqesxIsMJWdbzQ4A/tm5k66Gk
         QUxQ==
X-Forwarded-Encrypted: i=1; AL+hErGleDXJxb35BR4hVRc9c/PrV0sJSGRM+LmzqUXEyWtRejWMbUU6Iy7MPsd2YmMYZN3Wiev+XPD6fy4F@vger.kernel.org
X-Gm-Message-State: AB4q+uEB/QklBc2clx7+ZMtSW9HrGsBZwlArl0hBmIMr9U5zivt/i5Nn
	E9Kzzf5CwGAPxU4i/gwFl8owLjj6Ui00tz3vuJN3DEumID4FZb0ezYAy
X-Gm-Gg: AZFdTZfL8tXMiJxxtvNGh1oE1E/7vo46HhnQEWjU7fXZWbz1wErw0gF1KV2STUnEd7/
	BccYftL9Taa9YtfShk7/QSvYVH3fSMGn1J8Ds5olMbB75IotFhc6LEn/cTJmVHGSfejMu7weHea
	kosZx/CqxKMZGcMTSaDOYdzMARM/CLKZlzbwhczLaHtnQVJgg+2yQpxWWcPTSk1JrWR1cctd8n+
	te+WGn+1/ewZLkTlhlcg7heT04plzG8v78YB5R/hbH5TgcxrD0pSugJDKIN8QCxp/1wmL9JiI2H
	ZCzYzQkx14tx/iiBvnG1BTXdazsaeduScohynPySRkRZ7+KO2W70jUoRLHE5lkaM7kp5viAus7g
	zVCgRS5MxmI3DBeE42sIKiCv1dUsonDcCWP564+O8iWlNrAn/aRkD5EOrpzCoZrighZb3VIckiv
	Lr4i8t2Kr1nlkEEUTF82HO6ir3V87HYcPTnMeWXK7DsagMaHTu87n4S6w0o0Sl6Wwlk66cmapjX
	lSfnqyfBibWsWR1tLeNfYKTh7qU5CkyvTjbGrdDNacXhHfmFtv0c1eFnzG4IR+eb6o8yaqQwivx
	G5KjFDWpSVrDkZusoIF72YFM8KyNscC8ca8ZnwfTVS4uhGalJgm2RzAXjerIX4+ZZbtS2cIGDtv
	2yobR8D29kI/63cnKrKcv2H4AdyRfKOavB8bkkXYcPp8XtwFmBIdfke6j
X-Received: by 2002:a17:90b:2d82:b0:3b8:bc19:ba83 with SMTP id 98e67ed59e1d1-3b8ea00fa2bmr991734a91.14.1797098700495;
        Sat, 12 Dec 2026 10:05:00 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8c6ce177esm8202661a91.13.2026.12.12.10.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:05:00 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: pc@manguebit.org,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	Jeremy.Jean@oss.cyber.gouv.fr,
	Namjae Jeon <linkinjeon@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.18.y] smb: client: validate absolute native symlink targets before NT fixups
Date: Sun, 13 Dec 2026 00:59:22 +0700
Message-ID: <20261212175922.34092-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>

commit 23c240d9509e15f72e4112fc95f0160ab32ec430 upstream.

With symlinkroot unset, an absolute target is copied without conversion
to an NT drive path. Later code still assumes an NT prefix is present
when modifying the target and calculating the print name length.

For "/ab", this causes two failures: sym[5] and path[5] are written
past their allocations, and plen -= 2 * poff subtracts an assumed
8-byte prefix from a 6-byte UTF-16 target, wrapping u16 plen to 65534.
That underflow causes another overflow: memcpy() copies 65534 bytes
into a 24-byte buffer. A user with write access to a mounted share
can trigger these bugs with default settings.

Validate the NT drive prefix, including an ASCII drive letter, before
accessing fixed offsets or subtracting the prefix length.

Fixes: 3363da82e02f ("smb: client: fix native SMB symlink traversal")
Assisted-by: Codex:gpt-5
Signed-off-by: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ Backport: sbflags local does not exist in 6.18, use cifs_sb_flags(cifs_sb). ]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    Tested on 6.18.67 (x86_64, KASAN, CIFS=y) in QEMU, mounted with default symlink settings
    against a local test SMB2 server advertising FILE_SUPPORTS_REPARSE_POINTS:
    symlink("/ab", "/mnt/x")
     - without this patch: BUG: KASAN: slab-out-of-bounds in create_native_symlink,
       1-byte write past a 4-byte kmalloc-8 region, followed by a page fault in
       __kmalloc_noprof and a panic
     - with this patch: symlink() fails with -EINVAL, no KASAN report
    Runtime-tested only on 6.18.y.

 fs/smb/client/reparse.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/fs/smb/client/reparse.c b/fs/smb/client/reparse.c
index 47c8413d9ed..05b9e84b472 100644
--- a/fs/smb/client/reparse.c
+++ b/fs/smb/client/reparse.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2024 Paulo Alcantara <pc@manguebit.com>
  */
 
+#include <linux/ctype.h>
 #include <linux/fs.h>
 #include <linux/stat.h>
 #include <linux/slab.h>
@@ -157,15 +158,24 @@ static int create_native_symlink(const unsigned int xid, struct inode *inode,
 		convert_delimiter(sym, sep);
 
 	/*
-	 * For absolute NT symlinks it is required to pass also leading
-	 * backslash and to not mangle NT object prefix "\\??\\" and not to
-	 * mangle colon in drive letter. But cifs_convert_path_to_utf16()
-	 * removes leading backslash and replaces '?' and ':'. So temporary
-	 * mask these characters in NT object prefix by '_' and then change
-	 * them back.
+	 * Absolute NT symlinks must retain the leading backslash, "\\??\\"
+	 * prefix and drive-letter colon. cifs_convert_path_to_utf16() strips
+	 * the leading backslash and maps '?' and ':', so temporarily mask
+	 * these characters with '_' and restore them after conversion.
+	 *
+	 * When symlinkroot is unset, sym comes directly from the caller.
+	 * Validate the complete "\\??\\X:" prefix before using fixed offsets
+	 * or subtracting the NT prefix length below. Require an ASCII drive
+	 * letter so the prefix occupies six characters in UTF-16 too.
 	 */
-	if (!(cifs_sb_flags(cifs_sb) & CIFS_MOUNT_POSIX_PATHS) && symname[0] == '/')
+	if (!(cifs_sb_flags(cifs_sb) & CIFS_MOUNT_POSIX_PATHS) && symname[0] == '/') {
+		if (!strstarts(sym, "\\??\\") || !isascii(sym[4]) ||
+		    !isalpha(sym[4]) || sym[5] != ':') {
+			rc = -EINVAL;
+			goto out;
+		}
 		sym[0] = sym[1] = sym[2] = sym[5] = '_';
+	}
 
 	path = cifs_convert_path_to_utf16(sym, cifs_sb);
 	if (!path) {
-- 
2.53.0

