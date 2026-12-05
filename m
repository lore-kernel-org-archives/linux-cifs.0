Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796501588;
	b=jVBoxJJH1AIbpB+GJD9zToTUo5feQN76oMKwtPFZNKG+KnNmwQ2hzPAe+0m6vHn5WBEl
	 0RG/uDaNhxuLlytJxVWJr+/wMZwvVROY+EZawNbdDBEU+cqILRBrNEIoerzpUgLde6/1u
	 +jDVf3EX2oyoFP5JkHPEmQflihW0C22xubgn1C5BMzy+gs1CdDNfRwOagoW0p+/rANIe/
	 vrLKpp8TU2VzUpmRiMGxmUZfWUoQnemhyQo9DEHyhwj6rFs8XpGf75TZckhMcThnFn6P1
	 w4c83diM+HUEn+UwgYeLNna5mkk6jFZ8pKuDsa6W7Nei1yYT3o87I7yddV2QeGAKy/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ncs8dew22Fgu4heuj60d4XJh6rbHB5u7bSLIwwqvVLA=;
	b=SL1ApGzJ7USA0ymJJEL0Zrxxz7Wao3WXGCfmoZBafSaGjbGRoDpb01AJ0UHthNhxKUUU
	 A4zPlpU0CkfSRGbko58v+9qRHXnCK/JCQGUrJZLD/IOdfaVCwU4l64lIzZ8EIUok5PEWj
	 y0Lxhwt57vm5SAkJel87j1W4cnvdetleImeGi3+Z0poKFCEUDbp8jw8RvBCTc0efGh4JJ
	 GIN10r2q4oVm9MtXuxCB4IPX4Ag+gxmvbxrJWtnEcfF5AlVFTHkZmJACChQHkJXrTsLIy
	 /qflxaUEvGfTWMvwfrz4gke3rp2eOQI/NbDK0XMqwPoO38MMQfBOqNmA+f6+EzYanLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=gkCYDFpx;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31D1606A322
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 20:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A31D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=gkCYDFpx
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so3710474eec.1
        for <linux-cifs@vger.kernel.org>; Sat, 05 Dec 2026 12:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796501587; x=1797106387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncs8dew22Fgu4heuj60d4XJh6rbHB5u7bSLIwwqvVLA=;
        b=gkCYDFpxCmRfUxmQFIyRL9UcCzq3qJFaaN2PAgUQ++mTK0a3dR96BTEGiPiPfC+va0
         ZUqz4pTlWbywraOliGX4+f9yxiHDpb/IbIlcUZP8p1uCS3vOUXc7QA85ZxsqZWea9FDQ
         HygdJibKAbsUiauZtsIUZKdeSGeXU7i8kGyPw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796501587; x=1797106387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ncs8dew22Fgu4heuj60d4XJh6rbHB5u7bSLIwwqvVLA=;
        b=QSXgmFl+CpD2WYVNrxe619HJ6QJhdz1mg+ZV92wsaEAtxPYd1KF3kG0SIHng6exPos
         ET4SzpFtUVissGi54zMrq1ura0bkwIVUbvGbgBdIvuNAncYSynxUiK6LjqSF5D3YcYWM
         zOCBOJMYsWVH3+vtlzxVCsXEWh/kO6/VkEiG7M8HVClO0K63rBTsdz6mylDM3BBe4W90
         dghB/9o6IyCWnonERT8vQ8O+7z4NPitNKE++JjtprM8SdwxNJ4Uqiq3wLbM8vMlznE0N
         njeYzCB74b75VGlt7evGSi0O2wOJP+4mojeGxauqmP9tHgD1OQIi8pVo+D/SCYlMPWNN
         N5kQ==
X-Forwarded-Encrypted: i=1; AL+hErFu1bMAE8IHbKyT9rs9PF1Qx93aGic+w/BPGmJ5bZVtuUlrcoNizPcKzxQ7acrKJyrd9nySvYU1ZzjD@vger.kernel.org
X-Gm-Message-State: AB4q+uFmoYBkyQHOCErRJfpP44jtJALEr5c2AdPOkrP0A0DiO/tA3he+
	iCF0qFJeHVcf7+agvfZZPdbkrTGNRkoodMDnT5qyKoOq9UX/yOZ2a4GSUVqjBhRaUj0=
X-Gm-Gg: AZFdTZc7YIp5yeX6ggzhqZ6rJz2hkGRGfaGc5YurVHEOhF/fHkSb7m1RGeCF8lQKmoI
	2rX5Fo6vnK3e7106ggSc7wgVAyL7vnw7Xwdvi8yWPEILZDBsJDrIWHdpvFE73+OUkF6vLNv6uS/
	gdTIN1hp2TIIKyPHJbsiKfsfKGsHf4CjFO+sP1lkA/ras/3NUrNCYdj2DKTG+5mfbulQ9ynorOP
	4CaSqlY9oYnLaEKNZ56tu7b36yxsnNjFeK7pqDQU5IvkRxso3HDQIMOPPnaoxkMWS0KLgxJxvTt
	y0K85U0becdIYVDmmzo6l98VWYQPxnIY5dtBhiRdOw9Rf/Z4/j0Sj8+vDd8Dps5w/z4LXm+CnQp
	EZ1epJ5t+PSYN/pw9pjL8p/KOc3HWaqLktD9Tp2OCMM7r+ovf9XCU/jY3z/wcUXLLynx817fd6e
	156rirISwRtU8Y046a4fxgy7frsr7mj6WryEUBe2qGi+ofjVMwRnzB+AO3yAF+enBeJ3srWNLWT
	uAhpmAAsCBz+GD7PGoOk7+Tg1hQRxRg16WxLjJS05q+vobOfHtImdg+u+97BLnpzaNXfgGObDab
	rdQmQxf1x6ZEKuErxvq4PfOvjpr2ZdHB1NhR7IU7vaPE7d0o1X5G5E9WuR3NacSZq83OejOwYpm
	JXgMpwig081DyvWWhEJwt8psUqPpPVocgjC7C32cdswLngzokL7x8i4zTjzXfuCMhYA==
X-Received: by 2002:a05:693c:42dc:b0:386:9b72:274 with SMTP id 5a478bee46e88-38752199d2fmr5683352eec.39.1796501586711;
        Sat, 05 Dec 2026 12:13:06 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm22385373eec.20.2026.12.05.12.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 12:13:06 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] smb: client: check the security descriptor length in CIFSSMBSetCIFSACL()
Date: Sun,  6 Dec 2026 01:43:00 +0530
Message-Id: <20261205201300.525112-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cifs-setcifsacl-overflow.20261205@iiitd.ac.in>
References: <cifs-setcifsacl-overflow.20261205@iiitd.ac.in>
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

CIFSSMBSetCIFSACL() copies the security descriptor into the request
buffer at data_offset (84) without comparing its length with the
buffer, a cifs_buf_get() one of CIFSMaxBufSize + MAX_SMB2_HDR_SIZE
bytes (16588 by default).

chmod() on a cifsacl or modefromsid mount sends a descriptor that
id_mode_to_cifs_acl() built from the one the server returned: since
commit f5065508897a ("cifs: Retain old ACEs when converting between
mode bits and ACL."), set_chmod_dacl() keeps the server's ACEs, except
those for the owner, the group and three well-known SIDs, and adds up
to five of its own.  So the descriptor sent back is longer than the one
received, and one that arrived in a single response can come back too
long for the request.  A 16352-byte server descriptor (213 ACEs) makes
chmod(0640) copy 16524 bytes:

  BUG: KASAN: slab-out-of-bounds in CIFSSMBSetCIFSACL (fs/smb/client/cifssmb.c:3986)
  Write of size 16524 at addr ffff888049550054 by task poc/9447
   __asan_memcpy (mm/kasan/shadow.c:106)
   CIFSSMBSetCIFSACL (fs/smb/client/cifssmb.c:3986)
   set_cifs_acl (fs/smb/client/cifsacl.c:1723)
   id_mode_to_cifs_acl (fs/smb/client/cifsacl.c:1903)
   cifs_setattr (fs/smb/client/inode.c:3490 fs/smb/client/inode.c:3592)
   notify_change (fs/attr.c:556)
   chmod_common (fs/open.c:686)
  The buggy address belongs to the object at ffff888049550000
   which belongs to the cache cifs_request of size 16588
  The buggy address is located 84 bytes inside of
   allocated 16588-byte region [ffff888049550000, ffff8880495540cc)

SendReceive() refuses the request afterwards, since it does not send
more than CIFSMaxBufSize + MAX_CIFS_HDR_SIZE bytes, and chmod() fails
with -EIO, but by then the copy has run past the buffer.

Refuse a descriptor that would make the request longer than that
before copying it, with -E2BIG as CIFSSMBSetPosixACL() does for a POSIX
ACL that does not fit; chmod() then fails with -E2BIG.  Such a request
could never be sent, so nothing that works now is refused.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: f5065508897a ("cifs: Retain old ACEs when converting between mode bits and ACL.")
Closes: https://lore.kernel.org/r/cifs-setcifsacl-overflow.20261205@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/smb/client is the
same as mainline's, with KASAN; this patch was the only change between
the two builds.  The reproducer runs a minimal SMB1 server on loopback,
mounts it with vers=1.0,cifsacl and calls chmod() on a file whose
descriptor has two 15-sub-authority SIDs and N ACEs of 76 bytes:

  before   N = 213 (16352 bytes): the report above with chmod 0640 in
           3 of 3 boots, a 16676-byte write with chmod 0007 in 1 of 1;
           chmod() fails with EIO
  after    no report in 4 boots (0640 three times, 0007 once); no
           SET_SECURITY_DESC is sent and chmod() fails with E2BIG
  both     N = 10: the server receives the descriptor (1096 bytes for
           0640, 1248 for 0007) and chmod() returns 0

The patch applies to cifs-next (9b62aa64ed00) and mainline
(c3500c5ef648).

 fs/smb/client/cifssmb.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index 68f05a52605f..f0392cbde2c1 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -3966,6 +3966,16 @@ CIFSSMBSetCIFSACL(const unsigned int xid, struct cifs_tcon *tcon, __u16 fid,
 	data_offset = param_offset + param_count;
 	byte_count = 3 /* pad */  + param_count;
 
+	/*
+	 * The descriptor is copied into the request buffer at data_offset,
+	 * and SendReceive() does not send a request longer than
+	 * CIFSMaxBufSize + MAX_CIFS_HDR_SIZE.
+	 */
+	if (acllen > CIFSMaxBufSize + MAX_CIFS_HDR_SIZE - data_offset) {
+		cifs_buf_release(pSMB);
+		return -E2BIG;
+	}
+
 	pSMB->DataCount = cpu_to_le32(data_count);
 	pSMB->TotalDataCount = pSMB->DataCount;
 	pSMB->MaxParameterCount = cpu_to_le32(4);
-- 
2.34.1

