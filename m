Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979406;
	b=aWuGA+9uOrlTp9ITBdFMTjiJMY18/utn4TwqGgrcUYaOic27vuxH04Tv8V2JlxCPYzsx
	 2NA3jo8+aKQBC7QxjBaPpLXaswwN33fMQI0REtElEHpf2bFDkgQ/mDnLuEUk52qNDNEgF
	 HSTzNbjoEdmcR/PJNo2kYU+JliglBlWYWagNeLBM6wi59tguQ+hOSyix5SKOM89hPC3+w
	 mmszNtQuwWKZzb6yAxcSqIghxproS/kV14U/lQG6k50AJrnGhkvW89U2XPh7MJGEBaZu1
	 4a73rTYQz0D3eKGXFG7Vd8QfeDS5Tk4UaQvjllJ2HypbhKHM6Nofue1crfNJcSt9x0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979406;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UVpHdERbvBOFher2fTkM0f25Z+3NzQG6MXAH9HfZ6P8=;
	b=XpreHvFU6TS+5OH/4L9h3kXPzwv97g0XoNw7rkDHvD1H9stCybhnBzLoInWYrQBR7Xo9
	 qVFg5LjoodcRV59mD1UqYZTjL284sP4ZPeUB2I6x11NCxJxRNeouN1i35tyETuKJtZBhu
	 Tfprxfb4FUqrjdFbWXWw42cqkOGOPOuRfUKILHzwXRHrYuvloW5OTvxXLRFhRzyhRVL0j
	 kKHrEPv5KHOk87qEa//n8wm+b1BBa7WsddgOy5QFvK/L2OYw+ZZQaGDJObokdvpRQoro+
	 FoSkorABxGo4Wrs0x6srxRGu5OUkZi1ASvhDIjdVlT+Cp5YzWo9RjTfyHwHU9TxV0ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPNP41YU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F319B606A32D
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPNP41YU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79AFC1F0092B;
	Fri, 11 Dec 2026 08:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979405;
	bh=UVpHdERbvBOFher2fTkM0f25Z+3NzQG6MXAH9HfZ6P8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BPNP41YUZbGnRPx5mNgu3cfNzUQZ8HXetiCcZIGCsFu2sWGGqsX/xnGqRQYgg8zeQ
	 KviYIeY9OIfC/aSh/YJS/h0GSA/raOqZ83wsrgbjKLG5XesPDaxMf6rrg1ZP4/r9w6
	 tuezcoi9OOl4uLWP5jUjqeu5B5oX0fFHVQuA0x/NXn+4FlwzplnaQr/niSWhGLl0fG
	 5qmxc/Drzjopa8pCaX45PWkAtj5M8FMr1RBzMDqzA1PDTa6H5bHrYFS2bPvyieKdZ/
	 bC6kGnjw5euldw5ppcGxxHVNqIyx28CxbirKKaxaMq6y4Z9FcnnQoJ2Y1Y0n6vMrCr
	 Y9lgNSq+Mm+9Q==
Message-ID: <sashiko-outbox-262932@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 0/7] ksmbd: enforce mandatory signing and encryption
 on requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <cover.1796976892.git.research@rootsys.at>
References: <cover.1796976892.git.research@rootsys.at>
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
Date: Fri, 11 Dec 2026 08:56:45 +0000

Sashiko has finished reviewing this 7-patch series:

- Patch 7: no issues found.
- Patch 1 ("ksmbd: keep negotiated capabilities per connection"): 1
  potential issue (1 High)
- Patch 2 ("ksmbd: check the session state with acquire semantics"): 2
  potential issues (1 High, 1 Low)
- Patch 3 ("ksmbd: treat a request as encrypted only for the ses..."): 2
  potential issues (2 Medium)
- Patch 4 ("ksmbd: require signing on sessions that negotiated e..."): 2
  potential issues (1 High, 1 Low)
- Patch 5 ("ksmbd: refuse a binding request without a SessionId"): 1
  potential issue (1 High)
- Patch 6 ("ksmbd: refuse session setup without encryption when..."): 1
  potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 1-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796976892.gi=
t.research@rootsys.at
