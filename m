Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599679;
	b=RUagdt/7Ag692Nz5kcCDqv0dnA8tvEq6inucYle5EIxzwzIJGBidcgqFojX7YPUf5usJ
	 f6WHbZ9+96IClQ7SnCwjSrKLlWme4Q/wWEHDCG9n5VAVMTU5WIw/8JrKzhg05Lh2HkURQ
	 yeI5ZuuZx1t5MiJaUbAjP03J7qs7Q5E7t50LxHe5cWrFDv3H7PGDdFM62by8ctUKi/6R6
	 OQtE4E1y0oeYBW2oT6saGYcKd/rmsrpDMbqx7oJLfYs1u6oAdSw2T/u/lbgRTp/gDlFxI
	 f3buUeFBlE97iKin6l7lk9TfOxbFaE/1lkMSJ3iiOPSGb1pbudISLqatjSoUwnKda7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599679;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kgwd4hNANmfl13lK49BbL31StvV+fz0tqzY62k1Ggbo=;
	b=WfMKOCI0dJ/qd6Tv3gRQEl2hsRoosEyoFGaRYSD5RplHbQI1P2Wuf7DQvSK5p3kzDHey
	 SKRerPt3owGFNeB+FbpVdQ/YdmA54bmPCL7m10bgU+f4cf6F1yD717P+m6HlQqi8bEkbA
	 CAA3sUZvhEjAFO222oHWibulHrMXriYZm+lnugL25b3kYMZ9GUwR0hggWbQQaOIMJsPY5
	 HxH+D/DeFSA0rIEm87+kZCLpRvJvq4bAwMsm89W4OkNGI2VlZysN8jzQI8xzrP/MV+C7x
	 72qKxmKmthAwH9i5QYog/kEb/m4qvfiJQ5QY2w70Ho/Ujd/xbNSi8DL3USkAwmARLQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=e9B3gYq1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dZ1mR0po;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19F9606A31F
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 23:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E19F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=e9B3gYq1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dZ1mR0po
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 99E471D001BD
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 18:27:57 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Sun, 06 Dec 2026 18:27:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1796599676; x=1796686076; bh=kgwd4hNANmfl13lK49BbL
	31StvV+fz0tqzY62k1Ggbo=; b=e9B3gYq1MDT8a2hi1DlZJjHpcAUmkwPjXx5TS
	emLlD3mFxhwKf3GetVyqKcs4OT9uRmtE9BWKb8/Y43f0t3yd8GDoka78sRKWU7+G
	5PKK3ExyRT0nMCIk1pm/zsIzH4wj62eVGAXReoBnO0doClK/PsqT6yrMrl0VLvlC
	GI72kP0XcDb2VjvsWW5ZXvPdsXXoHjQUxEt6BW9PSW7xlVnyWYUZ/FxVZWZGaw+e
	BfphLeJUGbJSb7uuGVDrtgcJ87ploGCpXaw8k2WQiLvI1hRETmjHuwO/A9iBh7w9
	L4VWv+QqqUXUeRpABpsnx7X4vU1/CzY/ghZYTjIMpBByF8Onw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796599676; x=1796686076; bh=kgwd4hNANmfl13lK49BbL31StvV+fz0tqzY
	62k1Ggbo=; b=dZ1mR0po3oN4wJLSdsgaMhn9/dWAfQo/XLFTX4wa7BsZk9ct+9U
	CVmVRmTCJ1fRLOcMpMekdp0yStNKmp7KbIjVbV9xpqssV98L7MvM7AzfCDjB8jLG
	elJc5iLUdZjPIjW44Hh6FLoMdPEsp88mGlZZwnMPlpxH3SfCked6GKgL0VG52d75
	GK/qy+vsNmOFLxoHXBoDmCLT9sWkc9iu/PSEqaGBg7D1Rs3ETCwEOPV2GB1lp0or
	4FYdtpVceTEa+e7xn/5rp5viUVoKxE7tCXca6PHTwQTpA6z+8Z4wawtfE8rel2ps
	aoKoJ9QUNQAVdNLw/xfS3IJdZJFPhrm22+w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796599676; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:cqZ2A/IANuougsBOigkWgLO31OHuH4gqRDdoRjl6G4z5F/C
	MJdVWz+6S5E7gRGK0PT8gVlg2EpEP3bZZe/WTDDcQ4l/p6mz/7eqNA0HXM8M9HuE
	Z+f/FZQdJG8YqxKTAFah9xh6D04rnzPwMIJwKhD44wUbTHwfpd9ArSUupdDpGVCq
	nZDlm9tb5aG3G9MPAWcopR6rEHn1DRYAKETXKnQKDAetHqpE4pZKb4CUNLUQULbk
	/07B5UhB5mewA5h+J76IOFGqz2E0nGLBxxYefsqy0tU3h0MSD79ITGNTxE/PL7bS
	tT3iJs/yo38luLj6zCq6fG6QfLt7VZprX5Ws8sQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:+HL1BbTdCSb1vxsbfWjXQkzRR/U80/n6QBiNvdxW2uQ=:GgdzVmNLBC4rMCiryEhZBh3PLza48tTi0DZcyahRszA=;
X-ME-Sender: <xms:fO8Va6ozC6X_Oo3Uc9aA0txh4kzwBL3aFHPb2lzjAbI2mkSjOqW-hw>
    <xme:fO8Va66_tWFdrzLWTbLEqilql3WlEt9r4Un0NWA5wQzxqms869rsXLByZNqFssPxt
    y80FFQZyDjgvRRs5kbPySPasflfvlj406YK3qqgNCA2esEOusAWJIZq>
X-ME-Received: <xmr:fO8VaxfNRGjrDh68Pt--KBK6DCrATDKr4g1gHHWv7yL8_9oSx4yN2PNrB0l7c_VH>
X-ME-Proxy-Cause: dmFkZTFVhuIudSIEE0+xvqQtHTbKqlFu/KnRZHRSI8ECDWqZQ/Sx1+kUoi0cEbyD5b8qt0
    p+AyhRRJwAgyxgboGPksZ0sI15sZqZVf2AEVBUOy3uZKIMKJ/+JYk7pbPWQAQWSPxHIglr
    QcvBJKoVppW84QZtvFMB0WSs4lF0vYgIccnJteDj7cZ5kXh56N2HlVv86RQgG5gNX3J2VQ
    b/IGG+xdj+9BSFDlbzrNoU8alq96m449yVzlxbP0g6UxgYAq9hQ0vV3zfvQ9f2rDb0YAgx
    BjOL7mcrGy3oqL1kXU3bgFF/N2XMY/7r7fW7GQcQSE7uAtSDl28b/BCGsxAWk1gWhMdjjt
    x8b5c62SdpG9406HnBVat9DJKVqoJUX6lCl0aU90HrrM3/9TKgVAZ4ManCjegAEWinilZr
    2K00DIW/sCQub1B/OSSkbGvvOPM/OMpxab4Sl7dOUYju/iwu7s365bRE9+gkfm8MiyrPYX
    4Zte/0HYIVsnp30KYUgBpHK3ISVl9GUiPwJmJNV2b+qqB2iOrwWlyQ/XqMrTrQEKmdZsgm
    qNVBbAyWjHJC3vpIPBxWl8B+DBOvSvmnqUEf+eK4KnnQaLgwn0wyAcmZ6FDtboLZySv+L/
    G6xx9hTwNJL+CwRbj1OZ9fStm7Pxyv0p6GBPijHivzY93PCl72f7behkACTA
X-ME-Proxy: <xmx:fO8Va_5qccc8giy3HjnLZHiZEMaWCpx7l0TgE3jyLi4bcunbWDqT7g>
    <xmx:fO8Va4uWR_9sd8_kMyQxyVhZZHxIc1YXcWHQl_AVKFmhuB4O6OdZEw>
    <xmx:fO8Va_haLadKeSRHRoVkaWbmYCEftlzjxN4lrzxSPxU5MtPEEfD9OQ>
    <xmx:fO8VazrnhE6BjDMwIjucHXBC59BqnQLLGAafofEVFfQACfBLrZb78g>
    <xmx:fO8Va0kMeZqPOICM_AK7zQxM1I_9A2xI_7czkb5Gmfu-iv2Agrn8WPzm>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:27:55 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Gael Blivet <gael.blivet@gmail.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: [PATCH v3 0/4] ksmbd: fix delete-on-close of named streams
Date: Sun,  6 Dec 2026 17:27:46 -0600
Message-ID: <20261206232750.2157914-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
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

ksmbd can delete the wrong named stream, and it deletes a stream too
early. A delete-on-close open of a named stream sets a flag on the
inode, not on the handle. The next stream handle of the file to close
takes the flag and deletes its own stream. So an open of one stream can
delete another stream of the same file, with the credentials of another
user's handle. A marked stream is also removed as soon as the handle
that marked it closes, while other handles of the stream are still
open.

Patch 4 is the fix. It moves the deletion mark to a stream object that
all handles of the stream share. The stream is removed when its last
handle closes, with the credentials of the handle that marked it first.

Patches 1 to 3 fix three older bugs. Each of them is a fix on its own
and has its own Fixes tag. They are in this series because patch 4
needs each of them to come first.

Patch 1 fixes a deadlock in rename. A rename locks the parent directory
and takes a reference on an open handle of it. If the client closes
that handle in the meantime, the rename drops the last reference and
closes the handle itself, with the directory still locked. A close that
removes a stream of the directory needs that lock, so the rename never
finishes. With patch 4, the last handle of a marked stream removes it,
not only the handle that marked it, so more closes can end this way.
Patch 1 checks the handle without a reference. It comes first so that
patch 4 is never applied without it.

Patch 2 fixes NumberOfLinks. A handle that marked its stream reports
one link less than the other handles of the file, although deleting a
stream removes no link. Patch 4 changes the same lines, so patch 2
comes first.

Patch 3 fixes a race between two opens that create the same stream.
Both write it, and the second empties the stream that the first
created. Patch 3 creates a stream only if it is still missing. Patch 4
gives a newly created stream its own stream object, so it must know
which open created the stream. It builds on patch 3 for that.

Two limits stay. The stream object is kept per file name, like the
other state of an open file, so a handle opened through another hard
link of the file does not see the mark.

The other limit is on overlayfs, when the upper file system alone is
frozen. Part of it exists today. A request that creates or removes a
stream of a file waits inside overlayfs for the thaw, and other writes
to that file wait behind it. The series does not change that. What the
series adds is that opens of the streams of that file wait too, also
opens that only read. Today those opens go through. Nothing deadlocks,
and all of them continue at the thaw.

Changes in v3
- The series has four patches. Patches 1, 2, and 3 are new. v2 patch 1
  is folded into patch 4.
- The stream is removed with the credentials of the handle that marked
  it first [2].
- All handles of a stream report the same NumberOfLinks [2]. This is
  patch 2.
- The stream object is allocated before the stream is created [1].
- Fixed the four problems that Sashiko reported [3].
- The notes of patch 4 list its other changes.

Tested on ksmbd-for-next d70570cf8003 with KASAN and with lockdep.
Scripts opened, marked, and closed stream handles in different orders,
also as different users. Test delays held opens, closes, and a rename in
their race windows. The held rename deadlocked without the series and
finished with it. Test delays also held two opens that created the same
stream, and an overwrite of the file while an open created the stream
again. In both cases the mark of the new stream was kept, and the stream
was removed when its last handle closed. A stream that was removed
through another hard link and created again was kept. A freeze of the
file system during a stream request did not hold up opens of the other
streams of the file. smbtorture gives the same results with and without
the series, and lockdep and KASAN reported nothing new. All tests except
the ones with test delays were run again on ksmbd-for-next 26855f3110fe,
with the same results.

This series was developed with LLM assistance.

v1: https://lore.kernel.org/linux-cifs/20261201041029.2181504-1-icb@fastmail.org/
v2: https://lore.kernel.org/linux-cifs/20261202012941.2332340-1-icb@fastmail.org/

[1] https://lore.kernel.org/linux-cifs/CAKYAXd8Z90HksbnP3SZnOPq3b5WJWdd-keATQp5DcHophkTs2Q@mail.gmail.com/
[2] https://lore.kernel.org/linux-cifs/CAKYAXd9J-WCL2K33uL7HodgpDPfQ1oagy2potBfqK+3u3EWu5w@mail.gmail.com/
[3] https://sashiko.dev/#/patchset/20261202012941.2332340-1-icb%40fastmail.org

Ian Bridges (4):
  ksmbd: check the rename share access without a handle reference
  ksmbd: do not count a stream deletion mark in NumberOfLinks
  ksmbd: create a named stream only if it is still missing
  ksmbd: delete only the stream whose handle has delete-on-close

 fs/smb/server/smb2pdu.c   | 246 ++++++++++++++++-------
 fs/smb/server/vfs.c       |  55 +++--
 fs/smb/server/vfs.h       |   5 +-
 fs/smb/server/vfs_cache.c | 410 ++++++++++++++++++++++++++++++--------
 fs/smb/server/vfs_cache.h |  55 ++++-
 5 files changed, 592 insertions(+), 179 deletions(-)


base-commit: 26855f3110feee9bfb5b30327642f96bcb084dec
-- 
2.47.3

