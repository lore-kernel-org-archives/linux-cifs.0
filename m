Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804854;
	b=4O+48gtB2ll+aLWjwI5EsAhZ2LM/2fjAcNhMlV0XkP9diPPTlkbhS6lKwTH+YHSGfGeQ
	 tMpoga6TyIwKKo4rSFgUDt2UchAqja9Fa1K33a9y2/TYK04JCA7GkIVzgHfgLHbESnhkB
	 1u9IQ7XTulqty7bS1O7JQa7mrMHJMw9sQxfni5Q/YvBA6L8992m+Ly4XJcBxCmSi4eohl
	 1h13bFFJ1aIQ7oG9BWWMsgDcTT3rt0h4bvbvPFRDF0Q4UW8g4H7CKv2SPy5WfXXxLExvy
	 zARBFaKAokgwSn660gXg4cUqg0CPEtkq9R61dcEmLaG1uVNpalufZ4aQ535NyVlm2Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sDXwh8lpqTuWF78ewxRVGL5dUTD322do70sY9Kj8Qj4=;
	b=ewO9C2hMQTcj8jEmcJsfZqFyWcspohe7eYyafKGKxI6rIyhfpLwCFCD9c1mGc17dbm7g
	 +1qHQFrwXdN33LX+H8vd1rVwV0ztRXcl5zoam4EEjrqR7L+YS5WlygXaxWlCONXhWnYt5
	 2WPdxK44tzkz7kMKCyTuwkOZOHdiyf/5QEDqy1Vwf6rAYqm8dlWYKuwJDxWKeawyEIqEY
	 5xHVUAEqCkz3iDP1ZWts0tq8LSnOnJTlUA2xOAbcIPPmCgqQh39xosRcSois+A55T2dVr
	 tk/kQH1MnHaZQFjMEI/0g8jtAehnpy5HL/K5Mfwm0lGFWP2zEoTYa35FlzO57YZ1UVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=FmQAPojF;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCE4606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 08:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=FmQAPojF
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492f0a1b685so576850f8f.0
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 00:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796804852; x=1797409652; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sDXwh8lpqTuWF78ewxRVGL5dUTD322do70sY9Kj8Qj4=;
        b=FmQAPojFXtPtoiNKpRTfDw4gYWNf0RKYphSXdBK1sWseuYrvGmaB0c3xor8pSw7B5b
         4Vb5TR3ShKxDHU3dKjPtV+jLANAyqw2UPfBqVwE+CURqrxHxGoYwsLsWEE+Q8ClNlrqT
         E2HzHi5c6Df6Qinp3QJwql8kGtoZPX80vULnslZHJF6ZMlTH0DDU/ZcLJgyqqjEzxNp/
         Efr7yZN0irtKrUVoZqEb3cZHl1eyySzwqKawXpDU8GCcxVwGpp5SC0Dtw+1jO42De4mD
         XZAk6rPccTvZOd7dfVdJxGS6udymV/TXjykGzvVQopBr15qUnClH4uft1XfXMcBJWXX/
         5iCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804852; x=1797409652;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDXwh8lpqTuWF78ewxRVGL5dUTD322do70sY9Kj8Qj4=;
        b=vkXFaB7QdyDKqZEKaaIGLL4w4+RFFy5sXdpIinx50mUnICwf8eaK86kIhIv/pBys0F
         aZBey6Er6oaNQ7ErdL1+chWdnkNdr3mBlkNdT9oVbuJKl19cl/M8+c+m2G986llO7PYK
         e5ErepGY2J1MsDRJy9za06ugtA7RVREWuh8nnUsif7CAiOCKm0V6o43CUMct1jplF7/5
         519UQsRzixU5iR+FA83Bzc8InRtHEGlQlLOey/50+VwIXpqSvYor1kLrBcaRzE0BRlfF
         are5sSqrzRIGBa7gTVVZySIveafpgDLrpoZhhwO5r+UxOYHd78t16WfRY0LDDE7B0o9b
         MI5g==
X-Forwarded-Encrypted: i=1; AL+hErEy7XYkBVKY6hDvvLLjfCU48iY3o5GPK/MGj0eIH4GhjO4uuka0zbdvE0ggcz3t+WXCZSpbKMlAqgfG@vger.kernel.org
X-Gm-Message-State: AB4q+uH6nfOXCL/UZ34zFGvyrCu8zkOxiN1CWY/NvDlGNtHlUmkhlGaW
	CRTM1gZV1uA62Qbbz8a9JtlhEKFbfEuzwvlqcFuD8r4Qy5W+XMjs4bRyEougkrr8xM+G
X-Gm-Gg: AZFdTZfSnbfuZB+Cp7uTFkckCEmPK/fuhpBtH/XDcrbuLa49fO3ilxBqvGHbR+Hm6Mn
	cQ+3whXjQmu01FEKPYW2QgZMf8NPW8r2MFq5fRTN15fKDdpGah/VjU/iSm+0M4e1nvLKwDwYfw1
	3l4yAs1oo6L0MJjL+zcpx3QgFJ41Zv3BAXuHSoA/b5S46mzePzl2ChslwJm8DoYUM/J7s0SwDcj
	Oj1qQ4bC9s3xAXaXdrEK3U51ePJB6NYO3nkRSmw64YqLpczNwyWjY4gOq5otpCNqLiH+r+O3261
	wrVgt+J/2gUAk63ODw3usI4dcozK/Lwr9YTDCvxYZRlcJZ9x3CrM48ngThLJ8zNRgVeYeOe1QmQ
	STvZ/D4uDajFJlAFr3Xnz/BZk173N5iCSUrmOQoHqZ1PkXtHPJ51Y4+4bkIRQIvSBAG8JMSSGS8
	tJ3s93kLt4GB0ShlK4Sn4emqYKeDqJMKht6S6bd8286OJF+NtkprdYQFx87v/l6haRXU09SJgvj
	daUadaHGO/vfV1rbOMLat22byXijYS2rCWVXbFX6lw9bcHm5x0J3AmqbA3EgqDhg1ZWVw5z3Luy
	NUrldo75+dvblv/7aANXPZPWoDPDi0lhhRN8sGK3QkzOcbyVmgHAqce2Rr11u4Nr02TO
X-Received: by 2002:a05:6000:4310:b0:487:27f9:840 with SMTP id ffacd0b85a97d-4e04d066f02mr3336529f8f.53.1796804851209;
        Wed, 09 Dec 2026 00:27:31 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm4416037f8f.21.2026.12.09.00.27.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 00:27:30 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v4 0/7] ksmbd: enforce mandatory signing and encryption on requests
Date: Wed,  9 Dec 2026 09:27:22 +0100
Message-ID: <cover.1796796235.git.research@rootsys.at>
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
session whose key encrypted it. Patch 4 makes the request gate honour
sess->sign_required. Patch 5 refuses a binding SESSION_SETUP without a
SessionId. Patch 6 fails SESSION_SETUP with STATUS_ACCESS_DENIED, as
MS-SMB2 3.3.5.5 requires, when encryption is mandatory and the client
cannot encrypt, and fails a guest login then. Patch 7 refuses requests
that were not encrypted with the key of a session that was told to
encrypt.

The series is based on ksmbd-for-next 1779a66b47d8 and uses code queued
there: the release store of the session state and
smb2_sess_encrypted_req() (patches 2, 3 and 7), and
ksmbd_set_failed_rsp_credits() and the MessageId check on the
failed-session path (patch 7). v3 lists the eight ksmbd-for-next commits
it needs on mainline; v4 was tested on ksmbd-for-next only. Patch 1 has
no dependencies.

Changes in v4, following Sashiko's review of v3, which Namjae pointed
to, and Michail's review of v3:

- New patch 3 (Sashiko on v3 4/5). ksmbd_check_transform_session() makes
  the first and every unrelated operation of an encrypted compound name
  the transform's session, but a related operation runs in the session
  of the operation before it, so after a related SESSION_SETUP it runs
  in the session that SESSION_SETUP authenticated. The signing gate,
  v3's plaintext gate and the share encryption check took
  work->encrypted as enough. Reproduced on ksmbd-for-next with and
  without v3, under mandatory encryption and under mandatory signing:
  user A sends a compound encrypted with A's key, a CREATE on A's own
  tree connection, a related SESSION_SETUP that completes user B's NTLM
  authentication (what a relay supplies), a related TREE_CONNECT and a
  related CREATE. All four succeed and the file is created with B's
  uid; the CREATE runs on A's tree connection, because a later
  operation of a compound takes work->tcon from the earlier ones. With
  v4 the TREE_CONNECT is refused with STATUS_ACCESS_DENIED and nothing
  is created. The three checks now use smb2_sess_encrypted_req(), which
  the reauthentication check already uses. The response to such a
  compound is still encrypted with the key of the session it ends in,
  under the first session's SessionId, as before; only a client that
  compounds another session's SESSION_SETUP gets such a response.

- New patch 2 (Sashiko on v3 4/5). smb2_check_user_session() read
  sess->state with plain loads, while smb2_sess_setup() publishes it
  with smp_store_release() after setting the keys, sess->sign,
  sess->sign_required and sess->enc_required. It now uses
  smp_load_acquire(). Found by review only; not reproducible on x86.

- Patch 4 (v3 2/5, Sashiko): an unsigned SMB2 CANCEL is left to
  smb2_cancel(), since MS-SMB2 3.3.5.16 verifies the session of a CANCEL
  only when it is signed and never answers one. With v3, under
  mandatory signing, an unsigned CANCEL of a pending CHANGE_NOTIFY was
  answered with STATUS_ACCESS_DENIED and the NOTIFY stayed pending; now
  the NOTIFY completes with STATUS_CANCELLED and the CANCEL gets no
  response. This also applies to sessions that keep sess->sign, which
  refused an unsigned CANCEL before the series. The code changed, so
  Michail's Tested-by is dropped from this patch.

- Patch 7 (v3 4/5, Sashiko):
  - A CANCEL is left to smb2_cancel() here too instead of being
    dropped, so under mandatory encryption a plaintext CANCEL of a
    pending NOTIFY now cancels it. Sashiko's two CANCEL points (a
    malformed CANCEL answered, a dropped CANCEL discarding the earlier
    responses of its compound) no longer apply.
  - An ECHO is checked only against a session it names: in its own
    SessionId, or as a related operation. v3 refused an unrelated
    chained ECHO with a stale SessionId after a SESSION_SETUP, and let a
    related ECHO with SessionId 0 through; v4 does the opposite. An
    unrelated chained ECHO that names a session that must encrypt is
    still answered after an ECHO without a session:
    smb2_check_user_session() attaches no session to a later ECHO, so
    nothing of that session is used.
  - The credits of a refused request are settled before its status is
    set, so the error response is added once. The failed-session path
    above it sets the status first as well; that is not changed here.

- Patch 6 (v3 5/5): smb3_encryption_negotiated() itself now requires
  SMB2_GLOBAL_CAP_ENCRYPTION in the client's capabilities on SMB 3.0 and
  3.0.2, as Namjae suggested on v2 and Sashiko on v3, and
  smb3_client_can_encrypt() is gone. Its result changes only where the
  server set the bit and the client did not, that is under mandatory
  encryption, where such a client now gets no session. The patch moves
  ahead of the plaintext patch, as Michail suggested, so that no commit
  marks a guest session sess->enc_required.

- Patch 5 (v3 3/5): the changelog explains why the switch to
  conn->binding changes nothing for a request with a SessionId: it
  binds or is refused by the binding checks first, with multichannel
  off too (Michail on v3).

- Rebased on ksmbd-for-next 1779a66b47d8; no conflicts.

v3: https://lore.kernel.org/linux-cifs/cover.1796365947.git.research@rootsys.at/
v2: https://lore.kernel.org/linux-cifs/cover.1795701726.git.research@rootsys.at/
v1: https://lore.kernel.org/linux-cifs/20261119103805.29514-1-research@rootsys.at/

Testing: W=1 builds of fs/smb/server after each patch, with
CONFIG_SMB_SERVER=y and CONFIG_SMB_SERVER_KERBEROS5=y, give no warnings.
checkpatch --strict reports no errors or warnings, only CamelCase
checks for the MS-SMB2 field names SessionId and SessionFlags. On KASAN
kernels built from ksmbd-for-next 1779a66b47d8, with and without this
series:

- the compound above creates the file with B's uid without the series
  and with v3, and is refused at the TREE_CONNECT with v4, under
  mandatory encryption and under mandatory signing;
- an unsigned plaintext CANCEL of a pending CHANGE_NOTIFY cancels it
  (STATUS_CANCELLED) and is not answered, under mandatory signing and
  under mandatory encryption; a CANCEL of a request that is not pending
  gets no response;
- in plaintext compounds on a session that must encrypt, after the
  SESSION_SETUP that completes it, an unrelated ECHO with SessionId 0 or
  a stale SessionId is answered, and one with the session's SessionId
  and related ECHOs are refused;
- the v3 results still hold: unsigned or plaintext requests on
  sessions that require signing or encryption are refused with
  STATUS_ACCESS_DENIED; clients that cannot encrypt, guest logins and
  an AUTHENTICATE with SessionId 0 and the binding bit get no session
  under mandatory encryption; refused requests are granted credits; the
  next NEGOTIATE no longer advertises a capability another client
  offered; and the in-kernel cifs client mounts, writes and reads with
  vers=2.1 to 3.1.1, sign and seal, as in v3, including a 3.1.1 mount
  without "seal" across a server restart.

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

 fs/smb/server/connection.h        |  2 +
 fs/smb/server/mgmt/user_session.h |  2 +
 fs/smb/server/server.c            | 67 +++++++++++++++++++++++--
 fs/smb/server/smb2ops.c           | 19 ++++++--
 fs/smb/server/smb2pdu.c           | 81 +++++++++++++++++++++++--------
 fs/smb/server/smb2pdu.h           |  2 +
 6 files changed, 146 insertions(+), 27 deletions(-)


base-commit: 1779a66b47d87c9dcc99cd679148d9804f9ffe65
-- 
2.43.0

