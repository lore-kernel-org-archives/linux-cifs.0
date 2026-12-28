Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480799;
	b=SDXix4wDnH8TLEoZoyoG35h4zN5oVD+/1WcqeARueAEdBLmRzHe1IKlOyjvHXNl+pasn
	 mB0x8v0pG+fsWJIuTtee1fivudNqYB0qZaFm+W/quBQ0tnjJ4kRby9sY9mcEYnJzr7PHe
	 AjAqrb3fUT9rMCIQAO6EFg5Mzw86do2yuCI9bskCXgJwoVyf5JrGmFvVV9UiOOX+jqq/J
	 ag4N2JYbvLtZnZkSDRmWWrAdXDF6ibrNMasQDFdWbXhGVikM25gclPCrzUptOBs/9W7G0
	 VvFW3c/JYWj+r8I0oss/+RL01SmXgZpOrLEjffuX7m3EwlrXVAVC14EzJgvSu5rQ70Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sn1HChjnesFs9zB9kvfs0wBHApkPhsOzPS47wFHIm/M=;
	b=LN5yNWyLeP0gyzBtWcLyIVG1zFK7ogVzM9zwxsY+lqc2ASIuXk8iX7Fr/QxUqywbZfjx
	 RflwdO0V4rCkjGZaZHLUF2bJirwz0Pp5vIqZTQOoTtpcnPSthM4C5HKvqB9eOnbmDAdIs
	 FZEGIDQ7jl5447x6JFHxAnvfrOr3lHkpjol44QDBTjp/aWC64Qo5N35IxXdjBJ6nOUh9j
	 /iDezaYOGGLIZFZkkTLwzAPme1RcjVyVhN/x7ADEEUkmnXZze0K/7cgKOIHD9vu5LL75D
	 kuUF62ZB73ZeE9iUktS+jXIh5QKZv/+PHplq7QLapEC+E+ikYqYlSCD54R3HO0/wArw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ikfUoaL/";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 089E8606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 17:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 089E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikfUoaL/
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so7378195e9.1
        for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 09:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798480797; x=1799085597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sn1HChjnesFs9zB9kvfs0wBHApkPhsOzPS47wFHIm/M=;
        b=ikfUoaL/nYztQAdLcGjR0MaoC1308fhzYD7eAZStDooodi/Zze7rN2Cyqb+JUllZOs
         SUfkrFc2bjx95NZ9ulk5s0HSCrK4gHQoyvjyao2JIGs3ZtEVBkdrEtIxOWhgOOmlVqfY
         Z9bvWPJAVi1EG8EzaA2dOvFmRNfw2HEPTwyG770kWwScItjSVXy//ohFrbqPNZNxohvL
         yAAzmB9VH6wO6QC49+iEZqd9dXHdeiac0wVo2bu0iXSTFQr5T0soC74hMKTqcbXMMc+O
         H6M6LJUxXwYJ4nsUa7ep9+b824OmJle7HRZNbIDU5cQwciSFk7lvufGIaG+qXDXXZdXo
         b61g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480797; x=1799085597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sn1HChjnesFs9zB9kvfs0wBHApkPhsOzPS47wFHIm/M=;
        b=CX2nCIOA6wf6be9yu+HLSAA/D546EkMX0TN7JHZT4kLjTsw5ssS+I69W8eHSfmj3G3
         sD9IuX3nywg93VGD8bwAHrIxsZuwAAmgolb9gb50busPaQCcyFpsvMj/OXRqV8OqbSzB
         oooZLHV5DA0NojaGcNqdIl5N2jK4498YgW7m8KQnDqBIEBSfiWQfidUIzYKdGjF1L4Yx
         IOOwoDU+08uYcUMIGlYTMfTomu+kp3jd26EFt5LWP0wACn0wfPdj1DH1G/aHI+/7nssJ
         hm9tB+hT2AuBwnYcY+c+64pWZcp0KcbZqR6TALbc1UAH8+rZ1Rzxodmfv5yg57mAcwtY
         K70g==
X-Forwarded-Encrypted: i=1; AL+hErGsfX3Ji7aGmM2EurBHPWvXotYQpZr2VzuhnV2YY0FhNsZKaG2nDUngwuVGm2ZLv2mSfX/LzU54UvQr@vger.kernel.org
X-Gm-Message-State: AB4q+uH9Wan2zZnKC327XaqLJQ30LgrG4LHCj6JIYQCRm4Q11Ft+LxCM
	ilZvdvZBdylbbnlVBUkYSw1k5I9NEI+t6+jxtSk/bS5UgANXncliAv5C
X-Gm-Gg: AZFdTZcDKIW+KHn08rXelQoiB8tUYATtP94doAjKhDXxzgrK43jZBf4mr1xbsjGyxJl
	2kiao556haXrw5367dqz0tcyJtPWTNNe2Tt8V/8WqdJ/oR+0XQFcAB7bqvuyEGCX/5V+oOobAIG
	APbH/9IymvydBu1asHIro/W2YF2k8wWTa/e4PjArOaedW9u7qIz+xnPPX5FlEjNslZaLE34fh3k
	oJNfp7z1ryUSX9s74RZ+Q6u8FlJ0/jtd/yZ/fr5slACztW1I10g+AnM/Bz+ekyhFSI8OXxzciV4
	29DOBxl294eBYtLXtwK5eUimcjYfN2fRPOP8dtrMta9scc5iWuhHK7bAEeRUWKEGETVF934TYCa
	ORsP9H61QHf4js7RhXcxu+es1EsBnmoMcLuWyNamzNIFSa3PJF+Kw6/+T6i9hmxYSapY80GcZ61
	qHTHrD7XhcKFjk0bGZ9WcLtPAIqpDE16FYHCrsXM9r7dEHKDvEaqh8RUIzNCJgPqPaxdImRllww
	hqZKDVHlD4MGACyHDVTVDu9+Zbi+0zyb1wT7vKpvbK6B1YocnwXZfsswxcMAeeGr9x5hUsM62Md
	vcPROi7uTBgo3kMGJFKJWUCw7dos3KA6pF/t0LEKeMmRt/3BQ9rmyV+1o91WPXxNb4cWR6xCjSv
	VFNVAVF1klEy/pETlZZF6CxVKGhl6R3FMS8/ggwlon5b9GFq4KsnZzY4hy16X8lNEXX7lbMLf9Q
	==
X-Received: by 2002:a05:600c:34cd:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdcf8e348amr355504365e9.27.1798480797319;
        Mon, 28 Dec 2026 09:59:57 -0800 (PST)
Received: from blackwall.tailbdbaf1.ts.net (185-73-105-58.static.wolfnet.cz. [185.73.105.58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm494122595e9.2.2026.12.28.09.59.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:59:56 -0800 (PST)
From: Vladislav Lesnichenko <lesnichenko.study@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Subject: [PATCH 2/3] smb: client: clear setuid and setgid on FICLONE
Date: Mon, 28 Dec 2026 17:59:07 +0000
Message-ID: <20261228175908.462730-3-lesnichenko.study@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228175908.462730-1-lesnichenko.study@gmail.com>
References: <20261228175908.462730-1-lesnichenko.study@gmail.com>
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

cifs_remap_file_range() changes the content of the target file, but doesn't
call file_modified(). So the setuid and setgid bits survive a clone, while
write(), truncate(), fallocate() and copy_file_range() clear them. With
modefromsid, where the client stores these bits on the server, generic/673
fails.

Commit bf3c90ee1efe ("cifs: copy_file_range needs to strip setuid bits and
update timestamps") added the call to the copy path only.

Call it before the invalidate lock is taken. Clearing the bits can make the
server break our own lease, and the break may have to invalidate the
mapping, which needs that lock. It also has to come before dirty folios are
discarded, as it can fail.

cifs_file_copychunk_range() calls file_modified() with the invalidate lock
held and can wait for its own lease break. That needs a separate fix.

Fixes: 04b38d601239 ("vfs: pull btrfs clone API to vfs layer")
Cc: stable@vger.kernel.org
Signed-off-by: Vladislav Lesnichenko <lesnichenko.study@gmail.com>
---
 fs/smb/client/cifsfs.c |   17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index d1c12eab3df0..3e49f91179b5 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -1521,22 +1521,32 @@ static loff_t cifs_remap_file_range(struct file *src_file, loff_t off,
 	 * server could even support copy of range where source = target
 	 */
 	lock_two_nondirectories(target_inode, src_inode);
-	filemap_invalidate_lock(target_inode->i_mapping);
 
 	if (len == 0) {
 		loff_t src_size = i_size_read(src_inode);
 
 		if (off > src_size) {
 			rc = -EINVAL;
-			goto unlock;
+			goto unlock_inodes;
 		}
 		len = src_size - off;
 		if (!len) {
 			rc = 0;
-			goto unlock;
+			goto unlock_inodes;
 		}
 	}
 
+	/*
+	 * Not under the invalidate lock: this can make the server break our own
+	 * lease, and the break may have to invalidate the mapping. It also has to
+	 * come before dirty folios are discarded, as it can fail.
+	 */
+	rc = file_modified(dst_file);
+	if (rc)
+		goto unlock_inodes;
+
+	filemap_invalidate_lock(target_inode->i_mapping);
+
 	cifs_dbg(FYI, "clone range\n");
 
 	/* Flush the source buffer */
@@ -1625,6 +1635,7 @@ static loff_t cifs_remap_file_range(struct file *src_file, loff_t off,
 		CIFS_I(target_inode)->time = 0;
 unlock:
 	filemap_invalidate_unlock(target_inode->i_mapping);
+unlock_inodes:
 	/* although unlocking in the reverse order from locking is not
 	   strictly necessary here it is a little cleaner to be consistent */
 	unlock_two_nondirectories(src_inode, target_inode);
