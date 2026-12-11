Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009017;
	b=Pl5wqOqvHdup5nM5GUXboUwBSkod1nJlyns6Q597SjAbeedlGv0ACf4borx3RaHaQVgj
	 sCmqmavqYtVuGMn/Z4/sFu4jZpOEq1duEiN9qVbG59T3JIjR/Or6cvymbsk62VcBu00ch
	 BjxexpE48jKbtduqnyGhipZpK3uwTgKC4oXSA8Dobtw85xZHnvls3wVGA7lZ1ECarcnoQ
	 6vm0hsSohwHT78s+O/CjyUDU+caczGA2a7Q2JuYH1NC5zUlUdH5qxIgbA4CMhwazNflfO
	 YAuaVpTEUK+L+CP+KvQIdLOoiTnesmCIhBi0BigvYtdQB7/Vb5rYqS5TTaDBh2p544g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009017;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hb9cbkoS8de8vFq4iDyNfys5VCscfJmgyogrb3KwEJU=;
	b=Rl8nEe5d6rQ8QFfFbCWwxR9WlilfgyPLJYphuwOhtNBYVarNlaWEfttAmQnL+jpwOGCh
	 OFlYvQ2FFgO1gE1LxoSvAxLNLL9FY185xaJQfOLMAMr+FkXz9Y/IFBm7+ifqdT/Wxgxws
	 PGIh4GfMTt1VpAWsWRrli6epHBrwbaordMRMJFuyED7kmf9YeTIR1jza3WvRzY3YtU1Ap
	 1Y5tKrJgOJXqnrb1OsZgi4oKwiMDYPm58UuLA8Vq4fd8BBtGBp6sXz2jqHxsVRcVTRhIo
	 ZNCC1J8jqq/R8/fkmuS9z8/TNMWJf9f0u7rnFou/06XEB1HLHoxNRu2R2XPyLqoP75g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCIW+0zj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9BA606A329
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 17:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCIW+0zj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E96AD1F01566;
	Fri, 11 Dec 2026 17:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009017;
	bh=hb9cbkoS8de8vFq4iDyNfys5VCscfJmgyogrb3KwEJU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mCIW+0zj9GCvzeOz/DuMyfMx7vMTKz4a+pA00sMRqe84EoGIwPcNe0QRINdbSmgIC
	 vFh6TAtF/oKmWpnJbsrlIs6YUZP9khQ9ohp4wu7DQRGdq4RTel6mtwXgSBToIVO9ey
	 AFG1jvMj5bxhrTVXUVKtlJBVIcdLtVUWUPkOg4opF9m3bSpHP7d42k3VLFvoTCmegY
	 LLdrVC9S7Vl80HYeNG8p1UV8NPiFWZwxzhQalRRq/RRtfl/HGgTRi5TvH7u0sG988F
	 Uc+8nuiF91rKm04RsJ5m9T07gjCEcXFbuZsVy7BZG/QuFtg6e06TEGAq+fubpy8nch
	 uR5s96dHNrDVw==
Message-ID: <sashiko-outbox-264069@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/10] smb: client: byte-range lock and strict write
 fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261211162743.1077989-1-pc@manguebit.org>
References: <20261211162743.1077989-1-pc@manguebit.org>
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
Date: Fri, 11 Dec 2026 17:10:16 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 3, 4, 6, and 7: no issues found.
- Patch 1 ("netfs: Advance the iterator by what a synchronous un..."): 1
  potential issue (1 Low)
- Patch 2 ("netfs: Fix the range flushed and invalidated by unbu..."): 1
  potential issue (1 Low)
- Patch 5 ("smb: client: send non-cached strict writes directly..."): 2
  potential issues (2 Medium)
- Patch 8 ("smb: client: add byte-range locks to the list before..."): 2
  potential issues (2 Medium)
- Patch 9 ("smb: client: drop the byte-range lock if the VFS rej..."): 6
  potential issues (5 Medium, 1 Low)
- Patch 10 ("smb: client: don't drop own exclusive lock when test..."):
  1 potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2, 5,
and 8-10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211162743.1077=
989-1-pc@manguebit.org
