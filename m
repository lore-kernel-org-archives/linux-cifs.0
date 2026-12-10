Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890663;
	b=doMOB21xBoAQ1wV+6aGNkf8aBDnrlTUzOtGmtl4e+zDtjHKbu1AjvB6+5TCIkAMSy1cB
	 Zhsd+Yrvs5HjjsVXFRVTJ0JA0YaUEBsQf9UZX4VhcXAVmez1+GdaEI1dKbiSxgHVDpGmp
	 klstALfkZ6ojgtqRVaobiI0ZrWeYGGJl50GU8CP9Mw4HmX4xDrvp/twHWU6Y81NZFzyvx
	 sPab9OGHaVMoJKacCTOqacml5HMt9I0bgxL8oPtgOM3c2kogSG62nXR8KVdLUbcw1MfJ4
	 WSM7/bOOy1DjXPRVJDTL3DXnfd3hF97cF4qIuddlIqG+q58vN21VnLp4v/JLEVrfbCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ty9TDmVKo0tjNBXc4FowW0ITf/z5/9yuSTGzWq+Xmc4=;
	b=M/0j1/upT8D9Th6GGQPBwj9giQTuGGNxCGo/6OSKs6hmaKRZfUnyNffrSF2JXU57kRRV
	 SWi6IablKUAwFWpa7EP89hall2HkH2S1qhCk5eNuPT/VcRSiHWjxLYtB3iqog0u6eu+N3
	 3NARNr0tsxc2H5ABIoNSRqppDXtWG2/3aJj0rtaTJmoMHlkKNi8Pjnj9wCnlEZDKqFb17
	 8HsooaXUZ8GbWkNNII11gpCcLElg7vMvko7L3VmzstUY4iJiG4bXoBTvgZSIdmi4llBIt
	 BwUkjJdNo+EeOQkDUbp5Pv8g98jJyKdOPla3ZHyiJus48HwzRQxgrEJQ9ulGcsLuL+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=ax9t2tLK;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF153606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF153606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=ax9t2tLK
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso197497f8f.1
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 00:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796890661; x=1797495461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ty9TDmVKo0tjNBXc4FowW0ITf/z5/9yuSTGzWq+Xmc4=;
        b=ax9t2tLKTfhqUFg/r/2AE6MsIWeLBY22w/FFunsGJKlmgSbjei4rg9F9vJc33wal4t
         lu7l4Z3rIiC5cHsgGH+Jx9eYW0w8YN9bn6LLvYeWoiqjDuC5x75yLU5/sO/9WtJ52p6h
         DRHrlfZT/w8W9mPk1fjyPxWCOvztKcs+1EO1p6G4uyzRjrk2X+j7/zvhtH2CffSp9aM6
         Xjq8qOCknPANxyd90rR6vodWYOPCjTL8fdiwPrD7QAvjMMbpCfu2BAAeWrWreaXrxlcw
         eOnD9wIobrkVr5DWr8JMxSDokKzrS+mIyHTFzf/8Bil8srfQPdssxWtSRi7lv2QOFDGz
         dwTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890661; x=1797495461;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ty9TDmVKo0tjNBXc4FowW0ITf/z5/9yuSTGzWq+Xmc4=;
        b=NpZToJ9r0Hc0deEXH3BNjFzdMS5kKfM4981kz92dMWMPdiRu2paWFffoY/+RVe0jpi
         L3qlKqggfbmGek7h5ScJBa8PvdObSU3nIO7sYdGXFJo6OorCfIVYiqfSrdm7R3HhJLP1
         px0GFRtzcUAbZBPplUVVNpZTqmQupNptHqKvUgIgBl/LLR49QidV/f/p254jIh6CjkwJ
         vSCVULRmbYsRiBgJ2TWZqH5PHupPpawiFOfQafbQgEnQcODMGBDZeqb1PWE5qCPzEH16
         Jj1Smxc9DQfHPCX9plasgaV/3R9NwAeiRYlJwm1vy/lcCST++5gHqM++gWrltSOEcqy4
         Aq+w==
X-Forwarded-Encrypted: i=1; AL+hErFU5HcEqZfLbFaHL+AawL2xxBLSybtTm49NMm45CYPJwvq29Wz2xqz3bHYrzYjaZn2X9YnVTXiYYwa+@vger.kernel.org
X-Gm-Message-State: AB4q+uEbg6MiKEo5bfMd6e1e4/rmgKruIAqGm/x7w07IGkdx3nCeGFPn
	ZMWC/VCTXfcP7Y/zX14H8MghNRDhfNHaekNOVQUhEDV0if5QaTCE6JT1vH60yl5fUsj8
X-Gm-Gg: AZFdTZfXl4cWu2MF56AJDZjXjoykLRu/oJXJyZm6f1sg+iNjZFxv4xB/uLs9Gmsuozs
	T2qCZ7VMrEnGFakgFP8LOtscfzBThh8vyux6aTs5vexghUHTw4RQvTnL5NfVdmzpcbhZBcuRcVc
	fqHo3ST8herzpYkJw7+n/+4LiNJRv6VryviYRWJBhYvCFotW2tsY/d2XcNgDUV1jpl0WKPRn/Yh
	ShPCPLVs17A/xcTI5VY/JMs8I6piyD0GfC8pOti+Xb1ShDozxX6/DEOHr8HijfAsQO+vgFgi3tK
	xmgBmjYcO3jqLzeldF1ngyL3ssar1aodRhHPO8NbQiGfWrWGmuzFdVoPFher6R8aW94HihLfAKp
	Py6VhGFVTlVae9medWiMVc+JgXenTdGtB3Mw0hIGbDsSOYZ370f4LGzteAGA9/N3ZZGgy1gPOBZ
	kuLFLtgyhIZQ6V4Ku1bnNNOFfdhp+mP5jJCXfZGV6EaLOnM0glu5/ZGHtWtTeHf1JlHTQSU7IkJ
	QjmKTWExAL+TNTns8ZQz/jEMstOByywkaEqW6sxb/iaAbc0AMTA4z1eL1wtdW9J6XeLC67nGzUK
	qOOoO0cnJJyoHoxpvtEtd6IfRRkUUFi3Ss4NHT2NyiheH0wgondZwY4HIW3qa5N+Agyz
X-Received: by 2002:a05:6000:608:b0:4a2:edb3:5d45 with SMTP id ffacd0b85a97d-4e047c1abd4mr8731126f8f.41.1796890661169;
        Thu, 10 Dec 2026 00:17:41 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm6244001f8f.15.2026.12.10.00.17.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 00:17:40 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v6 0/7] ksmbd: enforce mandatory signing and encryption on requests
Date: Thu, 10 Dec 2026 09:17:32 +0100
Message-ID: <cover.1796889999.git.research@rootsys.at>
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
table. Patch 2 reads the session state with acquire semantics, so that
a request that sees a session valid also sees its requirements. Patch 3
accepts an encrypted request in place of a signed one only for the
session whose key decrypted it. Patch 4 makes the request gate honour
sess->sign_required, and no longer requires signing of guest and
anonymous sessions. Patch 5 refuses a binding SESSION_SETUP without a
SessionId. Patch 6 fails SESSION_SETUP with STATUS_ACCESS_DENIED, as
MS-SMB2 3.3.5.5 requires, when encryption is mandatory and the client
cannot encrypt, and fails a guest login then. Patch 7 refuses requests
that were not encrypted with the key of a session that was told to
encrypt.

The series is based on ksmbd-for-next 1779a66b47d8 and uses code queued
there: the release store of the session state and
smb2_sess_encrypted_req() (patches 2, 3 and 7), and
ksmbd_set_failed_rsp_credits() and the MessageId check on the
failed-session path (patch 7). Patch 1 has no dependencies.

Changes in v6, following Sashiko's review of v5:

- Patch 4: smb2_check_user_session() looked up the session of an ECHO
  only when the ECHO came first in a compound; a later one ran in the
  session of the operation before it. v5 worked around that in the two
  gates with ksmbd_echo_names_sess(), which missed an unrelated unsigned
  ECHO naming another session that requires signing (answered), wrongly
  refused a related ECHO after an unrelated SessionId-0 ECHO, and on a
  session that keeps sess->sign answered an unrelated SessionId-0 ECHO
  with a response signed with that session's key. An unrelated ECHO
  later in a compound now gets the session it names, or none, as one
  that comes first, and the helper is gone. Under mandatory encryption
  a plaintext ECHO that names the session is now also refused after a
  SessionId-0 ECHO in a compound, as it is standalone.

- Patches 4 and 7: a NEGOTIATE or SESSION_SETUP later in a compound
  still had the session of the operation before it, so the signing check
  refused an unsigned SESSION_SETUP that starts a new session, and the
  encryption check answered a second NEGOTIATE with STATUS_ACCESS_DENIED
  instead of letting smb2_negotiate() drop the connection. Both gates
  now leave out NEGOTIATE, SESSION_SETUP and CANCEL through one helper,
  ksmbd_req_in_sess(), as they are when they come first; smb2_sess_setup()
  checks the session it reauthenticates itself.

- Patch 2: the Fixes tag stays at e1b357794105, which added the release
  store this patch pairs with (Sashiko suggested the older commits that
  added the plain loads; see the reply on v5).

Changes in v5: patch 3 compares the session that decrypted the request
instead of its SessionId, patch 4 no longer requires signing of guest
and anonymous sessions and checks an ECHO only against a session it
names, and the patch 6 changelog names the vers=2.1 refusal, following
Sashiko's review of v4 and Michail's testing; see the v5 cover letter.

v5: https://lore.kernel.org/linux-cifs/cover.1796885680.git.research@rootsys.at/
v4: https://lore.kernel.org/linux-cifs/cover.1796796235.git.research@rootsys.at/
v3: https://lore.kernel.org/linux-cifs/cover.1796365947.git.research@rootsys.at/
v2: https://lore.kernel.org/linux-cifs/cover.1795701726.git.research@rootsys.at/
v1: https://lore.kernel.org/linux-cifs/20261119103805.29514-1-research@rootsys.at/

Testing: W=1 builds of fs/smb/server after each patch, with
CONFIG_SMB_SERVER=y and CONFIG_SMB_SERVER_KERBEROS5=y, give no warnings.
checkpatch --strict reports no errors or warnings, only CamelCase
checks for the MS-SMB2 field names SessionId, SessionFlags and
SecurityMode. On KASAN kernels built from ksmbd-for-next 1779a66b47d8,
with v5 and with v6, under mandatory signing unless noted:

- [signed ECHO(S1), unsigned ECHO naming S2], S2 requiring signing:
  answered with v5, refused with v6;
- [signed ECHO(S1), unsigned ECHO SessionId 0, related unsigned ECHO]:
  the related ECHO is refused with v5 and answered with v6;
- on a 3.1.1 session negotiated without a cipher, [signed ECHO(S1),
  unsigned ECHO SessionId 0]: the second response is signed with v5 and
  unsigned with v6;
- [signed ECHO(S1), unsigned SESSION_SETUP SessionId 0]: refused with
  v5, STATUS_MORE_PROCESSING_REQUIRED with v6;
- under mandatory encryption, plaintext [final SESSION_SETUP of S,
  NEGOTIATE]: STATUS_ACCESS_DENIED with v5, connection dropped with v6;
- every check listed in the v5 cover letter, and the v3 and v4 tests
  (including the cifs mounts with vers=2.1 to 3.1.1, sign and seal),
  give the same results as with v5, except the chained plaintext ECHO
  naming the session under mandatory encryption described above.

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
 fs/smb/server/server.c            |  69 ++++++++++++++++-
 fs/smb/server/smb2ops.c           |  19 ++++-
 fs/smb/server/smb2pdu.c           | 123 ++++++++++++++++++++++--------
 fs/smb/server/smb2pdu.h           |   2 +
 8 files changed, 180 insertions(+), 41 deletions(-)


base-commit: 1779a66b47d87c9dcc99cd679148d9804f9ffe65
-- 
2.43.0

