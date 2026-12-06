Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572385;
	b=lu3VNMbW1zPn0tOSKHcwHXX8AFZ+mtKQwWsp9f1YGY3FZ6KdhEqRYPXks9r3rr/fOLPO
	 bWP4k0jCifChGIaeh2wY3DIhTKJcuMHARaycBYolgoLzDdDoJ3u6YIB9KMK88G+YTY3dx
	 1eQcGR2IEm2d/GCC/esGZV8UmGS7ydNBW4fprzybeUCLlL/7+YMJ/E8i7mWjuIM+7FSKS
	 Hr2Dyq6TKzaqA7NLB6VtCJQmzWRe6jOUdwK01KAYMjAWDXa3cvjt/RoFnlWR8vV/wIOuT
	 T03Hcvml6DyA9CBKqj4sx+V2+nyLDQusTmZxCCPOrsBzyuvn4f3F9k+oDhyJcEqBYGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qCNk7jGS6fXZhR+wJHi6PJiI81tLPz6mSH4iNJk9wHU=;
	b=xYZc3EkqamsogCcuTDShX1wg3fv9lURSRBxzQquStCqhqKvcDPZZCpHfy6Toc+wOo8RW
	 5OiDsVtXUqhlqLy/TNL0c2hhn7mrqSMY1VvFKFp9gyFHsZR9ivpEmgDWvcaLCYH2izEX7
	 l39uRt2/i1ZmvxUvVafhJJuDL3EOw2GmTEpp3dIvbodIyMj/zQL4TZjK8pmhIAb9oDW8k
	 SjDNL4o54L8F+sxt0MQzOMzGVk2fvPqiRW6ThertV3GQzT9p3Ie9pEMuEaKhPDOHnacZ/
	 cg/v9a32Z/V1ujxasg0JJ2bpnz0GAgQJSFwmQf88aTJWkKUa6XLmflqcvaAch0Betdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iH+x4G33;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3639606A338
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 15:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3639606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iH+x4G33
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so459896c88.1
        for <linux-cifs@vger.kernel.org>; Sun, 06 Dec 2026 07:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572384; x=1797177184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qCNk7jGS6fXZhR+wJHi6PJiI81tLPz6mSH4iNJk9wHU=;
        b=iH+x4G33OxF2msvjSWRDt+jRNKLQkPKBzkRfhoJzWrr8UpQHHVCUH4ztr5DoS/I8i7
         2vdas1S2pdEENohZPeprxnWb/W2zbABbS5Hiaya1jopJtewj85c0UeKQvyV6glGNZUqw
         +1kvYGkZZWC6ogEBVxo3+m/zA0X+cFFzkURlgqYrbd/UnHUgVq2ZwpbiCgmiMRCLzRKr
         g4XXTvFLB14he0oQEuYSKWU53yygnigjOkd+gebftVDb2txam4A9dTq4D/I3Sk7JqM2y
         SayWsfRpUhIdz6ONRGATZm7LwGXxMuUZkvrdmbEl4wqcjDno95/lVkcFTtPCt0y1UCtv
         ndLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572384; x=1797177184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qCNk7jGS6fXZhR+wJHi6PJiI81tLPz6mSH4iNJk9wHU=;
        b=msDSOkAeYbXoq91Z3Wa/b86IidZJX+UhqOESL5UQ5GfSwo89g/8KPk7dRqvy8uONxV
         K7NPw5wtOFIUUZkrskBebyImZ3XBjMiHCES99HoMk0grMZOfnjKSZ44EJPIbDU5CVmmq
         eJyDKZ2n0ohyIcwOsiQ3N0DilcikGMBpHrfYrNfMfeBzyzDDoJKQ28hPyFVtIQCBStZk
         8hzN66GcEE0Ii/p522c2fJpy6RG8Q1dmEUwn8FXH0wzuN4045+u/fnyzuV1BXMJSCADj
         e4Cu3SedD8vd86tKVqtFAkJMKx2OHlI0upXa1cvLbdw9uDcZO+3eqo4DTKF2QEKme9Pi
         fWLw==
X-Forwarded-Encrypted: i=1; AL+hErG3OG8P5hM4dqd3ytiKIrPkK1pZWBx7bWpYq4vjPywx9e70K7/huVxV5+pogQWr6VI0nBfxWQYmPCuS@vger.kernel.org
X-Gm-Message-State: APuU4Z/6ZlCIaawH/mldq3BN8Gmn32qU21DlzTakSdFT1kn4+F6j+qY2
	392D2ROLEAsK/4uNpDrQ0frIxRv4qicJsaWEwxBLJ3mcenNKjYCru07KO19GZxHw41NGUA==
X-Gm-Gg: AZFdTZdn7jAdXKriDCt6rt4QnJ8tD/7G10c8dZim6ixswRY9trL74SexgZ3mqBJPhVO
	ylLeBq8xtqfkgUH3MkAAT+cwr5TtmHH98k1PrnToPydj0KlCHe7ZddH+Mb+5UYkEa5X1twXYfjJ
	S5dzRmrkwBnC69CUdolT7jmVrL00KIzcybFAlxhi6vZsdYw3x/o+thTnXOVc9yBlFMCecFGBk1M
	L2+AOsfzogxTMlgYyJxka/DSuZpJZnT9dadman89x1LsfitFg3E9FJCzs18Wm87kf9Jq2kEF52U
	W5xAGPQsXDROriwyHYBtwHSe31Ox2txZTH3nI7u05xzheOAqYwWDfOXcdnQbXPctIlHpUrqVEd8
	OVJ05Vnr1Rk+ylIRQPhHygXmqOZkyu0VyuWnYXDMpysHgQjIZOJv+L2P9DpZTfd+cY8lKUyPDvN
	cOIWdimvPnNf2Qpti/6DvOXZKWHYQm3Ne6HBrQtl9lSpwjaYKOhS+Ka/jZ3cbDmyel1VYB/Y0X9
	NVRHRNQIHJWkA5VLADigCLLTfScbaH1Ekooi6XL/jtOAUCIEk8RI6e2lAX746pAdituGjlHpjRU
	YBRiFsCcEIbwL54HDQBn0KBRzgS76RPee8Z8Rfc+qqfDrCyMjSLTnx5ixbFAd+zf4qQizatki+S
	mHXzIpkOKeo4mIDGHxCCUmFQ4JbfMMKPj5WFl+8Rxgw==
X-Received: by 2002:a05:7022:150a:b0:14d:c7ae:85dd with SMTP id a92af1059eb24-1b5e6645a46mr3447600c88.7.1796572383831;
        Sun, 06 Dec 2026 07:53:03 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm26652715c88.2.2026.12.06.07.53.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:53:03 -0800 (PST)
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
Subject: [PATCH v4 2/2] ksmbd: refuse to open an append-only file for writing without O_APPEND
Date: Sun,  6 Dec 2026 15:52:54 +0000
Message-ID: <20261206155254.47001-3-dennylin0707@gmail.com>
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
reading. An open that had no read access was write-only and could not
read the file. Without the write rights it is opened read-only, and
ksmbd reads through FILE_EXECUTE too, so drop FILE_EXECUTE from such an
open as well. Refuse the open when no access is left. The maximal access
returned in the MxAc create context is not changed.

Directories are left alone: an append-only directory still takes new
entries.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v4:
- Drop FILE_EXECUTE together with the write rights of a MAXIMUM_ALLOWED
  open that has no read access. In v3 such an open went from write-only
  to read-only and a READ through FILE_EXECUTE returned the data. That
  was the case for a user who may write and execute the file but not
  read it, and for a stored DACL that grants write and execute rights
  but not FILE_READ_DATA.

v3: https://lore.kernel.org/linux-cifs/20261204211104.93304-1-dennylin0707@gmail.com/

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

 fs/smb/server/smb2pdu.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index a5142cfcaccb..f2b245759a3d 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5168,6 +5168,21 @@ int smb2_open(struct ksmbd_work *work)
 		maximal_access = daccess;
 	}
 
+	if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE && file_present &&
+	    IS_APPEND(d_inode(path.dentry)) &&
+	    !S_ISDIR(d_inode(path.dentry)->i_mode)) {
+		__le32 asked = smb_map_generic_desired_access(req->DesiredAccess);
+		__le32 dropped = daccess & FILE_WRITE_DESIRE_ACCESS_LE & ~asked;
+
+		daccess &= ~dropped;
+		if (dropped && !(daccess & FILE_READ_DESIRED_ACCESS_LE))
+			daccess &= ~FILE_EXECUTE_LE;
+		if (!daccess) {
+			rc = -EACCES;
+			goto err_out;
+		}
+	}
+
 	/* MAXIMUM_ALLOWED may not have granted the requested DELETE */
 	if (req->CreateOptions & FILE_DELETE_ON_CLOSE_LE &&
 	    !(daccess & FILE_DELETE_LE)) {
@@ -5262,6 +5277,19 @@ int smb2_open(struct ksmbd_work *work)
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

