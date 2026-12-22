Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939399;
	b=rByOOnf8uNKpsGMf2pzuBiu0/vpgRjCbmEmkkwEQOUkdTP+tmIZvE7cPcIZUZ8BTSk+H
	 bvr6D/bqgVy3GYE1D5vq4sO/GJVOgky/zFXTsya8sdSvzzeEAYqC/CIONNcRCxTGMv/Zy
	 Y4Hphpqpj2aZWc5U5pVmFXmhTlXt1aaUAtwtr1Hwvw7UIFE1paAH89uGkWT5hhJdSelkI
	 /xfecccMn7AjfTwgRZOJvVDpng8JXAJfN1e0ATEfh6BOhdqg0javw8z7rxJa3ehdzLSdb
	 LEd0P5POEQPSNkmmZCDRZ+ciAQgPDLk9cyuVIYTuOhiAeOAY19o/2HhlofXCpw/kW/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939399;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IB6Py+Nb3ucB1vsumTSqCO3mMwUE0wc6ggr08PSdztc=;
	b=sg3f4CpUCvJaFAthK5STT4sfYkPcvBrPpBbWLQuu1zooIqU7R12XKDn4FFfZb2CixmdY
	 ALRoJtSoUjrq/cIZxP2y4PdqBXtaoFNx3wTXUe7ndn4YGLlceDA+8GzhBAzHwVBdE0H1v
	 2MFjJOZHf8TaCuFeML7OTlyGMnHLbk+m1Z90nYXX8QY89xEdANnSDxMu9xwGLJdjn6QXa
	 MRNPWF/Ilc5RfVgEFDSMfrUXONX0DQQ2hTWPE+fW7+z2AtaWmGvmHzyCZo7DJLamzzuyM
	 Tdhzgu9+Q+BP5P6v7GDkWOtme8z4X745VvSWBjz53QuYhF7Ijx5QjlBAt6FALO2rSzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mwVP20/O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF73B606A684
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 11:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwVP20/O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DCC91F00AC4
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 11:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797939399;
	bh=IB6Py+Nb3ucB1vsumTSqCO3mMwUE0wc6ggr08PSdztc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mwVP20/OckiZ5jOm4YEUttftNVHFsCOaqxXE7B8UKMjJ3P8dre7XAibLU00B2N5l2
	 DYbnaTgoo8hRLJazGKwvMmjNMlCER1ID15y+8p7sWA3c+zGZyCrwqYYPep7Lx5E8TY
	 azcSmFeirxDTgkEBsCil7jA6i9D9YYeYFA+J9ibTyEJtcp+8mHcBJ7nA4JTfXNvvaB
	 t93XDxh0DVS+RTzyY/UuALmYkFBDOAQp/KMfqnmKO5XDyna8wR6RFfRx9XY7Ht3WAq
	 /V0Yb2D3Z7vd/KwoI0n8D8RfTuytqCahTPG3lnIoRMt8wxnoTVQdXpNPrnin0YfX8W
	 qBi2/6LeOJVkQ==
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6cf7fdc7806so642659a12.1
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 03:36:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGiAcNRwiU7CFyQxvcCEGyPxA81B8j62t4X9lTyYwATBP9U3DPwkMH7KmaGx/fZAyamua9yOtVjunlf@vger.kernel.org
X-Gm-Message-State: AB4q+uHy+Yg7pGVoRveGwSKs1wd/1cPGbRi0FwTXKtdaiN+mw3ei6GBl
	PA4Lm2hDCFjpSRg0DoIiKpwl1gnT0rEqgr8i5JpHoebQYZ3bcjY2R6tdLZE2hRfI7GQPApaqTEI
	RlWtBQW7UspUc9+dVlpARsui0N8hBMN4=
X-Received: by 2002:a17:907:3f1e:b0:c46:b9b0:8e8f with SMTP id
 a640c23a62f3a-c59ea826490mr117723766b.41.1797939398181; Tue, 22 Dec 2026
 03:36:38 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222102030.2001-1-fleyah33x@gmail.com>
In-Reply-To: <20261222102030.2001-1-fleyah33x@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 22 Dec 2026 20:36:25 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_ViET9vzNJuYM9Ee6AFg7otZ58jEnsDZdJzv4D-3eijw@mail.gmail.com>
X-Gm-Features: Aa3M54o7myP3WsydzZ77TAww7pTU_5Bywx4XJ0EMK-NWuj51eVHZYHuWPGonsD0
Message-ID: <CAKYAXd_ViET9vzNJuYM9Ee6AFg7otZ58jEnsDZdJzv4D-3eijw@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: check veto files when creating a hard link
To: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 7:20=E2=80=AFPM Hasan Flayyih Abdullah
<fleyah33x@gmail.com> wrote:
>
> smb2_open() and smb2_rename() refuse a name that matches the share's
> "veto files" list, but smb2_create_link() does not check the new name.
>
> On a share with "veto files" set, a client with write access can
> therefore create a hard link with a vetoed name, or replace an existing
> vetoed file where the file system permissions allow it. The returned
> error can also tell the client whether a vetoed file exists.
>
> Refuse a vetoed link name with -ENOENT, as smb2_rename() does.
>
> Found, and the fix and this changelog written, with an AI coding
> assistant (Claude). Tested in QEMU over SMB3 with and without the patch.
>
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
Applied it to #ksmbd-for-next.
Thanks!
