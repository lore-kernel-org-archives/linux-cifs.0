Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402605;
	b=b1m0tSZseCyMy3NSoJwFW5qbaBGf+wLQqFcjOyiRkH8IQx2xEy/d+2Fg39V4M26cJxUB
	 yWu8h32J4H9BDm9T1MQepH+X8P5z4PNPD5S1X8swXkKZo+odAV3tUE+DmrHfxSzZ93Pbe
	 H4eAksRIeieZQ7hbKwKtsipG4LHf0emngeXgjc/x5Cfyqqzfh08CMbI5x0RPb3Wj2/w/p
	 3HWhNHh1Z0bj4bP9lAPY8h6QzbRm0lEaK8fMCFtgVWyIMJxzqaO0R8AfMYgbqUertXybl
	 FkuuRqJ3n9wPwhjlYetH24C3JLDrxhi2xVLORbaIoEc6BjwVgVC/PzF87PBYziVdpCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402605;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ke8B0iQfxr4rE+P8EL1+96O5tbvQDq5RlTbUVEmDqVk=;
	b=gwbApYhL1x2eOMiXPkx9HtcaR8PNmGvMy1g9WNuzT9WMOzmJ7/UowAmVbVSSWdvNBezC
	 jboEAOLwqmPfzDrqdggCqIHe+RuYSJRRomfMesGVYjd9WGy4jAjgeObsQExIrFRybPKCr
	 cGH+KUqGmDoecpHvyAldtVqCKWHysd1u4M66l0Grc3aZsdwLVo2/SF6dXlW8YXdXREInW
	 +mGiv5EHQyleu1+S/tnX6xEuoc7UX/MJKMskMdwD3MJU4LWwmrF6Hdn+d00ppCFTVQpeA
	 vY3r1K7d+sx9KIkuAHHfLUONr8Qc2E1nCEbCoQTtbqzKikpN9wV2/OyP3vdy0qF3hDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBVB+Zne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5F1606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 06:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBVB+Zne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E238C1F00936;
	Wed, 16 Dec 2026 06:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402605;
	bh=Ke8B0iQfxr4rE+P8EL1+96O5tbvQDq5RlTbUVEmDqVk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gBVB+ZneEGYPRjA22X93vVkd0sWRfrO4Xwoyjbgpat764vLPbkzB2fQU8VWIyxwB7
	 dDEcbgsF8iVq4ucT/YHENRY+W0zgC2ao/JzNhrxfHo5AOpMJAqwFcloap+oYGiWJoE
	 Xl0WAczvSvTQlQB8zUiKbx75POGYYOvzqjf+4AYgCCqNJagc+av1WeYWRh4MG1w7yw
	 5K6H5pscxfeiAXLF52WRXEE7utT8TgJ3UlL+3R2aw9IM3DeaL8NqGL8gcFZU68CjgY
	 mBLpT956GoQ1kMynRGYsGrippGYME50axEsP72vPm1yfSryVe7VkRVQ84JhFDKnt7h
	 lQPZBRE5zIdVw==
Message-ID: <sashiko-outbox-272312@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] smb: client: fix lost mmap writes on close and
 stale splice reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Graham" <petegeeg@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216061041.be6eb077c79257af@gmail.com>
References: <20261216061041.be6eb077c79257af@gmail.com>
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
Date: Wed, 16 Dec 2026 06:30:04 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("smb: client: flush dirty pages on writable handle re..."): 4
  potential issues (2 High, 2 Medium)
- Patch 3 ("smb: client: check read caching and mandatory locks..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216061041.be6e=
b077c79257af@gmail.com
