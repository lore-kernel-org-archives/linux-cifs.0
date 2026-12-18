Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585282;
	b=xLoaNVvIc7DDTQqHLWrxZJD72F/kJVhYdyFfAk7gi/xGpT3jD+k476/5rLiDIt9L+iDP
	 4E2SSng+rBlv693tWiRCPlJ5Y1qMFnajzVP37g6I8CLMSRjNbf20tiS2F6f8AjE3fQ1bO
	 RXfOTwdKT+3FKvxOKcudGnnBrQNiD21gNxlWUwJM0v6hHs8VHm1Ued0N7wJL/zm874t4L
	 Umlzq59TpMdNASe3UAcJAjPLMEEZbbdLJkWarEhNSlcmuvtfl5a/zBx6v3dMTLsrw9sc3
	 TfHvJfOxpDxZtT+Y0Ztyrv4ahB1hFMNiIk/A+Z8BWHHbKCERYkxp9aeGLjleGMjVnDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585282;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y0pPQoOh7x9fbDZqwWaxytaIwA24zfPzW+JFf7R1ayE=;
	b=x41x0WVwfK4GnwVCQD4hq7frB5K4MS+uHBAS+vi6C8Ju5QuvLtseZM68/BtuZdnvapT3
	 HjAAaXavCi8B0/24gu/sYi3gt2NGsrz6dgq60gkHMUIe229ggwHodXJZNdcMsdZl3u0Mq
	 g0v13VLAPRzJZFmLmgQugqOZgkgDCXVm2tewLdm4pkfJECfHlCUxaPzcl+XkU2M8/dcCZ
	 lHDC8cxlY9OXMV7qYU6T+5evbN4qPUisZZ8tJH84j5pWzICRU4FiMjBoNVhyE2KVckOJI
	 rIMttC+/YmGq6cADH00TXV6xth8N1mLYCXulPxahSJlkXedmT8dLarlAHciOL3KUpLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2SGyNhx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C539606A331
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 09:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2SGyNhx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4C821F000D9;
	Fri, 18 Dec 2026 09:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585281;
	bh=y0pPQoOh7x9fbDZqwWaxytaIwA24zfPzW+JFf7R1ayE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=J2SGyNhx+27hmxMa++AODCXY6L2jTD6tFQpMesxhRwih6NNg0cex8LD0VSEAx6pFa
	 uqOYf5Uq0LoJlF0lD9UOhZPbHvN60HPKOqRRAyCFh8Ic3g9XP+HO47wx6RdCABVoxD
	 QJuVGjpBqbQD4+U4QMKKJmMPywXv4P+afUGRVrIy7xrUakii7Y5NwMENuazldc+2nx
	 NWdxOw7y7vULUTAOW8DKq0nrIWLZs75b6QpfnMiAIOlb1Ggr2sYn18fQ5LdDZtNxRY
	 7S3xmcn4RIlQ4XA1+1l+hd2XYBGltImFk0fdkSB7cpaLv5wqvVYAlMywv/8ZXIA/vG
	 hla9Y/XOEDjfQ==
Message-ID: <sashiko-outbox-277124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/3] ksmbd: use file credentials for writes and copy
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261218085542.105328-1-linkinjeon@kernel.org>
References: <20261218085542.105328-1-linkinjeon@kernel.org>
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
Date: Fri, 18 Dec 2026 09:14:41 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: use file credentials for writes and copy oper..."): 3
  potential issues (2 High, 1 Medium)
- Patch 3 ("ksmbd: support SMB2 quotas through mountd"): 5 potential
  issues (3 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218085542.1053=
28-1-linkinjeon@kernel.org
