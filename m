Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609391;
	b=hl2LylRTMFAspRQQLNHguLpavAf1Dn/KXmD8sm4KqicM14oe0O2Q+/hL27GZOfn+ceCN
	 NgtijZnAlkPRa51ciEB0RKfyshCC8+IrY5WUVlQckN+fISOfm70ViOHivTs2HY7kBo1IL
	 uMj04/2biXEd4Kvyf//bPQAy3dC2zooRREsBftQ5Xay7a82ZBKonDHH6lIv6+siTVAPwz
	 lVAZWx/VN8gvcpofLx0T1SdufH3akBOYs7QI8whTEpqKh2fbsXX9ImTXdlb7GBv1YYXaj
	 PgOzmqVMpBxi/PHWqUPn1jh1ZCkC/mTQnmrcoNTP9xUPR68epnvs3tlr+F4N5wYrtUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IHx+p1caQFOxbZq66cI/UFn/WRvoXqsfJ7nyWOP6BIY=;
	b=vDAcaKNsswA/UVac8Fk6hOxvnWThW0NC88FPzs37x0B+L/9Zi9nORSFBvrk4iI8VRSqT
	 sk9GPfl/uQQs0wNofzrWUPMnRsKqcSiDi486tKAtc4zV5++L3zovQ/jPB70X0Cq0QNcm/
	 BXb7KcTdT5MCX0sWInku5x9BBkpFPvD2Di5tC/BmhIv9q0AUQWLAHF+qPldPqBXfi7RMF
	 yYUsFv84uTR2p9wZjIf4xtUHo4D3D2+fm6NU9sVSjNP4URhyed6GY86qAA5eDpEB8EQId
	 50jh8xC+GjA5eqU+eAu65Rscqhg5X6qoAkN102dQODovD/S54G7e0kfhNi3MX2XN1kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAqtxIYi;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFF0606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 05:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CFF0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAqtxIYi
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f7c86c0c7aso20155285ad.0
        for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 21:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798609391; x=1799214191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IHx+p1caQFOxbZq66cI/UFn/WRvoXqsfJ7nyWOP6BIY=;
        b=wAqtxIYi+iULiFYPFJky8X2GsVH6ruQhSjYJXHd0B0nwF0SPUpQIkZrBJqRxvTRLke
         EoItGiMuQ4dh5DUxH9BMYR9jfUmilk/LSt+d6DjAzhg3k44MJJLyJJxI385AcMw+Qny5
         v8ERm/aBCaPkI4OLdvFkY1jTKosaRiUBexHTnB+z8DYDGOHYOFRs/WYgUur4FzB7CxcB
         CQUqfMGjU06qFXRxJjRlhHHcjLbTmcYdZ6LmgmK7H6KiN/GRf7s0AE28JhzuFNII/vAS
         aonacNifYjZ07LdskIG7kUVXsQqeT3Qsm0mdp9qCXFFiP71rLnvud0lVYFxwyvtpeJsx
         QiBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798609391; x=1799214191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IHx+p1caQFOxbZq66cI/UFn/WRvoXqsfJ7nyWOP6BIY=;
        b=IsxDoSKbHoBt9FKwuYwl+7d88+E51XsiT/wiNpPw2Vgb7RkY1MYJa+9eEvrYzKohl1
         X7+OnOq8/FpUQt04dmYBxRFynWZlwNChMWGJD8mCpwzNdCoOOtrPYxRligb9YeoC7O2A
         0rpVrxQU3rrpWIOdQf11rIIXQNhJtTDk2F60ztCWoqjxCamw2KU4vuqdo1mOVo2mdFie
         t1yiB3XSe/BBc28gLZ1HYX28Mbn45p7A2iBdqr59H8ettMJ1RIPpO/LV2LnmB/Gag9rR
         0z8FtSnm7BhNjhz0FdKOioPkg3NOCmBHtkvxLswkasSKLZM3kvAk82oSH2r80VjfSx5J
         Wq9g==
X-Forwarded-Encrypted: i=1; AL+hErHxlmhvS5t4zzYFu0kJZvCkCSEKcBcssyyFifCLS2U2BROFYqgXPBUbQUgCXCtGRRBAo1jBZWeFMm9J@vger.kernel.org
X-Gm-Message-State: AB4q+uH6jvCOW1tF56ZOMSCBv5lAIPeqntH40PSzyl+zBguB8aONx5h/
	RdfyQ9JU366vv9Z2oL5HACgTpp6+yE7xx+9BPK3q3B5OjS2Frq7c2gIAKAw8VYa5xgOGjeqN
X-Gm-Gg: AZFdTZcnUVUexufHHv/89QkY86ZPyzUKG/YL2gqHFV+n8RN6oYAXZB+pGUpWwrzSfjG
	kW+/6jNAa/r2dfZEapXt7W5dPIy+ljvhf/JEZ7Tso5sdiGKWg2W8gO4y28SYaUbAoAelsSMyfl9
	g86NUAoEAFZl4leWNRsVAkLDVFpupEX0Q42WbrRPLEtuOTAkfVfvlV8UtcIXYAnMfgfhyenNG4x
	kifHW9/HXGRCDmkjhlSpvGyQO34B9OO5z68Vv8C/VRGe4d9MXQOW33HFK68oqrdKfizi0OaoYwh
	OxfjLml7WYBNvZS4cdKXiV2go7NknbRXbB4N0Te7PHrzJZMFd0SvbLqK5Bp6cLFZRukF8uzdH98
	2kSwhsB9A6XEv9lhsy2m24MXKxl2KptDSqhd5kctLOL8EIon+n0CB8AOK2KX92mgvmKE49EALN7
	A5h2m7Fs3abQn0Kt0SZMDbtWcYxEXU9ZcgGkBXaHbFFWxr119L8hAiIMjxWm+RjopogKwiP70xG
	uvRKgsPGHq0gUoIqIb5yLIQZ95GjY2F8ykNrEaBgEZD7vA7gK6sVf0xHNLJ34ezMhtocSXTHKgo
	i73Bs31vxdM0+rEJJ71GnS/Y1F+auBfZvXxq/1VRhbMC93o0lbftj2gAzRH+sUo=
X-Received: by 2002:a17:902:d585:b0:2f7:58bb:69e8 with SMTP id d9443c01a7336-2f7723f39d6mr185447015ad.73.1798609390514;
        Tue, 29 Dec 2026 21:43:10 -0800 (PST)
Received: from localhost.localdomain ([111.55.9.132])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm219151795ad.1.2026.12.29.21.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:43:10 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/4] ksmbd: enforce SMB3 session protection policy
Date: Wed, 30 Dec 2026 13:42:56 +0800
Message-ID: <20261230054300.204891-1-nanx95726@gmail.com>
X-Mailer: git-send-email 2.98.0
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
decryptable while the session is IN_PROGRESS.  A CANCEL that fails the
encryption or signing check is rejected without reaching smb2_cancel()
and without a response; ECHO remains available without a signature.

Patch 2 denies sessions that did not negotiate a cipher when encryption
is mandatory, covering SMB2.0/2.1, SMB 3.0/3.0.2 clients that did not
advertise SMB2_GLOBAL_CAP_ENCRYPTION, and SMB 3.1.1 clients that omit the
encryption capabilities context.  Patch 3 stops deriving encryption keys
from the all-zero key of guest sessions and makes the RDMA transform paths
require a session that actually has encryption keys.  Guest and anonymous
session setup still succeeds under mandatory encryption using the GUEST
or NULL session flags; a TREE_CONNECT to a share that requires encryption
is refused because sess->enc is false.  Patch 4 uses the full GSS session
key for AES-256, matching what the client already does, compares
conn->cipher_type without changing its endianness, and keeps
authentication key output in local buffers.  The new key is installed and
sess_key_len is updated only after the blocking IPC returns, under
sess->sess_key_lock; the KDF and signing-key generation run under the
same lock.  A channel binding and a reauthentication of a still-valid
session keep the existing key and do not run the KDF.

Changes in v4:
- Patch 1: reject a plaintext or unsigned CANCEL on a protected session
  with no response instead of letting it reach smb2_cancel(); allow
  unsigned ECHO keepalives.
- Patch 1: do not expire an IN_PROGRESS Kerberos session; return early
  from NTLM reauthentication of a Kerberos-expired session, preserving its
  keys and policy and clearing the stale kerberos_expiry.
- Patch 1: read sess->state and sess->enc with acquire ordering in
  ksmbd_get_encryption_key().
- Patch 3: do not refuse guest or anonymous session setup under global
  encryption; report GUEST/NULL session flags, keep
  SMB2_NEGOTIATE_SIGNING_REQUIRED effective for every session, and
  publish sess->enc with smp_store_release().
- Patch 4: keep authentication key output local, install sess_key and
  sess_key_len under sess_key_lock only after the blocking IPC returns,
  and run the KDF/signing-key generation under that lock; valid-session
  reauthentication and channel bindings do not overwrite the key.

The relevant rules are in MS-SMB2 3.3.5.5.3 (session setup, steps 10 and
11), 3.3.5.5 (mandatory encryption failure conditions) and 3.3.5.2.9
(request admission).  The series applies to ksmbd-for-next tip
1779a66b47d8 and was built with the patched tree's `bzImage`.

Runtime tests used the earlier v7.4-rc4 pair and two
ksmbd-for-next-1779a66 kernels (unpatched and tip + this series),
ksmbd-tools 3.5.7 and an SMB 3.1.1 client:

  - stripping SMB2_FLAGS_SIGNED from a WRITE and rewriting its data:
    rejected with STATUS_ACCESS_DENIED, file unchanged;
  - injecting a plaintext TREE_CONNECT/WRITE: rejected with
    STATUS_ACCESS_DENIED, file unchanged;
  - guest/anonymous session setup with "smb3 encryption = mandatory":
    succeeds with no session key and writes to a non-encrypt share;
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

 fs/smb/server/auth.c              |  56 ++++++--
 fs/smb/server/auth.h              |   2 +-
 fs/smb/server/mgmt/user_session.c |   2 +
 fs/smb/server/mgmt/user_session.h |   4 +
 fs/smb/server/server.c            |  36 ++++-
 fs/smb/server/smb2pdu.c           | 221 ++++++++++++++++++++++++++----
 6 files changed, 274 insertions(+), 47 deletions(-)

-- 
2.98.0

