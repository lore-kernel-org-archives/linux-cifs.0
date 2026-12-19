Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691847;
	b=PBUUR+URwFoA7bmboTLUhjp5ZTSntff3rlJeXjz6QqvWKX3SIBy99NL7f8+eupNfneXv
	 IoXOtR8RvP7Rlb455Y0372YUMSe7AoQi53LN/G97dvAHOAjd87FIW1fyQbIvULoD/qeFL
	 +KcJzx1A13MKJUwJbk9Wsw062+aUZ2xk4apvJrBJ93DORME/QfO1yr1Hm+EVptHWYuIKq
	 cXOqh4JUyiTaRRiKDgw/YuH5Vi+OLzoWbU9WYMC2Wn8ZdVxAJoZX8Hv/iyuOyROC2iOS3
	 zJVUzm+uI4bOCEbaz6YH276jsCNDoz0O/+sUpkBbN8TTIhXqdQwwQS61M1ElhOkk0sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691847;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=669iLz3X7butH1tUh1gCZ0NIL3woD69JYQfAK+aCOno=;
	b=lAH+ZeS1jCsi0cUaoWXrN98nBi8isj9/piUMS3vtMWSyt2pNNyhiLFpnPVUcH9KulBbK
	 dHvVvvkezWMrVKd2TsPPaf4iVzmohtT4X8GwVqdv43dA7G+JyAl1Tx2GiOxBPOXoiOsrn
	 NbXgfml6xcNVYjBMdEQCOy4niuqwcz6OsvDdS0k0TpvtjFAJygiKXRq3oRr+BpsKkmpfI
	 I9hGRnCHPsCmT5nC/p7fnhkAjRXfiOXN0IyjvwYtwy4SIXz/XEh58M2AvYGKhDJSCgGg1
	 rkMI+QwFZJYu6BKwpanqUA4VhczUQgXcce6bZBO6ipt2frzfiWkiOynzoShSFno7fsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqZ9QJ0S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA263606A32F
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 14:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqZ9QJ0S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8551D1F000DA;
	Sat, 19 Dec 2026 14:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691847;
	bh=669iLz3X7butH1tUh1gCZ0NIL3woD69JYQfAK+aCOno=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OqZ9QJ0S1QXG02nPikQjMtgchGtMMeZdk8jVRLyB2pGvPMrASiPt6pdiFNECgnTcI
	 jovE5lFa0hUhBP/ocz+ChvK/uakUzgn0ZLeD8ND+vxAkiigciIaxpupYhQ6p27qVt1
	 63zOmHvsoLJm2t+lzm9SyG1vULpKLpHm8S8eMGXW8X05lxvwvjcm8sPZ+1x1QMKaKV
	 1vP5whm8qfG+vc9WzADNaSoOkdKbqP1h13shgAb71cXsMNfGlncL+a5FYNfQUAWEDT
	 MsQptO/HKP/fvscQZhXp7FJO03XJQ7McYzUw1Kde9lCCUzR2w19QgNeMsKoVbA4BJE
	 R/cUZYQ53VOvA==
Message-ID: <sashiko-outbox-279547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] smb: client: fix uninitialized records in
 cifs_push_posix_locks()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Cao" <zong.carry@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261219144116.3996871-1-zong.carry@gmail.com>
References: <20261219144116.3996871-1-zong.carry@gmail.com>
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
Date: Sat, 19 Dec 2026 14:50:47 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219144116.3996=
871-1-zong.carry@gmail.com
