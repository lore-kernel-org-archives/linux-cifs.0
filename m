Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893191;
	b=LqdJ4wAKmtzHjwXU7ncbVtWSkGXUv45QXQn2SP1kJMivkQJgGQ2eO17IMXwkiwrcqUgJ
	 zcTsAJuNdGCqfGAh1HBGerfHhyAfzMenSDe9S43rI7XKrLKoz9cT6rNxfBmqPeI/CaPWc
	 M8gL/D/ucQnLXegquO15I4YZZ4IHmYpIGtK4msbUE4tKx831BD47lLImdpQ5wbLqhmAI5
	 BOdvt8YcJzxJTodBQDvOqIJDfFIYSLcgi8ZIu4v2YZ09vivii2SnP1APkOX404/A08ZFi
	 8fZ7Bk2DavfaG7f4LObAR22AU6ENkvXgYBLxTZDmghRsR0+cfo+pezvNiSNYtLPuL1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893191;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rWy1iItrTryL3sCC8P2k3heQj6XfNftMbTSXVMUYJ90=;
	b=xZiI9vAFHiJ/h9Qxnb2FN0diqiqyaZFKWNri0nty9koz3gGf5UeUNvFmxZmC6fTkP6D7
	 4tHoiHyVdgDM+RgQA+sQCaP1++8gk58lxcRzxm3BQk6gIcRGM4DX74lO6y4E1dbne3+FX
	 LNZgNJQrwFFjOymhc89E0v2Evbr9d4ocI07GHJ4qJsUax7E/1XOzkGbL29zjN+AaarJFX
	 VQBDUzAjBaxjMnylT3xDtvS/hYzj7FB6CFv6NvyCgokGziHPajLtAwWb4DVW40PQ7zTl4
	 jOqF5hKR9igjOMPL4gsBuLvk3MmVF3xIxTBtt3pcd+Vnsnsf9nvS3q0PUcYlzXSNh4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R/+qVjrG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA50F606A32E
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/+qVjrG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 405A21F00936;
	Thu, 10 Dec 2026 08:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893191;
	bh=rWy1iItrTryL3sCC8P2k3heQj6XfNftMbTSXVMUYJ90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R/+qVjrGN2ncwruDzwLdPEFJfykZ0Vv7Rk7OvWszYR88xmX0fdKRIQuMrBPkY7/xh
	 YKpK+Olui3FQIFRjufLt+o1s979/sGBJoOMYs7uC0SR3d57TA0ymrrczooR9bIIfJ5
	 5SXU68D1EHfhnsbbwdJgukd42RDta8mPw2dRoUxcCBRDbsmRmZM2aNnX+wuHxm0FZM
	 74vXy4iMYP2fg6OfF6VFe7neTKgZZXzlKZWuvoplG7CN50UFwWmJI6iUohg3NfPROv
	 4XSjVtgHYsH3Mu1kCOdgNogrpVz5FJ50tqb9RQ+YZ/XyiRMAdeH0Tl5hD6aBr7oiUg
	 gxVOpi4O/fvdw==
Message-ID: <sashiko-outbox-260606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/7] ksmbd: enforce mandatory signing and encryption
 on requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <cover.1796889999.git.research@rootsys.at>
References: <cover.1796889999.git.research@rootsys.at>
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
Date: Thu, 10 Dec 2026 08:59:50 +0000

Sashiko has finished reviewing this 7-patch series:

- Patch 6: no issues found.
- Patch 1 ("ksmbd: keep negotiated capabilities per connection"): 1
  potential issue (1 High)
- Patch 2 ("ksmbd: check the session state with acquire semantics"): 2
  potential issues (1 High, 1 Low)
- Patch 3 ("ksmbd: treat a request as encrypted only for the ses..."): 1
  potential issue (1 Medium)
- Patch 4 ("ksmbd: require signing on sessions that negotiated e..."): 4
  potential issues (2 High, 2 Medium)
- Patch 5 ("ksmbd: refuse a binding request without a SessionId"): 1
  potential issue (1 High)
- Patch 7 ("ksmbd: reject plaintext requests on sessions that mu..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1-5 and
7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796889999.gi=
t.research@rootsys.at
