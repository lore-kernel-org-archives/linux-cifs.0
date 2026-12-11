Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020301;
	b=TLxIKfWT8ZnlfSX8PPRalBF+Bk0IzsWnwXJS7OuI8OJicDRe8RQLvEg8IgyfTTPdPn5J
	 0/hiooUN3wz1un4wBqWh/t6ojdulEjxHGX6rSGni/bM2frDnlYROyC/l8cJkAjLwONwkM
	 GqY88umF3hhE+7eU1KIDkMgvkA4/Sp5Pxzp7dtxN53eZTbEt/1xFS9p3K38OPA149CCVU
	 61TKGI/pZw16JnAwtaLvenyI3GC0zp5+tgmMESiJRPM4WgopdgWLeoseA2nri0zAaBOer
	 /rh56aJt/ODPyySFyQXxX8ppvX7wIjZ6VUMxUrQUE5pdmx1x5MN9e7doIAAJ2g9UgnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G+Ez6RmHMRP/OMM435XHl7i2eRy8PHF9PwJ/MW0yR5s=;
	b=CgcTLjo/kbLfNCbOaAlWPK974PUK57L+bU7GTPRj9H4elkUifESmNvTQMwoxRrDMDuIY
	 zjnuzLZFAjYAtwk7a71PaiKKwtjiJbsxX/pVUZWLTFQyWTxr9joMAGhsfz4zXuSDVhilO
	 R8L72WPKVJAZxeaCz90bg1DeRi/frnGyYDKZan1eBoCKcFld+RQr+qZZkE8/kc6sDpzaE
	 4wN3ToYreZTYnjoWxI14UzTWjoIOfaavTzjgSlv+EdrH1ZVwTSM/PtHaN3ch6A+STt/d6
	 fLMaEw/VzJHmxAi6tfLoaXy/+NIolMAHo4K6i8iQb58TA0EDvcsIbVgcNOQLKGK/TNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfT6sAv+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC736606A329
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 20:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DfT6sAv+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6567F1F01565;
	Fri, 11 Dec 2026 20:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020300;
	bh=G+Ez6RmHMRP/OMM435XHl7i2eRy8PHF9PwJ/MW0yR5s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DfT6sAv+tNwPwv5FYyenkMbkvK17MLNFZy4+nFP/r2YQo2+uB1oIAk9jwULS+JnCt
	 S+q4OS3I1kHv94F3FCyGhc/FLOsdVmJhSnawaLfC1+f7uNlURBwZa+nfSpg5IBOCne
	 uLtRVT4+b9oYv+rDOyeE5i+BfCJi8beOUVne36B4xJq8r+60UaomyxAzC4mE1NApBk
	 aP+VDhuvo+5/0iW8ADHxk9BtR/wjiOq3WYiMF/b8H0CbeTYLPDKhyFuku+JjPawTMF
	 +EZbdr9oSmiv+NlRfjYxhaHIbzY/rFtAjrShCF/lS0CjoUWKkz5YduehCorMHvq4Kq
	 Oc5gQ/R01z5YA==
Message-ID: <sashiko-outbox-264513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 00/19] smb: client: don't sleep through reconnects
 and umount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <cover.1797017646.git.metze@samba.org>
References: <cover.1797017646.git.metze@samba.org>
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
Date: Fri, 11 Dec 2026 20:18:19 +0000

Sashiko has finished reviewing this 19-patch series:

- Patches 1-12, 14-17, and 19: no issues found.
- Patch 13 ("smb: client: soft mounts only wait until a reconnect..."):
  1 potential issue (1 Medium)
- Patch 18 ("smb: client: don't read from or reuse a failed socket"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 13 and
18.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797017646.gi=
t.metze@samba.org
