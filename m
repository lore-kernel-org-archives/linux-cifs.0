Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510479;
	b=JGFWhTR2072TJ7FMrJL9HHka0npyhMLtA+oBE+A9Jyp3ttZFVxfyuE1TUQu/00Af5zFz
	 dp5/wEP6rMNDjY7Sbz4Ki29Sv0ywicpMCoD5Iym5EdHkEmIFa9uWTd7TDDj6nHeSk0a6+
	 2K4RnuFJAcob4ULwibv96T1wEkcMJSG+FyC8cn6OTL/Sx/LlIRsSW+zeb0EFv3nvegORu
	 F61B+8VbB4PKGe5vy9bIHCa6NlQhxl4CcXVKy1qcs5LIBMsXqiebXxpL3cCm5aMsyVtJB
	 jLfJfi5P3KN/g/+i1RzB4JhisBrd3sU6o7oOGnjNl0LM5rRALgCLLRqu67MYyPMYWWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510479;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uXTZJRDX4pp3W+yf8CHIgNhBV/UuOEQcMecw2mUHPD8=;
	b=Hp5Qrbpx3bOjrj1yh53ZxA1ECcP33Jy+Wiybrm762yujZuBqCcP7NDxntougWfMLYDaR
	 ByTRkqMFICwQkPY67JNt7pcii7dbzuacDiuheBs6iHAmKlRQAJ7cdjV5f4JIyVwDD+4Ap
	 WRJs+T5clu0k3p91RCJCooj2kR+1/lotw7SHkP9koyQAdFj3Z25ea0brzGaZioEIBgQ7v
	 RDFzplBajiIBbxQhQFKjIyoDxMtFyR6qWGEegwEl/31RHB5lLjolu4ygjmxNEfujA7+Nz
	 0kFZ18OCX2BwT25eRqKuBqF9i7BtOReRWnMts2XXSKf6ovQUK7jCQklDUvq3Cz13mMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHVMdYLr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD28606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 12:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHVMdYLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A919C1F00936;
	Thu, 17 Dec 2026 12:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510478;
	bh=uXTZJRDX4pp3W+yf8CHIgNhBV/UuOEQcMecw2mUHPD8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WHVMdYLrSZsjtZuKZJEVa0uI8o17zFD0Ac2lUugZ76dOBSoNBHaclWi5nDaIJwQjl
	 y1A+xtjzz0aa8pdJ82ghMk9PdAgwt54O62pcNDPJUxN2sSeTCiBIXf6BTyPha7e4Se
	 fTpvkIyWTxPVugHX0IBxkrh8CSG9NFaafRDj23xablywaAs+cxZWbuSty4CkRlbcbW
	 ziE6Axz5XRyEY9rLnp/RiWwmb/ydvQi7JNTK0UVnJKWP3rx6vfkhpp7jPRDO6F9yeM
	 sMlnPqWEsiE1KalOFzdCaRZJdMka5EpbusueRLUcg1GUluGJ51Ag6aHbdDuZzV/gix
	 TFZdBxCnLv02Q==
Message-ID: <sashiko-outbox-275220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/3] ksmbd: use file credentials for writes and copy
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261217120935.302329-1-linkinjeon@kernel.org>
References: <20261217120935.302329-1-linkinjeon@kernel.org>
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
Date: Thu, 17 Dec 2026 12:27:58 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("ksmbd: parse SMB2 CREATE contexts in a single pass"): 1
  potential issue (1 High)
- Patch 3 ("ksmbd: support SMB2 quotas through mountd"): 2 potential
  issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217120935.3023=
29-1-linkinjeon@kernel.org
