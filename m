Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122582;
	b=by/jv39N+WoXV94rZHWn76+hzEgmA1V2jGTAluG6/Bohb2WPQ+WZtyHjrFvWEXLPnH+s
	 hwRwljFNs4O5x3aVs5ct0UfXLLALa+Ze579AXyUWK/n4HMFs/OUdSeFJ+9m30B/CZWPIX
	 j9mb8iIjltiV723lE7y9zZqcPpzkPG7CvQ5WYZ78+VHxqaBap93SLO+VEyJnojymiCo01
	 iFHGlTVQF5lo3PH6gFJKBII/vsM3Qy5Z0c5/5uDAPc8sk4+TnNnCTpL7MTmKiFLBPUnSn
	 pFp3KrohqoGEhuGUACwNGoyChGySiJi4NafFIQeRyPUKYuLgBCb0/tQCR/JYtn6FMeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122582;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jSFvRm4/FA6oT1CS2CQ9BjsPZFbM+mc15o/H6na0BH0=;
	b=J3+taAVNQa3qOjRp40Htj07wIwBl3cEKzT7u9CZHTvn8L9PS+eA8V8c70HXEGnr79F/m
	 I+Q7UQJXPMasiDVjXMHUBJtHMzfEGKqY1q4rmH6Te5mLkezjS9Hf6MqfKTK1a2N/MOB88
	 bBdHMDK20mWJkinclJbJkK4YN/e2NY5Ay6QYSYQDmdHv9yW/TVXvon9IvT0UKf4Cdjg5l
	 xkron62ofcO1ZLlVgUx54JrRfRAoxbS8+8xDZoJCiyiieWNBA2w3DBgDKgvtKSfIUngy+
	 IsmmJBNNOtuyZnzYYayeFuH64bhxLS4yaO1BRa1WFLowUnJnr5GWtOllzCNBJA+8HAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqGz5uHL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E29606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 14:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqGz5uHL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EB5C1F000D9;
	Thu, 24 Dec 2026 14:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798122582;
	bh=jSFvRm4/FA6oT1CS2CQ9BjsPZFbM+mc15o/H6na0BH0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AqGz5uHLZoeEUyyO/JgEUbBlo/+qMqeDicgyv1Nn1ISGJcES1y/BDblJ6vRDdrUGW
	 WgYEwQ8ZZ8ctD/dbqAM3+ssiNV4imneQfXZyeIz/jZCPOQbln+kBPn9VZGU1pivdsF
	 0zlv47cvwnIJ+1rUU55VlV4wKbilJLemG6M/YuKxSn1SFUp1GONPr7A3OSdPhMQQu3
	 IAl2eajZyofyLCBBrVoVUvVlzUKMQy8bJbo7RLlk/DVGXLLDivIg6tbAxv0xpck12C
	 YxNGKZpldsWIkJsyXjgiQjTcj7nFKXVtaFGvSsLG2px4ykeI7f0i8j4/nWzcde8B2f
	 dOzyJhxQgFvnA==
Message-ID: <sashiko-outbox-287427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] smb: client: do not pass uninitialized value to
 free_rsp_buf()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Antipov" <dmantipov@yandex.ru>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224141637.434261-1-dmantipov@yandex.ru>
References: <20261224141637.434261-1-dmantipov@yandex.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 14:29:41 +0000

> In SMB2_negotiate(), 'rsp' may point inside an uninitialized
> 'rsp_iov' where 'iov_base' member may or may not be initialized
> in case of cifs_send_recv() failure. To ensure that free_rsp_buf()
> always receives either NULL or valid pointer assigned by the former,
> initialize 'rsp_iov' with the convenient '{ NULL, 0 }'.
>=20
> Reported-by: syzbot+ee68e8ce9c27df02a299@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dee68e8ce9c27df02a299
> Fixes: da502f7df03d ("CIFS: Make SendReceive2() takes resp iov")
> Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224141637.4342=
61-1-dmantipov@yandex.ru?part=3D1
