Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623367;
	b=EbR6/C6PLOzmJNLGC16Zi8KDMPKiZrl+lfvnzM8RdsHX06XyUIJQLWyRzIAC/OQxQqyj
	 foz20Zjmw6/THUoNxbSqnETAJkiix0MYVNDAZz+rkFcqCe07VBf68AQ2leo0HOxP6DA/r
	 Xvwz8yiF4VqDcd3FJ686q8z0jeBKl/orjnwcDTBGFtxZ94untE9Dq6mMBpCL94aN3EQ1C
	 KWAULhsKvmWKqQArNFzWywA+FEb6rV1NHVR+YlsFoHmz12Ht/XGk/KD+Zi2NN1BCbxo5h
	 M42pQJy8icXRCxtF180f0dViOE+lkyXy8EvWTW13Dl3g27ecthL0v8FJERJwySSWndA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oqjmPnE7kO2yW8aqnLusbjlOddVIOU/T6uQTfCdN9Yg=;
	b=JAvtt4TdyZHx2h9OUsxrTqVkO9Uw0JSNYf8Ec5rRFZsg4sBrjlYQwTCuO7+bXwHPRi55
	 N2ixhMF0CU2LZR/MCnIKUcMBG0TrUUnoLR12D/vOmg87U3xz31zZYDr6yX3Kt95srmgdO
	 cGRfydsB671DLiZJgkJMcNQUNsLPztL/P81CxLEJDE8CT6dCV3rWg5drGuDI9KRwn0UM7
	 eQyYDJ8RnmG/l9z0rq2pED7dYHuMFhFkLkmmz+Ls/vkD1xLwJA0cJU8WwEoA0ZcV571S4
	 sVerciodaCsrgwj42Vu1hUaA5Z05AVeyVzE6YqkF5cI0tCS3Q1UaEg4YqoEODQQPhbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUZF0ueq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAF2606A682
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 09:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUZF0ueq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E89C21F000DA;
	Wed, 30 Dec 2026 09:36:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798623367;
	bh=oqjmPnE7kO2yW8aqnLusbjlOddVIOU/T6uQTfCdN9Yg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oUZF0uequ64OJAvySk51faA5vORyg0blsuastBKEs0FoU1pk5mM29ToDL6oGWdZhs
	 tHyyVdH7qJeLDmhCPoTE9r2B+yp7IAMmlz7fG7b5aH1MqxQaVg76FzQje9jT4EDOI6
	 EhVucFc04noMBGt7Jl8zcICeiqaj4JaQ5tAo7N6YFLFWQNGhU3MU2Dcxafh7OOQg4f
	 yA40Xn1RkMm3g+GhFIwce7U8hhy1xDtyXyS1LKkmSMUdReOl+I558vqf+uVYTwaADS
	 F5+0JK53ukO67ALSM0VmlYwpFO0I3FGpCoC9U0elQZQG6C7gJ5Df3dmvqcpFNwx2ft
	 wCuJirwPbNFZw==
Message-ID: <sashiko-outbox-292621@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/4] ksmbd: enforce SMB3 session protection policy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230091438.302297-1-nanx95726@gmail.com>
References: <20261230091438.302297-1-nanx95726@gmail.com>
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
Date: Wed, 30 Dec 2026 09:36:06 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: enforce mandatory encryption and keep require..."):
  11 potential issues (1 Critical, 2 High, 6 Medium, 2 Low)
- Patch 3 ("ksmbd: do not derive encryption keys for guest sessions"): 5
  potential issues (1 Critical, 1 High, 2 Medium, 1 Low)
- Patch 4 ("ksmbd: use the full session key for AES-256 encrypti..."): 3
  potential issues (1 High, 2 Low)

Detailed reviews have been sent as separate replies to patches 1, 3, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230091438.3022=
97-1-nanx95726@gmail.com
