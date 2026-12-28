Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455564;
	b=qMGKDxKd8Bi++n/8jG+hUN35+2BS4zwGu5mYp+XJC0S6J78YvRR2LRM0XSB46ljrcHcd
	 MHXaxslug4RAuZzpr1uCXyHq2yOYVCv8CmJoMO2pQ8bGGWxBSGiIRKp2GM17aUbe25PJc
	 9TYS2zxFA91ZJSA8f+eHhGnq7Guo70krEU8Y6yNQi+aXq+Yww7KT0XJ7ExVX0YRXg3oWi
	 we2Zz+4MtEq69r7OsFuYkpm7MgWMDxnQTytOmAhgDk89BeWkipFmz3YQFaNXWAGDJiI8B
	 yPzm5uRTVQqtm4/lqBC6ekYw4tel2Fehap75C1D/bPJWOSO3Lm7Z68U629Qj+fi5n6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y/rcDnTnwEc6xNYn0bBmbcLW1aJuaR58mKHwkjTYhs4=;
	b=Jz+McrzA4sDblDgU9nG6euwaARXOvPqrxggYmvt1CgC/9FI79ocAOdBAQ7eGMdyrpop+
	 JIDsv1yz3v3FB0XLe4xIR44sKgQFJyz0l5/y97d6foShsKl2W9beS3mXdiSNo7ItZsXJs
	 5jkHVcX+f5FBbU74VRMt9s00NMx3H2Vaa2kjA+RGc5cIqkqqj+s1aARHwXnxtU5bWKdp6
	 bx3T8CMy568QgsFYqwukuWFGJetmARYv8pqzboDNfX/cFUjCTQBsu9WX5UxLP4mPnWpC2
	 i67hH8OBIFO+T/IY4ry2MRNrAtpACONXI0zE7tgFcXy1KVgNbHrJU9nWidv4Icxj14w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z0ZbyVEu;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672D2606A682
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 10:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 672D2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z0ZbyVEu
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bbf844da7dso1645441a91.3
        for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 02:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798455564; x=1799060364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y/rcDnTnwEc6xNYn0bBmbcLW1aJuaR58mKHwkjTYhs4=;
        b=Z0ZbyVEu4IbC0CngpOsjf+sU6oZX+CgvT7iIEtqgAu1j5ES2d6ezSrU77tDJ8WUAmw
         7jo6hM3aSjBolDeH6jo9+mfK2sR1D7YW50GgG4kQnBN4VJLPw9ZmwYEOzcdVEqIj2BPx
         +OTsWMnC8GdGUyVuy2ggssEwEDm3Zhsj2vqPZfNNX0CHaMR7l08RxlFZJoLDt+wGAnLR
         zvQ4N/Gj5UC4G8xAa1Lxuxekvb3m4twPkFm1q7NuXel9/KCKd1zzVPZd4/0lP1OXqIJ3
         o6OBjBbuni7JW19wDHJnKeDSRY3IwksnRcYGdf/CWy1LdLsmszUq39NsNi6tFep1nZNm
         X+jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455564; x=1799060364;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y/rcDnTnwEc6xNYn0bBmbcLW1aJuaR58mKHwkjTYhs4=;
        b=wE+4zxD5W4qp8eJ2J6MmeLLsXABjBsCRRBB9wQBRJsaf68lPqTBVfDZs4znErzAOUh
         lwYrZBxdph3JZ0IFMqWWYGrjvwamVHd6KERqWoY+G8LLvRi9x++WkT8Cwj3JZSQgjD2e
         rQoWCYAXL840Jts2H4ktaP0s4uHaNoyuUfNQW7oPSQrVtt9GHWf8KRVOGW2L3ILeaikv
         9vS+mLHLV3o/Cpcej8oXShBqB0oj4fTq9spH3RTCXUbIRWyoiIxL2Od23c4hMjwglYKP
         HzBpUoRFxq+TK6fP1bZPC7Y40ZSNL+xa+UGXZGGzMju9tvy7AbNYp+lYidB7xE53DZY9
         bNRw==
X-Forwarded-Encrypted: i=1; AL+hErFAwjSzsKuNC+/Ul8entMap27LeOxD+BB4dEB4ePRacjaqnap2B7LgXKAl/ycTY+0tZBK2PGRYtxFsq@vger.kernel.org
X-Gm-Message-State: AB4q+uF7hKK+MU7m0Z1tYeNO/YkyFrFI6f5jG0bg3CjKcc8X5nHDqaAC
	UFZmx0BdhcXtIAnrxQo4LCelROWwd5DumtR09zLXGh4bh1gBJNlOOi/Lu3cTFU80vrWIXO2kZ1o
	0RTBv
X-Gm-Gg: AZFdTZfTM0rBlYUghGakSCY9VoiMX3s1kFq3P0XNzF1v9MoL11HNlhNs9dh3XhZ1lBi
	gCesPNcZ31JU8Y4s4dueEf8qav+QYWYuHah8giC6d7ai/BTbLQ84Uaqsh4MRDVV3vFvUOQ+cmpt
	CGtg6m1vHvUzqnyAXu+C6x+x8rxnIPtlkOFzycQTiAPacQs6CFh2UcPJECY2A0qg7PR2Nbj86WA
	z5oZEKwRZmwLgovUr7J/e+5PiBXQbxe4R52V03xRku2CetmQyLyoLUQO+O8h5+4GAzTpIhdKGUf
	mc1kUN3dHGD7IxR9DSOxeXXZmUIgnrqPsR32wStE2Vbvx1M/QuWH4SEqk8I7iZRWZBXsv0vhr/P
	b5DWLhMxsv4tkHYc7npfzlU1v0Tw5rEcD51gQcSNOM7+wXBTaOJE0CnwfQnRbMTWpPi4IL4DG9s
	+ilM9yBARrEOuEcqN+r8K/b7+Zfz9LPsMujd9Kflc32P6jvx/RCjfq9yOXE6B0pos6WIt8hQGt+
	Sv4V63D4r8Bg5KwGTmi6grg+dM9ZFt+sCWlR2aC/iNmcufJoPGhf/3o+jNq1PKlAQo6zH/y+fm7
	OBhpqdgoYhziB3H4VkVUYSsgJXnm2lKEc56HPNYEcuE0YQS8I/Xm8mphDIOmIN1w/swEJecPGAt
	yU7ev/L7zLh2BzCVNGS1RMO+esPIjBcxSEAbgsrGesoY=
X-Received: by 2002:a17:90b:3c83:b0:3b9:7033:7df1 with SMTP id 98e67ed59e1d1-3bbbb7d8e60mr14430701a91.57.1798455563637;
        Mon, 28 Dec 2026 02:59:23 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm21269916a91.4.2026.12.28.02.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:59:23 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH v3] ksmbd: charge RDMA writes for the data they transfer
Date: Mon, 28 Dec 2026 19:59:07 +0900
Message-ID: <20261228105907.465-1-choam2426@78researchlab.com>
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
Length, so any CreditCharge is accepted. smb2_write_rdma() then
allocates a buffer of RemainingBytes bytes before it waits for the
RDMA read, so the memory pinned by a connection is not bounded by the
credits it was granted.

Refuse an RDMA write in smb2_write() when RemainingBytes is larger
than its CreditCharge covers, next to the max_write_size check and
before smb2_write_rdma() allocates the buffer. work->credit_charge
holds the charge accepted by smb2_validate_credit_charge(), which is
at least 1, until the handler returns. The refused write fails with
STATUS_INVALID_PARAMETER like any other failed write: its MessageId is
consumed, its response grants credits and is signed on a signed
session, and the rest of a compound is still processed. Writes that
carry their data inline are not affected.

MS-SMB2 3.3.5.13 tells the server to validate CreditCharge based on
Length, which is 0 for an RDMA write, so this check is stricter than
the spec. The Linux SMB client sets CreditCharge from the size of the
write and is not affected. A client that sends CreditCharge 1 for an
RDMA write larger than 64 KiB now gets STATUS_INVALID_PARAMETER. I
could not check what Windows clients send.

Tested with KASAN on ksmbd-for-next at commit 5e79ab209b4b ("smb:
smbdirect: size send queues for RDMA I/O without MRs"), in QEMU guests
connected with soft-RoCE (rdma_rxe). Without this patch, 250 RDMA
writes of 8 MiB with CreditCharge 1 on a single connection drove a
2 GiB server out of memory in 3 of 3 runs. With it, those writes fail
with STATUS_INVALID_PARAMETER before the server starts any RDMA read
(3 of 3), RDMA writes whose CreditCharge covers RemainingBytes succeed
(up to 8 MiB with CreditCharge 128), and CIFS mounts with vers=3.1.1
over TCP and RDMA work as before.

The issue was found with an AI-assisted code review, and the analysis,
fix and testing were done with an AI coding assistant.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Suggested-by: Ian Bridges <icb@fastmail.org>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
Changes in v3:
- Do the check in smb2_write() instead of in the credit check of
  ksmbd_smb2_check_message(), using the code Ian suggested:
  https://lore.kernel.org/linux-cifs/20261227214249.264877-1-icb@fastmail.org/
  As Ian pointed out, a request refused there does not consume its
  MessageId, gets no credits back, is not signed, and ends a compound.
  I saw these effects on ksmbd-for-next with v2: after 20 refused RDMA
  writes on one connection the client was 20 credits short and ran
  out of credits after 8172 (8192 - 20) more ECHO requests; in a
  related compound of CREATE, WRITE and CLOSE the CLOSE was not
  answered and the file stayed open; and on a signed session the
  response to the refused write was not signed. With v3 none of this
  happens (3 of 3 runs each).
- smb2misc.c is no longer changed, so the v2 notes on inline and pipe
  writes and on DIV_ROUND_UP() no longer apply.
- Retested on ksmbd-for-next at 5e79ab209b4b.

v2: https://lore.kernel.org/linux-cifs/20261224011916.730-1-choam2426@78researchlab.com/
v1: https://lore.kernel.org/linux-cifs/20261223015851.18336-1-choam2426@78researchlab.com/

Sashiko's review of v2 notes that the check is stricter than MS-SMB2:
https://lore.kernel.org/linux-cifs/sashiko-outbox-286714@kernel.org/
That is still the case: MS-SMB2 3.3.5.13 validates CreditCharge based
on Length and does not check RemainingBytes against it. I still do
not know what Windows SMB Direct clients send, so the question from
v2 stands. Tom, Namjae: if Windows clients send CreditCharge 1 for an
RDMA write, please do not apply this patch; the memory would then
need another bound, such as the limit on the bytes held between
kvzalloc() and kvfree() in smb2_write_rdma() that Sashiko suggests.

This patch only ties the buffers to the credits. A connection can
still hold 64 KiB per credit it was granted (512 MiB with the default
smb2 max credits of 8192), and nothing limits the total over several
connections.

Ian also noted that an inline write with too small a CreditCharge is
refused in ksmbd_smb2_check_message() with the same effects. I saw
that over TCP as well, with and without this patch (20 refused
128 KiB writes with CreditCharge 1 left the client 20 credits short).
This patch does not change it.

Tests with a raw SMB2 client (SMB 3.1.1), over SMB Direct through a
user space relay on soft-RoCE and over TCP, 3 runs each on
5e79ab209b4b alone, with v2 and with v3:
- 20 RDMA writes of 1 MiB with CreditCharge 1 and CreditRequest 1 on
  one connection, then up to 9000 ECHO requests asking for 1 credit
  each. v2: the writes were answered without credits and the client
  ran out of credits after 8172 ECHOs. v3: the writes failed with
  STATUS_INVALID_PARAMETER, each granted its credit back, and all
  9000 ECHOs succeeded. Without the patch the writes succeeded over
  SMB Direct and failed over TCP, and all ECHOs succeeded.
- Related CREATE (no sharing), RDMA WRITE of 1 MiB with CreditCharge
  1 and CLOSE in one compound, then the same CREATE again. v2: no
  response to the CLOSE, and the second CREATE failed with
  STATUS_SHARING_VIOLATION. v3: the WRITE failed, the CLOSE succeeded
  and so did the second CREATE.
- The same WRITE on a session with signing required. v2: the error
  response was not signed. v3: it was signed and the signature
  verified.
- Over SMB Direct with v3: RDMA writes of 64 KiB with CreditCharge 0
  and 1, 1 MiB with 16 and 8 MiB with 128 succeeded, and the data
  read back matched; 64 KiB + 1 with CreditCharge 0 and 1, and
  1 MiB + 1 with 16, failed with STATUS_INVALID_PARAMETER.

Stable: v3 applies to 7.3.y (v7.3.11) and builds there with W=1
without warnings. 6.18.y and 6.12.y have no work->credit_charge, so
v3 does not build there. A backport that uses
max_t(unsigned short, le16_to_cpu(req->hdr.CreditCharge), 1), the
value smb2_validate_credit_charge() checks in those trees, builds on
v6.18.71 and v6.12.123. I have not run the patch on any stable tree.

 fs/smb/server/smb2pdu.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 3d4045176d..4d36a4fde9 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -10921,6 +10921,19 @@ int smb2_write(struct ksmbd_work *work)
 		goto out;
 	}
 
+	/*
+	 * An RDMA write has Length 0, so smb2_validate_credit_charge() does
+	 * not see its size. Refuse it if CreditCharge does not cover it,
+	 * before smb2_write_rdma() allocates a buffer of that size.
+	 */
+	if (is_rdma_channel &&
+	    length > (size_t)work->credit_charge * SMB2_MAX_BUFFER_SIZE) {
+		ksmbd_debug(SMB, "Insufficient credit charge for RDMA write, given: %u, length: %zu\n",
+			    work->credit_charge, length);
+		err = -EINVAL;
+		goto out;
+	}
+
 	ksmbd_debug(SMB, "flags %u\n", le32_to_cpu(req->Flags));
 	if (le32_to_cpu(req->Flags) & SMB2_WRITEFLAG_WRITE_THROUGH)
 		writethrough = true;

base-commit: 5e79ab209b4bddb2b75a16b4591e24d759a0387d
-- 
2.47.3

