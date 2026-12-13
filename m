Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174615;
	b=5BnmZvIn+WtMKfQsScD6cjfcQ0e0nmcCpxKAWDlYLSHnRSljjBjpGxI7FK3lLjZNDUCR
	 ARXLWrT9/dcJtSME/ivA0X4hiDPaMlVSQS6JRU0EHxDKUgI6fHIen0C1UkgOTk7nuvXsg
	 lwUvg13IjX+LqbrsA9HMJwd2ot1uCPzsY+TWor6sUV+Xqtp5052NgB8pbYZwnbUuENTu7
	 kXuuiOzgHf+1nT/qmq6AD1RhiW0FYiFEQ+jErUuu58i9CyyMrz7riZRUgHXqlSOvXpqp+
	 Xv32uM8gKrLzdTmq/7bfg32U5OVWP0ypBEq7NzUB/J8K/BE/WPoY3bTcwCNWh5dcS7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WcZrLtZXTtR6kbwcKOR/ThpfiFZjKM+hVD2BMxo6AdQ=;
	b=ZvUyN2ZmXYomx+NZzCrHxBTnesYqEvCWaAU444Nq5rlv4F/Fvr6hFjc5K1EamF2qn8Vt
	 qYKbwF0zQZ5Pg3xw0cq5f3Y21eaDJ4Pz4TzFQC66G/8Q8Bd1na133TKu0gYYhK3jpKRIl
	 txe5+Ehji9zYhgxCQJlMPDlNJPJ2xhR84VmMtQCtNDhd2GYNsLeu0dVsYPXQDgHx0aPLM
	 cYwRc42J8+is5r3QhD8qNuaM/lJRXuHFXk5afhjnYFkLmimkKVZdfgWvgBvJe2an8IiO/
	 h1ytJ67i42lkgkpveigqF71aEQDWiB5GhPjEXEDkBTQDH6JQAHlX1LnQ3x0p3Dzymcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uvV0gLek;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89FA606A327
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 15:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B89FA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uvV0gLek
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso3679257eec.1
        for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 07:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174614; x=1797779414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WcZrLtZXTtR6kbwcKOR/ThpfiFZjKM+hVD2BMxo6AdQ=;
        b=uvV0gLekITigK05+jedz5C3SU2fb0OYX3v6/zzDoMDL6GXKQI10MlxC7u8ZsnOdG1l
         C8e14uzHkdkeSkBbCGt3envFbe2tuGGY7Uef4fo6R7sVAAtmY3LWXEzFx81c5JEjeoOo
         iP2ZRWdisawpw5To63+CdCMo9oP1xJyiZ3PhzXJKTjOY6tT1M/lJzy9rGFcsootjxqlj
         q5kqxkrD8I6BXYLXYVM4S/NhFVUV7cD/PAt79Un6JQhgwnSfXAa/8FEihvQ6sYlZlWX7
         l+K1Okeqo3XfonBamjItuwClBXPkKNjfBnagHff2Xc1/4GNHLP9/SseD4R6ot6wcBOIF
         p8NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174614; x=1797779414;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WcZrLtZXTtR6kbwcKOR/ThpfiFZjKM+hVD2BMxo6AdQ=;
        b=io5dFzN1a23MxXjiesHjVxcLjFgsta6kgbTTWckGIGfUXGwez6UFHbw03w3SQv9TOc
         Eb1uIbtgJdb2Mn9QM5QDdOl1IX37XSkUQaE7uE/XDZ0nHiV9CCunMvY+dB8hcl2BNcch
         mqcufTBRmuI9sa0z9xiRTpZwBaD/Gx97t+zQT31eyxJzbKUVahThSrvlqqj6z1whJv79
         fEuoojBiqT6o1wjPpfwuBF2CS0cp8ezb7wDYRyk/xRaBBx21xYY97eyRsbaMnUv5aOeP
         y+bEwgurCPw87XbwVD3nh+ACSBI/Ar3ZLvYSrHgtIYadG66A3bgd0jte02q0rUnjhv77
         rqEQ==
X-Forwarded-Encrypted: i=1; AL+hErHRcydYRSoig5PtqckPZ7mn76LBnZatKyNwa/jC+reyk2YaA1XLGS/QuITfBXFx6+kDcfN3mmURJ0uF@vger.kernel.org
X-Gm-Message-State: AB4q+uE523JlmBV6Ikm7w2fm/ktCOkWfptOWFozrlUvmIDZyFApHVzTi
	xZ1XQcIOiLqwJfXMwdU5fbp43NIC/6YxWvWqS3Ura6eakTD2nDby9fw=
X-Gm-Gg: AZFdTZfdLcmqGImq2HTY9gWh89mPyFJ1M7TP4AUccjD7Fhgyutu21Mkw08pAyU2QM4r
	zl6H+dxYNGEu0g22HOM2WLmSe5K7whr2ftt0LVuhm6b63+eqVU6u0yto5POJjzhnw6CfrT1haIV
	GJa7SeI9k6f0Wlna4fzFmcMkQ4vicBSNTw4bKzlpjNhciGi+HmSaD1ur9e71CgkQz0y8zw7aqFC
	j860+k3jwD4nJ76jO42dWIGKYLf8qpHiFwr2r1FUm+QhAlN0g1v5xCJuinR53E77SxQKwZy9xe0
	vVafLnmAHyYW/BeeGBoGm9lEqPO1fRYZIOWi5rucjXYhjlM0+yWFU9+fEotimYQ10r+TTvABhac
	lG6y4JUH/Kwsg+yVjB52HvuuCuT3D60DgPUIDWWCKKQOXTVDJqukZnvHk8cdteA4oyXNGodOKT/
	I62i0pJKnQ5KJDvzWgDR0MTJ08w64OOyFm4u8Ta0KLbDFbmCJd3IBRI2pQfIZccCINHPukAeU48
	BttsUVKAtotdzVMJzfwz4lvKtOBI6+94WBg0WaYbwNmGqDjmDNyvgGYXKbHMG2U5rPvJGDK2D7F
	svBpeHtZ1TG1CYz8meYCaobouwfhuwZEJxzeJM25epNaQy+BJdQ=
X-Received: by 2002:a05:7300:8184:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-389fc953506mr4861708eec.22.1797174613797;
        Sun, 13 Dec 2026 07:10:13 -0800 (PST)
Received: from noppe-desktop-g.flets-east.jp ([2400:2411:be21:7a00:c53f:7df:49c0:e58e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm20880263eec.17.2026.12.13.07.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:10:13 -0800 (PST)
From: Taigo Nakajima <noppe18@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH 0/2] ksmbd: follow MS-SMB2 for FSCTL_VALIDATE_NEGOTIATE_INFO
Date: Mon, 14 Dec 2026 00:09:18 +0900
Message-ID: <20261213150920.4180971-1-noppe18@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This follows up on the RFC [1]. Patch 1 makes ksmbd terminate the
connection where MS-SMB2 3.3.5.15.12 requires it: on a mismatch, on a
small MaxOutputResponse (pointed out by Ian Bridges), and on SMB 3.1.1.
Patch 2 makes ksmbd validate the request on SMB 2.1 connections too.

One correction to the RFC: I wrote that Samba returns
STATUS_ACCESS_DENIED on a mismatch. That status is only used
internally; Samba drops the connection without a response, and patch 1
does the same. On a small MaxOutputResponse and on SMB 3.1.1, patch 1
follows MS-SMB2 and is stricter than Samba, which returns
STATUS_BUFFER_TOO_SMALL for the former and validates the request as
usual on the latter.

The RFC was about SMB 2.1, but a downgrade from 3.1.1 to 3.0 also goes
unnoticed today: smbclient 4.19.5 and the Windows 11 26H1 client accept
the signed STATUS_INVALID_PARAMETER and continue. On SMB 2.1 both also
accept the signed STATUS_NOT_SUPPORTED.

Not included: 3.3.5.15.12 also requires a server that implements SMB
3.1.1 to compare the Dialects array with Connection.ClientDialects.
ksmbd does not store that list. Checking the greatest common dialect
already catches a downgrade, so I left this out.

Patch 1 has a side effect on cifs.ko, which takes SecurityMode in this
request from the session rather than the NEGOTIATE it sent. With
vers=3.0 or 3.0.2, when a mount with "sign" and one without it share a
connection, the second mount fails with or without this series. With
patch 1 the shared connection is dropped too, as already happens
against Samba. The first mount reconnects, though in 3 of 52 runs a
sync on it failed during reconnect, and in one of them data written
just before was lost (0 of 52 without the patches). Mounts using the
default dialect (SMB 3.1.1) are not affected. This looks like an issue
on the cifs.ko side.

Tested under virtme-ng on ksmbd-for-next (cd6a6303c644), applying each
patch in turn:
- Signed requests on 2.1, 3.0 and 3.0.2 connections followed by an
  ECHO: matching values, a wrong dialect list, Guid, SecurityMode or
  Capabilities, a small MaxOutputResponse, and a truncated request. On
  3.0 some were also sent encrypted or in a compound. On 3.1.1, a
  matching request and one with a wrong Guid.
- smbclient through a local proxy that strips the later dialects from
  NEGOTIATE: connects without the patches, disconnected with them.
- smbclient and cifs.ko mounts across dialects, and with both patches
  also with "server max protocol" set to SMB2_10 and SMB3_00.

With both patches applied:
- Windows 11 26H1 (build 28120) as the client, with ksmbd limited to
  2.1, 3.0, 3.0.2 and 3.1.1. It sends the request on all but 3.1.1, gets
  a valid response and can read and write a file. When the proxy strips
  the later dialects, so that 2.1, 3.0 or 3.0.2 is negotiated, it fails
  to connect. Without the patches it connects and can read and write.
- smbtorture smb2.connect, ioctl, session, credits, tcon, compound and
  notify with the client capped at 2.1, 3.0 and 3.1.1. Results match
  the unpatched kernel. Some subtests fail both ways, including
  smb2.ioctl.bug14788.VALIDATE_NEGOTIATE, which passes validation and
  then fails to connect to a share.
- 400 connections dropped via this path while a CHANGE_NOTIFY was
  pending, with KASAN and lockdep enabled. Clean dmesg, and ksmbd
  unloaded cleanly afterwards.
- SMB Direct with cifs.ko over the siw and rxe software devices.
  Matching requests pass on 3.0 and 3.0.2. A wrong dialect list or
  Capabilities, a small MaxOutputResponse, and a request on 3.1.1 each end
  the connection. I modified cifs.ko to send those.

When an SMB Direct connection is cut during writes, I see two problems
in the client: on siw, cifs.ko can hang in
smbdirect_connection_send_wait_zero_pending(), and on rxe, KASAN reports
a use-after-free in netfs_limit_iter(). Both also happen without this
series when a test hook in ksmbd cuts the connection during a write, so
they look like separate bugs.

I have not tested macOS clients or RDMA hardware.

I used two AI assistants for this series. Claude helped find the issue,
drafted the patches and changelogs, wrote and ran the tests, and
reviewed the series. Gemini 4 Carbon helped with the approach, the
patches and their review, the English text, and the submission steps. I
reviewed the code and verified the test results myself.

[1] https://lore.kernel.org/linux-cifs/CA+wkgVBwKfDNz1fC=wsX12f5aXqwsLO0h0OUuGEzFHhZeEwMmg@mail.gmail.com/

Taigo Nakajima (2):
  ksmbd: disconnect on invalid negotiate info
  ksmbd: validate negotiate info on SMB 2.1 connections

 fs/smb/server/smb2pdu.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)


base-commit: cd6a6303c64423bf1d7fd0180b5de5ba2d7cfcdd
-- 
2.43.0

