Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798205023;
	b=S2NJsn90Z3q0Hm2yVLKgZwx3rw84hqM+e84PImEtIW3hrxcP6X7+IkzTXQFkkzNn4Soa
	 aJAiF/5iB4mxTrKpdxhLsR3m6JfbA4Unx8k5cXToe61PE54J3HCbXEA5XJVHUtYcibEoz
	 AH4bkXRXeuK7ZA4OdVJ7rtHbyLKIIHFoQayKEwewGl612tBYeTQOoCKCLmfrWjW/YZi8q
	 N5RiaWGYRC3+k+31N40UG4PQ83qEd++8KeaYviq7aKGdLEmHWDoNfNs/3iP6dzqFcQgj9
	 9jPxz7ai/5+R/5wq+ARvER71aKjLgyAz5/l4fWsudiEKHNdvIXMgIrQnlgYVgzREhTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798205023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gDhENo+QEtx3zDLNgwbw4LdcqrYVGB02AkYjAxiCOvk=;
	b=o06nNvPUWykKI5RQwMpTccj6TEzv4B4YmcuSzlR3+RW9C4cTc1SxxZ2p8Jw+Sxrgu7pw
	 YHhg4eQtd6lfUozY1zOmlQtmq0xdypnvEzbpphHBMsv5DLaqEbOBRo0LRi3363+SSYqDf
	 OwNUffVp+puJIWQZhUTLBPNAYCkWYQZhJfrCO8omhFHnFzBxENOmZO8bjqxlCo/Ralqf2
	 QAUYLyHXTZc0S+sM9BfC6ecXV3EORzGPyIrObNJpGh+LqCtGkFLOSq5nwNeNeJ9JlyGMN
	 C9OsvorAjgJnWmyfTM9W/v0IGaiDCQBoHkuQKFqu3qQziKWTOKU82i3CGtInK0PranA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKLym7yb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823A9606A321
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 13:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKLym7yb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2246E1F000DB;
	Fri, 25 Dec 2026 13:23:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798205023;
	bh=gDhENo+QEtx3zDLNgwbw4LdcqrYVGB02AkYjAxiCOvk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZKLym7yb5ebDhaFqEmCyI2n3IueB5q/rP7K3Kz3rf9MFmaeaUEh1ThJqasPWs4Ahz
	 6gIbYaQn+N46lHwkTIZ+kcnXFzntXQ1RL9XLWH9NO4/MD+ylgS5fl+l4Fdwzrb9OeC
	 UN5xKZp8u2Y53ngXB8yNRkrGuKE7wEup0zNZcAgCMXI/PVhYmhF7dSuZKWeJcCVp+K
	 I6ChtNfln4Xe3JKAw4xzFQWoxIYbAbTYaB9fskWfGyVAPPfi19yxzSyEmw8Y9JRPZI
	 c8HerTCrDILaSdmqmViz+8MGPgwb8W9BOzVF34jMO5eOUmgDuDlx6jr4T856swnXSl
	 Qwttith/267Dw==
Message-ID: <sashiko-outbox-288272@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261225130417.165342-1-fleyah33x@gmail.com>
References: <20261225130417.165342-1-fleyah33x@gmail.com>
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
Date: Fri, 25 Dec 2026 13:23:42 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: count group ACEs in DACL order for MAXIMUM_AL..."): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225130417.1653=
42-1-fleyah33x@gmail.com
