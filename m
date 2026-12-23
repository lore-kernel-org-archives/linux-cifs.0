Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991143;
	b=Mu4n/r4Ag46rnR+NQ/2Jxj7w5OCN+woJt1iXBi4VoJG6+vacMXU9QOCo1xZvogTp9nh0
	 YWtVtFlHACYvBN0J+NS8M0EH9rp8OTFGVoTHYRUM/6joQ76WrgKrHobcj4Nn7n0ysJT8w
	 piXA+vLz7V/QjYECM1G2oHx4SZXRzQyvK4PKABrUrd955Ng9Yx9vbnr4Kkf5rfciSxolq
	 YQkCGXW9Y+V9vESQE6J/WvxZDfYpqi5y9WhqHsKTi+L7SPedQZTzTFgO9YCMIe+k2zusI
	 +br+4GHhKwuhnrE4h8IlHQYdUfg8JOFeXwO3gu3KftSgb1SsnOg80mIklUorlEAm2Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jsxtO5G0ssSfGfC/q+XRzXZpuV1JQlfW+dArV26yxKo=;
	b=QlWOnUfRPwxOZrUYGmWqlw765xnuQv09QHEWPHX3jcmX704qqCbnu+NoCvrKvFrs08tm
	 x/Hg8AKTfK2E2X6MHR5X8Y1z0PvlZqjZfVW9zAix26f2euEROFxH7Cdt1fzb+n3a6LRo0
	 GV09VgOzQBDLs+svJLY7PSxWVL2eIQ0CsRxSUs9DlW2iWxXP4mwsa5i3mi6U4dkxpU0ZU
	 76GmG9lae7poBtxB8J1LmmR8WZnHWziF3qeR1OZ+TCM6iBRv3BOY1OGYF7FLiYhrs7Ris
	 mw569djp6gwxUBK59sdOboREJZKcZGTUsZKyo2qOCweeeRcOhC7mLAr2MgoG3EKPM0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DBCmtBmu;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FB1606A333
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 01:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FB1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DBCmtBmu
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa42d64daso2339818eec.0
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 17:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797991141; x=1798595941; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jsxtO5G0ssSfGfC/q+XRzXZpuV1JQlfW+dArV26yxKo=;
        b=DBCmtBmuRfrCSIlNsNJuCJgIxPekITrfDbp4hSbihTLsxdjjYVCbRsdsl85hy9a/xM
         I+ktmL15J/To3OLqn0nxMGphlOPHHt1ZhWcfdCVFSAGtdEe6t4QHcgRmMjQF7fzPu8gV
         1rNzHszG3SJ1Cr/qSd1u2Tsk+dAF+8xwSlD7v2joJd3rmycc1vS96W/nBoM5kHM7jj6b
         0fFbJiehe4V0b1FAsgeh43edakyQzq8Kg5bbQaMjnL1WgBd1UCecI4NYRXB3eym+QHaf
         /DLyuugVK18+5aSpQ5E/bg5BoA7StVKesTKR3Wi0OYuxL0M6MwL5V9DYQaZv5IlMdTYh
         eP2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797991141; x=1798595941;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsxtO5G0ssSfGfC/q+XRzXZpuV1JQlfW+dArV26yxKo=;
        b=YNTwuOY5UzySpn9EEr1YELdx4mm8SOpFvG7ztMLDldfeDl+JG7PvU0Q5ffiEmqBQDe
         SfQ/A/br0NLUaXcgzec6oK6OASR3AORx8A1lag1GgasC7DkHMZ6h2sekhO95lI9C7BPb
         nPmKCWWaI5rZgyyH6C0MURfVMd+qdtFrh5c1nz1binAkHIjf4TeTEWWCrDmtCPClFEzO
         VkzMZe5h20UzLa/avpNhWgyx+rijwWfkje8VL6wPY1JouMkZ1RGhmMEztFi7eNQpyiFv
         0lJ+YZoMuWdOMt9tq4g8hQRKZX6xsXPvxgBTihDtrHwoqc/XwCsHWSaDcKhLaDNrxWb0
         U+NA==
X-Forwarded-Encrypted: i=1; AL+hErEFMFGJQ2WlddD/BRf7SHiQoN1ag66bQBYCBKlENw59L8/wyL3v/wwyaNqgmIBQLmZl8Q/18u9BsWEX@vger.kernel.org
X-Gm-Message-State: AB4q+uGJKeOa8y56jCZh33Ge6CzD5VhgSAOY+bqyx8sBViLS2DXnIx7Z
	1WWFLG2GDdKJHg3EtAfKZmR3r2+6ixvMM1r2wsetY+3wo/Jb4prOpp6QvpcZ4QLQPgk=
X-Gm-Gg: AZFdTZf+lVq8n9nD8riygCRj0tvrmFAu7XsNM7y98ne7c7iabRG/Ix4d9vO4gxzIu4g
	1qNybEBcFkdmkuA5zakxnvZblT6gbKHr5FvpUPUbLWzITN5WqXaInVaqyJiZrbjbaqeFyZBpMoZ
	5LRP2Ron4cZFeMCDoHtDrKiEXol6mcRnt0aTjOqDx2xOT19B81Xw6v4xiSwauzyj/ErQcmppYI1
	rA7Q55GPKbSTdkNYA56VP65sscyjkyL99DhnxRLTTKVTcjo1lIiwdkmLeR9X7moiQ7mTN8mSxGp
	mDBAo3UjOpABq280F/SE7DIDPWbVE/eQND7DRhTCc0N2jh+TdhAG3DyM5GfOUCFmbgynC3LGDPm
	yPKPrnJz4sxZAmnscQX2M5B4xXXwgxDOOASz00M1VCqQvNCCAcw7uBi53yxnuFkGqdk8Ukh7Kjz
	rLqbQx+p5rQGz2WVuiYyHES8zDalm/NaCKgp/OvAbQbyBFiM+age3wqVrBm07H1zLrU3YBmLF3s
	A4TJXNbkYFGm1rkLt/G3bSEzWnZJlSiFBnUUs7By1ADmD+NokMtlXBZNcCQMlnWp6mkb7tS96zL
	uuBIGDFkWWMmpPdQVqAqjsgb+TtO/Iis89Jc3M0C/cwRySrlRUk7uAObMLq0YnTNsYpNn/PM3GP
	UIW8k5lX2bhaChwWEVOsiUQ==
X-Received: by 2002:a05:7300:8c2c:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38b182d1f26mr5289913eec.10.1797991141407;
        Tue, 22 Dec 2026 17:59:01 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm12147601eec.15.2026.12.22.17.58.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:59:01 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH] ksmbd: charge RDMA writes for the data they transfer
Date: Wed, 23 Dec 2026 10:58:50 +0900
Message-ID: <20261223015851.18336-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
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

An SMB2 WRITE sent over an SMB Direct RDMA channel can make the server
allocate up to the SMB Direct read/write size (8 MiB by default) while
being charged a single credit. A client can keep many such writes in
flight and run the server out of memory.

For an RDMA write the client sets Length to 0 and puts the size of the
data that the server reads from its buffer in RemainingBytes.
smb2_validate_credit_charge() computes the required credits from
smb2_write_req_len(), which only returns Length, so the required count
is 0 and any CreditCharge is accepted. smb2_write_rdma() then
allocates a buffer of RemainingBytes bytes before it waits for the
RDMA read, so the memory pinned by a connection is not bounded by the
credits it was granted.

Make smb2_write_req_len() return RemainingBytes for the RDMA channels,
so that an RDMA write is charged like a write of the same size over
TCP. The Linux SMB client already sets CreditCharge from the size of
the RDMA write, so it is not affected.

Tested on mainline db76e4b3b62c (v7.4-rc7+) with KASAN, in QEMU guests
connected with soft-RoCE (rdma_rxe). Without this patch, 250 RDMA
writes of 8 MiB with CreditCharge 1 on a single connection drove a
2 GiB server out of memory in 3 of 3 runs. With it, those writes fail
with STATUS_INVALID_PARAMETER, writes with a matching CreditCharge
still succeed, and CIFS mounts over TCP and RDMA work as before.

The issue was found with an AI-assisted code review, and the analysis,
fix and testing were done with an AI coding assistant.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
The patch is against ksmbd-for-next (14be9d75aaad). It was tested on
mainline (db76e4b3b62c). smb2_write_req_len() is the same in 7.3.y,
6.18.y and 6.12.y.

MS-SMB2 3.3.5.2.5 computes the expected CreditCharge from the payload
size of the request (the data within the variable-length field), which
for an RDMA write is only the channel descriptor, so this check is
stricter than the server rule in the spec.

Not tested with Windows clients: one that computes CreditCharge from
Length as in MS-SMB2 3.2.4.7 would send 1 for an RDMA write and now get
STATUS_INVALID_PARAMETER. If that matters, the alternative is to keep
the check and allocate the buffer only after the RDMA read credits are
granted, a larger change in the smbdirect code.

The reproducer and the test details go to Namjae separately, not to
the list.

 fs/smb/server/smb2misc.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/smb/server/smb2misc.c b/fs/smb/server/smb2misc.c
index 4103a33e6..c96ae32e4 100644
--- a/fs/smb/server/smb2misc.c
+++ b/fs/smb/server/smb2misc.c
@@ -281,6 +281,15 @@ static inline int smb2_read_req_len(struct smb2_read_req *h)
 
 static inline int smb2_write_req_len(struct smb2_write_req *h)
 {
+	/*
+	 * An RDMA WRITE has Length == 0 and the size of the data that the
+	 * server will read from the client in RemainingBytes.
+	 */
+	if (h->Channel == SMB2_CHANNEL_RDMA_V1 ||
+	    h->Channel == SMB2_CHANNEL_RDMA_V1_INVALIDATE ||
+	    h->Channel == SMB2_CHANNEL_RDMA_TRANSFORM)
+		return le32_to_cpu(h->RemainingBytes);
+
 	return le32_to_cpu(h->Length);
 }
 

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.47.3

