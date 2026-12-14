Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243840;
	b=A2Cn3RSFZgI6wK+qIqxs3sRODnGhePfwENLzdhZO0Uu5dz6mREAzU0IMUwQxEAsG32Rl
	 ypkVIic7Zz59q/PB6xr1s94HtSAO+ncYMwcV56pGUHck46NSShfY5T6wG6YWL/c9cgIOg
	 PfWhUZ4cldfaWvdwfysIHzx9oM8BV6ExJgrvu+F4bfvTugBgprA2IJPbLtBWaIYM9lANH
	 R4SM0dgL+KuokXIvaCs7PeUrORabpqPr95EnVcEWjLIiu39bTgFVwits4jbGpYopHqMw7
	 63QJayKwNrHRidG0lO0udwruF0cyn4i+HU+PSnOwokmtykjHuiY+Ru9Cz/T9ZFEBaLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lz+EI5idkZi3X9UVzLy1i1oq6QZ69HMxagMvo6MSiaA=;
	b=NN/adCBLfM5wF0e3XVzelEVEPG+d3pttdlFUjyfAMuXeUc3ZF+bQHA9NqAJI3m/9K6Yb
	 te3B0lNrau+ToWXjBA2ds1mVBqTy2BqUPYkMkPZITb1sApZiP0E9r77LLIFwKfx5UZi3p
	 Vr/LdFzwUrrsrO+y4n3AlD4/suI3cdPfaS9rXgpFk1Fy42Lk3FVIx08y4OcPLPRaIETbU
	 W9OrXT1KqUvvqYfA5ysgP5bDUJXyXWxokvFlbuJBwqI9y1Ihhq1RZxbwENaJkR+tZiBNr
	 3El6T4etmYYSLnp5AWS8l7Ajap+NsBaAKM1fJx2iaS0N5/6KN13MEhMbK4xeTfQ9Hhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qroelevR;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F8A606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 10:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qroelevR
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc28257948so29802085e9.3
        for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 02:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243838; x=1797848638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lz+EI5idkZi3X9UVzLy1i1oq6QZ69HMxagMvo6MSiaA=;
        b=qroelevRC3WXI6aUjqgVNu4l93C8Jx4xYpMVVAzz/tDqga196j3ADtjrj3a4AGhWE0
         nq6OZYR9k+bCjfZUxIO/nzqL1/5c35Ev82pGfXGKquKHpJVrpPnaBO2fOjmX824Pq/lD
         +7eVhp9AZOeNadOBq16oYvEI8L8TOAA+OezWB/57lCuoXhFpjudwTMEW/0qcxXfxWd6P
         5C1NqePVeY8sUp3+CvLm9dY3LFVPt1CquOm9mtDWr//3p82LhGao1TXSOJmG0tLYokaa
         bhSYaopujgLhl0yd22zVVZ1Q8jHNDzRt4Z2Bw25f3djcOZBC5kwL6Od7OKtW8TCQPm1+
         I7mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243838; x=1797848638;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lz+EI5idkZi3X9UVzLy1i1oq6QZ69HMxagMvo6MSiaA=;
        b=tkWmbPMD+fMRdBp3WX/9aFN4ik8X6Ps/NBiSIInFMnGmEpTwleXk3+Xp2MApeXHF9T
         G/yOPFgNpkuiwLkRl0aVIwHXw52le7KquQZDll50ue1YHy2z/f3OBmJbf9X8L8WMsdwB
         mfHCUAOKgfWYowpgHFSSZmsDtpxtVpgqv0WqhYxO20YLWh9NXCXEOPBhOOtm0FHzTkBl
         clj2JaFvDWJmIJm8x/kM7pcyOeNAHZtl9+1YGEb5/6ipPTLtk2uG9u0p+P70WlyWI67W
         X9Mdtid9l9TnrXaBrbWHncmLtZkxL/gl9SnI7aygl3pkEDQu2/UW/jl82e4/FQihgoR0
         cKdA==
X-Gm-Message-State: APuU4Z9Qfh1HQC16J/qSwptPE9rsJVGB0GxO19eY6KUoiEd3ZKRA+7oq
	mOFUe3pXS2IcQa4arNK8hMh9BPCa2iu4wZqI6E1wTUAMm3SYRfcpc7o3r4qPNlPG
X-Gm-Gg: AZFdTZe7l/dLUNcIS9pHKV9wTYREM3hSmaqxgSvk5l2eOcQ2hz6JygGlm6jGv8XMfTg
	xQ3gVspwcYyBicJf7IGMuQ/qUs6gDxjGS46Kz54paTZjkj21RXVbINAhiog5TBMOaxrpbM5fpDP
	0sSIRzZMAO4OEPIp2Lou+rymbi85yPDkeQB4klAPcVYiFQq3AFSpfNA9t+GnhIjsg2Lw/wAVP5O
	xZU1M2EFj6hTsnL37+rdUyvyeHewKeF1L5Xcw2XbUXy8s4VT1+mWBgiUWicFW6w0hxt9+iV7hrV
	esCVZgr+beqlrfDO/AKOYAIG+jPIn6bqn3pYfz9YHviLMIG7ZPSwNoad+9+8PJHKY7rL6TBTKGL
	0cz1t8KsoxGFTHbplyrGuWY4D9BCzOFsXsRB6IBfjgV2fNIZfTLtQ0Lc17mLlCMkDHsDRKbBAN/
	bb4xh+fqHDE0HmHgD99d6YHGPsXumNB237r9c1Y0K8KX/bK6GT0asTi1Q7gnSd0BrLsuINqVVmi
	gWPKvTEhK5As00MnXEs7M7D1nbBKzl3mPtqVtBLIpgb4mcFsZoG0wmisZMksNhHwMkVbhCdNaRa
	Q5eVYovhFKH3P2Pwzy8RN6+wvFTT1FOU6OnGhdsBfvkcdJ2YrfEBfxQLRBRHn4loiXo31zCdU22
	85kUn
X-Received: by 2002:a05:600c:314f:b0:4bd:8751:8a4b with SMTP id 5b1f17b1804b1-4bd87519033mr14809425e9.22.1797243837969;
        Mon, 14 Dec 2026 02:23:57 -0800 (PST)
Received: from SurHub.localdomain ([196.188.113.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm302308485e9.3.2026.12.14.02.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:23:57 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: linux-cifs@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>,
	Steve French <smfrench@gmail.com>,
	stable@vger.kernel.org,
	Abdifatah Suruur <suruurism@gmail.com>
Subject: [PATCH 1/3] smb: client: clamp SMB1 reparse point buffer to the response length
Date: Mon, 14 Dec 2026 13:23:50 +0300
Message-ID: <20261214102352.73068-1-suruurism@gmail.com>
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
Content-Transfer-Encoding: 8bit

cifs_get_reparse_point_buffer() takes the buffer start from the
server-provided DataOffset and the buffer length from ByteCount.  The
only bounds check in cifs_query_reparse_point() is that the fixed 8-byte
reparse header fits between DataOffset and the end of the response, so a
malicious server can set DataOffset up to 512 and ByteCount up to the
frame length.  parse_reparse_point() then reads up to
DataOffset + ByteCount, running past the received response and up to
~320 bytes past the cifs_request allocation.

This is the remaining gap after commit 56e84c64fc25 ("cifs: Fix
validation of SMB1 query reparse point response") and the subsequent
CVE-2026-98168 fix (5f0306e731e2), which only added the 8-byte header
bound.

Clamp the length to what is actually left in the response so the parser
cannot read beyond it.

Fixes: 56e84c64fc25 ("cifs: Fix validation of SMB1 query reparse point response")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>
---
 fs/smb/client/smb1ops.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/smb1ops.c b/fs/smb/client/smb1ops.c
index c0d0eb0cdd2c5..f525725f1015b 100644
--- a/fs/smb/client/smb1ops.c
+++ b/fs/smb/client/smb1ops.c
@@ -1256,9 +1256,18 @@ static struct reparse_data_buffer *cifs_get_reparse_point_buffer(const struct kv
 								 u32 *plen)
 {
 	TRANSACT_IOCTL_RSP *io = rsp_iov->iov_base;
-	*plen = le16_to_cpu(io->ByteCount);
-	return (struct reparse_data_buffer *)((__u8 *)&io->hdr.Protocol +
-					      le32_to_cpu(io->DataOffset));
+	u32 offset = le32_to_cpu(io->DataOffset);
+	u32 len = le16_to_cpu(io->ByteCount);
+
+	/*
+	 * ByteCount covers the data area including any padding, so it can be
+	 * larger than what is left after DataOffset in the received response.
+	 * Clamp it so the reparse parser cannot read beyond the response.
+	 */
+	if (offset < rsp_iov->iov_len && len > rsp_iov->iov_len - offset)
+		len = rsp_iov->iov_len - offset;
+	*plen = len;
+	return (struct reparse_data_buffer *)((__u8 *)&io->hdr.Protocol + offset);
 }
 
 static bool
