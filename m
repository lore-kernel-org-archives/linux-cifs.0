Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798246487;
	b=mAe0fJSFdO16PRt6TqapavEsC+UF0MiQrJafr+f8Jdvl/q5zCJa8lV78bnOvI483yxNr
	 IbcKEgVUHm2fLqkMHXy+nh/jyI1/mo0DeDXxlCGQPan3RZia83GAHcHG7fJA90ZDEhq4Q
	 0umHOgKfHZm4xR9gVFDWTOx7yKUzctI4bnd1p+M4gsWLNfxSla9dvqTByMxZd9CJNs7aU
	 o6t3ckOuDRTLqVNTYz04br6LaOVP9qJ8/djZLblqousYz9P/Wf/ytUoUAlgGjlTkZaFVg
	 7mr7Ug7DocwhJJBXKnXrWynPKiVjkuoRmd7v/LFUurAcZszAdeLCyx5iBUC8UtvLTbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798246487;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uXm8CuIhxSVPBKPXmolpvx8HdyVB8+DufA88bIdq4L4=;
	b=Ar3L/iZskj0gtdXi5ZKyApdO/0Qk5XbvFS1tcACFHMlyYV5GLHjA1d2Ugj1HhVzKlVSb
	 2oKrLeG6CQogH+yadPH2iaOpABujYjBhS3qUdocKcXou5stNwj7rhc5fICFhzMp8s5BXv
	 WYXGtpedIDqp5QEtwYw88Jeoy8TmTNi3wR+nhA3Ik6LgzfT0r4si5DfO537gdpcy+lHgE
	 55Xl6JBt5wCLfDxn09j3/sE3K716hhLBSRUsdnuchwWdZJS3NecnwsZkRG24svcK+qnKW
	 ggQ6l6PNSn3MhP7b8M7NyUIFA0eQ39oj2he2aiGzrkfBtduxu3TAs7tGdkce9fa/Rtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcHlFKs4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FEC606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 00:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcHlFKs4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD8361F000D9;
	Sat, 26 Dec 2026 00:54:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798246486;
	bh=uXm8CuIhxSVPBKPXmolpvx8HdyVB8+DufA88bIdq4L4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TcHlFKs44KMZhOVSxIU1phHiOAHroa4DRv1TQLJHHCNybG9t4jBe0vgs3nbPtmkvt
	 1rELMRjkQc7hG2JENUwEt4loMeu8HCTFOcWaug3WF4iNVukRVWZkEBD0dImRADgHB0
	 fPPALASU2GpTpcvDv2Q2hjSoHX5oiOntCBCF1/2IANVVnfEatT1z6asEW2ilpKOpjN
	 0lr4KE4rFQ3c/O82NO25omQO5mn8S6GFedSqvON57Vpt/PQuwD++KPWWmlIM3VUjvF
	 4vKfWQYssM9YfWR2qO55k/KvwXW9Dj2o+Vd+6w8iXZEOZK5P3GQB1MYKNhs6ATvXgF
	 j6+sj67r5iQ1A==
Message-ID: <sashiko-outbox-288575@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/3] ksmbd: use file credentials for writes and copy
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261226003701.96383-1-linkinjeon@kernel.org>
References: <20261226003701.96383-1-linkinjeon@kernel.org>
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
Date: Sat, 26 Dec 2026 00:54:46 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: use file credentials for writes and copy oper..."): 4
  potential issues (1 High, 3 Medium)
- Patch 3 ("ksmbd: support SMB2 quotas through mountd"): 3 potential
  issues (3 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226003701.9638=
3-1-linkinjeon@kernel.org
