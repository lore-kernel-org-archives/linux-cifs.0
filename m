Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898120;
	b=IQnfTLOsuUHeRMJP6AbNpB38gGJb6tPEtHW+bAKacDHerJgJ/K5xmS2qvqOfsw80FLgh
	 9g39rPKeLrm6NhwvVoVV3cspqchhRPOlvsO6ScXpLa574vocv7bCY94sJQIBinGBrDiYw
	 QbJamCynlkUsy1sLri/YvgseosyL2hAiUoPLw9aUDFqBuVg+acmYSEXbwbQqFZgkoqONK
	 QquCnFD91IGKFdh4/HrrUS7hebeuJU0QcC+R5C+zAZevar1yYakfm6+ansUCYabktGCe3
	 Cue+1KjhSpvzkDVAjjNScvfiUUWXerPEhISFzHk7/TI88wN/FiAvQcAalELDJQG538g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898120;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2qIP6o5umn9nNANKKt8rAjj/i5nGUWpXXYTMuEBNW/U=;
	b=1ZT0zSEabV6f1LfJP96Y3TEvR17VhwtCmVQAamlzYaMCkuK4axps6V3ML5bFv9LMhcp8
	 RG+DjK4Y9S6ahPJqZkzunbBZdbsiUIKqauP+2LcNqQR5bmOTgMKdOKttQXXAChbNw21kp
	 9TXH6ptEbLls85hUO8+8Yb43WT5iu8qxP0ncE5TEIrozhD+5hEUsyps5bGSbbhEdGdrCC
	 ZEfzd0YT1xpAzjygisoaCJxQf1gPhzVqtXLHJSWa6O+JWdxFMlGS1M6bpkg36YK8L6ChV
	 9iPK2a9U7dz2EnhYqLgwqsjnkXhB+5oQNL+eZzKaO5h/vtbddQfsReAR+U7cwmUET5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcNl2h2F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540C5606A31A;
	Tue, 22 Dec 2026 00:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcNl2h2F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A567E1F000E7;
	Tue, 22 Dec 2026 00:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797898120;
	bh=2qIP6o5umn9nNANKKt8rAjj/i5nGUWpXXYTMuEBNW/U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kcNl2h2FenWHZTizY8QrLLKzjbjNTyi9DZN1f3MVB/NvMIekxlQ9URh9XxH37LIPO
	 fjinYy2y7Zddew2uoXu0oe1HxmTGNb3GnwDWBxERJy2o+UEfYkQKZoTOMDqxibiRW4
	 quS/5NXUcz5UAcOfoXdajR6OpDMdQ7iZe+RBgwymqgG7UrPKlJX2JFkqe9G+pngtjX
	 +w0xeTq0lpsBwL7bIFn+liDHb77NwAAKG9ch/U1m+X4VEA13wM4/Lj+L/isOUDP8IL
	 1XUhxAcGWnAJbv0XfjF4UVVGZECwaj+NxN6D85G2WeqvVJCuDDUuaaAHqx4Ju0kzHL
	 KUoFASClNXI2g==
Message-ID: <sashiko-outbox-283527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 00/15] KEYS: Drop key_type_dead
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: linux-cifs@vger.kernel.org, linux-s390@vger.kernel.org, linux-security-module@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221000657.335245-1-jarkko@kernel.org>
References: <20261221000657.335245-1-jarkko@kernel.org>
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
Date: Tue, 22 Dec 2026 00:08:39 +0000

Sashiko has finished reviewing this 15-patch series:

- Patches 1, 2, 4, and 10-15: no issues found.
- Patch 3 ("KEYS: Move key garbage collection to a dedicated wor..."): 1
  potential issue (1 Medium)
- Patch 5 ("KEYS: Add key_gc_flush() for draining RCU callbacks"): 4
  potential issues (3 Medium, 1 Low)
- Patch 6 ("dns_resolver: Move the key type into a separate module"): 1
  potential issue (1 Medium)
- Patch 7 ("NFSv4: Clear idmap keyring cache when the last clien..."): 2
  potential issues (2 Medium)
- Patch 8 ("smb: client: Clear idmap/SPNEGO caches when the last..."): 1
  potential issue (1 Low)
- Patch 9 ("s390/cert_store: Start tracking subsystem keys"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 3 and
5-9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221000657.3352=
45-1-jarkko@kernel.org
