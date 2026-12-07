Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.101.131.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635294;
	b=BL6LezinIru4ioijOZtxq7RXE+NxEepIJnPByB6Q6NpEOV5QTpDw229FofkfZvoP8Yp7
	 Nss/gCub9327bSCaRvGSMV7rmY8FjjXWxd0OdbOhc2mdwTao6aKCdQJn+Hkgub7fIu1VV
	 eAMCsoQeTRq9dbmGnGpiHxyvQikCDMhRCbEH09bgBTnf0ytwFlzGNh8x/0/KrCIfx59q4
	 vaEOXtkpSTjlmvznqUjd/bUN7B0YAHKI8PFkCvBR84pcS4j/SKBB/GC8Ux1IDksGychBA
	 D59TxiDsPKLqMsDkwvikYC7lcpuA3ue0I5LKBWbOdO+pU09SCx3VYqwpFK19iEOU4yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635294;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c9tiU4bW8mwrPwKwgNbvhFYNJvK1us/q/7LEhfTZWME=;
	b=yNSy4c+i+3+GDIAG+rGCQgtgUFMclWXg0W7Vsea97KgGx3guBW6DQgLP1c4nrXMS4bYO
	 ufN+5YCDBoJuglkQmNAh90I+eR17nYk3VHT/CkyreYhj35KNKm8PUaR+9mLDE3X+UCYOi
	 Y0e/k4G8pzMoghlopAQu0iIDw1N1MuhmoOoOh51LU60lkCBjCH0MB65+QYUSO2ZFZCKoT
	 nxkhvbaz0c1N2OwT6FDRikvjN8xjHw6nmvk6OS2QFf91XHszGzsphnp8a2TZcCb18oU1y
	 xUYd4CItASD3h0pfC2hxFfbnwCoDxHIXA4JM6HeYYTBHLJuLa1sozM05rfaQuG6yKag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrix.com;
	spf=pass smtp.mailfrom=citrix.com;
	arc=none smtp.remote-ip=160.101.131.9
Received: from na1pdmzitismtp02.tibco.com (na1pdmzitismtp02.tibco.com [160.101.131.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18D9606A31D;
	Mon,  7 Dec 2026 09:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E18D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=citrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrix.com
Received: from mewpvdipd1070.citrite.net (unknown [10.113.40.46])
	by na1pdmzitismtp02.tibco.com (Postfix) with ESMTP id 135D183FA8F6;
	Mon,  7 Dec 2026 04:19:29 -0500 (EST)
From: Mark Syms <mark.syms@citrix.com>
To: stable@vger.kernel.org
Cc: Mark Syms <mark.syms@citrix.com>,
	linux-cifs@vger.kernel.org,
	Steve French <sfrench@samba.org>,
	Paulo Alcantara <pc@manguebit.com>,
	David Howells <dhowells@redhat.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH v2 6.6.y] smb: client: don't truncate the file when punching a hole
Date: Mon,  7 Dec 2026 09:21:24 +0000
Message-ID: <20261207092125.61137-1-mark.syms@citrix.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204103838.830548-1-mark.syms@citrix.com>
References: <20261204103838.830548-1-mark.syms@citrix.com>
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

After the hole is zeroed, smb3_punch_hole() moves the server's EOF out to
cover dirty data whose size update the local hole punch dropped, and
decides whether to from the netfs remote_i_size. In 6.6, cifs tracks the
server's EOF in cifsi->server_eof and never initialises or maintains
remote_i_size; only this function writes it. So the "extension" sets the
EOF from a meaningless value, and for a file larger than the hole's end
it truncates the file there:

	truncate -s 64M f; fallocate -p -o 1M -l 512k f	-> 1572864 bytes

qemu passes guest discards through as punch holes, so a guest's first
discard cuts its image short and every block allocated above the hole is
lost.

The extension has nothing left to protect: commit 216e46958605
("smb/client: flush dirty data before punching a hole") writes the dirty
data in the range back before the page cache is dropped, so any size
change it carries reaches the server first, and dirty data beyond the
hole is left for writeback to extend the file as usual. Remove it.

Only 6.6.y needs this. The extension came with the 6.6.49 backport of
commit 416871f4fb84 ("cifs: Fix FALLOC_FL_PUNCH_HOLE support"), which
upstream builds on commit 966cc171c8be ("cifs: Share server EOF pos with
netfslib"). That commit made remote_i_size the maintained server EOF, so
mainline is correct. It was never taken into 6.6.y.

Fixes: 288d398df80c ("cifs: Fix FALLOC_FL_PUNCH_HOLE support")
Assisted-by: Claude:claude-opus-5-5 checkpatch
Signed-off-by: Mark Syms <mark.syms@citrix.com>
---
v2:
- Remove the EOF extension instead of re-reading the server's EOF before
  it. The v1 query needs read access the handle may not have, adds a round
  trip, and races extending O_DIRECT writes, which do not take the inode
  lock (sashiko review). The extension is redundant once 216e46958605
  flushes the range first.
- No longer depends on 74f39fa28286.

v1: https://lore.kernel.org/r/20261204103838.830548-1-mark.syms@citrix.com

Tested on 6.6.138 with the 6.6.158-163 smb client fixes applied: the
reproducer above keeps 67108864 bytes, and a qemu-io discard/zero-range
pattern test verifies clean, both O_DIRECT and buffered.
 fs/smb/client/smb2ops.c | 20 --------------------
 1 file changed, 20 deletions(-)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 84acf669f88a..e985247fe077 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -3363,7 +3363,6 @@ static long smb3_punch_hole(struct file *file, struct cifs_tcon *tcon,
 	struct inode *inode = file_inode(file);
 	struct cifsFileInfo *cfile = file->private_data;
 	struct file_zero_data_information fsctl_buf;
-	unsigned long long end = offset + len, i_size, remote_i_size;
 	long rc;
 	unsigned int xid;
 	__u8 set_sparse = 1;
@@ -3406,25 +3405,6 @@ static long smb3_punch_hole(struct file *file, struct cifs_tcon *tcon,
 			sizeof(struct file_zero_data_information),
 			CIFSMaxBufSize, NULL, NULL);
 
-	if (rc)
-		goto unlock;
-
-	/* If there's dirty data in the buffer that would extend the EOF if it
-	 * were written, then we need to move the EOF marker over to the lower
-	 * of the high end of the hole and the proposed EOF.  The problem is
-	 * that we locally hole-punch the tail of the dirty data, the proposed
-	 * EOF update will end up in the wrong place.
-	 */
-	i_size = i_size_read(inode);
-	remote_i_size = netfs_inode(inode)->remote_i_size;
-	if (end > remote_i_size && i_size > remote_i_size) {
-		unsigned long long extend_to = umin(end, i_size);
-		rc = SMB2_set_eof(xid, tcon, cfile->fid.persistent_fid,
-				  cfile->fid.volatile_fid, cfile->pid, extend_to);
-		if (rc >= 0)
-			netfs_inode(inode)->remote_i_size = extend_to;
-	}
-
 unlock:
 	filemap_invalidate_unlock(inode->i_mapping);
 out:
-- 
2.56.0

