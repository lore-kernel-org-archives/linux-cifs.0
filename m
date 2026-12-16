Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446907;
	b=yoYrKTHvj874Pe2K1mtk5gtFgxEebP8AtY3NU4XgBpp2cJnnV5gN1tC4J/bjDTlRs0G4
	 3Kg83aslAhtmC3MRtsawYEni7n/N8PJ1Suag1oRfPCFX5UY93jKETrFZdvq0qVM1jRPDr
	 Vo1lUb1eRaT/eHxo9+Y1H8SOACiYuiNbnzW17YK980TrZ/0T1okvArvPuiBZsxr50dqIk
	 FUBCtnKreYpenFEK9AWKJNSXtagG09FE8/dbhlNQsDLh3mPzMeKmTWduj9hcvV9+W0Y5J
	 Fz6EaoyOZRiFJmgp81D1OAjnWlaoUvIE6CTz3emQrW6Xg58oiMmV922soT9TNzZnaSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446907;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vVinyeQRoxuwrs89jsQ+B8WdDXvcvkMHHn6FSnA1dII=;
	b=i2Ke4WbEpNQwSCPLc2i6wvJ7gZML45LizXBx6awm4/i4REzlu8uNkYZCNaYOkD3oZ2lM
	 EbrdqegU6UzJnPzWbMlNfbRnpxnq7NfxxGtgSPeYXSIuilgFnmriljpcGP/Sk/pZy+k4h
	 nAaOHFBDYLTfuszTDQwlCiaFA54N55CIBd4kSajJIJv22cYpsDmcYNmueiErdPrQmgxKw
	 bWs3Hqmgt3pE5La0aR5oA8aUW+rFCnJpzscGWp8ygvFNm6jUIA5G7v91llDyOn73uLcTJ
	 Aq6cuqx6ODvfp0ucF1bDVtaqbxW2Sf/vtjLu7HplnzTPV/hkh1Ogkbt8eJ2UJj/Uqsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=af7aaqKV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43861606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 18:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=af7aaqKV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B86BD1F00936;
	Wed, 16 Dec 2026 18:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446906;
	bh=vVinyeQRoxuwrs89jsQ+B8WdDXvcvkMHHn6FSnA1dII=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=af7aaqKVZMoGS5TEyrFt72HT5UbKzclHPcoSgYVYQ2W1dYkBmsGKb/eevWg3Qp2lP
	 9zCyRaIciQKZyoPrZrH/sKKlpg2I9W+uxzACsbDG6/Q2RIcY862BS9+j01f9S+nM01
	 25wMS1RV2RIzvu/Ht+FaXJRzkFfBsOanW8litvi7p7uTFW86nL71cK1nIiBUwx+/7l
	 JjM6PVWyCGxWElHGxvnnxEmKCaxDFUOY+fmKoA21/JHRYpCrmchAGsTgwporb3j1uG
	 nE617l1XfHYqnW3hdRlrcfNHbIWD02UtT2WHGKS0XgDS4z/jXRTEJMbid9C8kjNxRZ
	 XFw/4SuBZjOiw==
Message-ID: <sashiko-outbox-273661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/2] smb: client: fix stale splice reads and dropped
 batch oplocks
Reply-To: sashiko-reviews@lists.linux.dev
To: petegeeg@gmail.com
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216174601.c6c1e20446e2757b@gmail.com>
References: <20261216174601.c6c1e20446e2757b@gmail.com>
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
Date: Wed, 16 Dec 2026 18:48:26 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216174601.c6c1=
e20446e2757b@gmail.com
