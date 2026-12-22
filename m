Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942666;
	b=A+wIe7qxJXAlKjkodHEzP2VixKyk7K0DsnYN+Nj+AVW9Ul812skA3lbvTZhXpRt3jSG0
	 4Fe8d2ZFvlv7P+toHN5yUddPoZ+6QglJG7aIXMEyVH5Fhb0biR2tWcz65U2sWzGqV73EN
	 UEsHiXv72YZoaVkoptBSD7138JBNPPA+KU/JmUPYfgxbwyQsIFGhCuFHOY0FgDL8jBziZ
	 EuaeyEcW92Gt9UhOjiEjHH5EzQxGuMtND3DthktkDYFmxWQgV1NJdEvMbbvYlIg3DWAW3
	 e4VoMJWpQOIQRw0+O2lnwhxprC6R/TIYwt/lXoCZ1zW6wbb5Aj60foTfq351Yy9ST/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942666;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JpSAxT2azBcUJMXvqxJvTYZG9adlkF3JHomUQ03Usfc=;
	b=YrhfDfVodMnyAC1ztsqxU0sDb7ZPGFCe/RpeXz4yuG0JXoC37gbTDWJCnzDDZZ52Ps8l
	 rq8+d9EViNienXq1GxrK1ijWjy/RT1ARt9YzAKU9ZMnd+duaBkg3XJC1QR/028nwAcjgu
	 FI+VfryCMn1k/Qxw+gVntKzqiQIumaHg01z+cqyjB0iTUSOVpD29dqbI4B92HXpG1D6eC
	 wc81gPkWTop2KYBt+srj+l5gcH3zMLDRitlp1ecasSO/JgnpoFKJI5LhRfpSIt98Vz8f9
	 /Tu1bzEw2eXdaNsGso6rECR7N/pKaZU4bNma7bG81z7E/yd/csrQZw1SezC9iGBWDIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1Bt8wDG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E83606A334
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 12:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1Bt8wDG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C1951F000DB;
	Tue, 22 Dec 2026 12:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942666;
	bh=JpSAxT2azBcUJMXvqxJvTYZG9adlkF3JHomUQ03Usfc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q1Bt8wDGkEsB46qhHsOpK/iOL3qhEq3rvMJyjcYHBXau3to4I4YwOeMr32MGLMkq/
	 Ty8YGxsNdkVbRbuhcyJqDmnnRJAQsyzSj+meU4sIEPWZ/hM6/D1if5Vlt8Kc5VJrh7
	 8srO3dRX9jzq4i/x+Ghbv3HkmOM2ZJyFWU2V9twjXq21jL4/5U+aSe3nJ5XMAvMD/Y
	 geSvtpRYlWCKehIO0tT4RtUONnnZUC6LepW+Zeb7H1eb0AqtANH7CIEozgiBJ9udij
	 qjlVcUVeFIadND8fZG9k0UBMdE3wsU3ajYbuJDCy1T46uGFDmtGDlAmHV4CrbD8mww
	 ZqFearn1+q20Q==
Message-ID: <sashiko-outbox-284258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222120441.229-1-fleyah33x@gmail.com>
References: <20261222120441.229-1-fleyah33x@gmail.com>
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
Date: Tue, 22 Dec 2026 12:31:05 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: count group ACEs in DACL order for MAXIMUM_AL..."): 3
  potential issues (3 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222120441.229-=
1-fleyah33x@gmail.com
