Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215095;
	b=E1PpCRsVQDt+1dCx2SICFYHwimcle0VkDcUVajLU7yQWRIrMeR4+gNIlQNHD0Qxfhs7y
	 2qmLbelwy2VM6+vFJ9ZiVmpJusyhXKGg7O+Z99iUv8HQj+YIiEHC4jEuV+VtIhwgnoeJb
	 +iYo3nrsvvuSgobKsCy4X7ZCPMtqLmIlvMNytZ02z+Yfrey14Oh1UmXjRa2uUShwPtD1G
	 58FEdlanpAI9fwm9Gij3fA+6MN616ECW/b22628V3Vhpt3Q96VbKfTrOtInLMn3EqOiOn
	 Z6bdhoppqtjDJNe3FAh4WokldIYL7r2z/0KZP/JXZUTjdpNr7JLc0zSSbyeWm7Kx1cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wIlbAu9qsWZUhzpDKWW7GmhLTPObptXoCC6zg+az9Pc=;
	b=5Ju9TSQKeSFMmHEcNd5Lq0rHsUKxeoltjUvXhP43pmt2U1tgsIVL2s4Mrk/Zgjn0j0ia
	 ziI9xtvl7GSKC3m8T1k3A5OQBsb45lMlIZgMSMmJgOC1thWsUKOPz3ALpnnFpoCNzkdHg
	 Zb8UYhbh7ODP3e+I+UF2NV4/zKtbOH58GmKS/9OtqT5miQqkTro3ESCnMrFgHaxSb3vRu
	 jzZ7qlBVXXK6hRmqTGEiJRFOaTmWPivMDi0Z9uaE2ibiNapkG7kecyO/KsJ6CggtgewHy
	 LZm7nHt7dI4Z+7RcE0MFUA4mcFDoNRMRs6HNBGiFVQyBeLHsdZP92+YfIcb1vSKFdOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UC3t/CO6";
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1FB606A327
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 02:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E1FB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UC3t/CO6
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93f3c616c84so220439285a.1
        for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 18:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215093; x=1797819893; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wIlbAu9qsWZUhzpDKWW7GmhLTPObptXoCC6zg+az9Pc=;
        b=UC3t/CO6UyyMcNa5sKvrC+VY9rVM0c57NmjtKFEzwKi3R7mJbLDGOG+MWePik1UQJ1
         +YO0i8JJ1n+kN5XMhr4eaONGBeBr7Z95DDGhGTO7Cw0ebQzpn3vLdDSAXjgLkqdZSbFU
         J/RqJJVuTJfnhBOloVi4bona7Y0Ef0yVYpgL6UrnNgPkTDFznaaU2C/H2gndQI2yoSnK
         Mt9bzxX0DmmsUOg8lPU1TG9b3m2PWvyHlU0ex/SEiaN0ga5gCb7zXDouhLGprpoE5Yg+
         aM+G6wHxPPTZ2INMANGahyP78QnWx5iekzhVdHj08ACfkZPof5Gbzpfe3xNyiUMTJGDd
         jf9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215093; x=1797819893;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wIlbAu9qsWZUhzpDKWW7GmhLTPObptXoCC6zg+az9Pc=;
        b=FUVw3VddCPTJXs7JeGr/G0MedeIkopXQcMIkkl6nMSqcl1ZudbclDpBvsm6EWR2TTc
         0XgeCAkWwFBU5Ws7Xd/kdPGLjyat0GaA6LkbffTmPWRfZ0DQIw5vdC08JYa0vd3IkLxQ
         3tj1rWwvKlzBra6covaQCQVNxLqJ4Kf8XSm8NjAHEJAPx6GycGVo9cNo7gomADDMde9x
         L/hCuUUM5uGSl1Y/Uujb+iMttT8Fp+YJyN9Nty22940OVKAzYlQFqgcyQ5ep+Przh/zB
         9555eNWf97xLV3nTG/d0w8HAXLrxXNqI1wc8MZvnV0ySAEjx5tX7KHCij4hJPDABDf2/
         C2sA==
X-Forwarded-Encrypted: i=1; AL+hErEUwezh3dWqzOupY048y9cx79OHZ0/MYdOJjENyUdJG/PgE3731Tan8P3BMq6oxIxPFpoogzZJQMmW8@vger.kernel.org
X-Gm-Message-State: AB4q+uGXBXwlDOIS9Bial/Q9WB4Ts6ito8Iztm7bsvrkK78AqTPehnqD
	C/TET1WhXuK2ccQjFdTCFFfjyJUgUy/iegOawqh0YkQsudF/7GmlMTRz
X-Gm-Gg: AZFdTZe09tHdcGhvI1HK2bBmGhmFU9UOh1Bjd6ivf+wzJtfdftflLxpWZlwHxoPbGep
	dzew4UyOrzAVKPqQjFiDfapdzxLAw3IJ3osIH41ST2YAAmEAGkhC/000GRdJQQTnmxfpQIIcmLt
	Q/+VxUAgJ4yOMIp0bHwlIGti33/XAHpX9IUFczD0p+xBmDAXZdSx8jH6gSW9QJOprLUeLQoIKys
	FFHQ+yIZVkGO57c8UgrDuAH51xz3WUtNo+GtKEQToLhfb1W7FF9caO9JUuHlwtaoVcbQ31dG2I5
	Fa5pYjCzzSdy7bukpZveV4UpNG7cUHL33jemIjClRM5m0pdhCzVh00+OjLyPDmRY4IbTzHbwWHx
	t4/KLtVpcimX18RawPD717iy69BGn6h/hsHpuSJuJWx7eMFMSRoC2a+rEgdnD+ELs59QzXDujCt
	6OaLWnynTva4R0nGA756SpM2sGjWtzolF6EdH7s48TOk+2obNv5z6wu0yN+rHVdAWxyQ6Waeun5
	33wV7FrbyhMQH5KYI+GZVxVjklU1n2pA7v3NJiKfWjYBo2bffVfzsGdhHy0yOB6RES/i3UBfVUJ
	Fa385nl0awvYdLbbqj9XIlMzwTdrx3FuEsAX5NfL61mCKKOtWBvmYeFd
X-Received: by 2002:a05:620a:172a:b0:94a:9c0:c337 with SMTP id af79cd13be357-94afdea5501mr1109729185a.46.1797215093413;
        Sun, 13 Dec 2026 18:24:53 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c27323c25sm281866485a.22.2026.12.13.18.24.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 18:24:53 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v3 1/3] smb: client: flush dirty pages on writable handle release
Date: Sun, 13 Dec 2026 20:29:55 -0500
Message-ID: <20261214012955.5b695b3a296140d3@gmail.com>
In-Reply-To: <20261213210826.8512c0d642c0a504@gmail.com>
References: <20261213210826.8512c0d642c0a504@gmail.com>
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

Dirty MAP_SHARED pages can be silently lost on munmap, process exit or
unmount when the writable file descriptor was closed earlier, because
later writeback finds no writable handle and fails with -EBADF. Start
writeback with filemap_flush() in cifs_close() while the writable handle
is still open and the mapping has dirty pages. Each submitted request
pins a writable handle in cifs_begin_writeback() until completion, so
cifs_close() does not wait for it. Using WB_SYNC_NONE avoids waiting on
writeback already in flight, with the known limit that dirty pages can
still be lost when another writeback holds the inode writeback lock or a
folio is already under writeback.

Found, written, and tested with AI assistance.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org # 6.10.x: 1d1981b7910c: smb: client: fail writeback sends and reopens fast when the server is gone
Cc: stable@vger.kernel.org # 6.10.x
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
v3: filemap_flush() for all callers; v2 2/3 & 3/3 unchanged, not resent.
Base: cifs-fixes 54313633605a (for 3/3); 1/3 needs 1d1981b7910c (v7.4-rc3).
Tested on 54313633605a (arm64 LOCKDEP, ksmbd): mmap exit, munmap, kthread.
A minimal reproducer is available privately to maintainers on request.

 fs/smb/client/file.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 0e96ed880..a185ce062 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2032,6 +2032,14 @@ int cifs_close(struct inode *inode, struct file *file)
 	struct cifs_deferred_close *dclose;
 	struct cifs_tcon *tcon;
 
+	/*
+	 * Start best-effort writeback while a writable handle is still open;
+	 * each submitted request pins its own handle until completion.
+	 */
+	if (file->private_data && (file->f_mode & FMODE_WRITE) &&
+	    mapping_tagged(inode->i_mapping, PAGECACHE_TAG_DIRTY))
+		filemap_flush(inode->i_mapping);
+
 	cifs_fscache_unuse_inode_cookie(inode, file->f_mode & FMODE_WRITE);
 
 	if (file->private_data != NULL) {
-- 
2.53.0
