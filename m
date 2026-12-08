Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717274;
	b=ZOVUFbDzoqFONqDDXoEx7meoI4T0aVvYOLR5ORkEf4UU9NjtxWpR1iLUFGeJXS4l+S0E
	 ktIU8WnEKDghgWIyfXOgIX2QXDs97jVlkQUVqJi56NUi3+ibqZHS6x3RU2xMOd+CbuRd+
	 sM5AaFR1igMVW2ZHEszrwIfzfMo+w3ELtkzKwrm7dKDcZC8B7k6koZg0MyWkWq/ltQZyf
	 ebeTQp48eAWFrlVez5PHfjP44GkJTJ99G/CDswZsaPneM8/T/iPzox1w0qpfWQB3LCXV1
	 cAhIbmzt2CIibJKaRiEQmw70bebzZvcVEJGjBQaJsF24YnnyQSJlVyuxLYQY1CHS1Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717274;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=IC030rOafUWDp20oq8jWqoT38hn1z8sy1RJNXKVfyrw=;
	b=AS5UKUorjRvgJtd8AuH8rdCU1o41Hvhn3pN4dEQe3RyzQAlDPzfT403DDwU/dPZxd/dp
	 DGAavpFF1tB3Z4NSiTPIrzFwXFq3VoVQZv2DVeDD3DwU3YzdH01yufgNT7wPo6m0Wl/JK
	 PKIIpF/v44aCkB2Vunt4v/RPbAHz1nGhnbmOSC2PPqLRmcgdEPcjLv+VuRjfIF5BjXJys
	 fTgiwfSEFHO32MDK/aPmY2bA2biyfitNt/82M6DnGAAAYFePHHgXw2c4ePG4f0jaNOWRU
	 AtOQ1U778Qd6RhO88DPLyRYaJiTA70twXCMUtnVmuLUDNZqNxWQrhDDd0gVMSCBiboA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9WWglEp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F22D606A31D
	for <linux-cifs@vger.kernel.org>; Tue,  8 Dec 2026 08:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9WWglEp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 268A61F00A04
	for <linux-cifs@vger.kernel.org>; Tue,  8 Dec 2026 08:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796717274;
	bh=IC030rOafUWDp20oq8jWqoT38hn1z8sy1RJNXKVfyrw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W9WWglEpy7+EY+KKTrBbBwnPAuuzfp30ObxEHAEdI+7eXnFBUcFZ8LY7fMAAp9Jjv
	 Cj4EiPvmVE2epTAOJ7Zj8RUQ+u8CHD10fLm4dJDLXrzO2LC5gaGDra/DDNwL0mit4y
	 5lNmAvEy3LWGoTACI3mVgwwbe2PMP8Z+iryILZ0dCHCixPHuGgJ7jaRyV0DO79HZDC
	 w489G4ENShnk0TCB/LZagpizHsbcrHn7arQuGESQgO4SrvpuGytTswP7KJQOJFyAx2
	 mZ6rAohoP3V3IraTAlREaAfsrG67JO8O+sYpn5f7NvrDqdbHV57Yd0IpxSMoS7Tz9a
	 qAlbIoKfl6P3g==
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso5288432a12.3
        for <linux-cifs@vger.kernel.org>; Tue, 08 Dec 2026 00:07:54 -0800 (PST)
X-Gm-Message-State: AB4q+uEvWu9kFPH1qinSLzcXr76AI60uRPt1wfSptNcxd8ue8MZSdfJZ
	4CjltaPOSXdDHQtVd8dzTuVIwrVANpeiqqLM4eaJHPX2lnMt/OU+84ewzCm7q0O5gb58gTyx2PY
	HeMfx7R8ldB+Jw1Vnf/lez4JW1x+ixbw=
X-Received: by 2002:a05:6402:c9e3:b0:6ba:1347:5cd with SMTP id
 4fb4d7f45d1cf-6bcc04e445dmr6742640a12.2.1796717272846; Tue, 08 Dec 2026
 00:07:52 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201103834.2280954-1-huiwen.he@linux.dev>
In-Reply-To: <20261201103834.2280954-1-huiwen.he@linux.dev>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 8 Dec 2026 17:07:40 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9GkEaaMjEFHnS3Vz5FZYkeUHBsOk7-h1LkKLn57sz0Eg@mail.gmail.com>
X-Gm-Features: Aa3M54rfPbyh7tUKc9kAna30nJXTcYEtPYM6y-8gCb_ySCx61DLB5Y87kDwm1PI
Message-ID: <CAKYAXd9GkEaaMjEFHnS3Vz5FZYkeUHBsOk7-h1LkKLn57sz0Eg@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd-tools: add the "server request workqueue" option
To: Huiwen He <huiwen.he@linux.dev>
Cc: linux-cifs@vger.kernel.org, stefan.chulski@broadcom.com, 
	chenxiaosong@chenxiaosong.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 7:38=E2=80=AFPM Huiwen He <huiwen.he@linux.dev> wrot=
e:
>
> From: Huiwen He <hehuiwen@kylinos.cn>
>
> Let administrators select the kernel workqueue for incoming SMB
> requests through ksmbd.conf. The global option accepts "percpu"
> (the default) or "unbound" and takes effect at server startup.
> Fall back to per-CPU for unrecognized values so a typo does not
> prevent mountd or other tools from loading the configuration.
>
> Pass the selected mode to the kernel in the last reserved byte
> of the startup request.
>
> Signed-off-by: Huiwen He <hehuiwen@kylinos.cn>
Applied. Thanks for the work!
