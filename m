Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419531;
	b=jjicvnruLVuOAD21iqunyhSCjjXCJT7nczw7s/d3Llb8Kh5TR2xj67/Rl/naqaH6AxmO
	 r+B93UppGu4da+mBvYdRRGY5qYL02pw2L3R7NaD7yCFVCHw3GNUp51MeZVxTkyB0SNSCp
	 Q03WSQAMVXkeKslLO6V1UZDCQFEZaLmVyRW1NRoRdtbTXcNEOZTQv+KYWjFdl6C0KLu++
	 wwjcWRADj7J0k80LOhLnSojNhneWKbZH9PXl8QrkYTYZH91032NpD9De5miIM82qZmtqo
	 q+9Zb5FwihwHQOm8VDAPCHwLa3Id0TtYueOMWvhE4sGoxowrI4Arv4NcgXyIlho5mRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419531;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YnroN5F2PROt/jPAtibpgqDvdAf+J4ewPys9o1iU0SQ=;
	b=z3wrKcHy9ucinEiH1HuRQPnBpPn0tm6OcbG7A4jxVc+QY0F0/hecrW++xWJN/agAeKDQ
	 XjJ3ZcMpb6ct7A/u+nMoErlRAqqc7ioZwx7BJrFX01vxbjkdEbSBcbs/iUAP8QjTz7E3k
	 hiA9uGQvEIoBmzo5h8adOF9LeYTZezuI/lzAFF/hA9m2GBrE8vk1ykHpNGJbJLxxnKN8b
	 6BoY5M3+UVMIup1V1eJ3Lcaoh5Vi8XjmyNBYYzNfh7p6ZbEUoP+WScxs7IgcsYypt3JE/
	 aYZ+NbCuYsjvtSdsvh1wqqG6TdTdSZDgw9J6cSI5W6+hQb8ZhLayVBEgVgzYfzlz1GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juua+vwa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C66C606A322
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 11:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juua+vwa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E67FF1F01562;
	Wed, 16 Dec 2026 11:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419531;
	bh=YnroN5F2PROt/jPAtibpgqDvdAf+J4ewPys9o1iU0SQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=juua+vwaPk6VizSG0GwTp3CU0souv4+goBaV/9rYguJ3P+bFMj3H6sX9naqihtU/a
	 BaA5HrdlZueOT/bMDSfR7DwaCknJgGTQ/WW8PztQE/ew6JRKdx1BK0/anCI3l+y37e
	 EqTwxVCEmtZuCpYhtwnLP0RFxJou8lnr4HwVBEhQCuM4zqXZEFxKb0L7Af7VZ3Jrsf
	 1Z1vLGqtKMFHqcksNrKF7Q/Gh9YSHRorJ+kdnM6QnVnEzDt0TWr+lK+1QiqTKziflU
	 nLUOnR1iWfDRU4dskIBgZv7Kl3MLKAxuFKnZaM3rfgQEX2vD/j0bH2LUkNfSD+OZXF
	 5aTQsol68Pduw==
Message-ID: <sashiko-outbox-272861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 00/23] smb: client: don't sleep through reconnects
 and umount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <cover.1797416283.git.metze@samba.org>
References: <cover.1797416283.git.metze@samba.org>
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
Date: Wed, 16 Dec 2026 11:12:10 +0000

Sashiko has finished reviewing this 23-patch series:

- Patches 1-8, 10, 13, 14, 17, 19, and 21-23: no issues found.
- Patch 9 ("smb: client: wait for pending mids instead of sleepi..."): 2
  potential issues (2 Low)
- Patch 11 ("smb: client: add cifs_server_wait_for_exit_ms()"): 1
  potential issue (1 Low)
- Patch 12 ("smb: smbdirect: don't let the initial rdma_cm handle..."):
  1 potential issue (1 Low)
- Patch 15 ("smb: client: soft mounts only wait until a reconnect..."):
  1 potential issue (1 Low)
- Patch 16 ("smb: client: let cifs_pick_channel() return the chan..."):
  1 potential issue (1 Low)
- Patch 18 ("smb: client: don't sleep between server close retrie..."):
  1 potential issue (1 Low)
- Patch 20 ("smb: client: don't let compound_send_recv() clean up..."):
  1 potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 9, 11,
12, 15, 16, 18, and 20.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797416283.gi=
t.metze@samba.org
