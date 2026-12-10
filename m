Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885886;
	b=hW57YKaodh/6Uo9pODxUX1xYtAwpqfO+7GdGM/GpP1GyZEG4hcz1e7rC6+yC8m2O1kBk
	 pcQKeBFp6HcLKmRpFXUNjf47qCBJ0JHTvkCIAx/kf1e94MUEh/VD6RWx1m591BOXognWe
	 yIzwPaBC+MR5NIcEgv+nutMi9VBFqJeHBOAEtjkybzsPofrc++bSMstopZpKgw1Mwl7Zj
	 9qLLtVjSL6nHi9zR4EZ7IT9I9jOTUTVXwKmm21oQKTtcwXFWugaAeIwuQguh5lBVDHwCg
	 EyJ3x9OyTbZxPgo6A0nvDwxkGwyU/c9kWxS2HUaI7K91/nGSRLymZSjUN0t5oZCUYug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OzxDX2IDCoAQYJnW6D9Lg6BWRMG6yHd77tytrFKE7p8=;
	b=e+hYvQkTuwyuSu9m+duwjpTfyC5sacz4aDblrIcDHMu73w/cqZGNsLd0pjqAHD7tgyl5
	 0aHgOe0YWNLGLnyPTWLXlcArUOtYNr6jOcSaA0vGibTKUeA46XNHKe0RAu1NI9JkwpPR6
	 yK6Oj0Yo0uxTCIJjLMrv6PkCdzEX/LZIo8NRZj6POyphA5prZgTjHpLzc4Q7fNn6FffNT
	 iH7Kqnm+Pb7G7gwwucfdfX0iy7B78l86dEW5leF0v/qjTcwEzk/G+PKPBCX+AP/cmQtGt
	 7RHUlvWQgk/n1iy4YSZfNZsWj4JZaX0I+4Dez/je/ra+pbMOXjsMbAVayHZwD0swKvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=qQJlyQjS;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0048F606A32F
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 06:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0048F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=qQJlyQjS
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso243984e87.0
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 22:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796885884; x=1797490684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OzxDX2IDCoAQYJnW6D9Lg6BWRMG6yHd77tytrFKE7p8=;
        b=qQJlyQjSWghQL7S4Iy4r9k/oCGl8BBO8yTLEZQ++0UIrmVOJ2RC4h+yuPCj9SD8qIr
         eoFI2oKVmquWQ7pSIPo4jCcCXjj6S4YjzcdIpe78TXnAj/+tItR7qlpD7N1ElssWMcH7
         YcI/lRTJTYZrEHXN+2cTZUH9nCETnwLDA3Lu4Ehgqu7+tqgMqfcrs6XQ94nGeV1BQlbc
         1hMUSaov/mnEILoIqS3ifioFV9b4jlJulEulqpDKw9b3mO4hGNPfjrd5UrwsPyNXum9x
         jmFRM5piiiondkRKIn6FaXQZUdorXI3N0f5ImCztpuu06TUgIUQPbIRlZjzLEjEpNdSQ
         smuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885884; x=1797490684;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OzxDX2IDCoAQYJnW6D9Lg6BWRMG6yHd77tytrFKE7p8=;
        b=Z5ttMG9s1EQ9OFYSOsW89q4B7pW2GS6K1qEWM78yU26XoHaMuU+bS/MURl7gUErRNc
         G5mTtW8/+IJucS5RkBC13Ia6GqJUT7zSgjSgYIOA+Znvj7s6a1HYi3Nvmosh2Y92e4A1
         OJjz7rYi4Ws8jkQQBJJHKu2l49MZ27FFi7h9Ll+hQODKkneeCJ3mTwh227ic8yWtK/ZJ
         biIjB60dEHfMZ5nDnMttrga7SjNex6XELSowy+iRv3XyYAkDwvaIWqWD3cp7dOHleUdQ
         2JrSUGzwqB8iidjEEg7S7YjJ4BsVKEFagxwovRuEE8OOic7jE+8FQlB4cFMQ5VbBip2l
         cIHQ==
X-Forwarded-Encrypted: i=1; AL+hErHB54QpM6kdgoVws8L8PhLO9ywfH6S/Oc0UHchoDUsleCyqfbQWYxA0f0g59xXu6akvT6waXXppf4Gy@vger.kernel.org
X-Gm-Message-State: AB4q+uEIXG/ui4TC8zU3MQw/q9i0ESwkjM2iHhR1vDTmfiLAxUnx0+L5
	kfZjUKp5ULoIHKEoa4fShjbOSyREki5OWVB61DC5sFTTCNEfCgvXTPYCICzs6yb7uvA4
X-Gm-Gg: AZFdTZcNyerPfyMIzvL1UUnVzNc2+mFg7Kwj87ix9hpOfjkd6d0mnb4HwnAFFNTK7AJ
	GCPcLAHS2sGJUoL/PP7r1e6ze8JMIqmqi10/VdHZqA5zI3YITKxvOq/XkksuH2eQOHzORGyuhMy
	hvBUD+MrF3VbaC/XIJR6+y3QRqsUm9m0EZ6mSUq8grxR51DnaupWi9u0lfhp6KoeQnGL9MP3xOQ
	Zsw14WLdeDS/kT8aMAc9pwczK6gEt4iwyoNsbJ1ndHJRwQbjaPCBxi/k8TUPvTSbKGD0K72Irkt
	xJe305Zne2zPaEq2h+EdOk2vmKSiS81uvUCaoTzmavKCTuD5C03sWiLT2gX4v3xIY007xflTvuo
	xITkW4WlMRqKoFenTJHtn8BG0zFa2wbaqNVC+FqlYID0PncQhyVb7uRX8gadP22sutCT+2+Xx7j
	EKAurvm3gi8G8oGCvD4NgxPMHJ0P8ZsjdL4DFy8GT4HTUsfv8ldHE4yiSh0NXHS0gjRIuivQ6sU
	U+SaYiCIV1mtIwRaW9NMJGd4S8hQJ97V4z3798gBAovmDT/VXY5qdxDwYZA1WIwdgy0oi+hzchg
	RWH5zK/Num5tVMolZB2ohCng/N9Du+oosds8024Zf9Zwfby5Q5lwA0L8h9ioLAlukwceDkYs+lD
	9iDvwiGC93n+yfw==
X-Received: by 2002:a05:6512:308b:b0:5c3:9bc4:3661 with SMTP id 2adb3069b0e04-5c3b4bbd98cmr1263388e87.24.1796885883565;
        Wed, 09 Dec 2026 22:58:03 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm11172458f8f.44.2026.12.09.22.58.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 22:58:03 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v5 0/7] ksmbd: enforce mandatory signing and encryption on requests
Date: Thu, 10 Dec 2026 07:57:54 +0100
Message-ID: <cover.1796885680.git.research@rootsys.at>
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

Changes in v5, following Sashiko's review of v4 and Michail's testing of
v4:

- Patch 3 (Sashiko, reproduced by Michail): smb2_sess_encrypted_req()
  compared the SessionId of the first header with the session's id. In
  one compound encrypted with A's key, a LOGOFF of A and a failing
  related SESSION_SETUP drop the last references to A and release its
  id; a related SESSION_SETUP with SessionId 0 carrying B's NTLM
  AUTHENTICATE then gets A's old id, and B's related TREE_CONNECT passed
  the check in v4. The work now keeps the reference to the session whose
  key decrypted the request until the request has been handled, and the
  sessions are compared. With v5 that TREE_CONNECT is refused with
  STATUS_ACCESS_DENIED.

- Patch 4 (Sashiko, reproduced by Michail): ntlm_authenticate() and
  krb5_authenticate() set sess->sign_required for a guest or anonymous
  session when the client sent SMB2_NEGOTIATE_SIGNING_REQUIRED, which
  v4 turned into STATUS_ACCESS_DENIED for every unsigned request of
  such a session on SMB 3.x. A guest or anonymous session has no key
  the client could sign with; it is now never required to sign, as in
  Samba, whatever the client sends.

- Patch 4 (Sashiko): an ECHO is checked against a session only if it
  names it, in its SessionId or as a related operation, with the rule
  patch 7 already used, now in a helper shared by both. An unrelated
  unsigned ECHO with SessionId 0 after a signed request in a compound
  was refused under the session of that request, as it was before the
  series. A standalone unsigned plaintext ECHO that names a session
  which requires signing is still refused, as MS-SMB2 3.3.5.17 and
  3.3.5.2.4 require; Michail noted that it was answered before.

- Patch 6 (Michail): the changelog says that a vers=2.1 cifs mount,
  which works under "smb3 encryption = mandatory" today, fails with
  EACCES.

Changes in v4: new patches 2 and 3, the CANCEL exemption in patches 4
and 7, the ECHO rule and the order of credits and status in patch 7,
and patch 6 folded into smb3_encryption_negotiated() and moved ahead of
patch 7, following Sashiko's review of v3 and Michail's; see the v4
cover letter.

v4: https://lore.kernel.org/linux-cifs/cover.1796796235.git.research@rootsys.at/
v3: https://lore.kernel.org/linux-cifs/cover.1796365947.git.research@rootsys.at/
v2: https://lore.kernel.org/linux-cifs/cover.1795701726.git.research@rootsys.at/
v1: https://lore.kernel.org/linux-cifs/20261119103805.29514-1-research@rootsys.at/

Testing: W=1 builds of fs/smb/server after each patch, with
CONFIG_SMB_SERVER=y and CONFIG_SMB_SERVER_KERBEROS5=y, give no warnings.
checkpatch --strict reports no errors or warnings, only CamelCase
checks for the MS-SMB2 field names SessionId and SessionFlags. On KASAN
kernels built from ksmbd-for-next 1779a66b47d8, without the series, with
v4 and with v5:

- the compound of v4's cover letter (a related SESSION_SETUP completing
  user B's NTLM authentication in a compound encrypted with user A's
  key, then a related TREE_CONNECT and CREATE) creates the file with
  B's uid without the series and is refused at the TREE_CONNECT with v4
  and v5, under mandatory encryption and under mandatory signing;
- the same compound preceded by LOGOFF(A) and a failing related
  SESSION_SETUP, so that B gets A's old SessionId: B's TREE_CONNECT
  succeeds without the series and with v4, and is refused with v5;
- a guest login (map to guest = bad user) with SIGNING_REQUIRED in
  SESSION_SETUP gets unsigned plaintext TREE_CONNECT and CREATE answered
  without the series and with v5, and refused with v4, with the default
  configuration and with mandatory signing; with SIGNING_ENABLED it
  works in all three. cifs guest mounts give the same results in all
  three (with "sign", or under mandatory signing, they fail with EACCES
  on the signature already without the series);
- under mandatory signing, an unsigned ECHO with SessionId 0 is answered
  standalone and, with v5, after a signed ECHO in a compound; one with
  the session's SessionId, standalone or in a compound, and a related
  one are refused with v4 and v5;
- an unsigned plaintext CANCEL of a pending CHANGE_NOTIFY cancels it
  (STATUS_CANCELLED) and is not answered, under mandatory signing and
  under mandatory encryption;
- the v3 and v4 results still hold: unsigned or plaintext requests on
  sessions that require signing or encryption are refused with
  STATUS_ACCESS_DENIED; clients that cannot encrypt, guest logins and
  an AUTHENTICATE with SessionId 0 and the binding bit get no session
  under mandatory encryption; refused requests are granted credits; the
  next NEGOTIATE no longer advertises a capability another client
  offered; and the in-kernel cifs client mounts, writes and reads with
  vers=2.1 to 3.1.1, sign and seal, including a 3.1.1 mount without
  "seal" across a server restart.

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
 fs/smb/server/server.c            |  79 +++++++++++++++++++--
 fs/smb/server/smb2ops.c           |  19 +++--
 fs/smb/server/smb2pdu.c           | 112 +++++++++++++++++++++---------
 fs/smb/server/smb2pdu.h           |   2 +
 8 files changed, 180 insertions(+), 40 deletions(-)


base-commit: 1779a66b47d87c9dcc99cd679148d9804f9ffe65
-- 
2.43.0

