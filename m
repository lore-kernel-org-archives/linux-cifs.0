Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113609;
	b=B3DUO+2RzdLgh3rLwN7hFvj8yJQeXpLZ1hO5WfxHlU9MhzIH/zpAs19t/KLKffXjHFrQ
	 s534/jQRmzLLQ21lTaL8lKIhlocONbiXA5ccSLqAn0SSmxKc+udm7JAvEpI8UqHEMbFQ3
	 y/bd/aHfc9P0LmdVfW4uA1pP51qslORazUXVR98U1MRUTlAQZvXGaTSyb18WPweqsGMJn
	 wtkdndiQu69f1EHCHt7Z5IQE/XKJIY46dA1OjPrYEOUfBiLKiTy6jxfYWVWlhHkIksZe4
	 2Xl6GX64GC5Qw5IBuoc5RYE2cDJjdfesnOkJ4pKKChwU4zaXxVDiicZtlRQqVyzafDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113609;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S2+Y1Fdr5e28Pm5g3seh3Ju3nXnm16+RFCIsaMiikgI=;
	b=OJ8Km/gRtpsa7gmVUCZ0nZ8MjJjSdTDAApBiikEJv8LKAEnYi6EHfhYNt6AP6hUt43qy
	 wRxkoUq0R0tGSY8f2+T1XRE/hiK4O41/vzOwTyE+mzKOgK0qOD6fsu5q+V6gH1INE3Wpm
	 OEX7iWpNWheJDbNKDnlEK8snjSdeHuCG3o6TlHyC+TBUlGIXS/O8UVVkKdi4tE2EnGRFU
	 7zRDIwyxJsPrxJydVFCpoFrKdl+srkBJ4kyyudW85rG9OgvzaKvXWY+b7xyhjcVu2j/AZ
	 clw7riTzzmGGywgmVUn2fWxFz1N6YywEdw96igpdN5NU5LC5c/k5kMsSyEa5q21XCUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCPizYCl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CE3606A324
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 12:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCPizYCl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BCC01F000DC;
	Thu, 24 Dec 2026 12:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798113608;
	bh=S2+Y1Fdr5e28Pm5g3seh3Ju3nXnm16+RFCIsaMiikgI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nCPizYClazVjeNykjlCOqOmetD/MLw61vhYTWh+UbXk3jx2nJbUvcExXnpBS89I5Y
	 rHt7RSPdT9lECLCjZ5NxNYsnpwrheRCwJZ7RQb9Xzac91i+6EDnhKXMbtSDqdM8sTJ
	 xMg2+tfr4ks/ErEZBwRjzDNVkyac0Sh03NJ7TftraYuIl9ipQXzeyjr/d0tHSgz8hC
	 fVQypitOeGV92gf/E4+27TikAxO9mdFbG10EiFWG+8/EQm/Y381iMKc8xx496nakRd
	 rosZlQWh3140//ZYm8JeFgTtbDxt9sFrKV2a3ardig94WmNSgPBJkfquvVilazO5FO
	 OKvHSEKiqUsnw==
Message-ID: <sashiko-outbox-287267@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] smb: client: fix the rights that chmod gives
 with cifsacl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224-cifs-chmod-v2-0-zakinko@snowrabbit.org>
References: <20261224-cifs-chmod-v2-0-zakinko@snowrabbit.org>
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
Date: Thu, 24 Dec 2026 12:00:08 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("smb: client: give FILE_DELETE_CHILD only to those wh..."): 1
  potential issue (1 Medium)
- Patch 3 ("smb: client: show the group bits if owner and group..."): 2
  potential issues (1 High, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-cifs-chmod=
-v2-0-zakinko@snowrabbit.org
