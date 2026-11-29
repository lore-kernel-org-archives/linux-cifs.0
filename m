Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795925779;
	b=WXW7DSc0+292ubiOgW+KTp9E9rU5VYoq+1uj+elen8KFJLFs/c8YJEKu/PBWXcYCfFA8
	 l1jrXhGeIG4bn7GkDI/T8GNSrLFNEgh+D8ypgBPDL6Xs8ra8Xo93ckdeU1b1lKvVTYUe/
	 bgag54yGXYPDWOFTKl0yneaG7jnJ+yACAfReI8Z/q0BDRfOp4QG3F3a0XkxIguRZKsP90
	 jNuPy+x6L5AEE3kMebVy45XXm5i+d8VMhqyflT8ak9V3nhHM8M2kViX+OuLDMpw7pzUBW
	 7WOQi6EmWgulJPItu3gvxdm2Ye+koA1FMtcBs/HqwGgANOpPJCTh7IjoE5hlqpqvEuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795925779;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DqtUyU+vikwvf3IhJl3omjghmDpK71N85I1LwaEcJRM=;
	b=nL76SRcRfoMXBLarP0He1c6N3+GXvYkWouufgYgLGDBSkDNL77Yi7d9OOY35Wi+vgQd9
	 rvS+VebGBbTu9pUCq0Pm3hV838YOV2ZhVG6D+nvdpzpUhpJW4LW1zmmebrKND8cpn6ymT
	 KYn+GIvKVuiqb91Sr9OyCMzLgkUqn9rZoTrQT3infS/0fyqQI473QTnS8JO95oJ4Z8QZU
	 pLMtOI0Kc79yTaylWdSCu9bj0lHurKe8woae455SJaVhz8eJeh3GCUUr2QVY5ffCdYR8r
	 V7vVlGYZdLmmz4ys3dxGqexr7ZG9hptWSnlb80QNgXM2RHPG5izOkiQLKDw3C3gi7lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3F9+d4y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDA5606A323
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 04:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3F9+d4y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 761FA1F00899
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 04:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795925778;
	bh=DqtUyU+vikwvf3IhJl3omjghmDpK71N85I1LwaEcJRM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=D3F9+d4ygPU37CtOZQ+5ZySc9HFEC46eZySzd1wCv0kYQE2U8V4ubHVLeuJ5QQhTr
	 gqBFg2ESQwtX3a1iqAlGEzmvjhh3TFPE12BTMBtIXQm/c8CqubPy4hM/L2SvA4o9s2
	 i/XkMjcXivFqM+5QK1sBGqCorTflOOLR4YebdB85GHwbo5ENXbjSki9ky5dpj4BSef
	 3mBUCHB2EK75QDegLQ3AuDfgFOFbOKUWFgYQGTzSHGUHly6Y9OxL/FaXStMM2Cev/v
	 icL1VL1XxtyyH0Efw5EfsM/nZ/h4MrkwGn7XPY+il8p0YtjJDwQM5bxdUlrr/U3Pb9
	 Omrq1fadCA3pQ==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so12400715a12.3
        for <linux-cifs@vger.kernel.org>; Sat, 28 Nov 2026 20:16:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE9MdfmGsZK0EBYhYR/lxFkVdCBg6ejrXe3McapKsbMnfDSsDkJjtemtr2Vo2cKobtOBWalI741XZiG@vger.kernel.org
X-Gm-Message-State: APuU4Z/1kvtsrdQC1Bwsh1VMm00orFun+I/xl6dnGETxVLHaInBzRL+Y
	JGcZA34EwRso05ch+7uE0fr6SAFTDqQvphMg0RpNKd4oD14qlKAdUd0lsh1Qa7uBv+JdGGAMcOq
	5a7OnMltnPUkM3nFQ1A/eepAMRSdM7Rg=
X-Received: by 2002:a05:6402:1e8e:b0:6ba:5993:cec5 with SMTP id
 4fb4d7f45d1cf-6ba5993f458mr19038880a12.35.1795925777091; Sat, 28 Nov 2026
 20:16:17 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795794871.git.metze@samba.org>
In-Reply-To: <cover.1795794871.git.metze@samba.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 29 Nov 2026 13:16:04 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9E9Dka_=0VfzFAXr+QTFpyaZLmzv3LvcjW_PerTxhixw@mail.gmail.com>
X-Gm-Features: Aa3M54p9HJI1LppcwBVV-WnSgWFr1ciwZFzOfNHWitcZ9lrBFzA6EEUbs9K-GbA
Message-ID: <CAKYAXd9E9Dka_=0VfzFAXr+QTFpyaZLmzv3LvcjW_PerTxhixw@mail.gmail.com>
Subject: Re: [PATCH v2 00/13] smb: smbdirect: urgent fixes for teardown races,
 sends and MR invalidation
To: Stefan Metzmacher <metze@samba.org>
Cc: Paulo Alcantara <pc@manguebit.org>, Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
	Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org, 
	samba-technical@lists.samba.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 1:40=E2=80=AFAM Stefan Metzmacher <metze@samba.org>=
 wrote:
>
> Hi Namjae, hi Paulo,
I=E2=80=99ve been checking Sashiko=E2=80=99s review of the v2 series. Could=
 you take a
look at the findings? Are they all false alarms?
