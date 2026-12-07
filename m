Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673005;
	b=tigrZ7z/XHl1zyg1atQWYDCtUNm+bOJ71WRsYr8fghvj3czfxybhYhpfiwdOhJFiuLv3
	 wG9X0McACx9U04IogD7CSQjvBRAhNiC1TLiwylCfACTx0rKOPqxM09Fcn7lMtmbl9G85v
	 cgqZKE/dboWZp2H1GNmGSgvaLz3P7tdCnpZQfdpmh1cKTaPQTQ56Jo5qTwyfB6ETuRkso
	 AcbxlxVO7GwjSKdj9T6NpZADcuDFpC9EToHZjKA571kBmx2ATljGqhcJfx91vtGnm4oxu
	 JZ5jykmB96hD5JNgNI5kzfizE6MBsKBGSL+N2H9n3O8V+n7eDjJGERYkLwp6SxHngMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673005;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Message-ID:
	 In-Reply-To:References:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ThZ54yPczSWkoooaaen1lyS6vMnjCdhCSvPOl3gHXaE=;
	b=kYqbP4zT1ynkYMpfrPkPfCErbbyrwVSf2MAgx6N7cubaKPZi4glZJ3XkRSvE+bdBvDCe
	 urtHZ/Zb5Vko60P8fnC84pVmrHwj0tsos2kOoGi63hsj+lNIRsBemuLRetqrv8IQTRP2z
	 LiOHbCgq0E2lNGpn449WNKknz6d2mDM+MrB7xDe/gbcaeBS99eUofTWVeV8+clfiaSJta
	 2dOLpB1cZI4u7uf7yfh8n80Vrgiaxa1NQPdNJt5qyiNFYwDh1VmD4Xo2LTtprKmNmEh5R
	 485gwhj170UwMsyzxPK/Dqk6g6ATrFLn6jidfQiqoc6K0SjGLCtcNBwM31IiX5h7Ckw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aclaesson.com;
	spf=pass smtp.mailfrom=aclaesson.com;
	dkim=pass header.d=aclaesson.com header.i=@aclaesson.com header.a=rsa-sha256 header.s=protonmail2 header.b=FKrZXtCm;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C40606A335
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 19:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8C40606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aclaesson.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aclaesson.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aclaesson.com header.i=@aclaesson.com header.a=rsa-sha256 header.s=protonmail2 header.b=FKrZXtCm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aclaesson.com;
	s=protonmail2; t=1796673002; x=1796932202;
	bh=ThZ54yPczSWkoooaaen1lyS6vMnjCdhCSvPOl3gHXaE=;
	h=From:Date:Message-ID:In-Reply-To:References:To:Cc:Subject:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=FKrZXtCm0d8kiH5djjmQ+Js4zJt9AMFZBZE5o6LZWmc27/KSk2kM7A96flM1Ml9Mx
	 hGe1ITPdZodrB0QC4izBYB98rV8uigwxbmT7MVKkmrigiFvypjM5kjNtiyrXzQ8Ktp
	 vDL3bXb2smpb8CcpfSJ93PBd4AiDrwyXoxWEbaYyAKSPaVZ1CJ8wun5fPWx+XmcHTP
	 16yaPR9ojVJRw1bKOQ5palQx43QxSonT+kCcyJLf+/2n1m1uGBIgXG0pXm83fDi/c7
	 mw4Jm17hpZub+MmKSrrfoX9yTZ9yDXU45w7z8cXDBlxgroSs9yc+d3htG5+jyfZ6YG
	 xN+rr2tjkNACA==
X-Pm-Submission-Id: 4jjt3q4zn6z2ScmL
From: Andreas Claesson <andreas@aclaesson.com>
Date: Mon, 07 Dec 2026 19:49:58 +0000
Message-ID: <179667299819.849650.14310097680122964499@aclaesson.com>
In-Reply-To: <20261207190257.3215720-1-icb@fastmail.org>
References: <20261207-ksmbd-conn-state-rsp-v4-1-fc78223c05a6@aclaesson.com>
 <20261207190257.3215720-1-icb@fastmail.org>
To: Ian Bridges <icb@fastmail.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>,
 ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] ksmbd: build a response when the connection state
 stops a request
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 01:02:57PM -0600, Ian Bridges wrote:
> work->sess is NULL for a single SESSION_SETUP, so this block does not
> handle it. A signed single SESSION_SETUP gets an unsigned response, and
> an encrypted single SESSION_SETUP is answered without encryption. Is
> that intended?

Hi Ian,

You are right, and it is not intended. smb2_check_user_session()
attaches no session for a SESSION_SETUP, so a single SESSION_SETUP
skips that block: a signed one gets an unsigned response, and an
encrypted one is answered in plaintext, because the encryption step
needs work->sess. Both sentences of the commit message are wrong for
this case. Sashiko's review of v4 reports the same two cases and three
more points on credits and on how the session state is read.

Namjae, before I send a v5: every version has added cases to this
function, and the reviews still find more. A much smaller fix would be
to send no response at all when the connection state stops a request:
set work->send_no_response and return SERVER_HANDLER_ABORT. A single
request got no response before this patch either, and it needs no
signing or credit handling. The cost is that the responses to the
earlier commands of a compound are dropped as well.

Would you prefer that, or should I fix the open points in the current
approach?

Thanks,
Andreas
