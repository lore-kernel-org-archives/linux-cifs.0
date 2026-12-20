Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782796;
	b=tN1xBDawaK3+Yb+oJcmLHO/ZEZb0dgTPvS+iVuFhNQbNjt3nems9Lpubty536re+Dd5S
	 U8vKlqiGLhIwAXGNooDOXA+m+h6OVdkhOucfsTL/NStrInqX90Rj+7mvH2gBReqWvNBrZ
	 Z+23VKH/BBwhNl2h/PpiIhPq8eTalWRMVYw3LpYoRl26jzyPPGI92Yt6CSaCgKHGxeSCw
	 J/75PVFbFsf6glUx0BHEbyN14NOFNDyeXAtCH3SwnGFqvcSlGckh9bnq0SQA/AqrO44Hm
	 eOK9u378QO39LdbeOLZ9R1O+opr++bEnSOzOdLfwmC+AUkluRsaVP95Y8L9bSrRepyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782796;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1SzGQgHUii3j0637O6/sYoBzbyF6usvEsL4NLzXhvoY=;
	b=J4zUagEnxcv01+FUwPBY4g/COOLvsxmu8izkFkCj8TS+NIvhrw5fjF8XnbeQRchg31gK
	 x+KOn401V3SW90JrKWJ+oxfuEiyncpJa2TjA88Qbd3Y6fVjH0gWCFU8ehhdME44iVp8dC
	 Tf+2ylWPiPvwfzOcOQnCUmOZs1NHoQmtp1NBAt4p5CQcdDRXafE78gtUvpNHaD1DHbmcl
	 X2zQAQA79g/acfb5hD8hbDidd8na287Ui7gD8u62N1JP+1SS67lrHDj0zdpTUofueBVX1
	 e1jY04j8SKWcLk4qTO9FdWClIOx8a9KtWO7234uVgRqCdXLaBc4DCqnNrxR1hkX7mnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=PP3Z1RTi;
	arc=none smtp.remote-ip=91.218.175.182
Received: from mta0.migadu.com (out-182.mta0.migadu.com [91.218.175.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CA2606A339
	for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 16:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05CA2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=PP3Z1RTi
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=l+p2qYh/NkRCd4dc7VYcZ80gPsejztXK0sjzitNyqEo=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797782792; v=1; x=1798387592;
 b=PP3Z1RTirSV/Aeeb4O9Jd1mDMk+UMeQ7PYs0Vmr3dMjVxDLu5xdtEGjjCsQnt3DCAYWnoqPz
 shCO8W9DX9IKQ48vcauSn5tCmz56KM46uFXtGKED/2oJ0ce+1Sf4nPiyikCCZdbHRdVnAIx7dd6
 tLyexYWWF/whEoLeAgvR7cNY/37JE627DXE2uuGcM5AjVskVUfupZ9FaBWScc3tNIjdx60YehW6
 R1Rr4M0DIG8hHOMyNxXSihrtsCkkhS7tJdxE/8uhj2lM2ulzUX/TFv4ou28oKuLT1OBaIzqkU7e
 nhoZjue2NcTJ3WPU5MuDHzHSWyHZ8hKTB3cs1wLCQjFZQ==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ad94864010586f07;
	Sun, 20 Dec 2026 16:06:32 +0000
X-Mizu-Trace-ID: ad94864010586f07
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	metze@samba.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [PATCH 0/2] smb/client: fix tcon lifetime and speed up cached readdir
Date: Sun, 20 Dec 2026 16:06:23 +0000
Message-ID: <20261220160625.818529-1-chenxiaosong@chenxiaosong.com>
X-Mailer: git-send-email 2.56.1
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

From: ChenXiaoSong <chenxiaosong@kylinos.cn>

RFCv2 -> v1:
 - Use GFP_KERNEL instead of GFP_NOFS for the dirent index.
RFCv2: https://lore.kernel.org/linux-cifs/20261220084241.817091-1-chenxiaosong@chenxiaosong.com/

ChenXiaoSong (2):
  smb/client: keep the tcon alive in cifs_readdir()
  smb/client: resume cached directory scans without serializing readers

 fs/smb/client/cached_dir.c |   4 +-
 fs/smb/client/cached_dir.h |   1 +
 fs/smb/client/readdir.c    | 110 ++++++++++++++++++++++++++++++-------
 3 files changed, 93 insertions(+), 22 deletions(-)

-- 
2.56.1

