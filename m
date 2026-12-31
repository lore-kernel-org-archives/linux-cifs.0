Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729378;
	b=uXzDLfdET0CQCFmWFysSv0cpsKVxb5Ea3i+zG6rILq9psS9ZlmmAgjNtyXOAom5YJo7I
	 nXJ6wOO6euGQAOWjw5NUUR85tq6uq7T2Tg/abOGJUUsWDcjJiwU3hiLPg8QqzjZCvGpHG
	 uS0J5j4/ge66hBmoVmwmdUPRGUHIb8I0LZqU8wBWZqWkri20AYeFG3r+K/O0EYtl5rGXS
	 KDhB5ooeNkCGyDWLx8Gd3Absger6S/+DzyDLcBORVRq6ZfvWU+uGQtHAYHjArbEbVfpeI
	 vzCCVqDp6yCKcXQzOUXd9d/cZ33K4YJU8EG5WFuhjg80mluG50f4SS80euN3Zk2Pgxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IEsvzW73MMeNgy8OCfVzQzsMSAOUW8vKFJAKO7BWnyk=;
	b=evqAYRviHQZUfrWb0+p7wTfI5ksv3BfiyW69Y3DfmpK7fNBblwe0Fk/G9bcia6OdXbOC
	 y/NemYS8SrO9DjHdQzjUm+DY1KWwoBgpA3+tnysj6QcTy3u0kUQ0yQ4T0+XXrwq0FvnPm
	 LD2pTBfd8RT/yPwWmMBxuAsM+13H1L26zxc5Rv5wLhSFoeKChpeSBRzenLcuOxiWelIIp
	 vzIhgZZXPPgXWa5WJgNjuX/6om7aLwGag7mj15JgquwhJiFoWiERexzLUqD6bn0mxJX+t
	 PHwg00hAo7ifgNsyBL19KahSlzVcA43nogWegKJARgwiK/v79NPm4KBIa2rfFkG0K2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXuB25KA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CB7606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 15:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXuB25KA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD6771F02804;
	Thu, 31 Dec 2026 15:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798729378;
	bh=IEsvzW73MMeNgy8OCfVzQzsMSAOUW8vKFJAKO7BWnyk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cXuB25KA8WjkkbCclBc3V9RLoAtbIX65r+5w3Rj1+6IOUHAo+aGDr0pnCVy6Csiow
	 5mVTEWOKf7q688tzsKtoppdaIRyq/3isQ6vHPMmG37lAD7zb/dVd7q9l1f3jixdNB9
	 6qqMjzmx4NkSk4nuDHsCSAwrdftAOiVIyxHsoTQ+70FATYg4fkBST9Kytk8UPAjjN+
	 4vMzN/OKM2FB1A/uIzORPk1pefAjlkaDR6fL23lOogP8jfk2p4C+UnH3O8ld9Quj4Q
	 SjsVXmoITTAy166tfmI5PNQmx6rGz6yVqNy9sG5VKpRIUHzvUFU0k34gNypTAWfjG7
	 DYLGLGaaS3yqw==
Message-ID: <sashiko-outbox-294042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] smb: client: fix ways around the permission
 check of chmod()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Lesnichenko" <lesnichenko.study@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261231144350.1122267-1-lesnichenko.study@gmail.com>
References: <20261231144350.1122267-1-lesnichenko.study@gmail.com>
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
Date: Thu, 31 Dec 2026 15:02:57 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("smb: client: require ownership to set security descr..."): 2
  potential issues (2 High)
- Patch 2 ("smb: client: clear setuid and setgid on FICLONE"): 1
  potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231144350.1122=
267-1-lesnichenko.study@gmail.com
