Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622097;
	b=vLMgPwhjJOjxxQBDtSRCYOdo+2UloA7sYeIfEBoLRp7RhyIXbWFJKsOMk/tuCsl9w+KG
	 deMNGQ6n0ys8sq0LFn2OvkGhc/lsBN8NAbkuSpGF1fWCyO8fjC+NrtSojai8+oV38HKmm
	 vdckoOO1FfXqtwEne5E4ancZTsdxT4YY9voLl9FAQTjPjaixn5fnTiCBz5FxJjp9i9BoN
	 r87uNi9FU15+neY/VqzaX9LXZGL4aHtHnFkR7Ro4m58M+0sgVcvp6M+BDpGZM2J0edF7V
	 mbMw+KVmRA9x5srenpyb54N/lnUnb3bM5jBKC6k0FqGsCKtybRWj2ralRfoEnCGjtuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R/1/WPxVDpBtCJ/YrebmwBsQVN7qJfyVqy2QSj/vPc0=;
	b=Reu4jP1hIwIgmtYuhw7FZU8MDllI03vXUtQhSXGGyfg4cs65XMypVof8lY69ytOTCAPQ
	 fMpNa2QjkUnSu57OZuYrPMLSkJRTiECcSu4NIou2TjYQIyJ0qtT+tFHoUaGFmWPxpJGKy
	 i4Z/bXqhNahNOC+Y7MARNJ4fRHLjxx9II9Smc82Yxo3uA61VY/P+es1N/1QnYnKt0kAea
	 539flIFmRCSR7frrMa/VBP32/CpBLVaWWAjYnKChk/ZM+F7EK+8tqDlRKeGTd/Vj99YQX
	 JLASjUjYRduMMHFOrd9GEOJp1i+hToB6sRDGOqHKsiFyyaerVfNrYMDuueCMWPch3TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YblsuTyS;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43519606A335
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 09:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43519606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YblsuTyS
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-38d2a81304dso3165336eec.0
        for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 01:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622096; x=1799226896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R/1/WPxVDpBtCJ/YrebmwBsQVN7qJfyVqy2QSj/vPc0=;
        b=YblsuTySId205lrvUSJ0iCDiEMNBQCoKroJ3dbovsc6K9d6O+oc2XNzJI8T329PUFt
         PBVglUkkKXwfLBgsKLssJdQCdsGrVUlGrgonBBOFMakszkVe1P9q+2HmKrYWkcfGbxb4
         oIcF6vFAgL9klW4mnpChDXoeQkuezAATuQ5PaAj+CvlDbXlSoOwyNjO8Qsu+Axq6xS/U
         XMy/zccldYGBWg/hM5egklPWBwOIMV5dj1hOi9QGneAR0D+g4AojzcMtawCyJmC7WEc3
         lgUZkozOOj7st9AbMLkdleQvqt3LuwjXIm0vBKDJwBqMQQWXhFC99EwahH+eZrzU7ctf
         vBQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622096; x=1799226896;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R/1/WPxVDpBtCJ/YrebmwBsQVN7qJfyVqy2QSj/vPc0=;
        b=suicwTn78JPlA+atKlBtfB1Xm2cpAEV4cOGnYCMXQV3ECikfsp/GIPN+n1+Hy5pKfz
         CW2DSALMxav6f1V0H0zJymO18blIlq3NkfI3O2qLn601VZ1KJbDymOQgTHtPlIUrkxuD
         s6U/G/L/hQEi9go7jLpmJGbCsUI+K1dNlvtaG8wCcd6H/mDwqjbi3pfAlOKtLsyyN0LD
         5nYNGBCwhWiam+h3l2od7XlzgSHxIT7fSmzFdMChpwbGpG11K/+sndRCNSuaUwbIViRM
         Xcjq+19BbC8xxVruxNdKCNniiW+g62TADu8RqaA8US8EeA9Ttd5OO9D+S6tkJceDzJhr
         gwZw==
X-Forwarded-Encrypted: i=1; AL+hErG+s73+7uhO+OZDlOuQuqj8ykhIXqQo1qYwrKzWIuGLLa3zY0unnbNcb1fYvOSQaB/Ze4LaXtqYIES5@vger.kernel.org
X-Gm-Message-State: AB4q+uEUnYFLkc3JVQ1a6YXzDmzWqPG9zREsFHcK2RgCpGr9T4ZXjZoU
	aXxUkc/odr2/tlQYnNLilrBgkWvmBwNQBqnz/q7fOH3goaWmziKaaC35
X-Gm-Gg: AZFdTZfngfarPuJxrrSRKnuw/T5au4pY84L5i/2KkiihWZQjihEr1/UJ0A3fP/GtUIM
	Zaop3i7raTPsFr3FNdeWm7WUz+xxwGiHsIAz6Nx0r4ayxeUU++UjNT7oWMO+GCvhXKAWJPCSebG
	TNEg17ZDQkdt+xO1oA8VefJEl4a0bVeTuctf6jD3Pn9fOdFQwAjNcMWZ+qbBYMdhnAtkwKjlDYV
	Y6wDkBiGshzgBkk+2POi4NOTtbBGo191HrjTxdEkp66Y3SOF6J0vJGlGDBE0NIXliweQGcJJjRe
	x8e+t579Rs9jizthDUVOqAXUrMj4cOXb1ha5B60nHwJmRsutWhJqg0mKuQnmljri2thkh+0ghPq
	GmIFtzDT+wSFlHIDVnHC6LQmYL7ePDNW06PI4A7co9v7yYPiR7k9mlgrA1Z4AkSuMBTa1efjBfr
	6gQhctRLyotscj30+4mdYvbtMTYOVQeuZSNfwOhCeYZaFpbqcW8fWZueadQ4n++zY2uM2Wn0gLb
	ZzNYyO3beO6N/Hwt3Mu7HkzTo3Kw0KUQ9ZWqgfG+PAfjo7Mywu1iCXJORTIUzhzDAuLYFInUgA2
	k12kefMaK/JsJMPOBJ2W0/2Rt//1uvbWgWem8IOWZsDsDr5bQ3Rk2XuuTPv6maIN3ulGuu5vTmg
	h4JzulAEhT7OQiO3dJVt5GphfZoNydcRvfHpA+5WIdx3WWLiO2zANKAD0T0wsMb86oVAo
X-Received: by 2002:a05:7300:80c2:b0:38d:1580:d24c with SMTP id 5a478bee46e88-38d15813734mr33196652eec.21.1798622096293;
        Wed, 30 Dec 2026 01:14:56 -0800 (PST)
Received: from localhost.localdomain (ec2-13-214-34-247.ap-southeast-1.compute.amazonaws.com. [13.214.34.247])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm51803170eec.13.2026.12.30.01.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:14:55 -0800 (PST)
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
Subject: [PATCH v6 0/4] ksmbd: enforce SMB3 session protection policy
Date: Wed, 30 Dec 2026 17:14:34 +0800
Message-ID: <20261230091438.302297-1-nanx95726@gmail.com>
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
requests.  Reauthentication is serialized on the session, tracked across
the two NTLM rounds, and reported through the same SessionFlags as the
initial setup.  Concurrent requests while a session is IN_PROGRESS keep
the reference only for commands the old or newly published keys can
protect; a CANCEL that fails protection checks is rejected without
reaching smb2_cancel() and without a response, and ECHO remains
available without a signature.

Patch 2 denies sessions that did not negotiate a cipher when encryption
is mandatory, covering SMB2.0/2.1, SMB 3.0/3.0.2 clients that did not
advertise SMB2_GLOBAL_CAP_ENCRYPTION, and SMB 3.1.1 clients that omit the
encryption capabilities context.  Patch 3 stops deriving encryption keys
from the all-zero key of guest sessions, preserves guest SessionFlags and
signing, rejects related SESSION_SETUP in encrypted compounds, and makes
the RDMA transform paths require a session that actually has encryption
keys.  Patch 4 records the authentication key length and uses the full
key for AES-256 derivation, stages and wipes key material, and installs
sess->sess_key before signing is enabled.

Changes in v6:
- 0001: serialize session setup/reauthentication with a per-session
  mutex and revalidate the setup mode under the lock; mark a failed
  initial setup EXPIRED before unregistering it; reject concurrent
  reauthentication start with cmpxchg; do not clear sess->reauth on
  binding failures; handle reconnect during destroy_previous_session;
  set SMB2_SESSION_FLAG_ENCRYPT_DATA_LE on reauthentication; protect the
  Kerberos expiry transition with auth_lock trylock (request path and
  expiry worker) so it cannot race with a ticket refresh or resurrect an
  expired/logged-off session; keep expired reauthentication command
  handling; publish sess->enc and sess->sign only after signing-key
  derivation; use release/acquire ordering.
- 0003: preserve guest/anonymous SessionFlags and signing under global
  mandatory encryption; reject related SESSION_SETUP in encrypted
  compounds; zero-initialize struct channel.
- 0004: order sess->sess_key installation before signing; add acquire
  readers; trim duplicated commit-message text; add the Fixes tag for
  AES-256 key truncation.

Hang Nan (4):
  ksmbd: enforce mandatory encryption and keep required signing
  ksmbd: deny sessions without negotiated encryption when mandatory
  ksmbd: do not derive encryption keys for guest sessions
  ksmbd: use the full session key for AES-256 encryption keys

 fs/smb/server/auth.c              |  62 +++-
 fs/smb/server/auth.h              |   2 +-
 fs/smb/server/mgmt/user_session.c |  23 +-
 fs/smb/server/mgmt/user_session.h |   7 +
 fs/smb/server/server.c            |  42 ++-
 fs/smb/server/smb2pdu.c           | 496 +++++++++++++++++++++++++-----
 6 files changed, 537 insertions(+), 95 deletions(-)

-- 
2.98.0
