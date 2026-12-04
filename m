Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418681;
	b=iSkAHupwwnk+K82a4o4xXB3MHr8g49UpWLBMwmJQPSHVpciOdhtgtQl2lf/lsgHiOcRr
	 us/v15Sgh3adlHUZWrqd7203hjx5oHeDmV98M1otENdqHtFfm7qyaukwmmm5dDE0uVfV9
	 cvHMYXTTCXp3rCNFYTUjL74RwGyV6a/6MqNVrhNdQja4ws2avkgvLVGNEWgSOXvECanSY
	 LeNEvGg99H5Its+1k6gfF5WJZdoADLIZ7pslaHdSQE+OkMILJ4wzT7ouHFceP1XNp8irZ
	 NuzS0gt+qpGVzWgT/LWsUpark3gr+coGq5nn1S8jjhmfTA/4Cb7RRpThZJOyRSnL1fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fMwX2EiAEGLPoN3FeaoO2yeZCLgk53dAjL7e2Or6dzg=;
	b=xWV3/pZy2QwS8W4QbJNkSiMAq6nmBOLiWJI0vByTDlaWjVmqLE/jg0Kgt4EvsTDF4dIF
	 szIyM0LftG9xFb2ucRpTtPL2WNUPDXUDyPKTwVCh2I59Ge3PX++T99yTZrTTCgI3bPtyw
	 vg8rZV1pQG37OekqUc7017tBmpiRfDgZ3125r/UCFT9DD0aQ2sGIzX1/d3cN6Guku2smN
	 FdO4BeOjbyaZCphAtU6gHDuXtuX+xwlxK1ie9PrwfcpZwqZoS61tN/ZYqa2z6ZOMAdLxS
	 mxD0XBfHIm1xQoXAFZ4RU6bHnDXrl/HKruDAfMg1sEuHk09+/4GXqoRDskf841i3qwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pdvIAf2t;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F309606A32C
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 21:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F309606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pdvIAf2t
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38754910f39so422676eec.1
        for <linux-cifs@vger.kernel.org>; Fri, 04 Dec 2026 13:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796418680; x=1797023480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fMwX2EiAEGLPoN3FeaoO2yeZCLgk53dAjL7e2Or6dzg=;
        b=pdvIAf2tY1RNRSuNQY9W9gfK1AYmu0DGWP1wyPelVByl8Nj+fXCNYT7dMeZcG/xx0S
         TWRAsRvh8BrWUX85SOlWRb/dhfmSXfrTXlNYgtuwDNIBhwaGG+K1BYzw7tKMBC0V7SmH
         o2h1bEF3v3OF1COLadoiEG4sK/aAifJLc39fou/nKMKByf3FU29oIjshQCVPg7OirjAG
         75+GXKG/bbQfIvNwEkxtDHdNpsu4soPa+0vrpwPKBpPmiLtjhI72NB2PkBWmaMDzMzTe
         fgTvZ7RloWE4ta7gklPt15agNG3JOR34uHyjMclXlIvel4qV8eeOAsTtuxCLz8AALy2I
         MTmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796418680; x=1797023480;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fMwX2EiAEGLPoN3FeaoO2yeZCLgk53dAjL7e2Or6dzg=;
        b=oMVRu+cThSIMhyITbPKY2uza3yqSOPey+pfosN4pUKAik4TaLiLJoHqoF3PfL2gxhd
         EErRVpAyHjsEfwi+kA+PW6/EMr1WdKd6o35B9TOESmkStRdiRQDzxK1DLi6/zlHM5k6x
         CjLbd/ghsylw3NVVJQSTFz7RySDCym9w7Vd9/U4FTNKokHArkqTTxcvZXVJ9YtHg4MpG
         bVugIqQ9g3w9KJBpKAx9htG/RF8t5TXc5YHEQVxVXVdLQX6/m3WvrdMGVioLGJIlg7SU
         9X11DmoeYs+BIWmYX0C9PsuwtioTLLHYcj+W0VlYgxmN2KJ/+fegEh3txkC7vUNPDhcb
         D0qQ==
X-Forwarded-Encrypted: i=1; AL+hErHFmKtSPtrhTIQ97S7x/A0q55t3Ggpq0tFWlOAbCUnEZs1fxa1Kt02V+ICnD0n3q3T4V/ShHGusZwzN@vger.kernel.org
X-Gm-Message-State: APuU4Z+3E3s8Sy/oXHy6G25YSu9GpOIYYSxTS352TkyTTyhhdBdU0ndi
	6YvmQ3+7NmfbzVL8u/ntKq3Nk67v9LJg7rIVlhdbVDmzKPnhzY2VVh7B
X-Gm-Gg: AZFdTZf/jpaNl9wL/idWM3wpZ+N9vZmZfsfR/SGbWhxhe8fofrACBD/feapXYhaYYoo
	It5ZeJkPrUU7HYbovOBC9bQocGvw7tkpIqQDmb121UEGK6xpF4Zt96v7IOQN2LIzO9/+U4SeuXw
	zHGeR+fUeEBlD826R3hkW6/009UfVtEyWF0hqHRRVP7IBCDYm1hLTI8Wm+hyEBfKT4P0TBC1W4a
	L6WS8+h2eysF4JeFMCwtNrhZRvgQZ0QcpTQjH+pT7XcKcE9qPKJVJWXVugyNIdrEWOy/wrTLiTF
	64B8YU2CTwoWPLzJPjkGEZCytpIiyHkI2zrEYcAtk6cbaYpKzBlap4yeSHs4dcLv9cLrR8Qlhhe
	G1737tOMjv3LuTi1HUk17Gj5FB/kRZQ6NJTlBWXXd6c/LVch47DSejJAkq1FYkltKnv/QcJU2Lj
	A6toiXQqQ45mM9y8SYedccKovmtq+0jbzhAmjFpTts56ALX2VmCi6YEFv5lcyW3y+6Kd/udDKtV
	ON4239wcBqB6XIuDthXjQwaZMHMTt7K38AaFVrN2aW9KaEnki7274jiWGlfc79FarnWCSeMK92A
	H+Q2PptXzHymIMAq9/bJWd9ioKgyKHfF+DKHkzdIs3vdN1hitjRVZDyERYyTXOL22g0IqXhTSi0
	UA9AOJV6+3c1086yXiw3gE7uHjZfneTDheSF833Ra
X-Received: by 2002:a05:701b:2052:10b0:1b5:cae0:473c with SMTP id a92af1059eb24-1b5d712839fmr2712769c88.33.1796418679581;
        Fri, 04 Dec 2026 13:11:19 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm9435838c88.13.2026.12.04.13.11.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:11:19 -0800 (PST)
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
Subject: [PATCH v3] ksmbd: refuse to open an append-only file for writing without O_APPEND
Date: Fri,  4 Dec 2026 21:11:04 +0000
Message-ID: <20261204211104.93304-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

smb2_open() opens the file with dentry_open(), which does not go through
may_open(). inode_permission() refuses write access to an immutable
inode, but nothing looks at S_APPEND. A client that has write permission
on an append-only file can open it for writing and overwrite the data
that is already there, which open(2) on the server and nfsd do not
allow.

Refuse the open like may_open() does, when the file is opened for
writing without O_APPEND or the create disposition asks to overwrite
it. smb2_create_open_flags() also selects O_WRONLY or O_RDWR for
FILE_WRITE_EA and FILE_WRITE_ATTRIBUTES, so these opens are refused
too.

An open with MAXIMUM_ALLOWED is granted the write rights that the
permission bits or the stored DACL allow and would be refused as well.
Leave the write rights that the client did not ask for explicitly out
of the access granted to such an open, so that it gets a handle for
reading, and refuse the open when no access is left. The maximal access
returned in the MxAc create context is not changed.

Directories are left alone: an append-only directory still takes new
entries.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v3:
- Refuse a MAXIMUM_ALLOWED open that is left with no access. With a
  stored DACL that grants only write rights the open used to succeed
  with an empty access mask.
- Rebase on ksmbd-for-next.

A POSIX open that asks for FILE_APPEND_DATA together with other write
rights is opened with O_APPEND and keeps those rights. FSCTL_SET_SPARSE
on such a handle appends zeroes to the file. That is the same without
this patch, also for a file that is not append-only, and the data that
is already in the file is not changed, so it is not handled here.

v2: https://lore.kernel.org/linux-cifs/20261121182313.43201-1-dennylin0707@gmail.com/

Changes in v2:
- Refuse every open for writing without O_APPEND, not only the ones
  that ask for FILE_WRITE_DATA or FILE_APPEND_DATA. A handle opened for
  FILE_WRITE_ATTRIBUTES could still reach kernel_write() through
  FSCTL_SET_SPARSE.
- Refuse an overwrite disposition up front. The truncating ones used to
  fail in vfs_truncate() after the oplocks were broken, with
  STATUS_SHARING_VIOLATION.
- Drop the write rights of a MAXIMUM_ALLOWED open in smb2_open()
  instead of ksmbd_vfs_query_maximal_access(), so that a file with a
  stored DACL is covered too and the MxAc reply stays as it is.
- Keep the rights the client asked for next to MAXIMUM_ALLOWED. A POSIX
  open for MAXIMUM_ALLOWED | FILE_APPEND_DATA can append again, as
  reported by Ian Bridges.

v1: https://lore.kernel.org/linux-cifs/20261120071553.28739-1-dennylin0707@gmail.com/

 fs/smb/server/smb2pdu.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index a7bf61a6fd6a..390deee31539 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5168,6 +5168,18 @@ int smb2_open(struct ksmbd_work *work)
 		maximal_access = daccess;
 	}
 
+	if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE && file_present &&
+	    IS_APPEND(d_inode(path.dentry)) &&
+	    !S_ISDIR(d_inode(path.dentry)->i_mode)) {
+		__le32 asked = smb_map_generic_desired_access(req->DesiredAccess);
+
+		daccess &= ~(FILE_WRITE_DESIRE_ACCESS_LE & ~asked);
+		if (!daccess) {
+			rc = -EACCES;
+			goto err_out;
+		}
+	}
+
 	/* MAXIMUM_ALLOWED may not have granted the requested DELETE */
 	if (req->CreateOptions & FILE_DELETE_ON_CLOSE_LE &&
 	    !(daccess & FILE_DELETE_LE)) {
@@ -5262,6 +5274,19 @@ int smb2_open(struct ksmbd_work *work)
 		goto err_out;
 	}
 
+	if (IS_APPEND(d_inode(path.dentry)) &&
+	    !S_ISDIR(d_inode(path.dentry)->i_mode)) {
+		if ((open_flags & O_ACCMODE) != O_RDONLY &&
+		    !(open_flags & O_APPEND)) {
+			rc = -EACCES;
+			goto err_out;
+		}
+		if (open_flags & O_TRUNC) {
+			rc = -EACCES;
+			goto err_out;
+		}
+	}
+
 	rc = 0;
 	filp = dentry_open(&path, open_flags, current_cred());
 	if (IS_ERR(filp)) {
-- 
2.43.0

