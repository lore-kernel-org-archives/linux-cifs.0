Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289059;
	b=l8H0jacTT3XFYf1I6zZeZakX/Y6ilCV/2D27hcaIdJAg2/wecsv5XqFAwr5sSxdGw+IS
	 eU4CJQhIy2A8Mf1RA1JB6kVJNqnJBrk6uljgnd5tFWKwLwiO/GukUoFY6cKW4QGcucPDG
	 bWgIX16LnBAS9PbbrjS78Y4am97vlkO751KNsaV7xakJ9oxrGKPMqdRUUGE3M1yAtDhuU
	 3WDGwt4dW8PXdwp3RUbOF1IYwpLH2k9VaRDu+LFddtIEBkP/Rrx1JKAessLKiripDKLgd
	 y6X/pmfg9zioA9RmXBcmzu7YSSYKeJw0DHzcA87BmF3Dl1pRi3lacOL4NWKJMpRkOMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289059;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LER0i7yQCBS1tosrDATTG8sckbHxOKb0jqjJXgHSnd4=;
	b=xoq8ZcznFde1uCIn3W0ZvMMi1XD+lcs7+QeobFIGWFIcrlp/Mh9Aizs/N7kbYZWwU3ni
	 EnT10e8apMqyXULij9zkJwWbWHx+SXXs0ZHdU0p/E1NsLq3O+L7aBuXSvlsgeJqZ8XMEE
	 ZdF7cFprt1oGlrTQwtAMn7QgPxM5zlojP5Nk6npjWUF/QsD4frv8fDkFq7F7uYNQT2yRh
	 6lF3HmQUtP0eiGjJNbaIUAW7dvafyu/n4HgFvEY4/t3cPEaJCll77mqdDrZcVw4Yt4wOd
	 v0XKt5XARwBFonscKXv54zvkMYUnrcqmTFHC4XSGp1C0smyZIC+6LnV9efrfCgn6dGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrbavvOy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36CB606A322
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 22:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QrbavvOy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808D11F01567
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 22:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289059;
	bh=LER0i7yQCBS1tosrDATTG8sckbHxOKb0jqjJXgHSnd4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QrbavvOyWHVQP4dGSNIrHAW8mIljolTBGKzrwqTFSJoEm5lPkg2FCotHs6c9JxtiW
	 krLi15hXDByC2CLusisPSQfi/B+J9QrFX4EhvbikpfeG2kkxl8ASqKOGlUXsyevlq5
	 AKLGQvyyxHUweliod4zgSWBFDBrRB01kXx3cqdUHMl5RGRa2vjllx3aO/ZV8EuGMdA
	 +1gA3ajkoTh3s7MVJY9KjYwUPDBDU+aySyI4utaoETzUBTJC9Be5FHW/2ngmPljmN5
	 /2k/nMYljG44eN2aIKgzi4z9whfXrwrnHIHZOU0cZd1eVGTPh7JffAf1/x6U0hsscQ
	 eziVOUM3AM49w==
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so17334a12.2
        for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 14:57:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHU2QE1YboQjmeeatGW2yjccDVrtFFiYwKZeUopNQxSlmt5m0lKh0bfELy18oz7IxMHN1UaCETm4zzY@vger.kernel.org
X-Gm-Message-State: AB4q+uEgQrku5HKA4re0Q0HdLHI2XDM49FLzO46obI+pfpoCh2XdAjTH
	sEFbc3OeWawGmvdVa5twIgb6ESgnWc1IDZlsgglUtKicX31QahXtvXp8sT1oLhITrZdRAl9wAOi
	G/FE/CeKBqXhHT4WYb7ry1JXBgOc5O2I=
X-Received: by 2002:a05:6402:11d0:b0:6bc:a422:faa4 with SMTP id
 4fb4d7f45d1cf-6c7f9cccf4cmr60482a12.23.1797289058121; Mon, 14 Dec 2026
 14:57:38 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214115528.1001427-1-shawnq1@163.com> <f8b892c0-1e37-401c-ab6b-46361e8c561c@samba.org>
In-Reply-To: <f8b892c0-1e37-401c-ab6b-46361e8c561c@samba.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 15 Dec 2026 07:57:25 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-Y1jhX_Gj=zFjLQOE5e1=zueZn=5sVs-nF14AbcbwNfA@mail.gmail.com>
X-Gm-Features: Aa3M54pTM0hSQZ4LCs_eNBB4TA4Fklt2eqRtsQD5Ve1ItW2F0GPQGwBKFG0xztE
Message-ID: <CAKYAXd-Y1jhX_Gj=zFjLQOE5e1=zueZn=5sVs-nF14AbcbwNfA@mail.gmail.com>
Subject: Re: [PATCH] smb: smbdirect: reject impossible RDMA credit requests
To: Stefan Metzmacher <metze@samba.org>
Cc: Shawn Shao <shawnq1@163.com>, pc@manguebit.org, tom@talpey.com, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 1:21=E2=80=AFAM Stefan Metzmacher <metze@samba.org>=
 wrote:
>
> Hi Namjae,
Hi Metze,
>
> please take this and add:
>
>      Fixes: ee1b05589659 ("ksmbd: smbd: handle multiple Buffer descriptor=
s")
>      Cc: stable@vger.kernel.org
>      Reviewed-by: Stefan Metzmacher <metze@samba.org>
>
> It doesn't fix the functional problem, but it prevents
> hanging forever.
Okay:)
>
> I have patches for the real problem already, and will rebase
> on top of this before posting.
Applied it to #ksmbd-for-next.
Thanks!
