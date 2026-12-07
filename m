Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663250;
	b=DZpOcj4iA+5j5hpH3iBD3JvjuDRKpZabHnNjztLKeg7zQBMVZKapjlaTZOHdM64acu7B
	 X7cz/8qYghsxa6ckWz6IgwQaNhliYgiMll3yI3mHT6bHs3izP38q7/dwbKYIbGWwzjdYB
	 OIP8dU7h+3jifbHgncRU2ELCtVHqt3dL2Ykz5O1pEfXrzqXQeLzzonZbENKZR4Vn8TVmc
	 0+V8dBd5XjOuvB9tXpfveqgGfQKHL+FvOBenKV25Q9hyJN4x+W0U4Lz/ePM8GN3ZrOqLy
	 +GtHbaRj8l6PzDBKH6M2F1jnoTNSHccD7376BbQHPQ/0DUCyCGxqHlKBAaBdq3BUKCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663250;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Cb5p8vQQjS7T+xEzS21tBOSLT1eXPM/nkcT8N2KFuu4=;
	b=q4gQW39LM5W9GGIl9Tu62k7J8XfOlprZRQjj4fLfde8ns9KQ3UqNaO7WDzQUr5kSIytT
	 mBJj7Y8dYRnZh31KRTWZ3h+eOPg9wqGPU83AZ6C9CGEpKxzs2eupyWFH2bcvHPD0s791R
	 /OfiQespoyx6tWZ1RbFxU/iMHxH8u6lgz+Ie+dt8AkKDiTb0IAz2AfQIgsPmshyEaS4zn
	 18UCko6UQQM3IApPyJATiAYSMGRET2VsthyBzKN8LyTEd4HcqBpTqjmBR1XlEUo223Q4h
	 ZCVo8jVs/7cQBF9UVm+f0P9bLFo7o+XvvbVmDAlMF0t6eewbTYVMjqYxt+p0BmPhkQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b="A5vzA/2l";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="qvoZ/rZ4";
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A54606A31F
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 17:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A54606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=A5vzA/2l;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qvoZ/rZ4
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 602277A02E3
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 12:07:29 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Mon, 07 Dec 2026 12:07:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796663248; x=
	1796749648; bh=Cb5p8vQQjS7T+xEzS21tBOSLT1eXPM/nkcT8N2KFuu4=; b=A
	5vzA/2lKWX8UX44YEDNX44jzFucfnjNgRT7Y5KRkTgzoCT4k5S11fFpvWBbrfjzH
	+dHZml0nMB+7dizAdGfmSz/dStCDkQEHLehp0jii9ueEMWJ57tfXojNe6MViGyJ/
	SX7RR+qxjbOwQP+U6vxbe06S+DcFc47U4R0UdCxiSrOjWNsbmHxGSrPRWJqTK4bb
	zTMXxG22q5KQzlqUwNWNOvlSEqrin+Go3mU5zlY7AA26K+j52SN+DiwhOl3T1pey
	ViX7GegFRWI73YdtT8WH0iwGhLIoZJe8xGFwWmFVPN1J3cEppDrb306UqKRMuvvg
	eMvtL3IJWqxggaPt4n0iQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796663248; x=1796749648; bh=C
	b5p8vQQjS7T+xEzS21tBOSLT1eXPM/nkcT8N2KFuu4=; b=qvoZ/rZ46dP41aQJj
	6dElzi1DiiBBYsoCD1kodxzU7jkOW9USHs4XGuC8jpreV77wuGfddoBsd6DF0sCJ
	d6G2q3SCvqbnWfXeSooBlTgWpds4FvEHBxCRwelpg1ARSm/UExgNqUFS4lfCWKMZ
	+XS1DNh3IH27wrzoAjSfLOGThUpxHaBOynK+zj15mmyb0P6Qq9k7JLquPCHWFFrT
	ZMJ1pxSraffC5khx+uBCvtoYjy1WEHVKKaadVStMEN6Nvnw2cJ1qOMfwgOZEN7li
	Jma+gfDzGUvX9cO5/dhVXczWBsjVVxr196svQD1RuHOBpyAKW/IqNePaIaA674pU
	1Y9HA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796663248; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:XSl77BUuC738GU6mwkByfvtCHo3/Y0OvdIFxL2jn2LvDiVl
	/9RJhaCNJT0/Ia5+GAZ1Y6WlQrz2vJ8oB2kzwqDqm1loa+anWGZ2K/Fup3ml+B6U
	OupKW5nvrlR+sIUqFoKIx3AMHM8OhWaroTM2uw/2VrIb92cGO/b4haLEZbzhL9Z3
	Q/WXRrh/RfCTq6F1feBPcnHZou3lY9c2RY+o9BnZDo3kDlE8TmyKtb9zvDtCPjvl
	wk7DWuEiNcP4btEavfYm2fSTiDU9+lP74egrR6geb/ImsZXdXjNQ7sGA4gD6jrE+
	VIGWOyiceQjE8dShkqfs8Hum7j1lzllbg6y0azg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Xy4CbRMZyIMm6wL+uq8rcCkAnYPUrI2aR49rES+5lWk=:+YBqw0j6ol0BRuWTr4aryBxX9FzTcSAe+E1dilPIFdg=;
X-ME-Sender: <xms:z-cWa_211FBIa3zfh7G37dmKdfyP67TkrPZfIVrYCfE38p25q_JWgw>
    <xme:z-cWa4HoNya0vuHI0OY4v3RdTshFUvJqLoww_WRELFB28WoSqkmlfqXUkc1DCCDgM
    ZuR2_lhiPAIpRTaBgxMIwlRLjzSaU4aMRKQX7f8MH-WxtQongJnOg>
X-ME-Received: <xmr:z-cWa2hz3N2k65Wu60W-4V61lfh5FKZPuf7SOeue5ByvaQoFe-RrAyP1K3IM7ftF>
X-ME-Proxy-Cause: dmFkZTGoBLX3RmduuB0RheW5uD7kqMukD8poGXUjhBpao007iDZEUE6Mera+DbUGesOzKL
    xxcIFmyS5+m2uAan3kLB0gf/YysnUQO7IVYC9401x6rYf3+9I6FFiXSosI5UGTtiNglKNW
    t199HRiAIHzrv1ipUx+YvREeWo3TLJonpar8VZiab6zEyvLxUAw7pj9Rfag9q7GtXhsKY0
    weX5bW4T9GuLiNkltuKXD2VTTBL+ATakZAJ7hHX5RJp5ljhjgvSL9h6X+ojD+5hTHgihhX
    d5esLoL3ezleD/TAw6ACq+i7JQo57aRtM/Mf/tqm9v9wsNS/tTZbplE4LqfMXogpx6PqS3
    veFZGNPduyYcsf714TQMZGD9bBi5PYhOT+8gs9DJwktyybywhCDvzfrI4Pb53ZacGcb6S1
    PDT7PQZXKv3eKpS+4ztyoK7GS3c6sCx2SV2co32Xqea7RG6qUD+hz3Ex4psPF1OA2US3Eh
    X1dnJZVG2Dc7Qye2YCWSM3JJZkSEwXNs6lDSS5low6r2mKReVsnrUEzQAHgdQFCFffZ8ag
    rpfZaq5w+HOyjORVs5FvlFk/iiOWb/BYpC8bl2MQw4+v+ArCbLj40f1WdFImpSmCGQYFBx
    Yw4Ak8lSt7wSoTSxdnGOQdVd+YWo8hxafqyXpo6ImKWdKuCnAzmW3nt8UfDw
X-ME-Proxy: <xmx:z-cWazCRJPvmac2YVO1nDI_Zia2x5zJhTRbVc2OCNW0VKDz9KFeLsA>
    <xmx:z-cWawRCBsTF1Uonm6_RWiPLh5TZrguHzdFeZuB07sH1r0LKdNEFIg>
    <xmx:z-cWawWUXZyxC8lHhokzTtpP_Ln-ANuw-pR6biwnYGf8RhwhIVM_CQ>
    <xmx:z-cWaxdZjvhN-MqlhfjFXZofQ0AR7K_d08ZID5cgWVPlOuoov69LWQ>
    <xmx:0OcWa37RERwWHhWHIbaz6K9Is1Erclu1czarf9XROj72LVLA8Ix-WKDZ>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 12:07:26 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Gael Blivet <gael.blivet@gmail.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v3 4/4] ksmbd: delete only the stream whose handle has delete-on-close
Date: Mon,  7 Dec 2026 11:07:18 -0600
Message-ID: <20261207170718.3058202-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAKYAXd__Jo0BV4aJ8_9LL_sox+SO49WK_sM819eqj6zdmSNmFw@mail.gmail.com>
References: <20261206232750.2157914-1-icb@fastmail.org> <20261206232750.2157914-5-icb@fastmail.org> <CAKYAXd__Jo0BV4aJ8_9LL_sox+SO49WK_sM819eqj6zdmSNmFw@mail.gmail.com>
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

> Sashiko reported several issues on patch 0004. Could you please check
> if these are false alarms?

The four findings describe things that can happen. In my opinion, only
finding 2 below needs a change. I will send a v4 of this patch that
fixes it.

1. An open that races with the close of a delete-on-close handle

The sequence can happen. It does not come from this patch. The
clearest case is an open that breaks the oplock of the delete-on-close
handle. The client that holds the oplock can answer the break by
closing its handle. That close marks the stream. The waiting open then
succeeds on the marked stream. The removal is not skipped. The stream
is removed when the new handle closes.

The waiting open was attached to the stream before the mark. So it
shares the stream, like every handle that was opened before the mark.
ksmbd does the same for a file today. Without the patch, that close
removes the stream at once. The waiting open still succeeds, on a
stream that no longer exists. Whether ksmbd should refuse such an open
is the same question for files and for streams. It is not part of this
fix.

2. The permission check of a delete-on-close open comes after the
   oplock break

This is true, and it comes from this patch. It is the finding that v4
fixes. In v4 the check runs before the share mode check. An open that
is refused then breaks no oplock. An open that fails both checks gets
STATUS_ACCESS_DENIED.

3. Another handle can clear the mark

This is true. It is new with this patch, and it is intended.
FileDispositionInformation can set the mark or clear it. Both need a
handle with DELETE access. MS-FSA lets every such handle clear the mark
of the stream. ksmbd does the same for a file.

Setting the mark asks for the stream to be deleted at its last close.
Deleting the stream needs write permission on the file. So a request
to set the mark fails when the user may not write the file. Clearing
the mark cancels that request. The stream stays, so there is nothing
more to check.

4. The per-handle flag can differ from the shared mark

That is true. The flag now decides only the name check at durable
reconnect. The patch does not change where the flag is set or cleared.
So that check gives the same result as without the patch. The removal
of the stream uses only the shared mark. So does DeletePending in the
query replies.

Thanks,
Ian
