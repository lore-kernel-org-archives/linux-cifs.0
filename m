Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181520;
	b=f51HlMhJ56mj/d1JlzkBwJamPPQy7Whq/BarBjcISsZ6fEqk9gP9cai0GJjktN6Htsx6
	 DfOcSARfIGxXzP0rz5b0mzoejlbJF+1LFMgt4G2IIArrFKB+q0CSt0O4PWmFvoWHwzLYA
	 Q80TagAfOuZWiycHEV9S2F+wB0toCvO+fWq1MkpnkdB5dMOTIuR+kC9UR8/JKIuZvzs0K
	 IwyNK4YdyqW95ylGmWeFzPF7GUc5AuxyFWYmxP6kNpLtqfIANABqftw2br15qKpn9L0fX
	 FGMUeMZt4f1XeVZ5yTGHiRYVm/mVHgfac+XrZNwc9ozewDpMH8BkpKVc1gVWHPxuNWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181520;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=q+XLMCeZlr4XCB0mVb6tA4wUk5yZuRiwz6qr9f6V5BE=;
	b=KmDhD8ioXy+QprCR1aLG7nKqT2+IPr1GCM95RiSObKDg4Ctc8YG6hyqPb6WlAUaPVHex
	 1XJhr2HKlsiu4HbSOdQvucK5VlU5q5sokJ9PAcicuaGUkoCyPL40dhPRsFqsyH46hGoa1
	 KOtsH9kEK8bIKxQpeSymygViOa6uKbQSIXPmKFLqd/YAVXJ6ffCqZxeIUIf7WtWE6X4KL
	 fTFgemDu28njblDXI1ZMkGW1JuaHnW9M3F8hxXjKsYggsz2GAXCK65PQP0q/iR16YVkKX
	 JZXJpwBCwf3c5pCrDEniPPEwbfA46T21gN8IhQdkIE7S+vW9pawGrt1E0a9AS7AloSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cmPRwiq6;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CA2606A31D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 17:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5CA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cmPRwiq6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=q+
	XLMCeZlr4XCB0mVb6tA4wUk5yZuRiwz6qr9f6V5BE=; b=cmPRwiq6RWcQjeCLlu
	EHspBDYMOsd9HFHSj7UT5A4o/Ytm+fADtA+7kbnk0YPjIEng6Ub8rcxw93GoUcXP
	RfFnQh6kOPPC3/JsItZ/HBmTHNFwHMNSKCP3tTheJnpC5qCtX7P9Mw/+pMLPn2Sk
	A6kwY2BBOpd/sfSqjmvvUBFzw=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDn7+sN0B5riplKPg--.57973S2;
	Mon, 14 Dec 2026 01:04:13 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: pc@manguebit.org,
	linkinjeon@kernel.org
Cc: ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Subject: [PATCH] smb: client: bound encrypted transform length to the received PDU
Date: Sun, 13 Dec 2026 17:04:12 +0000
Message-Id: <20261213170412.632111-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDn7+sN0B5riplKPg--.57973S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFyrGw17uw4xWrWfWFy8Krg_yoW8tw47pr
	15ta4UGr4Yqw12yF4kAa1kJryrZr1vyFyxGF97tryYqan5Aa4Ika48Kr9FqayxGws5Ga42
	qr4vv39Fv3WqvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j3yCJUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8Q6Zp2se0A56QwAA3T

The SMB client derives an encrypted transform PDU length from
OriginalMessageSize. In cifs_demultiplex_thread(), smb2_next_header() runs
while server->pdu_size still holds the received RFC1002 length. The caller
then replaces server->pdu_size with the advertised transform length before
smb3_receive_transform() checks it, so that later check does not bound the
advertised length against the received frame.

For a large encrypted READ response, receive_encrypted_read() uses this length
to allocate a folio queue before validating the AEAD tag. A short frame can
therefore trigger a very large allocation. Reject a transform length larger
than the received PDU in smb2_next_header(), before returning it to the caller.

Fixes: c42a6abe3012 ("CIFS: Add capability to decrypt big read responses")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: exact-HEAD baseline and patched x86-64 KASAN/KCOV bzImage builds,
        KUnit cases, and QEMU/KVM A/B runs. On 09a36f3815fa, a 65,668-byte
        encrypted PDU advertising OriginalMessageSize=0xfffff000 drove the
        baseline guest to MemAvailable=0, OOM kills, and a kernel panic. The
        patched kernel rejected the same response before allocation and
        completed the read. Earlier c7e6e954 tests also showed two baseline
        runs losing about 2 GiB and two patched runs rejecting the same 2 GiB
        advertisement. No code execution or information disclosure is claimed.
        Full logs and hashes are in the report evidence bundle.
Reproduction material: https://gist.github.com/shaos26/4529214bc2a43e3c44738d28a36ddc35

 fs/smb/client/smb2ops.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 8783738a31ada..7df723940c977 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5679,6 +5679,9 @@ static int smb2_next_header(struct TCP_Server_Info *server, char *buf,
 		*noff = le32_to_cpu(t_hdr->OriginalMessageSize);
 		if (unlikely(check_add_overflow(*noff, sizeof(*t_hdr), noff)))
 			return -EINVAL;
+		/* The advertised transform length must fit in the received PDU. */
+		if (unlikely(*noff > server->pdu_size))
+			return -EINVAL;
 	} else {
 		*noff = le32_to_cpu(hdr->NextCommand);
 	}

