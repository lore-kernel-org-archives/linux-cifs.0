Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782364;
	b=PuNJUK349jtvoy39eYihlrCbPdY3towCZ54VdMhsjGbFg/3cifSGqjMc3umXpPgQ1WEF
	 Nqif3yA4WkiILyJ1JsBTCgMCu0i58A7NgzouVvMVLNwECd5t4ddb1AxhE6HR3ZUXebPBp
	 gzrMh4cpd+a609U8enHu4belm9uab9PrR1j4X+C7Q4bG7gC9hc9Jnr+GJbs8LRFC3yRf4
	 T0nCC4eIs+Mb60uc+n35iuby4frrwiiwK8J16J21Utke2hTmEPpsELSo56cufFqHzovYD
	 fFzuVpDx0+yBuQ6RSMfn1ADEnp95D0aI4dEL7D+p0J6HzyQ9SHFv2PbAppzRN8x4mOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vrtkjw3MsK4596cvzLasCQlgGtgvZ6jeYHBAb3/ENgc=;
	b=iFz8d0TZ6O6UTf0TuHtVllL/rFZTxEVLAY8GFFjWa+tRFQIk5EEOu3C0o+yGvK8olp/2
	 Uw2PR6eDYIzQ1ffhON0DDVahNWhgQfZ6ZKxZfp1pJDpL/5L49JQiJzqn6J3YGXZLrpFFr
	 qS4fWoJCDwnzIZ+NTrxMAdGTM7lVMGSqUmXiKjyqESTrDpBQYSUZZxbUOzBEnMK/ji0je
	 w3EdAEG9ToTiwvCNBmjDif0yuYR6659FnZv2gqXFLCbOFtDRV1SfBdjABapDAGIEwMsqi
	 XxNA4jJMPT7Re6+u4fHR4nzUFUyUbNd+z2TQEiXI2m9gStSFE38f4K61DK8p1zrG0xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6bW0Kr3;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7108D606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 02:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7108D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6bW0Kr3
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f08b80a840so2737975ad.1
        for <linux-cifs@vger.kernel.org>; Tue, 08 Dec 2026 18:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782364; x=1797387164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vrtkjw3MsK4596cvzLasCQlgGtgvZ6jeYHBAb3/ENgc=;
        b=Z6bW0Kr3Hev/2oHQQvmWxo8km0NBS3SflRDU5gGTfa2eAt4tJ9O7D8RSbx7CE6akhu
         SYWlYwTBdxxcxsTZOxt8uWBmRO5lG7wQBDrN2Q7DkPvgyqDdHc43h9LnI5whZoB1gXnL
         OqbZ9QezNkMWlbJfSj+rqR4CHJCTZL7blriLWdXMvNkiEV0g5qM+fj0ApAyMTQMOls1t
         GkJ4Zl3o4W4jo2q/L7jd3jnvFErwf2yDtPxkRI19ejaGzuxcfbQuw0bo9lzApGuu+JUU
         3lPqcbwDxvfQbSm0x2hndWmfB+CCM2cu9CDRGndbSfs07hYDoTSby9DfNNoM//O7d7HQ
         uE3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782364; x=1797387164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vrtkjw3MsK4596cvzLasCQlgGtgvZ6jeYHBAb3/ENgc=;
        b=oN7H0RaFgOifd0BGsCQfDAAZ6DJSGUSn8HCHjrrwe53Snkl+OB91XTx8qNBQbZ5YIe
         ZQYP8Rrw5/XRA7aMPgJg1lJALBFBbNuAzZwHN4EP1yhiRYBEYhG/1B9GUsLhIcOphvt/
         1M/NY5IQHgU3T+KrQANb03GEA/G0kQGHJ1/TPjaAKX4JrmSz+aOqIiftIe5iDeRvkBfC
         5VhqCIzF0Ul7O2qLYxAmKOmSej3+rAkCrtjJsMNvfzEeqDTfyduxwkasvC/eL9gYznqm
         JqAMtE0iJ62LuICAWevxs7lyWqLP3YDH102m3WkNny7AYyhf4g1sPo7uzebW0Q9LtwKv
         IRlg==
X-Forwarded-Encrypted: i=1; AL+hErFIRVng99TQnGF/9guWJiD4vpLue7M3fMFUjIDkJUrud+yGfA621kylZU3ijYpv650VoMiTAouWgBRI@vger.kernel.org
X-Gm-Message-State: APuU4Z+dq7EiQEMLnHRjqjxptBNO28jPmFSEIgOdWfhA01p9P+1BB70r
	cNF4nCHf2f0Ism1ilTMQ3gtLwTE6h88qON0auuL2T+7Z458CPjJ+nu1lvqVHvlwbPmS4SM9t
X-Gm-Gg: AZFdTZdzV5zB47VtdpsKflbIvwxmsEDJlmO+0Cx6B+jtyuLMx6QCOiH9U9DIAswnAjV
	1Lh+0m9781NyVm+0j/qKe+BhjAKjL7xSnlkNKTO3orsEi8SkGwHw+z0SLFW3z6co8Q1zQvcfIiY
	CsRTtjmlzieI4+LPPE1tT6fTj6csgSMd5FBX06GXEr36dDXh+9R6QN7lbm+9DBmbJy9VB07Zl4e
	9t38w8QKjFhpikvGPh4PSSUvvonTLOM2OUBJPUrEefSlp0vmrtOtgtLSQCNGGuSo/hNQDjQWOCX
	jDAwwidphueMsMD8V9RCWIYiH+bOaOZ9BtopyuCfX7rv107R4MLJK9p3p5KOYNTFEJqxrgNTqXT
	95VT+GvJ0PO9gg8C0P1neCVLt82DA50ZIii1mEui3qGLPCcMxxua5fi3BW3kvtHLrOqiqEWH9CA
	85UYBRDAszSAZxGzmYAOCwCrbF4uCsp/cg5ISwmwQzRyE6lGRSc6MX4wSb6YMS36Wb8F1i7SH2b
	+RTxIY3Ud7R0vHOW4D9YgQ7lfXlzPki/z8UyeSJJTkE+dfcguHIyRrK7g/7TxvUWxMZiaqgfsXo
	LC/ixHqzDnZ6NtK0bVxT1bDp/TnyW3ozLhtmWTg=
X-Received: by 2002:a05:6a21:60c3:b0:3e2:a849:64c0 with SMTP id adf61e73a8af0-41c5bad2511mr1311420637.51.1796782363658;
        Tue, 08 Dec 2026 18:12:43 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.72])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174719609sm436646a12.16.2026.12.08.18.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:12:43 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH 0/4] ksmbd: enforce SMB3 session protection policy
Date: Wed,  9 Dec 2026 10:12:28 +0800
Message-ID: <20261209021232.197402-1-nanx95726@gmail.com>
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
requests.  Patch 2 denies SMB2.0/2.1 sessions when encryption is
mandatory, since those dialects cannot carry a transform header.
Patch 3 stops deriving encryption keys from the all-zero key of guest
sessions.  Patch 4 uses the full GSS session key for AES-256, matching
what the client already does.

The relevant rules are in MS-SMB2 3.3.5.5.3 (session setup, steps 10 and
11) and 3.3.5.2.9 (request admission).  The series applies to
ksmbd-for-next tip 1779a66b47d8 and was built with W=1; checkpatch is clean.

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
  - krb5 + AES-256-GCM: base authenticated but closed the connection on
    the first encrypted PDU because the KDF used 16 bytes of the
    32-byte GSS key; patched completed write and read.  A KUnit vector
    test confirms the derived key switches from the 16-byte to the full
    32-byte SP800-108 output.

Regression checks on the same rigs: SMB 2.1 with encryption=auto still
authenticates, writes and reads; guest plaintext access still works; a
normal SMB 3.1.1 session with signing=mandatory is unaffected; only
SMB 2.1 with encryption=mandatory is rejected (STATUS_ACCESS_DENIED).

The F1-F4 and regression results above were reproduced on both the
v7.4-rc4 and 1779a66 pairs; the rebased series builds with W=1.

The series does not change the default signing policy; it only honors
the signing/encryption requirements that were negotiated or configured.

Hang Nan (4):
  ksmbd: enforce mandatory encryption and keep required signing
  ksmbd: deny SMB2.0/2.1 sessions when encryption is mandatory
  ksmbd: do not derive encryption keys for guest sessions
  ksmbd: use the full session key for AES-256 encryption keys

 fs/smb/server/auth.c              | 40 ++++++++++---
 fs/smb/server/mgmt/user_session.h |  2 +
 fs/smb/server/server.c            | 19 +++++--
 fs/smb/server/smb2pdu.c           | 93 ++++++++++++++++++++++++-------
 4 files changed, 123 insertions(+), 31 deletions(-)

-- 
2.56.1

