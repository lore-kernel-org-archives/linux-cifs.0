Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003948;
	b=Iyfu89SceuAhlcZTmz67iecdbA1wBmQgEwqgX+ghvtFV89PWlFYVtfMSiqpOEWulVBbS
	 67gYEiU6YYMeuNmDTc5nR5lHokTr4C9mAc+puTvkanVPPeqSOaRbRWbTOPflFs6CxOlKq
	 TvcBxoKYLKvw2l/OUR7KEtvSLtB19KOaKMcZJ7nYcYLTwPmlE4YY3ZuPnaSIqQCBtTn0Q
	 A9JdtCfamwfP95rHgOQeUmrPfqHRjg+EqKJ+cXrBb0jgflTAEmx5maX57TXj5p5eJDBKQ
	 ZjZ69KCSR+YScI8/8u76IVODojaO1Pm27cfEabdCX+I8lkU725FMlvpUwNgBIEONgqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003948;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CIZTnCc/X3vagwFmokoFVa74rsRcvnzzsgzuVvHWe8o=;
	b=Ec0dPvmaBLTZNgTJdyz1EglujpjVV5EQoO/4IK9JVwnuv3bYQZlIMedZVYPFvBK0KR73
	 3H+lBy/Df3Jer5j5cUxkQwdtl52WeW+imI+dLIpx5xVB9hH2zfTPaBm6Dov43C1/NmwkB
	 G5eIW7NXewwj8yX1SF20L1y3cMA6UwjlDc8sb/UBWV8lARmQsMGxfz5hjT05ROPButedJ
	 e1IVca94VBJnf+cGqiznUchxPYKnif7fA626W45PX/fQXJgxoo8HQa9Dn5VazFz9z+rPc
	 4WbE7g5j5qtgP1eKMyazcRzeMXbPmngwnWuGY4FoMTlyzfQLUO3ovkUlkTrcjgaM4HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXaXQXLN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021B2606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 05:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YXaXQXLN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CDB01F000D9;
	Wed, 23 Dec 2026 05:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798003947;
	bh=CIZTnCc/X3vagwFmokoFVa74rsRcvnzzsgzuVvHWe8o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YXaXQXLN8GKRQMBV1cENZpRDYCbPq0HwoGkmVTvwCgOgC08/GYSmEspdia4+FMuH1
	 Pt/j1chrbBVCB2nc6OVAXlqFzDyt8bohwZn3QW4ULinQlWPqAZVqCZ+OrwZ89EY1XA
	 MRbXozs6DApXMoUgAVh/Xp18SzaKaQOFJMAodjNghsxFRh12z9xJfh03OfpbK8xjvv
	 gvZN+nNGPY55xjqWkDHPRA6nrGsUfqbK8nfG8Lo3l2sBlMxgMPtMsfn18al/3Bcwcz
	 098UPTe52yH1FBRVT6GkHon7LSuDNWbfDYyXnLX17oZKoy8c4VzlRVfFiwEJoHvNzI
	 UeLRQw1A8kRlA==
Message-ID: <sashiko-outbox-285581@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222160137.540-1-fleyah33x@gmail.com>
References: <20261222160137.540-1-fleyah33x@gmail.com>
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
Date: Wed, 23 Dec 2026 05:32:27 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: count group ACEs in DACL order for MAXIMUM_AL..."): 2
  potential issues (1 High, 1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222160137.540-=
1-fleyah33x@gmail.com
