Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246026;
	b=It1OCCwNdQZMyEWllssBJ3sCW+cDYyRFL4TeTTm0n9ORke79YmcZrjetB6hlOKYeuXe0
	 81rCn356bSOD+pvOOSX5mv2ZslzrfQk5GWR8EX/72KJqUstqdrtUBuRwf9ditFwRNCAvN
	 6flm0kJ3/yQN3JGm8L/7TmMAbRwWONi9XqBxUFFZKrvDTs+mjwB0e8jzm9G6ntCZQHldo
	 8g0z9JCu6wHor5wWoWINcEELsZcG8HZGKIHKXKAW4l9yCDnjcbFXMU/W13rGWC+P/kK2E
	 35Oad3E/gP/SOWHItShRxn3ESnrXRGC3zh3HrcDvyf5xvP0H3ImvrDH/rmq0yok2Rng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OwZBfBc+CLiEFI6my3idQe/dlJmOiRKzYPfkDBRuUBg=;
	b=UE64kBrQpkhcSqwIlULjFKfbbxx8D25J4RWndNLUpfahQYbi+/6iBKhi5BqPvjAERk63
	 cpfbeBn0TmitRYsvsLBFXrJdQytDLVy7u+5s/4CbfxLe/vKyg/iowcLNHMxFGjHunpiNc
	 gouZCPvJ8uDyQzwjHiWeZTtLkGUET9eIUxaN7DLe2euxfRR70/+uAoD/DMDXT/Z8PEG/r
	 b7nJwpEk3sEV/ilA7l3tS+t2DPjHdgHHc4thpzwbFjSNlAD4HHIaPNb57YENU1M62b/Du
	 KvCcWVRSu6TcNDfYBhct40tZMPU5hTMCB+Bmjt6/AmobgZMJrcBBUoTYad481QBqVHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwKGGZb0;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9C3606A32E
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 11:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A9C3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwKGGZb0
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so12298745e9.0
        for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 03:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797246024; x=1797850824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OwZBfBc+CLiEFI6my3idQe/dlJmOiRKzYPfkDBRuUBg=;
        b=wwKGGZb0GBRTKZoO4syMj5++kNFlKnC7D2A+w/BEP6+mZCDr0vgXm0J5QqxLZKz7r6
         ALKIWecXhTz4BoHOTqoCrrkgIdGHDmN8xnL29dwXX6NcaKk4SHRhzuHU0PINp5pcY2b8
         e6CszNks5WVjBT7NY4oGhn+APrPcINjRvTjKkWCT2zpdGgUHqmV46uozCCuUsHGtyfJl
         BBsinBjdHnCJ1lurfHPcH1+vc/i1DUXgqwXwu+InwW73i+E6yrtNsCWwdsCMTQl/zXh3
         7cuQADK7tyrgbmPL8lpNiRXAGyJ+0OyLTSQx72Qk1ijRTgVcy958YJqdjtBoJLYE6BqN
         yqnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246024; x=1797850824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OwZBfBc+CLiEFI6my3idQe/dlJmOiRKzYPfkDBRuUBg=;
        b=zgJB/nNCwfzTXaIeBHEFZYr2Vbqrz5XiwANGLTRdNb2MjE/8bGxY8UecV5GcC16lWx
         wWaXjqnQbAIYh5Qk6UyJHe0r0vmJfTF14huFOorKmuK9UJT17olXZYpd3Vmwf2dorfTJ
         MTN6b0yVPIi7aOmTcIulI+PhVV43V35TzBmR6Yu0DEjKL2WT05/REt4huy0QbWPXbAmh
         bLwucKJYcr9SA7qOtoGEqu1Wo4I09Xw97Y8gP61LEf08g2lkwtHyNpaEgTSfRM0tfkoK
         K1r9Tk9EsZBWNYa1qpYCEDFd0r4SvZaAH+uRNXWskEtjyZROxbg94UlU7Fq6gt4cfS+H
         gijQ==
X-Gm-Message-State: APuU4Z93gtqML6jrXnp2V22LIyvnCA0JgkoiCgjxenOsK84nKyicBEuS
	Z0UarKifz1PUsMkyOwP/XOLn9ZYlsoGeUvc4Zq2bEG3DnlZ2M+UGTuJ14JvYUf3+
X-Gm-Gg: AZFdTZeCXUOun0E7S5JcgSdg8LcCSVtwkThnXXQHDyYdMcV+hsoDb5HIvUmaDmbbkX7
	K1JA5//edsUwMZZv3scWJrxaWF9lhbyrnZVsJWUOkk6H1mazuvsxlGsRdtFO44g3XpT962iroUJ
	NO10FCx8IYdqYej0p6m/PnPXjy8Mqam92C5pOclUci/LgmKDzF73LmCGtQUeMEiZUBI/8YrE8x0
	d1wvWm10A4Jb3l7rCIP1IlWGEKJoSIOUFWe1pYmrJSUWk1XJsK2vtCxPFZTrpKorU3fWVBI4qtM
	LzEnRu1t3gDm83b937utg7dQSiM3B9OVeqeI4vYcdG2NDtDbPfmdkg3xs/1lBvTk21qk2EUvqnc
	jm+mYAMV59cUzZ/pcorFf0z3489zHMSwIupqSFqdLERK56rHuNKhjTPwLQRkU627h5IZP5HAohb
	qFcT+C2YFcSds6dMPa61quGbFEMf5gehIxbomzXsJbq2OsQ7y9xFCfGem/TJc4erfKzpDNZUcO3
	DqwMfM3r0bv/9RNY2a2yFwtPNzM505td3SBM9BZe5TeKVSnY79roCU7aTo54/JRg7pZhIgsQ02y
	oXHwBWk/8XnDpdwW2ma5BHexI9K+lNk4nIj9x61sBnzrLMovW5Sa2eznu20CR0TvV1TXMghRaIo
	DRH8F
X-Received: by 2002:a05:600c:a00d:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bd813f587emr49743325e9.21.1797246022533;
        Mon, 14 Dec 2026 03:00:22 -0800 (PST)
Received: from SurHub.localdomain ([196.188.113.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e876376e9esm247281f8f.1.2026.12.14.03.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:00:22 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: linux-cifs@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>,
	Steve French <smfrench@gmail.com>,
	stable@vger.kernel.org,
	Abdifatah Suruur <suruurism@gmail.com>
Subject: [PATCH v2] smb: client: clamp SMB1 reparse point buffer to the response length
Date: Mon, 14 Dec 2026 14:00:14 +0300
Message-ID: <20261214110014.89427-1-suruurism@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-268318@kernel.org>
References: <sashiko-outbox-268318@kernel.org>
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
reparse header fits between DataOffset and the end of the response, and
that end is derived from the fixed response layout.  WordCount is
server-controlled, so &io_rsp->ByteCount + 2 + BCC can point past the
bytes actually received; DataOffset can then be up to 512 and ByteCount
up to 65535.  parse_reparse_point(), and the NFS/WSL parsers which use
ReparseDataLength and never receive plen, can read past the response and
past the cifs_request allocation.

Use the received length (io_rsp_len) as the end of the response, clamp
ByteCount to what is available after DataOffset, and validate
ReparseDataLength against that clamped length.  Also return a zero
length from cifs_get_reparse_point_buffer() when DataOffset is already
outside the response.

This completes the validation started by 56e84c64fc25 ("cifs: Fix
validation of SMB1 query reparse point response") and the subsequent
CVE-2026-98168 fix (5f0306e731e2), which only checked the 8-byte header.

Fixes: ed3e0a149b58 ("smb: client: implement ->query_reparse_point() for SMB1")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>
---
 fs/smb/client/cifssmb.c | 15 ++++++++++++++-
 fs/smb/client/smb1ops.c | 17 ++++++++++++++---
 2 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index 2936b38de98f9..fed000e06e672 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -3075,7 +3075,12 @@ int cifs_query_reparse_point(const unsigned int xid,
 		goto error;
 	}
 
-	end = 2 + get_bcc(&io_rsp->hdr) + (__u8 *)&io_rsp->ByteCount;
+	/*
+	 * Use the length actually received rather than the length implied by
+	 * the fixed response layout: WordCount is server-controlled, so
+	 * &io_rsp->ByteCount + 2 + BCC can point past the response.
+	 */
+	end = (__u8 *)io_rsp + io_rsp_len;
 	start = (__u8 *)&io_rsp->hdr.Protocol + data_offset;
 	if (start >= end || (size_t)(end - start) < sizeof(*buf)) {
 		rc = smb_EIO2(smb_eio_trace_qreparse_data_area,
@@ -3084,7 +3089,15 @@ int cifs_query_reparse_point(const unsigned int xid,
 		goto error;
 	}
 
+	/*
+	 * ByteCount covers the data area including padding, so clamp it to
+	 * what is actually available.  ReparseDataLength is then bounded by
+	 * this length, which matters for the NFS and WSL parsers that do not
+	 * receive @len themselves.
+	 */
 	data_count = le16_to_cpu(io_rsp->ByteCount);
+	if (data_count > end - start)
+		data_count = end - start;
 	buf = (struct reparse_data_buffer *)start;
 	len = sizeof(*buf);
 	if (data_count < len ||
diff --git a/fs/smb/client/smb1ops.c b/fs/smb/client/smb1ops.c
index c0d0eb0cdd2c5..07e6d104cc5b4 100644
--- a/fs/smb/client/smb1ops.c
+++ b/fs/smb/client/smb1ops.c
@@ -1256,9 +1256,20 @@ static struct reparse_data_buffer *cifs_get_reparse_point_buffer(const struct kv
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
+	if (offset >= rsp_iov->iov_len)
+		len = 0;
+	else if (len > rsp_iov->iov_len - offset)
+		len = rsp_iov->iov_len - offset;
+	*plen = len;
+	return (struct reparse_data_buffer *)((__u8 *)&io->hdr.Protocol + offset);
 }
 
 static bool
