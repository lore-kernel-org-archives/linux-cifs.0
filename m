Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977256;
	b=lu/YQpS8TLI4fBNiZJklqAQuY3C/g4MPDYr7DRjJxXJ/F+F5ScKvIamzqggKJDhUIfhS
	 LNoyToJhsFg5v49OwUAO3ns8iYLO1keZV2vM2r8STB+4NRCPXls+r5aL3cmVNSKUD7Ncp
	 vlpV8kxYMrzqGlQOxj53NNnQR4yIMmn1sQia+IjZrcVA+tdRNAgFb7cJJgmSn8eQH84z6
	 hfFM1MXvL9StJQDLYvnN5ZEUIA+SddVGGUPy1eXhw6svdTyMfG1jFUSMfagk+vqzZFGEO
	 18siIzgN2oAosNqVYLHlngbnLKz8EoMplEJeztAv7ZOqVfyNO7enlJo0vKN8NF3NH3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CPuDAzTGK5ecYLrk3uYSKX3eLgYCWE5QEIvjyZ06lhM=;
	b=mMBSi8+b0k8k+52o/8ox6xxzAMmK7op2WCB7i6ktgu1nyArjJcuQgHsBVGnE7dYDReuH
	 RX4XWgqWoK6yQryehJlveooSZJfBX7ckyOAmbFdQ1G9cMpY08p9pW7tN84wk0sd9Ngb99
	 ZZ+HsN47YhCgfUhb5z8MVIm4r7EmtbnVO0wWvPBQV7DBEDuVfh7PLlOO0uCsLc8Js+Bnw
	 Klw7Hid+JheDJMBLLU8oktAMdgagH6ZJjGmRQx8icyFi9yltDRr+EjYCKqfRFFqI1KKos
	 +aaUAl3BjZnUVfR2nPds7rMbu0oW3LXMwcw/A0/InBB2FK/R7g+ynMd6gCZRbE48chg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=AjGq3LJJ;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9B9606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE9B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=AjGq3LJJ
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a42b34e930so265939f8f.2
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 00:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796977254; x=1797582054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CPuDAzTGK5ecYLrk3uYSKX3eLgYCWE5QEIvjyZ06lhM=;
        b=AjGq3LJJHHyIg16vykGsn5WtRxs1P72IUY6UmYGjIOqP7eQR6QX72rG4U/gyXBlTPs
         J4dDbNze1UMAdQxXXYtMiTQMnjmexYlNN86phdJaHVuE91Ixc7m2qAtscHCVUuz99zFE
         ql0MogfqwAvQ2omBRSql+UMg7VrGFBICCPSNQLNJn+in5HFifmqoJdM4E8kPfWvuSafJ
         Krigbyx7GXz1iBAzGpQsUF3NKeyGr9ro9oemiIEBxw5Iw6AccDas6zKl4JtDx+kjlkVZ
         uMVrHkI3kVAC8YNb7mjN4Z5yUtJshKBVf1xjM+B1CO4kt87jJ7tWLNZHOY7SHYoZ/xpC
         rQLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977254; x=1797582054;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPuDAzTGK5ecYLrk3uYSKX3eLgYCWE5QEIvjyZ06lhM=;
        b=FVcNqW3i0HuwYvJDipcRulZlN9KorJz3zBMTLLoGGFbIJaisqhYQ0ECyNgvBYfBQW7
         rjUu0lDPvGxTdaCXh21xNXOLSziuOyKHaHhpFK33ZYF5fbmKVZ7TNkZpDumedCiNOj10
         crKN3EAgkz22vO4/APuSU84Stwo/vHZW51f93d3zj4TC4oTEhs4dx8/x8zLVpH62GEqX
         TDE3agFkd8rDY3CUFe3K6ELxg4JILPpH+gGps6dM3Mh3x7+QoIOpONmyo09Tqy0sS8iG
         tk54o6+3phrqGBhgIm+ONku5MtQ9jkQGinwnnjUpvzo/1rU6z2I39Xmmwc9dYnBkjtGy
         2INQ==
X-Forwarded-Encrypted: i=1; AL+hErGI9Vs3PrSIbhzGqsgTQQ8o+oxBJoVm/R6b+nf7Ya1SZCm3h2R7UNWRpqXvkDb83B8UcHT4T7P4Awts@vger.kernel.org
X-Gm-Message-State: AB4q+uGOkxbFtzBUyfpPIS3CTFRT2WFGPm6EnW7rB8QJ/AvC3GP3MNQG
	oOxHYg6aA2/HZcT9BYb5ivjt8qF6NrrI34WdhGpd1vMDdHb/IsqaaM1BJ7AX2F6XEv+m
X-Gm-Gg: AZFdTZdI6ArWvBrQa1Xf2K20cg/B/gLs7YSbBc62BYipasXW5dKVlueSKo5+CYwDp5R
	F0wHoCqYyEiuYTtBnh+QL8sfyH487JBkhxKxwVvKpgnu9tJk9jHy0uIRn+u/YWYjp8n7r1ej2OY
	gH777sOAXKrQmtzpjTQG9dX+QK9TPxsNKxzSrOBy+2iwrQTS23zFkuR+n7ANS1Ht60ua/T4Fguh
	pj/QCyN0I4yja5iTKdJMAyQFhGYsZGbZUSBN0+3qrrMMJZZRfqZ1jj1h/uBewe+Rsn/HKQK4Eco
	JLQgK4gUL9GSuegCU9fFtwUqjZWLgUiSiIBL4PLE1oHM4/2gDJEHWUC5rdDT/wRuHns0t1+arQ/
	6QGUoVy6y3+a703sd/KKVhETrlFpy1s2b1lyoa9VUQwvunGb4B6nIxasBzsdSvDtQ8gqAKFR/l9
	BOoJF1i/2lH2T3OPHvQTmpfuFrkYujd1NEvnsYZqty8gGTOdftF5UOhq8NvvsQcHv1clhRfwUAf
	QxkkLsOVW7L9Rq0npoN/bmWQP8tmlfsj6uObFIp7aFuORqpKjcoCQlFCM1K1ZaTImcw0SnUVrZI
	osvLZcmCLL5UgZhjkC6OZsk4J3ZPNovVY6aqY3GyVrfMW5spQwREetkd3tOvbF/S9A8Z5vgPjC5
	T/q3kEfRHSdZjQw==
X-Received: by 2002:a5d:6f15:0:b0:4a7:c7bb:5291 with SMTP id ffacd0b85a97d-4e33cc9cc47mr2782401f8f.19.1796977254118;
        Fri, 11 Dec 2026 00:20:54 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm5301578f8f.39.2026.12.11.00.20.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 00:20:53 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v8 0/7] ksmbd: enforce mandatory signing and encryption on requests
Date: Fri, 11 Dec 2026 09:20:45 +0100
Message-ID: <cover.1796976892.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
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

From: RootSys GmbH Research <research@rootsys.at>

ksmbd does not enforce "server signing = mandatory" or "smb3 encryption =
mandatory" on requests once a client has offered a cipher in NEGOTIATE,
which the Linux and current Windows clients always do. sess->sign is
cleared for such sessions, and the gate added by 2bebf2470af1 ("ksmbd:
enforce signing required by the session") only looks at sess->sign, so
an unsigned plaintext request is executed on a session that requires
signing, and a plaintext request on a session that was told
SMB2_SESSION_FLAG_ENCRYPT_DATA. A client that cannot encrypt gets a
plaintext session even with mandatory encryption, and so does a
SESSION_SETUP that sets SMB2_SESSION_REQ_FLAG_BINDING without a
SessionId. In an encrypted compound, the operations after a related
SESSION_SETUP run in the session it authenticated, although only the
first session's key protected them. On SMB 3.0 and 3.0.2, one client's
SMB2_GLOBAL_CAP_ENCRYPTION is ORed into the static per-dialect table and
changes how every later session of that dialect is set up, until the
module is reloaded.

The consequence is that a man-in-the-middle between a client and ksmbd
can inject requests into an authenticated session and have them run
with the victim's credentials, and that an NTLM relay to ksmbd is not
stopped by either setting, which is what the two settings exist for.

Patch 1 gives each connection its own copy of its dialect's capability
table. Patch 2 reads the session state with acquire semantics, so that a
request that sees a session valid also sees its requirements. Patch 3
accepts an encrypted request in place of a signed one only for the
session whose key decrypted it, and encrypts the response with that
session's key. Patch 4 makes the request gate honour
sess->sign_required, no longer requires signing of guest and anonymous
sessions, and keeps the commands of a compound from running on the tree
connect of another session. Patch 5 refuses a binding SESSION_SETUP
without a SessionId. Patch 6 fails SESSION_SETUP with
STATUS_ACCESS_DENIED, as MS-SMB2 3.3.5.5 requires, when encryption is
mandatory and the client cannot encrypt, and fails a guest login then.
Patch 7 refuses requests that were not encrypted with the key of a
session that was told to encrypt.

The series is based on ksmbd-for-next 1779a66b47d8 and uses code queued
there: the release store of the session state and
smb2_sess_encrypted_req() (patches 2, 3 and 7), and
ksmbd_set_failed_rsp_credits() and the MessageId check on the
failed-session path (patch 7). Patch 1 has no dependencies.

Changes in v8, following Sashiko's review of v7:

- Patch 6: a 3.1.1 NEGOTIATE that failed after its encryption context
  was decoded left the cipher in conn->cipher_type, and the connection
  accepted another NEGOTIATE, which inherited it. An SMB 3.0 NEGOTIATE
  without SMB2_GLOBAL_CAP_ENCRYPTION, or a 3.1.1 one without an
  encryption context, then passed the mandatory encryption check in
  SESSION_SETUP. smb2_handle_negotiate() now clears conn->cipher_type.

- Patch 3: the response to an encrypted request was encrypted only if
  work->sess had keys, and with the key of work->sess, while the
  transform header names the first session. After a related
  SESSION_SETUP that started a new session, or, since v7, one that
  failed, the response of the compound, including data read in the
  first session, went out in plaintext. The response and interim
  responses are now encrypted with the session whose key decrypted the
  request. Fixes: also names 4e23a40e3e69, which added
  smb2_sess_encrypted_req().

- Patch 4: a related ECHO after an unrelated ECHO with SessionId 0 has
  no session either and is answered again instead of refused.

Changes in v7: an ECHO later in a compound runs in the session of the
compound again, smb2_sess_setup() drops the session of the command
before it and the tree connect when work->sess changes, both gates
check ksmbd_req_in_sess() first, and patch 3 drops its session
reference before the response is sent, following Sashiko's review of
v6; see the v7 cover letter.

v7: https://lore.kernel.org/linux-cifs/cover.1796893705.git.research@rootsys.at/
v6: https://lore.kernel.org/linux-cifs/cover.1796889999.git.research@rootsys.at/
v5: https://lore.kernel.org/linux-cifs/cover.1796885680.git.research@rootsys.at/
v4: https://lore.kernel.org/linux-cifs/cover.1796796235.git.research@rootsys.at/
v3: https://lore.kernel.org/linux-cifs/cover.1796365947.git.research@rootsys.at/
v2: https://lore.kernel.org/linux-cifs/cover.1795701726.git.research@rootsys.at/
v1: https://lore.kernel.org/linux-cifs/20261119103805.29514-1-research@rootsys.at/

Testing: W=1 builds of fs/smb/server after each patch, with
CONFIG_SMB_SERVER=y and CONFIG_SMB_SERVER_KERBEROS5=y, give no warnings.
checkpatch --strict reports no errors or warnings, only CamelCase
checks for the MS-SMB2 field names SessionId, SessionFlags,
SecurityMode and Command. On KASAN kernels built from ksmbd-for-next
1779a66b47d8, without the series, with v7 and with v8, under "smb3
encryption = mandatory":

- a 3.1.1 NEGOTIATE with only an AES-128-GCM context, which fails with
  STATUS_INVALID_PARAMETER, followed by an SMB 3.0 NEGOTIATE without
  SMB2_GLOBAL_CAP_ENCRYPTION or a 3.1.1 NEGOTIATE with only a preauth
  integrity context: the login and a plaintext TREE_CONNECT succeed
  without the series; with v7 the login succeeds with
  SMB2_SESSION_FLAG_ENCRYPT_DATA and the TREE_CONNECT is refused; with
  v8 SESSION_SETUP fails with STATUS_ACCESS_DENIED, as it does without
  the failed NEGOTIATE;
- the encrypted compound [CREATE(S1, T1), related READ, related
  SESSION_SETUP] naming an unknown session: encrypted without the
  series, plaintext with the READ data with v7, encrypted with S1's key
  with v8; with SessionId 0 and an NTLM NEGOTIATE: plaintext with the
  READ data without the series and with v7, encrypted with S1's key
  with v8;
- under mandatory signing, [signed ECHO(S1), unrelated ECHO SessionId
  0, related ECHO SessionId 0 or 0xffffffffffffffff]: the related ECHO
  is refused with v7 and answered, unsigned, with v8;
- every check listed in the v7 cover letter, and the v3 to v6 tests
  (including the cifs mounts with vers=2.1 to 3.1.1, sign and seal),
  give the same results as with v7, except that the encrypted compounds
  of the v4 and v5 tests whose related SESSION_SETUP authenticates a
  second session get a response encrypted with the first session's key,
  which the transform header names, instead of the second session's.

No KASAN, UBSAN or WARN reports. Not tested: Kerberos sessions, SMB
Direct, multichannel binding, the share encryption check of patch 3
(ksmbd-tools 3.5.7 cannot set the share flag yet), and the memory
ordering of patch 2.

We found this with AI-assisted code review and testing; the reproducers
and the fixes were tested by us.

RootSys GmbH Research (7):
  ksmbd: keep negotiated capabilities per connection
  ksmbd: check the session state with acquire semantics
  ksmbd: treat a request as encrypted only for the session that
    encrypted it
  ksmbd: require signing on sessions that negotiated encryption
  ksmbd: refuse a binding request without a SessionId
  ksmbd: refuse session setup without encryption when it is mandatory
  ksmbd: reject plaintext requests on sessions that must be encrypted

 fs/smb/server/auth.c              |   4 +-
 fs/smb/server/connection.h        |   2 +
 fs/smb/server/ksmbd_work.h        |   2 +
 fs/smb/server/mgmt/user_session.h |   2 +
 fs/smb/server/server.c            | 107 +++++++++++++++++++--
 fs/smb/server/smb2ops.c           |  19 +++-
 fs/smb/server/smb2pdu.c           | 150 ++++++++++++++++++++++--------
 fs/smb/server/smb2pdu.h           |   2 +
 8 files changed, 234 insertions(+), 54 deletions(-)


base-commit: 1779a66b47d87c9dcc99cd679148d9804f9ffe65
-- 
2.43.0

