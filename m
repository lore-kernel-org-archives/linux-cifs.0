Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629535;
	b=BMSK8UHKDn52I40VNEMIS1IDpfEbSg6tX+ADCpfDJ51KUWOvgc0lu/aplUA/m/6/LPfd
	 QPXvtFlWCjr4oAZXic77mekxnIlCqqV8HUPZC9oQVeUd2JJGgWB99HTke/hX61Hvq35P9
	 qn/VSKi/zElJ9cgHOZu3BqOLWFm82hQL7+Nu1n8kOmbd5bGmQNbXC1gGMJrIQXuxTD29n
	 H/DaAHp3g63RCzNvGnDDgQCoc4x3UP4s4DMNh7F7LX1J/Qew3IEv2DagxpdnNo7rlRzEd
	 Tp2TgmQY/GlJ6rOHkx4RzxApRcHkxFphURObPCZJMo5xiR6SHCqRwoFn9LJa18fIHZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=o4lAHWYTS2pf3CtRepl8xtzzJWfESx5fCRgDb5nUZVo=;
	b=AlRaB/L3wmrh3jBc8hPpBL08a+aPGIXtwRW7qgbEnJxbgrP+tdDlmV13YmDEePm/fgZu
	 men3rHN3r2FWZaT3JDj9r9vXkBKDlTL0thHs2kbburlUFvvfvsKrFK77tyTR229eZ6/vQ
	 rKAVPsUPNRLg8qCY580iDH2eOpT/7Vp9DID9AYqoST/7qvUYcLZyCbDr1mQWNlrA6VGo2
	 SGxNkLQsBFyi64bPGqpus9Ye7W7orhoHrMUtQJq+uQwPtZO6IKth30UQ1Z+8Oa20GMudS
	 U36fCd8z2r+QHLJLWNb83H/SASwSOBq21BXUg3KzHnzAID9BTkK4vnCfGUn7fBkS3bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+Ui7KQs;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B22606A31D
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 07:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B22606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+Ui7KQs
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso28141075e9.1
        for <linux-cifs@vger.kernel.org>; Sun, 06 Dec 2026 23:45:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796629533; x=1797234333; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o4lAHWYTS2pf3CtRepl8xtzzJWfESx5fCRgDb5nUZVo=;
        b=r+Ui7KQskhKGpvoRncFJByARttNSi2e7g/KRbfw1xOmpGNZuQIoI8rdtrY0c+xkeWQ
         gY4ois8VoUBCV/XwupH7zw9neut8EvjgSyhJKeQ6JR2kcUZIgPutb2mLjtSeAqGapWyI
         wg4EH3Xt/fOKYtiEzmNN56LhewWES0Q/ZmOP9UL3QL1WQYh8IiHA4rS4XFIw2v1v9jet
         36T2UHZGRgL/ka94i6cMPhFsF9g/6lO5LyPnz3XfydRjoOPQ5y1qDZaUQ5WrZ1Y+ETMY
         Evur13kdwU2lbDRrADkW7NWXjPz7ERWkuLGM9zrjY6vRlNHmRxyQKOVfT3aMxvf/me3+
         HoMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629533; x=1797234333;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o4lAHWYTS2pf3CtRepl8xtzzJWfESx5fCRgDb5nUZVo=;
        b=oFS+cnXa/vX8FvhQR7wloNePpQ3pu6kX4TcZn025UvV2gVE3/kNeE9O94cG7HtWTL+
         PEkqzPneAcwev8Toou+Y+d9J7MXEvltHgxkTSjsCQS9A+scqoG+30BshvWIvHCtTeSJ4
         SFnFQCwzrAd6GcMZWqUUG+rjOEbgLzGJ0VRboxlrh5JKbdwPcK0ZFM+jo/TV1xB6pf6L
         EvSjI+HCSyf+1SsMxSfx6dTSP3zJ1c/784xyenhvaTHs8Hn96McVZPTtL48KVFhLD11D
         ddB8kVCfuw0tdrYm/8kEd9ero3pLcQVmVSEQlHPthwpplTRnHsKHmYV1+8z31dKEiWX5
         9lXw==
X-Forwarded-Encrypted: i=1; AL+hErH/gaYCuX8wOtdT/RIL1VuLlKKCcPc91p8WpKP2750eoddpIUFWYV0W55vyIQOtEwl/Oo16BLBD/o0f@vger.kernel.org
X-Gm-Message-State: APuU4Z/65WS7Fdq2KMqfKs/1m7A+pyM9kqDBs4YstEsdTW695eEYBSZX
	lW8kUi6BhhMBMSqycMiXTU9/R9MKeqyDQoJ/hJJlsMkRF0UylwIDSmGiwd0zPA==
X-Gm-Gg: AZFdTZciCmZjldJ9BU78bEchob54vOvjyA0fW+EJxHeuOJ9zjKaQna+Unc7zPdTe27X
	ASQwdxQ7adn2fHIgIu/rBNF8LSuuX/KkRVy/Cv1WoXrQQhT/7aDG/mtF9sjGaZSBtcN/3OF09y6
	XDEsncuK4M5yCrNyj0eU8ENKsNJQJ03f5nZ0iQwOtnrxHNkbqe61a3kahpGg3eBoK1q/l/Oat3x
	Da0t8PLW072G4VLtHLRM6eoQ08ACwhN+sGR2Apu2lbZ5I3lza4VQ0f7g2iIcQIibGrNdf4Kpf8H
	srE2Q4f4pUHw1s6BA3JNmk+xQPzFgLOZTkh9pC4R7unhw30tXvAk4rQ8jGAkjz6QHl9yUZhv8LP
	3wvqVgFIjyT1p5MrRkK4J5o1HSdIPosPaa8XgvXQ1jCJtnB26uBlrA1lXA+Vuwqns2avrB/Rm9U
	TeM3270cx3OopwPEDPDv52WGfK1wk21s6s96lIyFVsz1ZDJTgqTcCCfoXXll2QMLc3eePNOQSal
	9DSnbYOfkiX7BaeR9sPkri42DBPrFzrbvS57bf00JPG1cS8UBH/bzLF5hranYW62EKSuTN3T47q
	dZyWoApazXX0JBgurvzmDNXqj+kcsqnU33Jf5CemT1uQK5D4c0/z2sodDtFWt/jlC1rUs/0rMJr
	tFmLgnXOAPtJKSQc4AniSAcaPVQc=
X-Received: by 2002:a05:600c:628b:b0:4bb:8711:fee8 with SMTP id 5b1f17b1804b1-4bbeb8d43f9mr187428035e9.20.1796629533376;
        Sun, 06 Dec 2026 23:45:33 -0800 (PST)
Received: from SurHub.localdomain ([102.213.68.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm351131995e9.1.2026.12.06.23.45.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:45:32 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>
Cc: Steve French <smfrench@gmail.com>, linux-cifs@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v2] smb: client: reject oversized SET_INFO data
Date: Mon, 07 Dec 2026 10:24:18 +0300
Message-ID: <20261207102418.22837-1-suruurism@gmail.com>
In-Reply-To: <f9ebe90b823ae3e92bd0baab2d0e997e@manguebit.org>
References: <20261118122718.17236-1-suruurism@gmail.com>
 <f9ebe90b823ae3e92bd0baab2d0e997e@manguebit.org>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

smb: client: reject oversized SET_INFO data

SMB2_set_info_init() copies the variable-length set-info data into the
SMB2 request object without checking that it fits.  The object is
CIFSMaxBufSize + MAX_SMB2_HDR_SIZE bytes and the data starts at
sizeof(struct smb2_set_info_req), leaving 16492 bytes with the default
CIFSMaxBufSize.  A malicious server can return a nearly maximum-size
security descriptor; id_mode_to_cifs_acl() retains its ACEs and adds up
to five new ones, producing a rewritten ACL around 16.8 KB.  A chmod()
or chown() on a cifsacl mount then makes the memcpy() write up to 336
bytes past the cifs_request object, and the overrun is also read back
and sent to the server.

The worst case is much larger: if the server returns a security
descriptor whose owner and group SIDs map to 15 subauths, the rewritten
ACL keeps the original ACEs and replaces both SIDs.  With 817 ACEs the
resulting SET_INFO data is 62256 bytes; KASAN reports a slab-out-of-bounds
write of 45764 bytes past the 16588-byte cifs_request object on v7.4-rc2
(where the earlier undersized-allocation issue is already fixed):

  BUG: KASAN: slab-out-of-bounds in SMB2_set_info_init+0x47c/0x6d0 [cifs]
  Write of size 62256 at addr ffff88800ee28060 by task python3/86
  The buggy address is located 96 bytes inside of
  allocated 16588-byte region

Reject data that cannot fit before the copy.  This covers SMB2_set_acl(),
SMB2_set_ea() and the other SMB2_SET_INFO callers.

The request can be compounded and smb2_set_next_command() pads the
current command to an 8-byte boundary before appending the next one, so
bound the payload to the rounded-down buffer limit.  Otherwise a payload
of 16489..16492 bytes would still leave the padding to overrun the
request object.

Fixes: 35143eb5c2e3 ("CIFS: Add SMB2 support for rename operation")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>

---
Paulo, I checked sashiko's review; v2 accounts for the compound
alignment padding sashiko found.

Changes in v2:
- Bound the payload to round_down(CIFSMaxBufSize + MAX_SMB2_HDR_SIZE, 8)
  minus sizeof(struct smb2_set_info_req), accounting for the up to 7
  bytes of compound alignment padding added by smb2_set_next_command()
  (sashiko).

 fs/smb/client/smb2pdu.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -6003,6 +6003,18 @@
 	req->AdditionalInformation = cpu_to_le32(additional_info);
 
 	req->BufferOffset = cpu_to_le16(sizeof(struct smb2_set_info_req));
+
+	/*
+	 * The request buffer is CIFSMaxBufSize + MAX_SMB2_HDR_SIZE bytes.
+	 * smb2_set_next_command() may append up to 7 bytes of compound
+	 * alignment padding, so round the limit down to an 8-byte boundary.
+	 */
+	if (*size > round_down(CIFSMaxBufSize + MAX_SMB2_HDR_SIZE, 8) -
+		    sizeof(struct smb2_set_info_req)) {
+		cifs_buf_release(req);
+		return -EINVAL;
+	}
+
 	req->BufferLength = cpu_to_le32(*size);
 
 	memcpy(req->Buffer, *data, *size);
