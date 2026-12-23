Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012915;
	b=dgLxiKtcXFY5zpVjDrB/DLE6y1cm5VM/GWP9zvE0b9zOY3pL3Ojpl9+XG9fkbs8r019U
	 T6hxj/vd5y4RgDyEI3NzFnM4TNwhFjqGayQOoZOf0B2HS8PAVb7oQTChiTmdbSXV/9eTf
	 S7eh11k7oK33GdSUaUPmdl3hq57IPpXN+/G8FJQBPWE+04OGHMj25pIm7eCo4VBdAuplQ
	 YCuYIBQe0ZokCxCf6jIyWey3iKoWixcTQ1u/JV9UigNmB/LWYc6yzmY7ZKui6AXKnVtWz
	 poalR1K4Hxx8SqsW8I8PuTZ8m8Ao9VN+lwLQgyz05hzXHOI+kxdzSRWsShV/ir7r5EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8XNae21dH+QNL8VOry9JvO9s/QNObDlaY5MDivRJQGw=;
	b=UmoTEOdbchcsopHn6xfYgydLfeV2d6+SNMp9w8G5QuxW4cFlKEqREVK+ezXxlN1ye55K
	 r09H9W/q1NInOFzgjxYkSZ6TODNsqBvJpBJc03D1nTjzTH37ONO84jcYY9tB5XHV7WDXe
	 MOLKu1MPvtpCr2iAAVgJrjEFGC7dTJqn9r1J1tqEXC/3H0h6KWqErTvHuW5voIeDgw1ln
	 4vM7VmaJDsVf9X4uGTrC0rLglgguGwE4mgZo+jS2sb7R/M989wfXo0sQIG/SmZJcslh29
	 XoRVYyQoCijYG3KvMjDR3Nl4udmVIbrRJnbX+UmyLgwQQEuYxQT3vihG9oXL0OeBTFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tDj36yoW;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D13606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 08:01:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tDj36yoW
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2279779c88.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 00:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798012914; x=1798617714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8XNae21dH+QNL8VOry9JvO9s/QNObDlaY5MDivRJQGw=;
        b=tDj36yoWSirWWwzx1OcKopH1Rx6Pt9jAI01+NJj0WWSdTgjLnWP389EhALE48LaRa3
         SLvomg98jAqAbVmYbXv904oqxCizAa4RFjXyhNwhUA2KvML+fi8ierqHlOK2izK0EgL3
         7Jz2cSHwyeOtn8eHH6EmN5dUeCoinKNLZAzIPQvyrwuv9q+cGAmTrV4BDeBLpqT993tC
         L0KlRF/Is8ySE9GijjVivMw4kMRUR5OX4jl5Bc6X9OPE3qN28+D3C1d3yNdNdukqD90c
         rGZAVSTdoqJve30hkFtSkey70OeSQ4K+gj80jq31siRoA47tkY6QLqrS3D3f+ERrEztJ
         5rIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012914; x=1798617714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8XNae21dH+QNL8VOry9JvO9s/QNObDlaY5MDivRJQGw=;
        b=sBVYlWlCJPRv813xMQYOjwiizM8FOfFWOPUQbWl47sNbSur4RTqYi5auSTskHNt8N3
         Sn/AqsDAo26VmT1Jpz6xDvujP6qyo6OWXMgbD/J+yyQZMblx+rs0T7OSfzycmiISBsE7
         9Dp9bLLOrJYPu02LhfyuWW4yuhnBr6rP0Pm0kLGJiGisexeEwgXHKM02DkRW0LhjTiO0
         KZB2T+ZTZLd7G/F8c+3hHL/twnyyVLS+EToRlysWdQHr09T6Qx3UPaOli/7xTYxshxqn
         0Dh/Cus9yZozEfkvThXi89orm1CpKjy5gh5BPd4L4u4czsrD9Aje07Ht2SlZYtJS9L4G
         STCw==
X-Forwarded-Encrypted: i=1; AL+hErG1LBs8LMp3o0/ov7B7Y2dAeF9Szr2RT0NghOHy2jeSv/cF0vqN9i+Fv/WKLJ812QX2cWGwP53GNniJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHo+5/27U6BeSVuqtelkB849Bi5+MJrr2FWuUX7jJuMrxdFthjw
	jr053iMYSKjGP9g4KxzRLTnPK++gulP/VyCul0BlRch7wn72g6vMQf6xnXafvt+4zfQ=
X-Gm-Gg: AZFdTZfVAReYXEvsSFkfN/wd19fuQBl7z9B4zRlIonDAyoJ7eMgcMcAFQPktQJu9N9p
	q0FoGTVoraSnlAGO/U+HWoWgyJbVLBnzsueZRu9/ZlnxfcbcxounoxcqMaAqpJByyh4oEGC1TT9
	+BcDDWxQ3I36xXSujhW5EGPGbtoyFGgGH94uyY0jAHie0jERvPvthPCjfCHk4V8CWSOLrJuLYOv
	mwrT2ZdwcP0zmopp/qg3oQ8ZaujUZJXMpKkhKBA6SYXEUtmoVrjZw40apC953FlMXTIImjbaDfq
	VDtOOeGEu+V+kA2g6hBcjZg61dPdzZevWhTMpBYDt382J1PHppvUebyJfEg3t00slf/H5AI9T8i
	nuufnGGSqgERHrfsitaS2ODe/EIkEn9Zs/7G0KOsE5MI4iGqV88Rdf+yzN0rO0NuihtCbjDdPVX
	9oAnR2acBDJQlkTdL35XrMYyTe5eNQawPo+mqXuM/xmwNmhjbX4UgocPp3voF8GdXoFI1NxUqYE
	MQqbAvWHxrJVu/zzwlfHg5n2wzfsPhlVp9I9zjq6jsxOskYs8hlR1jGI3GZiKXcAv+Y0vCPTEMm
	3VG6rb6gkaWG1LmGa7i9YhHPhjw9vUNw4p4umIJMKSUU2D6dM6UBdMN2d3Oua+UdKsIglN55mfO
	Afv44HwQjhWgwx/6/CLisWsE=
X-Received: by 2002:a05:701b:4519:10b0:1c6:f29b:c3c with SMTP id a92af1059eb24-1c9b731bc18mr4159549c88.14.1798012913972;
        Wed, 23 Dec 2026 00:01:53 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm38210115c88.9.2026.12.23.00.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:01:53 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] ksmbd: keep the file position when clearing sparse
Date: Wed, 23 Dec 2026 17:01:35 +0900
Message-ID: <20261223080136.18925-2-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223080136.18925-1-choam2426@78researchlab.com>
References: <20261223080136.18925-1-choam2426@78researchlab.com>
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

ksmbd_vfs_zero_holes() looks up the holes of the file with vfs_llseek()
on the struct file of the handle, and vfs_llseek() moves f_pos. ksmbd
uses f_pos as the CurrentByteOffset of the handle: READ and WRITE leave
it after the data they transfer, FilePositionInformation sets it, and
FilePositionInformation and FileAllInformation report it. So clearing
the sparse attribute moves the position the client sees. Afterwards,
FilePositionInformation reports the file size instead of the position
set before, both for a file with a hole and for a file without holes.

The following change refuses the request for an open without
FILE_WRITE_DATA once a hole is found. Left where the lookup stopped,
f_pos would then show that hole's offset through
FilePositionInformation to an open for FILE_WRITE_ATTRIBUTES only,
which FSCTL_QUERY_ALLOCATED_RANGES refuses.

Save f_pos before the first lookup and restore it on every exit.

This patch was written and tested with the help of an AI assistant.

Fixes: 25e414db7033 ("ksmbd: report holes in allocated range queries")
Cc: stable@vger.kernel.org # 7.3+
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
New in v2, after Sashiko's review of v1:
https://lore.kernel.org/linux-cifs/sashiko-outbox-285232@kernel.org/

Tested in QEMU with KASAN (ext4, raw SMB2 client) on mainline
204d9a62039b, 5 runs per case, comparing 204d9a62039b alone, with v1,
with this patch only and with this series. Position after clearing
the attribute (the 16 MiB hole starts at 65536 and ends at 16842752;
the file size is 16908288):

- open with FILE_WRITE_DATA, position set to 4096, file with a hole:
  16908288 alone and with v1, 4096 with this patch and the series
- attribute-only open, position 4096, file without holes: the file
  size (131072) alone and with v1, 4096 with this patch and the series
- attribute-only open, position 0, file with a hole: refused by v1
  and the series; 16842752 with v1, 0 with the series. The same open
  got STATUS_ACCESS_DENIED for FSCTL_QUERY_ALLOCATED_RANGES. Same on
  an acl_xattr share for a user whose DACL grants attribute rights
  only.

ksmbd does not serialize f_pos between requests on one handle (READ,
WRITE and FilePositionInformation set it unlocked), and this patch
keeps that: a READ on the same handle that completes while the holes
are filled loses its position update (before this patch, only one
completing during the final file_write_and_wait() kept it). A
concurrent FilePositionInformation query can still see the
intermediate position, and a second SET_SPARSE(0) on that handle can
save it and restore it last, leaving it in place (not tested).
Restoring f_pos before the final writeback keeps the READ case as
before; I can send that if you prefer.

ksmbd_vfs_query_allocated_ranges() moves f_pos the same way; it needs
FILE_READ_DATA and is left as is.

Cc stable because 2/2 depends on this patch. Both apply to v7.3.10
with git am (not built or tested there).

 fs/smb/server/vfs.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 47681d3f3be2..36363aa3dbb0 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1125,7 +1125,7 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 {
 	struct file *f = fp->filp;
 	const struct cred *saved_cred;
-	loff_t size, pos = 0;
+	loff_t size, pos = 0, saved_pos;
 	char *zero_buf;
 	int err;
 
@@ -1137,6 +1137,9 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 	if (!size)
 		return 0;
 
+	/* f_pos is the CurrentByteOffset that clients query and set. */
+	saved_pos = f->f_pos;
+
 	/*
 	 * FALLOC_FL_ZERO_RANGE may leave unwritten extents, which SEEK_DATA
 	 * reports as holes. Write zeroes into each hole so that clearing the
@@ -1190,6 +1193,7 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 	err = file_write_and_wait(f);
 out:
 	revert_creds(saved_cred);
+	f->f_pos = saved_pos;
 	kvfree(zero_buf);
 	return err;
 }
-- 
2.47.3

