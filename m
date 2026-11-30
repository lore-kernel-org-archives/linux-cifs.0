Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015642;
	b=I1sJSsUmylhb7S1MQ2vevhVuvS88TaODtJANnRHP1w8wVkShuTLYTtqr2jh3wHfVClPd
	 Vxe+HbcJVW+LsMhFkNpVCW1OY4+MXDiOoykzq41JKi8BRsv28+nwPcAUMlx2GAx5SJVnM
	 4hWudbTXPUKK55k2sdSDNFZHhKSFnHXXDIKMOUtmeiBYsmEfFoV8Kg1Xd8JMJPc6KacPD
	 UHxHsxyGyb7VhJNIAHH/jqk0liNPAZGc2f0JQ4ZtMBuuR00eAgFP+StOxp/jTxpo5zZ6w
	 UveRqu8L6UuApU4sNMfY1BdLLNxXsnLJ9/NHLhRVgcyzbILR0LYmsSoOGQe7TDUYeSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015642;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZLDRHPtP+htIv0tqxbH+1BjnpD2r+y4OS7gT6//8BJ8=;
	b=pRqVZVEpaESOpCAvdCYnZw34xSFfJtcBQRKYMjd5K3ieWVlhipFF3WOR5xflKOeSFW69
	 xVOn4xIIuT4ZVaGVM6wZwP0Uzi9tRj9bBI5O4g77MXNMs1B6/yJ6mkGk52WwQrTPZFctV
	 d9by5J3NOndmOVPx3K6wqQTl0K38fDZGpvsWEfTiFOMJsigvlIv98/8QDNPGwxkuH79hs
	 sEXanJ+5lH1dEWz8wXTWqY/ThNL4x8OWtD72Fs9Pe5aeUkl+A/2baBNPUWKoTBYHqpVrC
	 /Yvoj0eTq18m+djERLTHeOT4EdLNEhpBsMnP/rvuOyADicS/dXyBRS5n6Oe9/J7tYjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=ino6esfM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=kmJ8ytJc;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7C7606A31C
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 05:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD7C7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=ino6esfM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=kmJ8ytJc
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id BF5E114001CE
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 00:14:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 30 Nov 2026 00:14:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1796015640; x=1796102040; bh=ZLDRHPtP+htIv0tqxbH+1
	BjnpD2r+y4OS7gT6//8BJ8=; b=ino6esfMxXMloGOI3jhVlT9xNZ04RklGbltn8
	n2V7BHILOXPJFvIkSwLMkyIKWx4AczSjT5JxvO4ghNdWGDZComu4r+ZL12xitU7i
	l9ePZUtMP7qTzPrJKUAiyHj3zLVfyd8HO14mjnZSYTyIFziSNJ4+5IKlMlXow/jr
	msRtMQPLwVjoUdoK7eIr1udBEYxwkWBWDVRLR14L7GcuzUnFVV3x/D9IHLm2eMXv
	lR7D0sCJpRXtyWIkjmlEhjo71QSjOf4WQ144YLaGLF1SMdikFn/H5tMzd+thifli
	wB2gVG+rKKMMUyds0SWvOzB/dqDLfvA3upH5z1+bnpcXpIX8w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796015640; x=1796102040; bh=ZLDRHPtP+htIv0tqxbH+1BjnpD2r+y4OS7g
	T6//8BJ8=; b=kmJ8ytJc/0DUi39kq1HrbAhg/fSe/HPRrABiXOLKG/MuLSnPF6m
	xIMoKwc+oB9v0JXIEpzYJzG435T2NxwQi4ezuV09V3rgltmydqvcM0U5042m7cjM
	mhM7W+wQl+bqF5ia59tMf/NAeilepKMBhxSVpQbZBCXYW2SrHL4Neyt0pqJOxf6J
	WGXk3QM1EfHnPWoDBkyhEPnr93VORbGzxRwx31SbL7mqGqWwnVlTHPu6fXOF6zmo
	ftaC3oBY4Xa8HTYDRv6lsz8/lo4l37UG+gpE4lDbPRYN8wmvSSIbzMzTiU8JTbCF
	qS2UsvhhgSp16xBDZZB7bZ2a5wQXnf878hQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796015640; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:Gh0FK/UPnhI7ElZoL/bPSpgds6fcRNyuGyJADlFH6STewmT
	gl1XCq24ihXFNruGIrSrpGULWK8uigknVtVj1cluxn4SFKczu4Xz670muv5AYk4U
	Jj27PIH6kz8Mk7z+2tJNGsrRHWgX6PNBIvKkf5mPT16HMDQf9dgeH0qKiRRJcpu0
	umbu0Vi+PV4JSF/p7OoS4KbNEC6E6YhMFZjtGfk8b0Ps42B3zRBxvRCJAywNB5EZ
	chJL1Jn9SBqYl6iAL/dOrWVt/+250ZxC13nfKmQJE9bycive4lHk3vJxCBDXx0h7
	785SfLamekLMMeWUioQqvtRnptE6k65usqltqXg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:3FecTSpZ0qdCK2kFqquj/O0y1rmimc5DbReQ6P0348I=:KvoJYCLWnUDQzEUAiD0b3BDs8sZmafNorq2YUmjnPLI=;
X-ME-Sender: <xms:GAYNa-tTEVXGxI5MK5Iz9r1AL0d1Yn1JJU9r8piU5_lNUdL7AWO8-Q>
    <xme:GAYNa0JLGX9S38j_lqtuQtv_E-LX2qJQj4HOIccV8lo3vf0uejXbtHWBl3RZu1aWU
    XPjiD42at4HBpuHYS304NSPtsboTqQZtyL0R3ksVj8yYd3T9t1Z1jp9>
X-ME-Received: <xmr:GAYNa38r77vjOeRL7-6v-kaJd4p7B03a2oXS3vdIn_hF4lBtqxh2yMa409x-P8l5>
X-ME-Proxy-Cause: dmFkZTFvPaEwqkW69owC18MuPxerUqREXLKWKwgmg8EjU9dzNXyn8k30RDZWngX+mgemir
    hBU8oip9kKqPNSOVmeKQFgMXX4qqEKdVLKqBtfihACTjT/Wr/ENBBOKYt3mkLcAJXIIw5w
    DDw6ns113Z1CtdMP9ZPScqmhgohy7/voUjW7Yj5/UglDyzZ3TSi9mHfKoAOE96vNfbJSmw
    BPLN/2EWfQz+iPeyzfCvGj2V+Ef/3efddZzQ3g4U1TYRVmFLk7wofExVuRdOYYzJwHe0Ga
    qng5QooY7sIDY3aaxIMHD+xNBI57Vncs7dVBqUoVd7NgVX2C/5cNvbcvrGYL24waN1yufp
    HBZFTPs9tLiBY1QFLdcU6++fQvHtz/mMwzhEOeFhyKn4yJnR+A/TLULY3FRWvqJgQKspPU
    FI41eNXUKudkQhU0SKL3+5/bK25+tMZIKzfY7p97CXRSmcj6HzRHdfC3RUUrCHtltf1YVF
    rmTi7PvEAnTTR5/OHw6GTx5leLVerKpKxRdtPT1nVF0kLgi0VB2Pifoh4i/tEMj6KnvfNw
    9KbGT8SudZHKS6QQIQ2HDFK/fnT9xeJEDWI5hbZ872PZduarzt0M0r/Kr3YVyn6lt4tmY0
    5d+hZV5aEAjcGT6uC0HrvqdXTTLrgRlvgMa7xwXtjHkw/szUsMIdlvYAB+FQ
X-ME-Proxy: <xmx:GAYNa9z-SnMMZw8hh3jCrYhXPSpf7sgPv5r51YbOejqVFP4rSxiYag>
    <xmx:GAYNa06HkqaI8vTA-NdXg8RydYNWiUpvEWp14KfLz84l3yuUuPWlrg>
    <xmx:GAYNa0-rRICAymyvKJpLdsqWSy7Ii1BMX8Yy-KjKtn9kWK1ibHdMoA>
    <xmx:GAYNa5qohlGs2UyikXuhFNBcrkAmOiYAUl3xWolvUDa3qmPDUBqPbA>
    <xmx:GAYNa-BwgzHbpHOTDJ0WohYP6Xzh3e1njShCek9L-uEW9BoKXAmNEH09>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 00:13:59 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: [PATCH 0/4] ksmbd: fix the checks on an open of an existing file
Date: Sun, 29 Nov 2026 23:13:45 -0600
Message-ID: <cover.1796015315.git.icb@fastmail.org>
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

These patches fix four bugs in an open of an existing file.

Patch 1 stops a delete-on-close open from deleting a read-only file on a
share that does not store DOS attributes. Patch 2 fails an overwrite or
supersede of a directory, which ksmbd lets succeed. Patch 3 fails an
overwrite of a hidden or system file that leaves the attribute out,
which ksmbd lets empty the file. Patch 4 refuses write access to a
read-only file.

Patch 1 adds the attribute read used by patches 3 and 4. Patch 2 adds
the disposition check used by patch 3. The patches apply in the order
shown.

Tests
=====

I tested the series on ksmbd-for-next b572ec503ef0, on x86_64 with
KASAN.

- Each patch builds with W=1 and sparse. The series adds no smatch
  warning.
- A script sent one request for each changed rule to the base and to
  the tree at each patch. Each request got the status that its patch
  describes. The requests that are not meant to change, POSIX opens
  among them, gave the same results as on the base.
- smbtorture gives the same results at each patch as on the base.
  KASAN reported nothing.

This series was developed with LLM assistance.

Ian Bridges (4):
  ksmbd: check the cached read-only attribute for delete-on-close
  ksmbd: fail an overwrite or supersede of a directory
  ksmbd: fail an overwrite that would clear the hidden or system
    attribute
  ksmbd: refuse write access to a read-only file at open

 fs/smb/server/smb2pdu.c   | 131 +++++++++++++++++++++++++++++++-------
 fs/smb/server/vfs_cache.c |  23 +++++++
 fs/smb/server/vfs_cache.h |   1 +
 3 files changed, 133 insertions(+), 22 deletions(-)


base-commit: b572ec503ef0c9dc74507b4a624df7f218da6a64
-- 
2.47.3

