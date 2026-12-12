Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092463;
	b=RGzhNh4FVJcxsjTeJb6ZHGttr8qfSw+JyBtmyJveu9lEUh0mYuplNcfuMxu66u4q27VS
	 H3G64x5uVanAzDDwZqyveatsCE+dVdnuulvBak4QLV5X9vAMkf7lfFsbBpAl5ZweedP/N
	 fec4ZhRkXeaZPOg1c/VVjkijVItdaf4DS7W9CGFR8/lHrs9PpVmmUwVbMLMmkNs5IVm6l
	 zN0RGVewF0U5/+MVGeDY+88p2mLnRYPK/PyAShLofm2hLB+Q3Or3mfsUJJgyIxtu3WEH4
	 qIbPw5+jTx9pObSHg5qMw995vu/abjS5AQrvKbONQVWdslSF4PXwVkMnVXiYnayejrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OI+/HlOZOzvaAfIeRpnO+rINHHIp2DcFZwZIwCmhE9w=;
	b=IiPdZlRY6u/mgE+PK5uSqeogfOmOkn1T0REVewTkeDyIR1bnrFI64nOBt8m0JgMKKsj7
	 AnXgtRSaY1EwRxoYlhIp1kTZnQpOIKy61cBuaTh6+rLL1wXXnX6xWpElUPGmrtgTK8gcC
	 DUKrDO8aTglfmzc/n5kkNSu2djUZuqSYw6rmS9ejuhsBk4r1W32vVGI3IMAU91wRRmTJu
	 mLWcrQMo9jy4DbCGPWJkrYIyiQOTOAsoyT73g2FOXqD/vD3wn4fD9IGD2ohwqdoTLOk6z
	 N82c2XTbhuz0kbOo9xRQYCYu3HQKh0DHrfPuCITz69Qac38OkNyesqVoptLVHnurWEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsH6BPMJ;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4053606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4053606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsH6BPMJ
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so1043623a91.1
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 08:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797092462; x=1797697262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OI+/HlOZOzvaAfIeRpnO+rINHHIp2DcFZwZIwCmhE9w=;
        b=RsH6BPMJ4NmF97+tF3H9BCsABvnWd218USqROqgTM18ryePlsxeYQYzIn01LPBj7eF
         ZCeKVsXhnf8Zt6NPrynJiO8aK2aPU0uaF2bVL0L1Wy2367fz3/RMiUQZwaB7fX1Yy1VK
         xLfXatGpYRVPmIu4XaAbJ0sP6oWzZ8TJ49BuShzxXJibdf0pBmJm4xyByjtYHVISVR4S
         o0SzKleuJv3pGlgtVSD4iUdP942EDWQZCzf1LtWCD1EtflTg5jXGVFchpZeiQGIoybd2
         LhY7auxVz2kCNw6Q0sCfu31FPE2ura6wPQR6ZqpK+fHJo6MIjLloUeNXBXOyxmBMq/fK
         dgPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092462; x=1797697262;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OI+/HlOZOzvaAfIeRpnO+rINHHIp2DcFZwZIwCmhE9w=;
        b=mwc+ryfTVWVIPgi7xfP/qWHugXVmS3zT4BZOFzgOZwwDIvmL973yioAIcdc1rX3NJt
         t25BxcK251loEjqW7axE7kGNvqgn7cySFSGiNv+gPYZo67WEKjeURg0myoC6b9YaRbJA
         y7smllGRMc5qnw8MshLvdAFOVzaUdsv/RzeCJ4axNcescjIpKNFoQY8jmv6Nb28hDBDQ
         77NratZnseh71uJX7UfUE5OlvMiSxd06nNuTaTAA15Y9TTZMSRGeHwUU1WQC6hyhGeaK
         ZBqRg6hIYpsJnJX31gTRswDXJKbuuD1cqLdm3aCqwQAq7i/2rFDxFiu09OGxEW+KAgSn
         AGpw==
X-Forwarded-Encrypted: i=1; AL+hErFUuR4DfH9Zwta5F23zCxlcK5pPUSXCUhmc4pc1TZWBJsL0I+UUtcb26ZadD5OpJKG6aLY66KkoS9tj@vger.kernel.org
X-Gm-Message-State: AB4q+uGob9KXjPavh7ZGpC8rfgUwgML7+x/+3OxuvfS7TPM/eJXclxlh
	0PEZBzQ2jEZFtNrpIWLEZGDgdVoYi+v9RxRLteaQ7hyrYrTqROblVvw1
X-Gm-Gg: AZFdTZfPc9A6srIAEi3OIEew2OHVegf47vtmC9tuGoCTDUlK6iyTqLjrLPPuCHu+CJ7
	UzyzfZ3cI32LU3jRL3MRLgT9WWPk0Bh2sI+wMm6r0FaJTV6uuumNFrdOi25+hwSrujYZMYpvB4i
	yT6f1gHK8fcZgu39xT2DISpE4dNZAuU6crEQopPGg43nsS21mTyrg6CPLYg8FnPbvrRBTw9I3+d
	tg9NvMvrbRerjzMh3t8JGwnTN2jEtYdlo1bpNwPsSuRuqKc9xIVTkg1V9bQDjYnyQqC2SGju9c5
	eAyPQMW/BNDhBY1szD8WyMo666JgXma0xpON5f35Wbmdc7fWvsT5X6YKTIb9i9ZFXPDQBfxCvpE
	lNUdMmWqD6HtwnheKtzHYrgAar4vlXZT2Ravcnff25+EMraIueCTQ6wQr1R0xJ2YYG0NUlIknCb
	mLxCgGLAZSz24RsYjyNw6TCzeicyCvOJXHfGFAZEths/LdeI0f2+Qdp+W1RaIDqJ23V5k1Pitsk
	zhKXyR1szYkb+ewYD7Y8kQ36hYUpo9lixwWcqk8ZoKLtM5Gf6rzb88gwL+1MF/ch0hl96KSYFN8
	v4SY/FV8whfn4A+SUFeRbOqhkiaZoOdJliaycDw=
X-Received: by 2002:a17:90b:6cf:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3b8ea032235mr907042a91.66.1797092462103;
        Sat, 12 Dec 2026 08:21:02 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.72])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d937bbsm425393b3a.30.2026.12.12.08.20.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:21:01 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v3 0/4] ksmbd: enforce SMB3 session protection policy
Date: Sun, 13 Dec 2026 00:20:35 +0800
Message-ID: <20261212162039.61961-1-nanx95726@gmail.com>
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
which should be encrypted actually is.  A client that asked for signing,
or an administrator using "server signing = mandatory", can therefore
end up on a session that accepts plaintext and unauthenticated requests.

Patch 1 records the mandatory state, keeps the negotiated signing
requirement when encryption is not required, and rejects plaintext
requests.  The reauthentication check runs before the session state is
changed, so a rejected plaintext request cannot unregister a live
session, and it verifies that the transform belongs to that session.  It
also keeps the encrypted second round of an NTLM reauthentication
decryptable while the session is IN_PROGRESS, exempts the CANCEL and ECHO
control requests from the new admission check, and takes the acquire load
on expired Kerberos sessions.

Patch 2 denies sessions that did not negotiate a cipher when encryption
is mandatory, covering SMB2.0/2.1, SMB 3.0/3.0.2 clients that did not
advertise SMB2_GLOBAL_CAP_ENCRYPTION, and SMB 3.1.1 clients that omit the
encryption capabilities context.  Patch 3 stops deriving encryption keys
from the all-zero key of guest sessions and makes the RDMA transform paths
require a session that actually has encryption keys.  Patch 4 uses the
full GSS session key for AES-256, matching what the client already does,
compares conn->cipher_type without changing its endianness, and
serializes session key material and its KDF with a per-session mutex.  The
mutex is not taken for channel bindings or for a reauthentication of a
still-valid session, which keep the existing key.

Changes in v3:
- Patch 1: allow the encrypted second NTLM reauthentication round to
  decrypt while the session is IN_PROGRESS, and exempt CANCEL/ECHO from
  the plaintext admission check; CANCEL also bypasses the signing failure
  path so its response can be suppressed.
- Patch 1: take the acquire load on the expired-Kerberos path even when
  the cmpxchg fails because the session is already EXPIRED.
- Patch 2: require the client SMB2_GLOBAL_CAP_ENCRYPTION bit for SMB
  3.0/3.0.2 in addition to the server request bit; correct the commit
  message and add Fixes trailers.
- Patch 4: skip the per-session key lock for channel bindings and valid
  session reauthentications; those paths keep the existing key.

The relevant rules are in MS-SMB2 3.3.5.5.3 (session setup, steps 10 and
11) and 3.3.5.2.9 (request admission).  The series applies to
ksmbd-for-next tip 1779a66b47d8 and was built with the patched tree's
`bzImage`.

Runtime tests used the earlier v7.4-rc4 pair and two
ksmbd-for-next-1779a66 kernels (unpatched and tip + this series),
ksmbd-tools 3.5.7 and an SMB 3.1.1 client:

  - stripping SMB2_FLAGS_SIGNED from a WRITE and rewriting its data:
    rejected with STATUS_ACCESS_DENIED, file unchanged;
  - injecting a plaintext TREE_CONNECT/WRITE: rejected and connection
    closed, file unchanged;
  - guest encryption: guest session refused rather than using a zero key;
  - Kerberos AES-256-GCM: write/read succeeds and returns the original
    data;
  - plaintext SESSION_SETUP after a mandatory-encryption session:
    STATUS_ACCESS_DENIED, and the session remains usable for encrypted
    reads.

The cover letter is based on the same source tree used for the patches.

Hang Nan (4):
  ksmbd: enforce mandatory encryption and keep required signing
  ksmbd: deny sessions without negotiated encryption when mandatory
  ksmbd: do not derive encryption keys for guest sessions
  ksmbd: use the full session key for AES-256 encryption keys

 fs/smb/server/auth.c              |  41 ++++++--
 fs/smb/server/mgmt/user_session.c |   2 +
 fs/smb/server/mgmt/user_session.h |   4 +
 fs/smb/server/server.c            |  30 +++++-
 fs/smb/server/smb2pdu.c           | 168 +++++++++++++++++++++++++-----
 5 files changed, 206 insertions(+), 39 deletions(-)

-- 
2.56.1
