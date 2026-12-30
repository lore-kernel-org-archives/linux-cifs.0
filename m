Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617216;
	b=hk0Fywucml4X8FQ+di4lenjBvmyNFiJoVUgCenZrEk0e5eH79s19QaFVZvgWJmHE5N9D
	 JnRfJETwsbBPIRpWGe3b7oxO2UlPgT0ABWGI2+SeZbOk+hxwe+25qwz5rxaU2KTw/h3R9
	 fhSml9kLhUf6Zgc4VcgD7GYuJPVRFwQjejvgBuh3+wDdcBXthAhXs5SNmOqRLymE7i9ji
	 0RPWL8K/TNbr7ytWaJrwqZ9edtAKMC6x2P8KNKDRVNmyB6iQVvZTM3dCQZvIGVcetjluB
	 reashN2jBaqHyZE/f+QR0T8F2+kF0OY81gNssKkwUtucHFcnVnE0T54fnxItZK207yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j1aIazm993Z7qHfpOGD98quRbpVpNwsvPaJEaOr4E5U=;
	b=k9VsOYgABknsKme6YvxxKeCRbKSFcB4iqY/HZdzfTcitoqQt5cXJVTbVnahtNJc/QLYu
	 tQZ9eKrgA1LAxb5laazRX4ld1oXtGUw8ngJlLuEw1pZvcTddydCgq8AYp5u8kchrb3dt7
	 xvL4CfmQ/NTuAsjISxTZEmwPq5MRxGQSjEfnQ9pR+dUjPQL02oeSGVgIQK6G8Oi5o1S4U
	 11n+AazYml8KFoRSduC7J98H09ov2pbY2D0IVo5kyzuKeWgH6znfLbxEKvi+gQtMKHAs5
	 7kqaO884b5ST4pIZL6FekTKMzl21QuYGjKTT9AIYpWsYpBSsnfimDuYOOkhNuv7ukNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xua6gqDC;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73366606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 07:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73366606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xua6gqDC
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d75e27ae4so353666eec.1
        for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 23:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617215; x=1799222015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j1aIazm993Z7qHfpOGD98quRbpVpNwsvPaJEaOr4E5U=;
        b=xua6gqDC7ICztSL/Av00uUY3nr0xh8mPTsQcjd4xVLjKwi53Fle/irQtXZXYI3kJRE
         C1IHjj6pjwTtStRQSTUjozexSYigMjZ5b+t75c04oJ1ReLm1NkEKlvrpY0t917CTcg0Z
         sKRw2pGPJs/4gK/Pu57SD0yYFdDGa0tbmyCeNXX4fw737ew7NgE65VaYQj+rqp46OXEW
         +xsijMsTnU9SxvpM0u82qsMOMBchmJi1PgRWwroOztr3XMDzsITp+h6+al63S3VOKkaZ
         HDBD7ohV2XIHB0ATi9rgA5Lzh2jY67QzG7M/AAVho1DVV1qJtv036+OA4/zSPQu8eY/q
         vv/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617215; x=1799222015;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j1aIazm993Z7qHfpOGD98quRbpVpNwsvPaJEaOr4E5U=;
        b=NS23+5HKkQKiW/VJxndHt3FDXVyTw1gwdzfyJHe8onUURdNPzzE0UExCq689NqWDMh
         FD1JYT83UomXrFWSL/HrSZDobQ1TUHOrc1Gr7+ZI05NnNEds9Mf2OpYoCQajsox8EJXt
         7DzVU6ZopFOuQRjBC+PuY7IOlGWzWzDj7L0pSrjUnXrhY9VE0PYrLi9ofIJv5NgjTCw+
         1LSUNSsPnBnhwPXEcFv3go+qRsEmSC+WVPACY3TmImrOE2MS7X745/jv6ZytZHFG8Fnj
         /12wBSJ03h5RbgNxRcAReilyGjktVzR0POha7xxkRe/xIjA0YiA5qsADeQcqRV+PNZt2
         7b1Q==
X-Forwarded-Encrypted: i=1; AL+hErFpmDdYducO+OKbinR8KxG1xnQ8CjdzU7PSoGK7Q/+5SdjwpvUhRfjPYQdQY8RyrLtZmc14Wok2WiY4@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ84nHsWDEuK+SMClGCBrC/R+D0joK119975GfwUT/IZJMoavC
	fX6T8KR+Lkk+OD99ogTgGj4V/ZxW3gzJu1h/3tcz3lo5ZGdHjtSAimrJ
X-Gm-Gg: AZFdTZe7oXvoJ9qq5L8mz0/rJiSYalHYGVE9BXpnAOt1tcwZPHn16K4o/dPlFKv2kW4
	vr48qFSXesMDl5ky/U4ofF0Jut7NybNLjKzs8/O96XK18D3PyvQzYrhtKfQcWriYVgElmnCcq/7
	fCOkPJ30sgkxgHVMrG79+f3krBLy0zIhgpBzrf3vTACAsg+RqIBRFKG/uCGw18++G/je6ZZEH8T
	MuJzKb1bxM2mDjM0COvXofiSCY6aUGCO1MZo8502UDadrEntt1BcEgePnn3E0dNxg0s/FoZvCRv
	2qj56KX9UVYbMTWrX2uD9tLQECKCDtWRdvGjc8oubhZEvMcNBcQBUVrFRQFBo9hVWLN53S08Pt9
	Wc0d6tX6WrsDA1avX8dSHUjf8NTK209DtbeRT8pCcCrNUsxNC7Cg09FbHDvVL8QkjoLUhUNQ2it
	SkAaPwKujurXBOJWpo7EN5p8sFvX60DMhR/Tq7Vc3ggXlMiTHkA1R50Cp96iYgizv/1TXL5CD2v
	kpBZewoJeFPBjvdPdpVj6JG/T24l74+Yw4Tgvb8O8VPap+tc+aV7xa9e6mYFDILQafcKeC1oc9V
	otPI6Vsa60xqsNb8ASO2qPN3+N5Qj0b+gaxvcVwWN3Ph9EunYPn2a5NNZZJozI/AQY6l8zGF0Uo
	0Fuw+8in/amaj6Q1+qQNenmj3GAPGMT9BHh5AW1BAZFbSCg==
X-Received: by 2002:a05:7300:372c:b0:38d:1c2:d942 with SMTP id 5a478bee46e88-38d01c2db43mr36916426eec.22.1798617215281;
        Tue, 29 Dec 2026 23:53:35 -0800 (PST)
Received: from localhost.localdomain (ec2-3-36-107-157.ap-northeast-2.compute.amazonaws.com. [3.36.107.157])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm76874269eec.1.2026.12.29.23.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:53:34 -0800 (PST)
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
Subject: [PATCH v5 0/4] ksmbd: enforce SMB3 session protection policy
Date: Wed, 30 Dec 2026 15:53:24 +0800
Message-ID: <20261230075328.247600-1-nanx95726@gmail.com>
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
requests.  Reauthentication is tracked across the two NTLM rounds on the
session, the per-request flag cannot leak between commands of a
compound, and a concurrent setup cannot overwrite keys or unregister a
session being authenticated.  Requests arriving while a session is
IN_PROGRESS keep the session reference for encrypted or signed replies;
a CANCEL that fails protection checks is rejected without reaching
smb2_cancel() and without a response, and ECHO remains available without
a signature.

Patch 2 denies sessions that did not negotiate a cipher when encryption
is mandatory, covering SMB2.0/2.1, SMB 3.0/3.0.2 clients that did not
advertise SMB2_GLOBAL_CAP_ENCRYPTION, and SMB 3.1.1 clients that omit the
encryption capabilities context.  Patch 3 stops deriving encryption keys
from the all-zero key of guest sessions and makes the RDMA transform paths
require a session that actually has encryption keys.  Guest and anonymous
session setup still succeeds under mandatory encryption using the GUEST
or NULL session flags; mandatory encryption rejects plaintext traffic
from a keyless guest session, and a TREE_CONNECT to a share that requires
encryption is refused.  Patch 4 uses the full GSS session key for AES-256,
matching what the client already does, compares conn->cipher_type without
changing its endianness, and keeps authentication key output in local
buffers installed under sess->sess_key_lock after IPC.  Reauthentication
is preserved across the blocking IPC, so a session that expires during it
cannot have its live keys overwritten.

Changes in v5:
- Patch 1: track reauthentication on the session so NTLM round 2 is
  recognized, reject concurrent setup of an in-progress new session, and
  clear the work flag at the start of each SESSION_SETUP.
- Patch 1: keep encrypted/signed requests on an IN_PROGRESS session
  protected by returning an encrypted/signed error (or ECHO reply), and
  simplify the key lookup now that all three states are accepted.
- Patch 3: keep global mandatory encryption effective for guest/anonymous
  sessions via enc_required even though they have no keys; move the
  acquire/release comment and diff so the commit message matches the code.
- Patch 4: capture the reauthentication decision before IPC, route all
  success paths through the memzero cleanup, and prevent valid-session
  reauthentication from overwriting active keys if the session expires
  concurrently.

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
    succeeds with no session key and no plaintext data access;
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

 fs/smb/server/auth.c              |  57 ++++--
 fs/smb/server/auth.h              |   2 +-
 fs/smb/server/mgmt/user_session.c |   2 +
 fs/smb/server/mgmt/user_session.h |   5 +
 fs/smb/server/server.c            |  36 +++-
 fs/smb/server/smb2pdu.c           | 310 +++++++++++++++++++++++++-----
 6 files changed, 349 insertions(+), 63 deletions(-)

-- 
2.98.0

