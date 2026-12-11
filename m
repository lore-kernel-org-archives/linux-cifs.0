Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033574;
	b=yKcmOGNHcc0KG9OhSArihNaU22LzT2aNfuptyDcZrnIgmRYaKmXkfwSMHp6CcfafXqf3
	 xRrQHtiNqK/mLmQUaKl1s1ZwyaHPwOQYmQ957EULEE+Nzt/8YPbY5epaoV6AwCPdgkMck
	 byA4zdSoR/nIawDTHvplHu9AAPs8Sx2hYYYhGMloUd85J7BspjapFE+PCPyUQombifD6C
	 ui9PWDVJXv21TMaNiDvfbrNOmjD7APSVKm6Ul1X18p7+Kd8OeUCXPod/6IuzP1Soy/ofX
	 idrStVbS8kzURc+ZuQUJdw0gXeGj9esYsRAksrtRU5iZnBabV7JbK7YJnjzEl0M319A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033574;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=wwI1tkdG8VQEd7kQjrVV6nASH7HOdP5DlFMwbwW4LW8=;
	b=sUXVbuxBq4zlYPnGmOcQMWtLT43krWjcp0lSBXlmqClv66CBM3TxCp90Zh//Itu6Bh74
	 ayOA+vLxw4/Wapq4/wiXnN073R18A1u3Jr3+2L+J7WcKDIsxsh1MwXPeCYVvJUL0pOpf8
	 SqAlT7xWizPMoWHg4cD2aSXp8X3JThjaiQ7ROEThYySvfZ9EDQvjJJrRjZ+yPlVFpib14
	 UsnpEiUxHARW2td46BW+bVzi6kHDpPec1TBGdL/KQuM9MGG3UE7bESYd7u+Y4VR/lvJy9
	 kZ1FC9GWOrmIlmAhDUgNfUljCs1YS3qQAbarmLv2DFOq+X6wuzA9XIoKSld4jEFfnKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edRmvy7Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C1E606A31D
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 23:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=edRmvy7Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733661F01568
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 23:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797033574;
	bh=wwI1tkdG8VQEd7kQjrVV6nASH7HOdP5DlFMwbwW4LW8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=edRmvy7QnbiWrLaU8zqJjug9ufp+5cYG7biPSCuJwttN0mrc+d2RtUFB9Xir9ESPe
	 nRHvyumEWLr8a2cDI1s4mDEssIsDRknjBUKO3agoISuQQMdmdWUFS8Hfpmcsk9hnrm
	 ZNfo0xbbKdlei+ySM+PgQ8wKXpuyZyw94U9Zaoio8jAGZbGeCb2rxAlg2S84iV7V5F
	 rSVedxqzrKTDyNTE6oAgNzdZVSRIA/A+kuYsMVpafRpN4XpsiTLSS9EfRgVbkPiZ3a
	 +ZRsZGT1LGGw4DmDKddtXVsc6tsRsDMLVksN+CTGoJNJpV37H8QraNl+E5A7u8GtwP
	 RdifCgnYS59fw==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c516a574bffso255673866b.3
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 15:59:34 -0800 (PST)
X-Gm-Message-State: AB4q+uHbr4z2krpHnNHjOh6P7zr9CgoaAzNVpoUI8vQBrYMY8CygdjYH
	uzuCutWVpgPsFoeI8Lx7Lx0alvIwacIaM0SiAzNBijsgjMPAL2tl0ER4uAQffO4kYD+MLnue7vX
	k2exwS7s/FSsNJX+8f9ROmOL7HswvD94=
X-Received: by 2002:a17:907:944e:b0:c46:8913:d89d with SMTP id
 a640c23a62f3a-c55d10f1abbmr305330366b.14.1797033573119; Fri, 11 Dec 2026
 15:59:33 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209140737.3261698-1-metze@samba.org>
In-Reply-To: <20261209140737.3261698-1-metze@samba.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 12 Dec 2026 08:59:20 +0900
X-Gmail-Original-Message-ID: <CAKYAXd95R2nnDcWrQbKApE8U9dz=0g4cumbkqkPSgsR3TJOWSw@mail.gmail.com>
X-Gm-Features: Aa3M54pskq4uxriCpdBbp30SRssKXrea8W4yTeBdFS18I5YOq3iYkteLawnuuSg
Message-ID: <CAKYAXd95R2nnDcWrQbKApE8U9dz=0g4cumbkqkPSgsR3TJOWSw@mail.gmail.com>
Subject: Re: [PATCH] MAINTAINERS: add the trees of the SMBDIRECT entry
To: Stefan Metzmacher <metze@samba.org>
Cc: linux-cifs@vger.kernel.org, samba-technical@lists.samba.org, 
	Paulo Alcantara <pc@manguebit.org>, Tom Talpey <tom@talpey.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:08=E2=80=AFPM Stefan Metzmacher <metze@samba.org>=
 wrote:
>
> The SMBDIRECT entry has no T: line, so neither contributors nor tools
> that pick a base tree from MAINTAINERS know which tree the patches for
> fs/smb/smbdirect/, fs/smb/client/smbdirect.* and the smbdirect headers
> go through. E.g. Sashiko only tries cifs-next and linux-next for a
> series that touches the smbdirect code next to the client.
>
> The smbdirect patches go through ksmbd-for-next, client side changes
> sometimes through cifs-next, so list both trees, ksmbd-for-next first.
>
> Cc: Namjae Jeon <linkinjeon@kernel.org>
> Cc: Paulo Alcantara <pc@manguebit.org>
> Cc: Tom Talpey <tom@talpey.com>
> Cc: linux-cifs@vger.kernel.org
> Cc: samba-technical@lists.samba.org
> Cc: linux-kernel@vger.kernel.org
> Signed-off-by: Stefan Metzmacher <metze@samba.org>
Applied it to #ksmbd-for-next.
Thanks!
