Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832018;
	b=PF1qlTU/zZ5a2Qkq4pOfcrucG7U02SN7mx35BqzH6DojP1etFIzeatFIQRGiLTVQtygl
	 kbNqCiyTO6MOQTv3p1uU6hXvA26SJV3W1CreUGBx42GyXu2ctRA5Fn0IuxDuTuxaPRjH5
	 Vy0f+aTmlFlrk7a9l2bKxGCRx7U3MFlYbt1SYgV66LX3thb4wHCvvYEas6BtvmVFqi69y
	 sgYsLAg5TG8m88f07NtuzfK3s2/oavrBLgCp075voaIb+1yz1aK5Hgo+1WPScZnWu8488
	 RrvQPvdgctLlFHeotViI9RczfKPwTTzJSRoRhtb3vHxX64BAwHl9HfaK90U/dQQmrLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kxoNy9BPuh2Y2QafuC40PFAPxiA63u6+x6vO4OHXuvk=;
	b=YC2zq9g9E8591Hs4Q+AQUMHK3jw20lf21/a1ZeqQu/D13NS2Vo8ShnMytl2yRdIVUDXL
	 P09l4Jn3g8eHG6FsfeYRKZxSv9H6zflnz5PhVyLwiTNtgkPX6lR+Aex5CL3mV3cdKBJ9J
	 2EKnLPYLLfW059ODYU19PdjpNNLAGqgXyp8ynKNckCO4C5f+IF+joLkDe1HruLXBNC18x
	 zxDJ3iWlAGY4qmkhamTPaIEtK8xwNQNisI3CJ4wzGnqnkeB7VQra9n0+RayIalbGLdYi1
	 hO2ICAmaL9OJGNkt0BaCt3yCn9GsRusZEARopp5bE//nyB4u8Mm9qKM8Md8C6VtmmiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hOWG/Nf7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB015606A31D;
	Wed,  9 Dec 2026 16:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOWG/Nf7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA50F1F00936;
	Wed,  9 Dec 2026 16:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832017;
	bh=kxoNy9BPuh2Y2QafuC40PFAPxiA63u6+x6vO4OHXuvk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hOWG/Nf7P1lz+1c0s0GZhylJ1XTOTeClU8rAAcX7V+ftl2XaUpLl6RratUFLLaBuE
	 lv91+KeVX65iEZr8p0TQgw3VWDX9XNZj31ADJJL/venUXCvSk891Ay9u30dd9YOEUU
	 N5YQ8p0WASqI6GD9BiGQYBygx+M6u9HwJAlB9ZGuX9Xt8mOWbQPKkaDlGgPxeFNgza
	 D2HfLV7AVf60uD9m69qohpfF3qGEqOfLtrkBJCmWGh9ITSBnoQnwRfHRhAu7IGLTvN
	 s+QpJBSKLKneASj1gkkp0/r8f3vOpt8zm+TDj+Pr3tEk7wTwAY4ZNoJFTt1V9e98wn
	 2ZvonkHpybOSQ==
Message-ID: <sashiko-outbox-259120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the
 fileattr API
Reply-To: sashiko-reviews@lists.linux.dev
To: koraynilay <koray.fra@gmail.com>
Cc: ntfs@lists.linux.dev, linux-cifs@vger.kernel.org
In-Reply-To: <20261209143951.211723-1-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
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
Date: Wed, 09 Dec 2026 16:00:17 +0000

Sashiko has finished reviewing this 12-patch series:

- Patches 1-4 and 7-10: no issues found.
- Patch 5 ("fs: add VFS implementation of xflags masks to fileat..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 6 ("fs: add UAPI implementation of xflags masks to filea..."): 1
  potential issue (1 High)
- Patch 11 ("ntfs: support the fileattr API masks in ntfs_fileatt..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 12 ("docs: add fileattr API documentation"): 2 potential issues
  (2 Low)

Detailed reviews have been sent as separate replies to patches 5, 6, 11,
and 12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143951.2117=
23-1-koray.fra@gmail.com
