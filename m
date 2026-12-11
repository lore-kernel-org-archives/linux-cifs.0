Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998616;
	b=EPT70qKq1m2Z7bIlD2cuEBur0RCrbGv72twRyH2GbyLPRqmk0jeUqOGmZJMIxiG/ySZQ
	 ksvDdJF5qI+tF5GOsUXfU49n3NObGiROnqpH4exrDqPeowAKUv7Bg3CkrznTt22a2ERQ2
	 4ISacDtsnpdp122B2tLDiO517/sVdEOkOg99HPeCVDgYJjnTJwd7MnIPkevaQkNVtV9sy
	 35zvqYKtByzdOullpoxMdD61kDotcFCwOlEuRBaUg4C58ERz17fQn2BQjPMTl8V8EeT9z
	 eXrgngC55jZJNuvhe2sVpLk6gkQ06tE26ReeXBQF2i6P1YSR0TZrRXu5yS8xOaztWOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998616;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zJ8XY1kL5PcI6qu8h6Bln4Ne8OGtASW/e+iUnfTMQBE=;
	b=O6cAGBLIBpb5zHrfffjwlePgazcHtkomCSBMpU27PGYnFhOGU9zoVo9EABe8Ei9gXr3t
	 0Fb2ff8nqaqhsz9Y+QZlm635H2mKvv+Fm8uVrq78uVyGcMb1usgoV/aAVdwsZUo2gEF85
	 QAxFE+7kSygM75hCZGtNG35CkemgVWJMQ6Kb4yFLA5P/TP6wVEGraB1YE4yIJ56orIi+Y
	 NBZtBCAhppNUAKi2jPLzIlUAms2uPsV3JjGhH87c0dnOw0FfRVeP/Iek7uMOMjyOWtLMW
	 RN5PxaNgoLjEzE54xSyK0vGpoJ0F2pCOuS89Qc7DbHd1GCqakP/wmgWpUVk8WcC0uUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+OCkKlQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73349606A31D
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 14:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+OCkKlQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1AC61F0093B;
	Fri, 11 Dec 2026 14:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998616;
	bh=zJ8XY1kL5PcI6qu8h6Bln4Ne8OGtASW/e+iUnfTMQBE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P+OCkKlQuA++NmLzCwSCXbrN/RZAm8Z4gTCOPICdzwYUWAGZosFUJZB8MPfkjg1ag
	 afJ8gkJH2bzONZwSuHPc0Qh9AHNQj8kULY7JA7STqd+9+sHrLEODbhsx/8U8YTfccC
	 HoRlymbf+l8aU16B9s9hNR9aYLvgDcbLR5fEt61OBwW9c3ClegJR9h0hbGNG9EjEaH
	 g2eOgRAEVkM3YznjIqagFZCDm29NwfP7Ux3MnPSyqT60klhFkVLqrCt9/rOt8OYY9L
	 XQ3GBPHeGmLwadgSTgRE31rJLTTG0AK8S7jWmJHaIyU+joAAldIxKKKEXWCwL3XwaN
	 ZDS87e6Ac3RQA==
Message-ID: <sashiko-outbox-263644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/18] smb: client: don't sleep through reconnects and
 umount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <cover.1796995434.git.metze@samba.org>
References: <cover.1796995434.git.metze@samba.org>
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
Date: Fri, 11 Dec 2026 14:16:55 +0000

Sashiko has finished reviewing this 18-patch series:

- Patches 1-7, 9-12, 14, 15, and 18: no issues found.
- Patch 8 ("smb: client: don't let cifs_call_async() clean up af..."): 1
  potential issue (1 Medium)
- Patch 13 ("smb: client: soft mounts only wait until a reconnect..."):
  1 potential issue (1 Low)
- Patch 16 ("smb: client: don't release the transport under a sen..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 17 ("smb: client: don't let compound_send_recv() clean up..."):
  2 potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 8, 13,
16, and 17.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796995434.gi=
t.metze@samba.org
