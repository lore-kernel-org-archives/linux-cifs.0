Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042476;
	b=fAHtOIIJeDnWsH0VSsIloue+W7g+Kt5gVcuOZVryWWdC1wt1nk1zCrNjfNrdJ3VKOjVL
	 2odu4Oilfob1kQSMKyIjDB7QwwNJv/aAiqiT2S019DqIyobXrPk2QcZjVXpQwe/YqN+yK
	 Im+pfKwuCA64Hp0BuBFrSx/8qupCDT37xS7j05tYKt52yach1TX3VcPHAHDFZHKgFlKmL
	 3JnxW0jYzB96Prtm981SWcxFK+iqOElHbXZw8zSMRKoY9G1jTJzM0VnQlTKFvAVlxEbWM
	 p1kkVY10OVt74Hd3d9hb+WQsyTBrAoukQKw0BMuu8GHjmY2eCjvvrOV2DFqFSyKKkRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kOqhgND2bwCBTydZd+gVRMzmM1tu1D6H4GPKVastDMY=;
	b=oHATdEj/tPogdZX6zUw0U26aEO2vm7+uv9hiDVpBdmBesSMgbBdeZrc3lLgYSFuyw0qf
	 0bhX9TuPFevq9i/xDsLhADrs/SHzmAxub7wZpGmEIA7EKiVMgBjkyjO6ikSrCP8B32+Sv
	 K4/IrIMOr40Cfj9UT6wnlBx7+WfkGwCF/jLm8m0IuXpL+avkNQH489reNhnXG7bjNfZtb
	 QXsjdkaFOWu/0KmHkCjRklxoY/YWi4ghbzwA6dzOfkuhoDK0iXTQSQJupDd+PX2WSBHiV
	 9mNA1x/zwk0muevcYCICE+0mJ6XKxMZxN9PYxOoNXnErk1kdyQs415yyjD6mxl1QhRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iiZBymNm;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF8D606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 16:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iiZBymNm
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so983914b3a.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 08:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798042475; x=1798647275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kOqhgND2bwCBTydZd+gVRMzmM1tu1D6H4GPKVastDMY=;
        b=iiZBymNm7lSNtWah+QQvUvfjX74QQPMM/NWKjuPwtjBz+3axP4c/lxqjeaBytLE2xX
         22K4Ry874XMw4kvU0EinTFaFgEVZ5up9LtCcCdbPWerWVFMH/s5CPqCbkWilQIpN6mmy
         JYy41pIplcWGxYCgMUB2Tj2dU/G1wt1mPrfadOL3XJi7j1zT0NRQ6ZTH3Hgbk7z8RHnn
         KbgPBi18UYNr9RyhmItEohKhgVc8nZ4mBVX2HISIXeuM6ZWYkJ0cV/bQBb2GIMlAqBbp
         6SyxNaDiT45ANZX8nEVTCAF5to9yUcwuhiO+379hKdEJJQcBoB9TXgEmYO0o+kZ2HYZE
         npsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042475; x=1798647275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOqhgND2bwCBTydZd+gVRMzmM1tu1D6H4GPKVastDMY=;
        b=I8TWgbu/rtjEsJfmz222x4exdv5qcG03/q2qlBWBHw/V6DxAdla24F/eIj+cl58Pfg
         wit4H8T2r7pwwPLCqDg/lzgxh1TfIEwiFxyNy0fzS5TU5LOC/mNryWnTmZH5Z8y99b0q
         ebGz8Al+4zb7C/UPiXYZL7NcR+l7lgcBkBFztM6sG20JPbBjcE+yWIuqPcOoEnQCajfV
         2oyMMsLqfJmhzZNrYE9Flbfj2nXaoFzmRvvPcLGasjo7OqZ8dq6+HIaSySCdH2PRvxVe
         UVy5YokUXQPdpNjyMXxSkRsCtYqAJ9rIYXjEB+HNVKO/FdID4BNleaIWhpMQrOKroE4e
         QLmQ==
X-Forwarded-Encrypted: i=1; AL+hErFmU6Xcxlj+hyWKhUtE0HGatA2FPH80dOkW7Cja2GWccbyQkcO/ypFR3ekmCOTM/1rzK1a5M42vBEib@vger.kernel.org
X-Gm-Message-State: AB4q+uExqdBJQfFx1Y3BuudtQprCA6w2VLV1ZNaiY0yG0zoJU2cbWqSN
	GTYSqk/NyKKNc0OP0H/S79DMTtvGw8pcadleEcX3r9fUmVqXRb+rhOpS
X-Gm-Gg: AZFdTZfG72gDmnR7odo+O2dbr0RCcGc4M1xv/MT8ypwY+xOkRBmSah1BdIUU5r9Be/P
	Tk0YyaxaBkVZse7VXAsOX1S17INgRM9W2yRdHcqSnC8uLeXLYRpo0R5iHFVXxKXUz62dwpP4XNG
	QHCw2z9TLS7rSj45j5NsWv029C5NP/jHuilPOOyXBm98e8twOwscebSb+X1Y9rk3JIkbn026Kyd
	VV6von0V22tsq7Hq3ekuA/vcSyOROC1syVrCRNO70DrsuA43Kzj4hLdGXNGP/It0TsfoEugNGLi
	GOZe9y/NT9iZrazyHyuMGdGNaEaKTYm+K+WKnKBQNyTJt/vsZ3xjvZnSw7MrRO2xp4fcgMBoVeA
	5qdGdDYve0sBhsJi+t2h+ypxRMpfk5Xkx435Uy51z3DXKCXlASwUbc/wh+AzeZqvxUifnLlCmmy
	vd197awWDRNWC9bL4WFGwuvaJtzVfsCygsVRvNm/TUodnboFdgBwYpT1CVSBi9b3ZZogIXsrPXh
	4sxKkKhToVgBTW1kkspEmWopk1odvJ39SLDkW1bpFN9I0Bc6SKhRPhlcZUtUzeLJ3JanKw+u2Qv
	iYKQo7h72HzWZ4Dj0rIrChvSo27V8nkuuXoL46e3nfTOH63oUK7/OgktmRAtGNMv6ctBn5h9gbj
	+aiIMDuR6X7yJro8j4+Kb
X-Received: by 2002:a17:903:298f:b0:2f7:23a1:d67e with SMTP id d9443c01a7336-2f7722fdd4amr51627565ad.47.1798042475309;
        Wed, 23 Dec 2026 08:14:35 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm89737385ad.70.2026.12.23.08.14.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:14:35 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	David Howells <dhowells@redhat.com>,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] smb: client: do not flush dirty pages in buffered cifs_prepare_read()
Date: Thu, 24 Dec 2026 00:14:30 +0800
Message-ID: <20261223161430.2826573-1-zong.carry@gmail.com>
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

cifs_prepare_read() unconditionally passes can_flush=true to
cifs_reopen_file_retry() when req->cfile->invalidHandle is set.  On
the buffered read paths that cifs uses (NETFS_READAHEAD,
NETFS_READPAGE, NETFS_READ_GAPS and NETFS_READ_FOR_WRITE), netfs
invokes ->prepare_read() while the calling task holds the target
folio locked.

If a connection reset invalidates the handle and a partial write leaves
a folio dirty but not uptodate, a subsequent buffered read of that
folio enters filemap_read_folio() -> netfs_read_folio() ->
netfs_read_gaps() -> netfs_read_to_pagecache() -> cifs_prepare_read()
with the folio locked.  cifs_reopen_file(..., true, ...) then calls
filemap_write_and_wait(inode->i_mapping) -> netfs_writepages() ->
writeback_iter() -> folio_wait_bit_common(), deadlocking permanently in
uninterruptible sleep on its own folio lock.

Reproduced on v7.4-rc5+ (d14d00a5fea1, KASAN, no out-of-tree modules
loaded, with runtime-disabled local tracing hooks) against ksmbd
(SMB 3.1.1; seen with leases plus POSIX extensions, and without leases
both with and without POSIX extensions) by opening an existing 16-byte
file, dropping the TCP connection, writing 16 bytes at offset 0, and
reading at offset 0.  The reader was still blocked 150 seconds later:

  [<0>] folio_wait_bit_common+0x6c9/0xcb0
  [<0>] writeback_iter+0x8a2/0x11f0
  [<0>] netfs_writepages+0x13c/0x26d0
  [<0>] do_writepages+0x360/0x5f0
  [<0>] filemap_write_and_wait_range+0x247/0x360
  [<0>] cifs_reopen_file+0x12c3/0x1ec0
  [<0>] cifs_reopen_file_retry+0x428/0xbd0
  [<0>] cifs_prepare_read+0x79d/0xe10
  [<0>] netfs_read_to_pagecache+0xa26/0x1750
  [<0>] netfs_read_folio+0xb03/0x10d0
  [<0>] filemap_read_folio+0x5c/0x180

Only allow cifs_reopen_file_retry() to flush dirty pages when
rreq->origin is NETFS_DIO_READ or NETFS_UNBUFFERED_READ, where no folio
locks are held.  On buffered reads, netfs_read_gaps() already preserves
dirty sub-ranges via sink folios without requiring writeback before
reading.  With can_flush=false, cifs_reopen_file() also skips the
post-reopen inode attribute refresh, as it already does for reopens
from the writeback paths.

Fixes: 69c3c023af25 ("cifs: Implement netfslib hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/smb/client/file.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 151832351..9a5dc062d 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -636,7 +636,10 @@ static int cifs_prepare_read(struct netfs_io_subrequest *subreq)
 				     tlink_tcon(req->cfile->tlink));
 
 	if (req->cfile->invalidHandle) {
-		rc = cifs_reopen_file_retry(req->cfile, true, rdata);
+		bool can_flush = rreq->origin == NETFS_DIO_READ ||
+				 rreq->origin == NETFS_UNBUFFERED_READ;
+
+		rc = cifs_reopen_file_retry(req->cfile, can_flush, rdata);
 		if (rc)
 			return rc;
 	}

base-commit: 19a5241d15ae20c422520e241d77c6bf4ce1f675
-- 
2.49.0

