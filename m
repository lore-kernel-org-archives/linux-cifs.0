Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939217;
	b=bKCK4i6KPPcgSe+7ZMd/kg41f85US5V6ZHNX6LQgBM9dMdeyfcmCYxqmwXPIrSuCamLd
	 8oiAY9nCyNVDeOSKCSM5TqVDFMIOds/gUucY1jTXPVOUrt/Rs/6yT1/pOWtSSw3s+ap7d
	 mk4D8Ow+N3Tqekdvm3uZrdz0pKNUFgpGGK65Y3db7zeS66PmfFGhaCbCUqbbwsxqZ6YTV
	 izaNWLfkv+qTydIGG6pxCcCgEoFw7ZjM5UpQy11qoK8hRBCQUn/K/HzGQlEJV9BmIgZoB
	 lIiPZVpR1OdrHdETL3J48leSN7xrDKLTTC+DtEA5a8gb34OSEwUyfUXFPFJ+uGcC8sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939217;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wNTZd1AydS0CYGR5AZVD4iXB7ZhHzZpMAyUvsWnTEHE=;
	b=SX3KdSWFzyXv7zRMPbbb7CcQQO3NnYma0PjXojDogIKM9sCQsnrzn7T3xFmTiQbdA08r
	 2O0l5pLh4xXG1/qAzoA4Vc/P0kXOM/qc+t0Crb2fY/6wHHHLnPtEBdQXFSmZ/LD+24Sdb
	 R/pehP9e/q1NUoNIFIjhdxDjenvJ+pFcN0KCETps496rHH2AeQVXTgEiDWD/nJ2lGv3hF
	 +zrLjs/SNaFyufiWt0eJM9wkLdR6P8Z0iScnLVEbCHzigRl/xi1YohlnGjRZFHU0MgNO6
	 Is7TpWDFP8O1SltYp6IJO6xMi0Xw/yHiZfvvVjJOYtVYK9EInTYOoYWWmLgn7F+6xNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2ikkmOC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B40D606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 11:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2ikkmOC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1104B1F000D9;
	Tue, 22 Dec 2026 11:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939217;
	bh=wNTZd1AydS0CYGR5AZVD4iXB7ZhHzZpMAyUvsWnTEHE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M2ikkmOCfetoUfGKnJvloR3zoFz3aSOKyiSTyCTjYueMk1Xb26gX3sIrEHrtymyon
	 W/k7P3pDPyNEOO4BXyDv5XERJP9WtVb5fZ02tj49Ria5Lhxkozjjt7txj7sJnvQJXp
	 JTdWzC/M6hx/hs0EGhCm2yD0fM2SvmhMWyoUIF3TZf9TvRFcPgrYZPY8YOvoNuwLRa
	 KdI3IAVdOjv1YI724ehF1YWYBD7TWrGih/n0sKr1WY+Za+kml3F/LoY1ru9BDrcFEs
	 nGmrLIO21zUTlcYnkTrGHcwp/l2u1VUtIzSy0r3QoMghW9+qtXd9Ao4R1GXZvAWaIR
	 /Rg7Vu12sRPZA==
Message-ID: <sashiko-outbox-284202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222111538.730-1-fleyah33x@gmail.com>
References: <20261222111538.730-1-fleyah33x@gmail.com>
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
Date: Tue, 22 Dec 2026 11:33:36 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: count group ACEs in DACL order for MAXIMUM_AL..."): 5
  potential issues (4 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222111538.730-=
1-fleyah33x@gmail.com
