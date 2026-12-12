Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086534;
	b=Nii95xoA/gWMiTauZtYMwVlZ7LtCnx8cnZZz8mnZb8ROH27q1ZUSswTX8XIvNAnEdOjF
	 ECNv99+tt52scrN64nx6TMNLnrr9bYsEqA1JLLmYCB3Ky1WseJA2vvyt5okLF36IBIyfl
	 mv0rvRSWGHjGGa+2Av2e/EIumxFNeYw/My7na88ZGbUaA9VpIlixqZ8LL+N57rJSRPc9D
	 TnW9LcQOp7heUa7YBMTtuqmoFCB8k61ZXvs5UVrPbtmzvhQWD2QzSr2X66j8n6VRnmKgL
	 yRT+1IXfqYKbFfHjDlxgkZaTHZ76qGCRmFtyyxWSVYnqja2iy6mHxKt2w9+5a7YvrlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eDv3r3bAMqe7xXWTdjCeedwGDnOtzgyttRPtPgnLiac=;
	b=T1/0Bl8V4MwBKJjHccu6Nv7+OYhgZ3F5+jbCCYBXIGUOOyw6gE//+AQGNZqAm7rstckb
	 hAhRo1tgYxeuaSPWn9U3RnBx5TxK5ic+mNsPwOO3wszTKWbiiX2tp5vmargUU9oW3m1Pj
	 on8MErXzrxtWJmmESa5zLPBvImpPUgbKOC9wMn/6Tlo9jqSEhVUs6DmyjXp7R+KIBbGEQ
	 Ceym5VP+vKzsyakIDjeIetljULgoSEUvnFJRFSj2goz2bW2tfOti7wBmZJbgF5GteOQX4
	 nTyj1LIq0PSrbZ9GKEHvnDCdSfyg8n4Zg1NgWnKjdtrIuqF2HeZjhHDjdxqpgVyndHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="doKm9/Qy";
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEFF606A31D
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 14:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BEFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=doKm9/Qy
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so8960265ad.0
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 06:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086534; x=1797691334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eDv3r3bAMqe7xXWTdjCeedwGDnOtzgyttRPtPgnLiac=;
        b=doKm9/QyhgAk3lwHWLCn2F7PkVqFZcr5+7rOlJZZCcpvQmUBe+rlRWJqBbl1IrtYHy
         bzc5rTYng4cFGr4d1cpdhvqIHGAPd5ALGOwMbyt75Q1QFvtaqF9lotyE4n4tnIzkpVDj
         5uuwjKMCuMpx6gFEACxZ08ySScLO/wMuz8zxKl5+m9b6crKpErtIDrWp/vgAAP1druiL
         J1QF79ZUdJwqt1a4fIRTwuCabaZnUGgBmW877GSLDmRzfkkU+nqGOPypRBhhb/IATF05
         MW1EDHpkQV2x+64j+PHbC2vYB45dkQUwjOplyIpJ/aqafRwV82MDH5Z0hqwzXS81Tb4o
         2uHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086534; x=1797691334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eDv3r3bAMqe7xXWTdjCeedwGDnOtzgyttRPtPgnLiac=;
        b=OlPvJUzTii0+oAtzEZ2TjPSjJrmGzaJmouWCAscXuO33KS5h+DaDdquRcZyzpXiSGi
         R2WFsDoVvKX0ze5Wt2PM9DK+7OQYmYc0smNBafQV+PuOjGYlqhlcUIbtoAPuxF6cslSH
         ucmgtRMctdpF0LNucl7EMzIuyq9zesWxadSyn+2QYquxTayl6T5GLCbAghkyGkF8esl3
         DYD+2vrTMJPwgx5AfAwTo84ruD0MnsoW6Kvt1TUlgTKw1WK2CYentCDuj4V2SgU0wFtJ
         YOw1alqB+UDw4hLesTzm/8qjubD8lsLjv1qM5tPLriRZfk76NIGH3iLOo4XULgJnyS4e
         x1+Q==
X-Forwarded-Encrypted: i=1; AL+hErFaHCUGSR/PZFa8+QbJ/DLvAvUe8lXGxKOs6016GxWKc3tm5Q34wNS+OwOxrC8LwJdmkvU6zgt1kzLL@vger.kernel.org
X-Gm-Message-State: AB4q+uGm16xxH0OJp473/Ahe4XHaWQUGiyfmAkEkpfOUaB/nqru8sXNS
	gf+Gl4ZEdtivF/zGe9ivVmX7n+op1r5I/3ylQ8K6AbVa5kBlVKapf0J2
X-Gm-Gg: AZFdTZc3+w0OSbzeTxjfcKNY6xRBShOnpZMW5iIB5ExgVYisUo0+XSQ35uyqGvVCp6w
	3T9fktX8R3X/qA0x1lsTKywwIDG1WE1z94TMrsplGPBvuC4+kH50lqqH4Xnf/dHtbDMEOwBNmLe
	d2FGRy0HsnzDzBaWuIEexSwNpuAmdztgufNuN7iU/VX5miuQ8nrl6HXe++AeunbAEbbNjN5v7lo
	dSoHJJCSULeSJVzqB+JuttsAOZWzeTSLq9ZwLIXoaZ+89nzueZh64lr/9XGGd9v73xfQa9L1gZg
	hDVi4kK1rSXeokWBhOoKHXwqCrsQeJWcB97y0MXUPJo/O+uAsNyfT7SkoYpVlqqO504MWdIPdFz
	Y/I3DHpXwxT+ORd8RzpSPrDR9PY0zJOX3EwN4lgvqIvwt2BXHgjit4RBjVpm+t4z5BXOK80MOPT
	ZgTb9Yn/jIEc59mlokb0CD2OpsFtUoxNDfG2c6Pjhqfc2w1sYuSLg+33OdMm8NOlwBtUnn57jaP
	oHxEZwH84kk6Sgv5K/a5Vj+axBBLjIxTAEQoOoxMl1sgCyE1r2ae+vXrjh1Y1EehJ1fsHx//8TJ
	Te3MOBtTF7gpXxaAYIR+Z9v+Gv3JGA1YuT/jYb41
X-Received: by 2002:a17:903:2b0f:b0:2f0:8c3f:b5a2 with SMTP id d9443c01a7336-2f4a93e28f0mr9002815ad.51.1797086533706;
        Sat, 12 Dec 2026 06:42:13 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307896esm4075555ad.17.2026.12.12.06.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:42:13 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v2 0/4] ksmbd: enforce SMB3 session protection policy
Date: Sat, 12 Dec 2026 22:41:15 +0800
Message-ID: <20261212144119.40247-1-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series fixes how ksmbd decides whether an SMB3 session must be
signed or encrypted.  Today the server treats "a cipher was negotiated"
as "this session is encrypted": it clears sess->sign, never records a
mandatory-encryption state, and never checks on receive that a request
which should be encrypted actually is.  A client that asked for
signing, or an administrator using "server signing = mandatory", can
therefore end up on a session that accepts plaintext and unauthenticated
requests.

Patch 1 records the mandatory state, keeps the negotiated signing
requirement when encryption is not required, and rejects plaintext
requests.  The reauthentication check runs before the session state is
changed, so a rejected plaintext request cannot unregister a live
session, and it verifies that the transform belongs to that session.
The receive path also avoids signing responses that are about to be
encrypted.  Patch 2 denies sessions that did not negotiate a cipher when
encryption is mandatory, covering SMB2.0/2.1 and SMB 3.1.1 clients that
omit the encryption capabilities context.  Patch 3 stops deriving
encryption keys from the all-zero key of guest sessions and makes the
RDMA transform paths require a session that actually has encryption
keys.  Patch 4 uses the full GSS session key for AES-256, matching what
the client already does, compares conn->cipher_type without changing its
endianness, and serializes session key material and its KDF with a
per-session mutex.

The relevant rules are in MS-SMB2 3.3.5.5.3 (session setup, steps 10 and
11) and 3.3.5.2.9 (request admission).  The series applies to
ksmbd-for-next tip 1779a66b47d8 and was built with the patched tree's
`bzImage`.

Runtime tests used the earlier v7.4-rc4 pair and two
ksmbd-for-next-1779a66 kernels (unpatched and tip + this series),
ksmbd-tools 3.5.7 and an SMB 3.1.1 client:

  - stripping SMB2_FLAGS_SIGNED from a WRITE and rewriting its data:
    base accepted the request and stored the modified data; patched
    returned STATUS_ACCESS_DENIED.
  - plaintext TREE_CONNECT/WRITE on a session that negotiated
    encryption: base accepted them; patched returned
    STATUS_ACCESS_DENIED.
  - a guest session forced to AES-128-CCM with the all-zero key: base
    accepted the write and the captured transform frame could be
    decrypted offline from the zero-key derivation; patched closed the
    connection at the first encrypted request.
  - a plaintext reauthentication of an encryption-required session:
    patched returned STATUS_ACCESS_DENIED and the original session
    remained usable for a subsequent encrypted read, so a rejected
    reauthentication cannot tear down a live session.
  - a cipherless SMB 3.1.1 client with encryption=mandatory: base
    authenticated and read the share in cleartext; patched returned
    STATUS_ACCESS_DENIED.
  - krb5 + AES-256-GCM: base authenticated but closed the connection on
    the first encrypted PDU because the KDF used 16 bytes of the
    32-byte GSS key; patched completed write and read.  A KUnit vector
    test confirms the derived key switches from the 16-byte to the full
    32-byte SP800-108 output.

Regression checks on the same rigs: SMB 2.1 with encryption=auto still
authenticates, writes and reads; guest plaintext access still works; a
normal SMB 3.1.1 session with signing=mandatory is unaffected; only
SMB 2.1 with encryption=mandatory is rejected (STATUS_ACCESS_DENIED).

The RDMA checks added by patch 3 and the per-session key serialization
added by patch 4 are static only: the test rig has no RDMA transport and
no multichannel client, so they are not claimed as dynamically
reproduced.

The series does not change the default signing policy; it only honors
the signing/encryption requirements that were negotiated or configured.

Changes in v2:
- fix cipherless SMB 3.1.1 handling, plaintext reauth teardown,
  redundant signing of encrypted responses, RDMA session checks,
  AES-256 endianness, and session key serialization.

Hang Nan (4):
  ksmbd: enforce mandatory encryption and keep required signing
  ksmbd: deny sessions without negotiated encryption when mandatory
  ksmbd: do not derive encryption keys for guest sessions
  ksmbd: use the full session key for AES-256 encryption keys

 fs/smb/server/auth.c              |  33 +++++--
 fs/smb/server/mgmt/user_session.c |   2 +
 fs/smb/server/mgmt/user_session.h |   4 +
 fs/smb/server/server.c            |  21 +++--
 fs/smb/server/smb2pdu.c           | 139 +++++++++++++++++++++++++-----
 5 files changed, 165 insertions(+), 34 deletions(-)

-- 
2.56.1
