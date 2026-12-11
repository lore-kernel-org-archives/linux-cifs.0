Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005827;
	b=t+qBRqrUoe9F7YhcqTaHA99F2F8MHODN0KgLYgf0Yi9veEPuTOM2n5GtWsadxbEQj7WJ
	 gyETagMose8EIckcBrLbQ7pOnKFYBbrTFfLlV+pmJfKQ8Lm/lwvNGcY2HT9bv/b/0KCRe
	 /YEh6CWNmLusblv/tJpralmrWuVkByuCgmHPjNyk8rDm9ClXepWc9A/p69KXxoGwHuXi7
	 VJqtVefrMAB4iO48fy1xnbm3QetgiclHxHiRKEr7VfB9YvWLvApc3IVKt/ni5hOQ4ThEx
	 Ng4LEgkPvaJGj6HSOYmEmmbUh/H0JjUVh+qijwtkkUyWXgAfTIeU0EfAtNTdr2gQhLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005827;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=s6/TS7QQ8qh8PQQEIQwhlikgoBspdVdL3TAt7DqmrRc=;
	b=Vof8LwvNjdc6HqnS6rI9ab//42vuwyQKs+G2Rp+dRO+LBcXW4fCR8mYcyC1KZEvxsz0g
	 5jGVhRzvUb8Aen4eMkM3PXOVLzPkf8aeXuRDk7VBZt7K76g+/gy5FNW+0v9F4T7EtG3z0
	 b+74rNg5d7nEjDTYBQjiQAuUN7UUYL0GKd1kOC18XPioSZqDSCkk35C2tMiy1UlzcV6g6
	 Ya/k/CdQZsrf9eBjAVoU/dkNTCo+/gkllW/E2IuThpMcpd6DJPjCwN23TZrt67CJSZRDd
	 nbev33DpmguLEn14pzMhB1BIRWKHweLmBC33IElPFZfFW20RkJT6BfGKRtPVVngbZBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=nBKJDwIT;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hh0VGJlX;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25768606A31D
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 16:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25768606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=nBKJDwIT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hh0VGJlX
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 48A1AEC03EB
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 11:17:05 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 11:17:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797005825; x=
	1797092225; bh=s6/TS7QQ8qh8PQQEIQwhlikgoBspdVdL3TAt7DqmrRc=; b=n
	BKJDwIT1PQlp6fqG1ofaRZpKPEMMCRsQAj+ng1j2pScsxD5aDCWceML2Y0YxwW+y
	tCWWOd6TT1PvxGm+wq32GDORqtEgBTL5vIze2gYUE3ypyCCKG4I8SgqZy+5SRqik
	knOAWybH8VxVwzB0Y9D0fHYNejLmsv9mlKUlOyWKt9ytuZBcb3f095+8x3MojvgC
	d86NSG3NlQvKaZzegXT3YileBa16f/UY4Dc5zVNHQkZi39vJvbMHLKMDWzsEC6rC
	tzxsav8UNzSYVvvbn3lKGT7lhmA28iyC9o22UuYQHb5a5q+IXx8dNsRG5FCoR9Kv
	Ge6PO4dm7ukirCpBB9OEg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797005825; x=1797092225; bh=s
	6/TS7QQ8qh8PQQEIQwhlikgoBspdVdL3TAt7DqmrRc=; b=hh0VGJlXaO1B6AQqE
	uXLLE8GHZv6ZRji3PubZ4u+NZIMCPwXG/i3EcWAKQO+h5VwOPd6Y/wMEkaeIFHdN
	Binth2hJhpabMVQWfMtWulT7DX7PyxgtAzBlfB6iPXUfoL1DHxvq0SZ5/I/LP4w4
	8aqJ9vGs76QH3x7Z0FTbn712PYNUz9zAC+gFqr6ueDvUuhjVitGu9HA8ZMNO8NUQ
	iqineo94jXjiamSp0sECmnc0+eAv2L1GbHMlTSQKKRwnvKRqHQs7U1HDyh3ytiHS
	t70M4ZpEoxA4yENzandXsNSQLRP0DdAQtRvsZ3TkQ5g+sricDl0onr6nPZVDJkl6
	y5oWA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797005825; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:I7j0yLgmet8vZAMEhXLS3wSJ7F5grIzTtwG8G7wuYpqhlTT
	pWCb98OodHodLo2uw1BJ9oPMhSq7iunaUn33YTnE4KkQulXIye6IJ2Oavph0iaWo
	WmD7h94gtUnmYAshYuWEowzLasHCJNHhTxmisunErgCZxNUDmGZ3/0UNo/vVJryK
	/higJjJUfwBd4y3ZdDJ+7E/6b3WlT95B9vuSnwAMqp/DQI+ohJlJR2wOSpttU1IC
	RSEdVH8Jm8VL6QkFPksb1NtXt/9GaPpkerYqf67UYWb5mO7sSEe6TYciU9cMtcqQ
	wjyIUBCwNmljQc8KRS8IBcNVOvx/PyY+fgb5h0A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:58sqy6NnnZNtkpuK8jueCrH656K2XpxV8rRF+2mnkdk=:s6/TS7QQ8qh8PQQEIQwhlikgoBspdVdL3TAt7DqmrRc=;
X-ME-Sender: <xms:ACIca3ST5E5KrhpzH7k_djkw3oAW0XTgW_EsClddCsjUoGIw_fns_Q>
    <xme:ACIca70BMqveiMKMCEEoEh82eEtf60alUiMzk-hOsxJtmMg4oMhZDxMTr0FyHXfxW
    3noxWS8ctKwVyhYihzbtLu6k05mF8fMBZEod336--BUIl_GBdy7tIig>
X-ME-Received: <xmr:ACIca3djNK4Mx8MKqpJx4jiybzu94RXhX31lOUMSZJ0V-dlVietFA4Zb52BrF0pe>
X-ME-Proxy-Cause: dmFkZTE0ZVpgCTjbtDaqVT7LJjewFD5s4v1cQxoz41cyaKhj4bmODj5Xhn9PK21tVgv9aq
    Re1OXCEVZhABAPhtDwCOrHtAu0bsoxjpHkuJ5Dvlj+ldpJ6ElHpNunrRqv8vD/LBfKzvl+
    9ziT4WmMl2z5lcoSLdD3ttAk+o0tnHZj+jlwP8tpxB7LjeIYvqso+eGt3NP/sr6D5Kwxfp
    VsSP16PRrMSPkDPYf3ZPG1oD3hHORHxlSutQBcZB49WJKHNzGve0t6wL+5Te6D2KYg2n18
    afOo+UWMxyu9zwAdPFZjl6Uw2Mv56RLwygJ1lTWnD4VAf05wfu0Ego2C3mNsLXeu9VQPtW
    YwqFyWHGa/wbePbJvNyA28TL4IfYij3bLauj2RJZB/sLA80J0U/hg7Or5+c/ZPVGmEn/lz
    MqIJwqk5RgRGRdNHirPNpWKnIuB79RdGrNzjN/dRpxyPLX30CNkZaLdGa2NkZlqg90l1QW
    OiW3XCKxhIMI5JUp9ajMuULxOGQESnbCg397TspDkuwlFG5urQyYtsu4KHW3OTOCuxqc2J
    j1vY3yqeOJWHWZE4z5c8eKFmI+Q3zloYGCDOPArNuY9nGCI4r+oj7vhOIoax19+Dp5xahb
    y29KaT/OaMO313QlxHrLPd9QHMTNu0SxER3Raz8tmQfQtIwbtrWh4FBdJr1g
X-ME-Proxy: <xmx:ACIcazO7YfqPX5WLyQruddUcrz-uSEc_B9Xgoyx7ZUB1YD5XMIOL9A>
    <xmx:ACIca7XvkMpavOYaAKeP_2AlPTXG4a2W-DPVJo02Pj4t2x-F9tBVVQ>
    <xmx:ACIca7y-YCopfmqaaeADkbIKvOI53gpzRqfWTNFBkOurI7egi0Usww>
    <xmx:ACIcay_gWF1nqO6qWwAyywJQa73RqCXMlAfaxRmx-oPDIhUKqpFtdQ>
    <xmx:ASIca4MMHlHF-jaNkT8ibBMallxTzkon9blbNY1Yyuyd7FKxsEkixAxu>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 11:17:03 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	hyc.lee@gmail.com,
	lsahlber@redhat.com,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v5] ksmbd: refuse to open an append-only file for writing without O_APPEND
Date: Fri, 11 Dec 2026 10:16:57 -0600
Message-ID: <20261211161657.3582003-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAGEkeHfdnZ1d22QJFH2gJrD3Do2EoEKMkLd8o-jDAKDx291VSQ@mail.gmail.com>
References: <20261207224833.16631-1-dennylin0707@gmail.com> <20261208171349.86769-1-icb@fastmail.org> <CAGEkeHfdnZ1d22QJFH2gJrD3Do2EoEKMkLd8o-jDAKDx291VSQ@mail.gmail.com>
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

On Wed, Dec 09, 2026 at 03:08:43AM -0800, Hungyu Lin wrote:
> Without the patch the READ fails. Without the block it returns the
> data. Should the block stay for that case?

You are right. My earlier reply missed the guest case. The block is
needed there only because a guest that asks for MAXIMUM_ALLOWED
matches the Authenticated Users ACE, which it should not. An explicit
FILE_EXECUTE open by the same guest does not match the ACE and is
refused. So I think the block can go once smb_check_perm_dacl() stops
matching guests against Authenticated Users, but not before.

Thanks,
Ian
