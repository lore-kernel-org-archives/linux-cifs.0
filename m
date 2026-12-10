Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887743;
	b=dk46Smy9Ey7CI1Zqk1oI1slLDHMASZnX/2yoZIsdRKN/eS1+Ysjt3+rgXthP7DiQGHmo
	 BF7F2VLiTmyf7Ufi7qA31fiZve5PF9oIqtDPcmBBg/i+Q5qtbv5fA0B70DdWIsml9RbCp
	 +leJOYJgte/XotFVqxnnsJRFYEe4tM8reXC9RLp4IntFTYkXRnvRIVpn1RlfwH4TtjX27
	 5uVHO88e3n6fUbppGGBfkDd6IhXMQTrJRyDEKzJUFebpp6Ux5wEWJ7U5FEEpKTaDej84d
	 hY9TqlgO+JTxqcR17C48vWqOZtMZfymiP/nAtCcITE1PzkcQPKXdShKKpcMoFbANvhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0jTCsUpglvnjBg8r3IeELfEUoh7htZ1hyo8VOnZyKQU=;
	b=foEvoRKrUK7W27EGy+VbqSOccVkCvRW7lU1IRwXSo8kiDP/Z0zy9I77jlApSmNE+jm0u
	 y2o5G3euX92ONvhyBrVPSq/RC0DaltPCQceC1R5qV3djCVgnCMRguSB+AQ2zg3Dy258Do
	 dYmiSgtz7y9seDRusHh5ttHZzn1+MIjkuXqQb3rKpePqLQAd4ycR0a3M6kmqfwUbgSHfF
	 ykqNKMqpnVBs4IStukSDrVcaQXZ4UK+tkCytMV0eiwMMSbV9eloSB8BUBFhQFhSAq9G0b
	 d4Wv2+jVCeVOLWMulFIepyZnMeGv1DzwfrNwMzLmRY+mnW07otPMX03Ahozw4vlzOdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUznP2z9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B643A606A32E
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 07:29:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUznP2z9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 815231F00A04;
	Thu, 10 Dec 2026 07:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887743;
	bh=0jTCsUpglvnjBg8r3IeELfEUoh7htZ1hyo8VOnZyKQU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TUznP2z9ufNFTqn5AtTPbyOikf3E36JWemJ2/v0+ItoRyC3agOfLORHLxIXHqyMPX
	 JgKEXAKmWK+qd+Q/dzhzo1PYGDcTLnNbp2iYbQ1hnV9uPlKF/mUbpenZUTrGlVL4wi
	 uM06O8pQeU7Gq0P3aqYZ589z7+9h3rjmNElWjt2dF1hPFe53rAlY1JFPFjYj+GG2gJ
	 RHzR5sakUCZ+JxvB1aP/k3cRqWOT6ROvRsIx9rq90mRb8KFHp7cRdhQwb2Eb5MwhPg
	 iD5tNiM+/pYnWcHLWvvB6r5r+ytw7XlmB5Kvpy+NmjSWp8r4/kuHAAfSXpCrAqpzps
	 qk4CDV1GFbHoQ==
Message-ID: <sashiko-outbox-260406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/7] ksmbd: enforce mandatory signing and encryption
 on requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <cover.1796885680.git.research@rootsys.at>
References: <cover.1796885680.git.research@rootsys.at>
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
Date: Thu, 10 Dec 2026 07:29:03 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 3 and 6: no issues found.
- Patch 1 ("ksmbd: keep negotiated capabilities per connection"): 1
  potential issue (1 High)
- Patch 2 ("ksmbd: check the session state with acquire semantics"): 2
  potential issues (1 High, 1 Low)
- Patch 4 ("ksmbd: require signing on sessions that negotiated e..."): 5
  potential issues (1 High, 3 Medium, 1 Low)
- Patch 5 ("ksmbd: refuse a binding request without a SessionId"): 1
  potential issue (1 High)
- Patch 7 ("ksmbd: reject plaintext requests on sessions that mu..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 2, 4,
5, and 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796885680.gi=
t.research@rootsys.at
