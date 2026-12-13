Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197416;
	b=Oiczde75JZPgehBIvhZFcbTlw+tv0iAOBP5Fk8nIqIj499J/e1fwH99aslavg/yeEtpj
	 Lldtf0vcVCGC0+7xa1ohez0NITZ+B7eCNAfQwnzhaME4JMgPQ5LMM60n/83MnetX2Bnjt
	 UEjCHTjaV4xamZOUA1IUTMgJ+PqzGWVBAHkmy6wgmPSBsyBG2xo844+49mjhotjDb16+h
	 oH56ZjmcboerHTCaiivsBGbDMlWvEArtshLtGP5Iz1hF4BdUMzP+Og3vsQfKcQXrw5OY8
	 jTVq1gFfqOE7fVsLJpFJB+BHc8bBxPDMDx6/YRBSFIk+c3sV0IyqZ5CwuDl6X4zEORg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9wlqiAf1JhbWkWqT4RWCuBy1w0Dobw8l9yJFSF+oTU4=;
	b=SRn9xZVEJvQ0CFXONIxtjr4Oyh5V1S+qP1hn5Np63G5sCyIzwbhLMjXIQkieYMa+/K0M
	 ZaCOL1GLdgs+WIYOgkxBiieDlLzUzsxefYvpCBqcnPlehLrMRbH/+kjSj9BHl4o7QElEn
	 FHQWq/87l5YVvvEg6EdGWcQgjA3zF8kT7qjkw9IKUvj0i4cGD0mujcd1bJFtq9pLN8A1Y
	 v6xMGlW/0jTUVVEz+2Rqt/fejbanThQh6Tcs7/waS/xP1A+YTE6lCHmaUyzNreElMsq/V
	 2aR4QuJsOwFEN7CdJiJewAWEcJBFKwNcpLFX3473+1XbTl13Jr7ZENgMs/9yTGs886A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y91oBpEB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CCF606A336
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 21:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y91oBpEB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B17D1F01563;
	Sun, 13 Dec 2026 21:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197416;
	bh=9wlqiAf1JhbWkWqT4RWCuBy1w0Dobw8l9yJFSF+oTU4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y91oBpEBSyQptSgTsCD/Q4XWzWupDZs5MDa2EbtjisE3ylnxqi4tgqEjBt7Xy7lfH
	 e2RyFUYL5DCQHPtWHX7np+sq1ksKdHO1evvBlE79tA5su9SxQkItl7cjVT/Mk/C7Wp
	 d7H4WV3V4rvTuB8FL2Zv3eXKqMKZ+V/aPgVsM3HtbybnB6YAJeS09V15blVHGMvYRN
	 W8+ZITBmQVd5Ejd2qluzd0CPwTDGHzAOJvp3GR8xT5x7S7CExEzikF5JLofjD8oS7O
	 H3USMJcpzXgiW/qCLZH55ymv01bBwJZxEpbQl6Y5dHPJ0lBmgBJvLsvhHco2pZwQNK
	 SQ+trWVwVyz2Q==
Message-ID: <sashiko-outbox-267290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] smb: client: fix lost mmap writes on close and
 stale splice reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Graham" <petegeeg@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261213210826.8512c0d642c0a504@gmail.com>
References: <20261213210826.8512c0d642c0a504@gmail.com>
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
Date: Sun, 13 Dec 2026 21:30:12 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("smb: client: flush dirty pages on writable handle re..."): 6
  potential issues (3 High, 3 Medium)
- Patch 3 ("smb: client: check read caching and mandatory locks..."): 1
  potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213210826.8512=
c0d642c0a504@gmail.com
