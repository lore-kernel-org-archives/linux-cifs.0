Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974867;
	b=SE55Q839muYvxzgju/nHZFwI/Yvbob+5Pia3R0FfXQoaoiUSYqLUdJ7ZO961M0DZIIpU
	 rSmMaPNeKLggd3td130NmMs/wJqvMoI5S6wMBFNYwk1qaHAAEgDr3E5IYXboTQ8ISKuNZ
	 FNGKFckJCZddfJFTPNKz0SAKOsvAD0/4lf5wSraghyhzzvkrpOidOaKwbm+BbwpBmk8HG
	 2c/7ppkhcBaVlzU1NNz3yXhTa3tn2YYJidq/VjvGrZjEAMjwllADYwg4gn3rn7uq65rKK
	 WHNo1W9LqqU1yLSgA4Iv9HKB0k6zPw31MYIJ+s4A4D9NccLzg8VgvWpz3A8RxvqPL0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974867;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F40zqkWLM/yzQAopda/tg94y8R2y1uObs98Az427x10=;
	b=HXtl00Ii/FxA7a+dKh2Q0hSKN/xGMkPqarwIPZ742/GqgP+Qlhq1HAqCqdCZlI+Ivb+i
	 6HM5SeBHl6Q9xUC/Vh0VlLIGFAR9XsK7bto0+s1yak6dv3bzEJJCy+FTYlNJTsm6YcWXB
	 oeQdb2jlapN+opiFuxqX7mI1PIm00hUZvo0IDlaX7zFXzYZl1hxt7KVuzgxhAj343yqVo
	 lb+fm+S745VrqYEwddlWNwfaRT/gmSCvD5Lv8bY6w1QrqlhfIoe+OT1SmcycTVs9sRvsR
	 /O2Dfhvepf3CCSuRrQICAh2pRJsj3OSkiw0VHqP6CGCA3qwb6CELfErJeOye4xd+Rtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYTPCdqc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24272606A32F
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYTPCdqc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E16281F0092B;
	Fri, 11 Dec 2026 07:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796974867;
	bh=F40zqkWLM/yzQAopda/tg94y8R2y1uObs98Az427x10=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eYTPCdqcLmK3e1ASgtByMDap6sKad3WUSMyewX6oci/ubKJHRaKZW/XtRFJLmM0KR
	 ghjS0xfStb7hdeCnF/rlYZf7NjzwuKGu6DrFDvhwKLu1VyAFpPwo3eD2eOP21eD/LC
	 p8wyEf1yOpPcOS/C1uG+8k7/qvCwdr9d4aevu/ywukpEb7NRzJAHoubDSS7d1rOzvb
	 tdLkaEG+rQS5NuWwRZs3ntnmRw+3Z8n2GolGajQ9RRAG4nMXa4XlyxeO95GA1V+yHN
	 CIPuzgUhB2+bOsO54GUz9W6jvtVWZvwNCJU3//bWcZp1sF6rAXMl8mPWHOqmAnk2ik
	 EcRhkdbHXa6EA==
Message-ID: <sashiko-outbox-262806@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/7] ksmbd: enforce mandatory signing and encryption
 on requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <cover.1796893705.git.research@rootsys.at>
References: <cover.1796893705.git.research@rootsys.at>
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
Date: Fri, 11 Dec 2026 07:41:06 +0000

Sashiko has finished reviewing this 7-patch series:

- Patch 7: no issues found.
- Patch 1 ("ksmbd: keep negotiated capabilities per connection"): 1
  potential issue (1 High)
- Patch 2 ("ksmbd: check the session state with acquire semantics"): 2
  potential issues (1 High, 1 Low)
- Patch 3 ("ksmbd: treat a request as encrypted only for the ses..."): 1
  potential issue (1 Low)
- Patch 4 ("ksmbd: require signing on sessions that negotiated e..."): 3
  potential issues (1 High, 1 Medium, 1 Low)
- Patch 5 ("ksmbd: refuse a binding request without a SessionId"): 1
  potential issue (1 High)
- Patch 6 ("ksmbd: refuse session setup without encryption when..."): 2
  potential issues (2 High)

Detailed reviews have been sent as separate replies to patches 1-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796893705.gi=
t.research@rootsys.at
