Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810691;
	b=RidwFWkZG9Ucx9L95Xc4835QCELU87g5aQgOREWY0VWEgH9NtQ/+6SAs6z1LBVe3lznU
	 iZK//oMTKnAGXcqXpxpMajRQ2zHbLYQ0qgg1HMzL+IHLk96VroyBeRXVD1sCWujvYckYU
	 GotzXpDwjI1O5qiLlanS/S5moVWTwdAkGZ/iVykzAf4t4iJSHZpctc5le7oXAXw/ycNXR
	 M1wP/Y2k2eOVW1ENk3/TaWILz4g0otBUNw/Cwbe/yfX6ySNB4nYkiLoSnJCqNaVyrNd0i
	 z5t5bfDqXWlrE+K18186TRHH9+PeN5SObMw24eBTE7fcvg6Psa6gTBy1x2wmph5gPKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810691;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=rQeY1sXbjMXV65ii8tdaoSjGS0Tur0sZOcU/5AkHogLiQ1hwimA1e3RhGSEvOcQTZD+A
	 AixhWpoOojfGH/OTB53zLglEwwC9b5r+zCrspBQpNLvXPpvrhe/dyqp/C3NeOC0q6dEem
	 5kxlM2Jcxc0tROfggf8ZAJEwwEt0AWXGmi/EtCKwkyKFE8UEfB4Re/xSQyyWTsRPt/iyL
	 4TY47swjwjO4+z7MMzAB2mLHCXSs2XwFwzRQeWuGQyVmywDP0pA0wNYrbw819kRfJng1l
	 o8VcN9DKCuad8Pfk7pHf2pCkDcEwWtSdIJXS0jC92BAsdsMH/fhV0ehoE+3sf+OVmBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=LPvRckIw;
	arc=none smtp.remote-ip=54.240.8.242
Received: from a8-242.smtp-out.amazonses.com (a8-242.smtp-out.amazonses.com [54.240.8.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AE5606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 10:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8AE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=LPvRckIw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810689;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=LPvRckIwg7rl892jOpRMz2jnAOZVK0MYEUgNevs2loUdSTUN19q6Wax6D3Mn0SG3
	oln7DIMW8w8Y2KjHJIdi+DibExk7uk4bJcZ58eBcVx62LUbxDBPVsOaindbdxx8A8cO
	xZtrztqcrlSCCNI2Pnb6q8RYrTsUy3btPvsgSHI0=
From: Customer Billing <support@mslogicmx.net>
To: linux-cifs@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8C?=
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a434cb1-b34c7e80-2003-49c6-8ae0-002bbe52427e-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:04:49 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.242

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8C
