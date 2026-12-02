Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174989;
	b=YmYDeaaJ5KUXvUwYahW8B2DU6Ql2MC8SAEjxbRxeXOcZW8UxaPiV9CU9CS+vS5kJcSMG
	 7HAGZM9JJkzBkCr5aORFKr1CXr3z/4ptpNF5x5WkKkFk9Ly9JFbM8kJiFzyNIj9ooWwW7
	 gm+fpc5qckaOccHHmf7/7z0wx2L4x6s+qPBOXiSbFnkU50/Cc9zfNZShfq3xoI7UYR8dd
	 YNTUEVJ6Wxp4FD6AWmVZqeAEG/KlZYgqu/X5rbmneOQVVe1tiF6vqbKd7qT2aX9eQNCq9
	 759kUDrfrIMeJ/wSFa1eT5lvVDEqRxZOccziGiUFEVbaGv12jlR9JiH1u1TFKI3QTFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174989;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=le3UOEhIpT1AiS5uW5U7ZlC/gTgzFs8hSoQ1IYommvU=;
	b=zJkYTO386Q1q8QZndSmSV6ZTojpKFl57okm50/dXVjNaFoLCQmcHcIRW0fG4QtE4WDlD
	 HKFtTB2+TNbcxCmLy39WM0fezC8A8nkTBI0r15qZrzGQ/8FC57Gb6XMYBNGmz2pLtxCk+
	 dDTVuoOSoPXVANw7s8KUHqZZP/2ibUBZwYUpUBbaaoom0tEAgxtTNv9/cVaaP9wZrHlZN
	 1X2hxKCDvL4PDeTqub7i5XPDFtLn1co6osDXXZTC3gLdlVOuJif6Ii7t6y8Ti2b4m5jqO
	 V0ZSHGo85uJXJ1z4gcvkRujCszy7ujnsmieSJ2CUl2al1N+zhFgcCDxJgKqE0fKAEqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=N3Bmrea7;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=NCE5nxf8;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66700606A31A
	for <linux-cifs@vger.kernel.org>; Wed,  2 Dec 2026 01:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66700606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=N3Bmrea7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=NCE5nxf8
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 65F8FEC06BD
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 20:29:47 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 01 Dec 2026 20:29:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1796174987; x=1796261387; bh=le3UOEhIpT1AiS5uW5U7Z
	lC/gTgzFs8hSoQ1IYommvU=; b=N3Bmrea7VR/x8hPAkdiigF8KOI3G+WqRm0CzP
	sMZX0g0hdu3TOOBaKtrYBdt0Z/MEmkWHXR2oPaTxQDSkAQcVuEDDMwUSMp7xtf0q
	yMMbfanFaI7I8r2bJU0XTG96EKfyI0dd0zndzK6qTIsSLFQ1Pq6H7sRS1PPA68ga
	9P1Dobsb6+Zdt1WcoKrh+EVxs1KovWMLjic0mtLcq80C18tS7uxjvy5aoZGA3uUc
	YALVXHXlIP0MFUXShgnnyzDXkmh+/B9mxIxZni42G120PLSCcdZMyqMoriEAhpQK
	SNoM1jU/vcs18me4sF/SZqMNDaLSw2vKXUSivw6E9lQuBmafA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796174987; x=1796261387; bh=le3UOEhIpT1AiS5uW5U7ZlC/gTgzFs8hSoQ
	1IYommvU=; b=NCE5nxf8fyBUiQFOpEUvuaXGWRaPrvmbF3UmTC3fkQQWg0TNHdZ
	VXgVotP1fdf3ob/NolOLfMNe6v9ZDLHmpeK2J0Sqqzkw0UHpin3ohgqjIEwL8nDa
	aC72gVzqxz+GTNrw3zRFWININBqiQyJs1whqyzw7jLnqmvBzzk3VlXq/p/nPs+iK
	mSErp3FFSctlVmKrBMb/gTGDealZnEZsQyb76PM+8G0cjWQXgaViobacOrFGglrj
	JuDxp+v8pkZEP7Aw0MVIzNnoFZ+ZDGtZjWvOASbbOQOBTJz67C0niIyGr9ZwiI7E
	ovrlfFOUCbvFoKclrUZNjbVbYp1DhR8k8dg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796174987; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:uPeYQVLEnetBmRz1nrudsZSRUQ+YCJfkB/rJhgbtKSKW7ul
	ckW1IEw72ktFlI/P50E7Y03cn0IcYxSYwqg+zqYBII7covfTLAwzmHckTgHPY6Gs
	kq988FwF1AgpwBOE9EDvewuW75A0ju2Q4oCTZRU/TpkrQlNjwRxQeSTW5NO+nLVU
	SuekaHLXayYno3MyokKPh697X7BNOMrnB6iuqz7KSMDFcBl0WJeF+wBxyeAMNEGK
	c8L2ic9Z8INYB+kUB0oprAxvIe/QuFnXALSxw1P6ZeuxLuEk3KW4LcSs+oCufMb3
	QXWFmeOa515btXMu4twTU7tiE4S2D8b3V3CwVLQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:GkWBu45oA7eanwDf/YivQKbnBtPW342Vhv5MfekknxM=:A+TWlxAU04iU2jXmc6uP3sYPmlCA27+un4GpPxSijSQ=;
X-ME-Sender: <xms:i3QPa8Id2jdSl0_blcc0OOSUFj9LND8oWYuPg316ElgfSmkU0ncYEw>
    <xme:i3QPa-b7QGj41sra2wNxKsp1_CRbBJAtdmlIrFG8M2BVndPQQMOVGQ9kAaQoA8eVm
    7ZuWagJ-BFjmcGANNajp5Wfs2fW9sZUEk_xT1jg2dkZGIOKJQpKz0Q>
X-ME-Received: <xmr:i3QPa-_AR12u6SFA7m4IgtekeF80p98lI97YfgPnUAr20qjMHnvheXbD2eaTZtR5>
X-ME-Proxy-Cause: dmFkZTEjXuSBjJM72Cs0HJR6GDE7qAs9KgL6d3FpinATVFBlTsAjbYKQU79c4zo6jN5D8Z
    /ia22N4+Ij5m66mDf00TOxgAbPAs78N9oBC3ARzdO8z2uVVtDM7bKUfPdSUOZrkGclEL1W
    9sGCQgJIatutuJWDbduaNa1V1f6uIICkdOc710RFo+GUZkxVtHZUrPM6VTiRCeQOdmNojD
    yZavQWMOCw0ujJn2mkmXLmQRSjnpP4Hu4Ikrjx6Tukez/H/THjFaS4G58VfMLrjE5Csk9D
    LX/6PhtkX2H085irbYDhT2M+S0QTLJHfroFIc9rqtTavLF6srcD0yOqv8fYk8aWzi3kUmy
    jPtNqLW80WszwGZz9LJbxq2+lXttPuY9UPMX6KZXbP+etVUaOFtC4uxzwVBArGLhXHSU5Y
    egr1BiyuXCIotywflcSkJjXaTm62bQwReBxxAwFMi+2NeSYLhBlUlv/tGsgZGpj6iAjJBj
    l3EhDJzmbwLQJ0NET1RYUckQCWZW0wKxeQM0f1dxx1MiGQh6vhQJvCYGzCDUfnjJV+QmTz
    uOf5dJTlhlfH0JWqVSPbZLtUgO/y25rNzZABAGcfdEQNThWXWERaCnPtdhPtZelBKUbXbK
    A/hv/FnKtf5xA2STr/wSm+tyVDVngHJcCKsLmj+W1kuOL7o3vJc2AMxUOe4A
X-ME-Proxy: <xmx:i3QPa_ZN59v_J36Wx7auDoSd-r0-Vupp-fzv4rr3OKHQe9zbU8chBg>
    <xmx:i3QPayMKBOw3x_luUV9HedNlQU2BviFsKdlhclX_NkwfpDy8bETbvg>
    <xmx:i3QPa7AiZSNe5zppmgcIQDRCrrrNBGfKIOK4bgMZ_-SO8Y3liwjgYQ>
    <xmx:i3QPa5JAVP2-cgxNdl9t-VD5L9cBt32GJAlMLAFQhN1WW-bYK7gq_w>
    <xmx:i3QPa4Eyv95ZjLWfuI5Wr5YUKtSVqrm75__-CgeZbCirzEs4_FWQYhZT>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 20:29:46 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gael.blivet@gmail.com,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: [PATCH v2 0/2] ksmbd: fix delete-on-close of named streams
Date: Tue,  1 Dec 2026 19:29:39 -0600
Message-ID: <20261202012941.2332340-1-icb@fastmail.org>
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

A delete-on-close open of a named stream can make ksmbd delete another
stream of the same file, with the credentials of another user's handle.
A stream that is marked for deletion is also removed while other
handles of it are still open.

Patch 2 fixes both and needs the stream object that patch 1 adds.
Patch 1 changes no behaviour. The dependency also holds for a backport
to stable, so patch 1 carries a stable tag without a Fixes tag.

v2: v1 was the single patch "ksmbd: delete only the stream whose handle
has delete-on-close" [1]. Namjae pointed out that a marked stream must
stay until its last handle closes. Patch 1 is new in v2 for that.

The Reviewed-by from ChenXiaoSong on v1 is removed, because the patch
changed significantly since v1.

Tested on ksmbd-for-next 33f78e2b4555, on x86_64 with KASAN. Scripts
opened several handles of a stream, marked it by delete-on-close or by
FileDispositionInformation, and closed the handles in different orders,
also as a user who cannot write the file. The marked stream was removed
only at its last close, and a new open of it failed with
STATUS_DELETE_PENDING. On the base the stream was removed at the first
close, and a READ on another handle failed with STATUS_FILE_CLOSED.
Test delays held opens and closes in the race windows, and the stream
was still removed only at its last close. With patch 1 alone, every
test gave the same results as on the base. smbtorture gives the same
results as on the base, and KASAN reported nothing. The same tests on a
kernel with lockdep gave the same results, and lockdep reported
nothing.

This series was developed with LLM assistance.

[1] https://lore.kernel.org/r/20261201041029.2181504-1-icb@fastmail.org

Ian Bridges (2):
  ksmbd: share one stream object between the handles of a named stream
  ksmbd: delete only the stream whose handle has delete-on-close

 fs/smb/server/smb2pdu.c    |  76 +++++++-----
 fs/smb/server/smb_common.c |   7 +-
 fs/smb/server/vfs.c        |  20 ++--
 fs/smb/server/vfs_cache.c  | 239 +++++++++++++++++++++++++++----------
 fs/smb/server/vfs_cache.h  |  47 ++++++--
 5 files changed, 278 insertions(+), 111 deletions(-)


base-commit: 33f78e2b45551d669ca525bed3a644339d5d5db0
-- 
2.47.3

