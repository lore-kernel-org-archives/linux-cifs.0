Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175129;
	b=XYh0hSeZ9MYOgxMfd2MFbNL3yQMDZxbr4aVSfqdO0IWSo7MYi4OgP88SLNedqIBwoJF0
	 O8rCrTpkJ9OiKCSwy1Emj5HNhSeTenRfKfsUA43DWajBqm4ToatRGNixV5lTnoZOElWyD
	 CqDd8ZjxqZK92CebBNAEv06aNk7GGttjMzVqZkW/zQe6e/IzsXmNpXCPyoljqObOl0LXr
	 uFRNeGON3RGMbyc7nDewipmUkvlqwAzvqpjqPLJaQ3W+UEY+XTL3s+NB+Dpv5rXkyaUt7
	 UdgpdenD5Htoz+5+J1+4EJG1JldJTrVu6wU5JbzOv6oj6i/2u5+pf0nVp/2SsVunwZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yuuMfnD533s6dyqu9CpS34zpb6sdE9C4g4ZJKCC1SfM=;
	b=IQoYhwC37NZXvn8l/Qrnm1lx/MEIiW/JKPRQHH/UQiy/4dEeiuS5Hnlyzjlq+emRJcST
	 UQVvcgIDRMe0LMheEO3eMsdtbLbyd8Zk0EXGFcJMWygrOUcF4L7eFmSWZNldMRzMI8hOg
	 ZJ+snMDydmB+QVoQXYN8uFCJTGFWYV2cdvBDzT6iqBWl45zm3RmafDyJXSEEOL0RpjMeI
	 ZAIxrbAQSfPfL7WjMReBQG1YQ863CkYMW2R6bWHWTqIbt+v2v0SYWvKCX/61P8DRRs3Jw
	 b6i43ttD/A0xJTWu69Dk+9DuDfwBPwDqD0yxjAcF/Y3KIDBGS56+wcHL+I/JhzZoh7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZvxdfs7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C56C606A31D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 15:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZvxdfs7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AABF61F00936;
	Sun, 13 Dec 2026 15:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175128;
	bh=yuuMfnD533s6dyqu9CpS34zpb6sdE9C4g4ZJKCC1SfM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FZvxdfs7FY04+m2iXFhSREEoftol373oIW8acp6ciOEggxFd8XqEWiGP2+w+cO0Wd
	 DCfWHR0JgSoR/AabRz6NEGFcx5qcd6VpbMNobQK803zpzXwvZcWyKQ9HyKqWFxGPf/
	 KQ937R9cwPyZ61TdsvWg1XQ6wOx65QMtR+sUmNiyUSgL1KZvhDPcWiX+ALHyATMyDR
	 DSEy5814E8gYA0avDvE4te4xkAOp/ECQH+NAudMry+HCYDWpIu6/VT+uAtqdNCNLd6
	 QbnFiMC4TQkf2JTa0v9jeRVbksE2RUezVIZ6xlZuutJTej7eiv0d8wmltkjxyW+T6M
	 TiqNoQbR5Ql0w==
Message-ID: <sashiko-outbox-266889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] ksmbd: follow MS-SMB2 for
 FSCTL_VALIDATE_NEGOTIATE_INFO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taigo Nakajima" <noppe18@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261213150920.4180971-1-noppe18@gmail.com>
References: <20261213150920.4180971-1-noppe18@gmail.com>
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
Date: Sun, 13 Dec 2026 15:18:48 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213150920.4180=
971-1-noppe18@gmail.com
