Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973437;
	b=oayE1L89hJq95EEfNv9V6y1XkYyLw0o4OJPOT2i9L4V6kgWmLL0c2NlEeblp3pOO+3/2
	 uAtyhYPW//Y+QTG7l35D1nZwia2OKWPrCYfkoPI5tG61IIELEo66aczsNVpHlbGdsZ7RP
	 hzzpUlwG/0xawtQyCauHsisJxcwB/7OcY5isRWkClQmmrQ9etjwa4j8ha0PunF+s7RoWn
	 POvGCyoxHMKSfQ4ZZKnmZNMI4Nj7WIHBvPgHXP8wHdMbDQ+brzu+BKkDcKOJlte8Q/ptc
	 JX0gruKTNh+3LxKvCG0HrXx+bWJx4fe4gECq78P6u7RrBkANBsZk1vEV9DRKLn48fNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9+uBmfX9JTDDkhWNLqEXXAPYAVqlwOjWJm8Ak9SB70k=;
	b=Aj5eHeM//TFmJxhW0PVTQNXzzfFydGFAr3Hn9L6eytO7JV3Qzf/tf+Y8L184JsnTAhbv
	 JLNbQB2YXqnxAjOBszvvOQzoT6lPDoETq1eCbVU0LQHlOq0mybZhotT2MKRcim5oanT6d
	 Qhs14IS7zODFSa8PAmEVOxEdXXd3YquImEBWJ4QpAxCpWlq+xAVVP/6FJ566/0FTa7ibe
	 AsIvrBDsYY0fq3fB/k7uTfePqae2oDAE1wO/89/xNE1Zr67jKeJsichZpCVThK4lcy9xY
	 YHY4WWVaHVYSheOj1F8HTxO/AvocNAR8NtGMPUQmXsu61b3xq8EwMXe/lTWlMHkxHrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=VVQEQW5S;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539AD606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 539AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=VVQEQW5S
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e3b22e971so120072f8f.0
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 23:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796973436; x=1797578236; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9+uBmfX9JTDDkhWNLqEXXAPYAVqlwOjWJm8Ak9SB70k=;
        b=VVQEQW5Sfof8qi3Z7VSBkYJPDb9anxQtUqNfjIHuRAAi17FApJ3dtzlrqw4BWPOCcR
         +7B30MSbpMGAnjWysumJJrESJnM8nfNPVxQFVQGFPJKg7Zh6cMRN/YltFNayi0eEnJzy
         HsGxZ7ji5zqy8djnUYnCe8/tadJu3hednMgJmLddK3djRrYqhP7Dr7qSFwizLuh6TX/O
         b1QJJ2ZvLe8FnIwz+xLQ9r3hV/iIPQIokwZqLmqSXGA+ZgYrWAx4HDeyJFfifTf5GLrg
         9zi47C64aZwc+ZQaQp8uBZwKT/xd2xxxQ9wNfXbjhQOoN5l78y9jkXFC0UdIMn30Sfwr
         mPBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973436; x=1797578236;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9+uBmfX9JTDDkhWNLqEXXAPYAVqlwOjWJm8Ak9SB70k=;
        b=YBtgLunDH4S9iQs8+U+NOaaFX2sSZtaW6rLEm0ACwlijjP3mwUB/imHJ7Sqwtx8Exd
         apR7BHm80ciVfvq/Xfj6fG5UeYVpUQKtUvRaHHqy7fGC3UEnd7T47ki6HnYVM5Gpxia3
         KHf7jqH5vb2NHhNI3J9FONPg4xFOtlInyr11rzaqVdy0yfrz6jeLCBOtqtzFAKavlo80
         nZneWAg3JqKi97a68b4s32Epe91c7F2U8FMPVabJ0afAmYF8qyIEvnVXetS5TCWnx9g3
         hXG4qHrbZd2I/dFscbrCQPmoWytiPWCCHBZ1+f9FE/B+Qh1Vftfis062DCp4tkrtIYFP
         WcvQ==
X-Forwarded-Encrypted: i=1; AL+hErFHm2pwZMJNZ5fk7mmZngSWRye4xEzArsAwhxgaApS0oVUYXZOz1oqCYVOgloTuA1qXotIR6US8c+r/@vger.kernel.org
X-Gm-Message-State: AB4q+uGXpbsKNz9Qsfl2Twv1t/u36JIhTXKFRB7WIeVLgN+NmhZKJ1q+
	BF32ENyczw/XWVtRKNlNQTCzkCuV/P1wPQzX5B90yYxrQO6IjWhesHcrR5ngwUzOhikt
X-Gm-Gg: AZFdTZcyjX6LbM8Kb4ESdOCZcV9o0MNLKbuiC4vldX4N5IiFtFjMggwuYLmcOW/uIJq
	rbela7LdG7OELsAUpCrrKjI7liiojmAHha3KBANoX22lDxlTB0AKz+PY+FiFabF4ofzPd7j/aYj
	5lB3THVWs8NCXNMJdb4w4bcvV4EP4CRoDaas+oA7RDJecY3ve3L6qbmJ8Ahd84yXa+NKLsVhoST
	5qdOBFpyNKAn1AqN7n8i1KB+UW3+88Lrx0Dk7YUs4iV4CDIJboIfqoZNOxa/D1/R5vG48z7FPOC
	XkWmnN0kyGEDJECMmb99tMtxWgVuvqr1OW2sXW6ThSYg0AUArYYI526cBifar50TlMd9uOaB7ry
	kV30dlHcl+rM/K/XZoRVQjfflVxXxM/Hk2InMP1lzZemRRrHT5OG2/ZgkehlwBXMNdkvs50e4Qd
	kNdqz3QrFn+JyMeopXT/hwCPAWjdhkmq+6uwMwIS9kP3rhv1H3E7Thu6P7YcAqMNc3APoq3jYIg
	RG4ZH06bI3cYclvJCTVbfrao3ogMHQcrYE8ex8HXEIwm5Z2hY7CqVoTI8CFGgjrRM8lxYxGWzBB
	x69j0Lfa/8UjD5z9vQ/HYpW0U+DQUVUc17en8Jn9RJZJZuWPvkzViCJfKo5zKjZHp4eeecuzi4L
	lQkm53btXCwt0vRVtCrwC1M3jzmFqyL9HkKA=
X-Received: by 2002:a05:6000:2207:b0:4e0:79db:232d with SMTP id ffacd0b85a97d-4e33d82b9a6mr2749572f8f.37.1796973435612;
        Thu, 10 Dec 2026 23:17:15 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e7bsm3553941f8f.10.2026.12.10.23.17.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 23:17:15 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v7 0/7] ksmbd: enforce mandatory signing and encryption on requests
Date: Fri, 11 Dec 2026 08:17:06 +0100
Message-ID: <cover.1796893705.git.research@rootsys.at>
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
session whose key decrypted it. Patch 4 makes the request gate honour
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

Changes in v7, following Sashiko's review of v6:

- Patch 4: v6 let an unrelated ECHO later in a compound switch
  work->sess to the session it names. That kept work->tcon, so with
  [CREATE(S1, T1), ECHO(S2), CREATE(S2, T1)] the second CREATE ran as
  S2's user on S1's tree connect, on a share S2's user may not connect
  to, and it made [CREATE(S1, T1), ECHO SessionId 0, CREATE(S1, T1)]
  fail. An ECHO later in a compound runs in the session of the compound
  again: one that names another session is refused with
  STATUS_INVALID_PARAMETER, as any other command, and an unrelated one
  with SessionId 0 is left out of the checks and its response is not
  signed with the compound's session key.

- Patch 4: smb2_sess_setup() later in a compound kept the session of
  the command before it when it failed early, and signed its error
  response with that session's key. It now drops that session unless
  it names it, and drops work->tcon whenever work->sess changes. The
  latter also closes the tree connect problem above for a SESSION_SETUP
  naming a second session, which ksmbd-for-next has without the series.

- Patches 4 and 7: both gates check ksmbd_req_in_sess() before they
  read the session's requirements, which ntlm_authenticate() may be
  writing for a NEGOTIATE or SESSION_SETUP later in a compound.

- Patch 3: the reference to the session that decrypted the request is
  dropped with work->sess, before the response is sent, so that a
  LOGOFF has released the session and its slot by the time the client
  sees the response.

Changes in v6: an ECHO later in a compound got the session it names,
and both gates leave out NEGOTIATE, SESSION_SETUP and CANCEL, following
Sashiko's review of v5; see the v6 cover letter.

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
1779a66b47d8, without the series, with v6 and with v7, with a share
whose only valid user is the user of S1, and S2's user connected to
IPC$ only:

- [CREATE(S1, T1), ECHO(S2), CREATE(S2, T1)]: the ECHO is answered and
  the second CREATE fails without the series; the second file is
  created as S2's user with v6; the ECHO is refused with v7;
- [CREATE(S1, T1), SESSION_SETUP(S2, NTLM NEGOTIATE), CREATE(S2, T1)]:
  the second file is created as S2's user without the series and with
  v6; the second CREATE is refused with v7;
- [CREATE(S1, T1), ECHO SessionId 0, CREATE(S1, T1)]: both files are
  created without the series and with v7; the second CREATE fails with
  v6;
- under mandatory signing, on a 3.1.1 session negotiated without a
  cipher, [signed ECHO(S1), unsigned SESSION_SETUP naming an unknown
  session]: refused without the series, STATUS_USER_SESSION_DELETED
  signed with S1's key with v6, unsigned with v7;
- the v6 checks give the same results with v7, except that an ECHO
  later in a compound that names another session, or a stale one, is
  refused with STATUS_INVALID_PARAMETER, and a related unsigned ECHO
  after an unrelated SessionId-0 ECHO is refused again, as with v5;
- every check listed in the v5 cover letter, and the v3 and v4 tests
  (including the cifs mounts with vers=2.1 to 3.1.1, sign and seal),
  give the same results as with v6.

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

 fs/smb/server/auth.c              |   2 +-
 fs/smb/server/connection.h        |   2 +
 fs/smb/server/ksmbd_work.h        |   2 +
 fs/smb/server/mgmt/user_session.h |   2 +
 fs/smb/server/server.c            |  96 +++++++++++++++++++--
 fs/smb/server/smb2ops.c           |  19 +++-
 fs/smb/server/smb2pdu.c           | 139 ++++++++++++++++++++++--------
 fs/smb/server/smb2pdu.h           |   2 +
 8 files changed, 218 insertions(+), 46 deletions(-)


base-commit: 1779a66b47d87c9dcc99cd679148d9804f9ffe65
-- 
2.43.0

