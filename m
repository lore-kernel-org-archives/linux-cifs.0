Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387164;
	b=eKmCL+T6Ltklz3uKz7VLbgK/JiTw/SBd3jOYfo0B7YES6oOz50p8rr8XJb9OXxqtQRH7
	 bOgjSMjv7zXEMljOtvsj2rSZvQEB7/ZKfpbRQwjv4Cfqx7f4cC2zlN+edLwm4q9zWF3ri
	 AvDaAx5bskCJyxKBjmrAwjn3XfXm5ssLdA+Y8CxBI7XP5JKZ593EWw2HY53TguEyS+bdc
	 kd/673deFcJqPArH5lxIJd5Fc/MxWkbAZs0nVvZcFMBGp4WGUlE+UVbwCqgbgaTs3O5Mh
	 X+SJ3ayT/RFGAOpF9j2EmK/nZ4Xf1QIZnF8pvztJ+4CwooPxqqfxaNxVZ+mrKXGTjUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387164;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uyk/AHcztOxdLtpaTgxefChiOcA1XprIOV3zKeQyOT8=;
	b=1ks+aXZ92C9QuS2OVMCEholgFCUXBNmGaFBAJu+dcnMArbjCrX15aaqLqOyp5Y4ITfMj
	 nUtKhlJcfh/fyLPXwX9LoWJyDdDE9HdheiomAW5WMYQBJ/PDv7pzgZxKpzy6iiV8edJRU
	 /V1TOmK62cfPiJ3M7wqIFfnlTncU+qWn11LuIM5dWozbycxBaKqhzMQcIVJdWyBUjGlzM
	 AllJnGZWol7H12ejl1o4VbcIUocsay0DLABCpYczHGV5gGM8QFcSd4Oe0jMnbzerbE7mV
	 xayZ0JUAY38dSRBprCrke27zpTEsJfC5wdweIQOx6EUvcjig8gqCt2iKrc+IfI9LVzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRKS+Wyp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A97F606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 02:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRKS+Wyp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 653AC1F01567
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 02:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797387163;
	bh=uyk/AHcztOxdLtpaTgxefChiOcA1XprIOV3zKeQyOT8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZRKS+WypGKh+YEOjPLrEDm//aw6jVRl8lDsVlqgqcr95oIHAKaz9myr/gkhRoa8xk
	 C8Hsom+iBGAs9NOLCL+a2obalFT86y/kOpf1TfdDzMw4YaJQiGWTDz5yctcQiZqT92
	 PS/ZBoQqlG6igs4pwxnRCg42FALfRxtuIJIYMDZmvw8f5gRYalJ0ndkrMLgO77lYsC
	 P4WlkgEnSHtbF6H3veeMYHLWbfOZ3LlYTlugAvS89FABLwpaApqjgIDwAkOT9o+b5P
	 kVszcpOxjCvC/G8onWjTv1K7+XmsWvs41fzsW8Pe/FuzdX8XATDUuOpp0FSWWxA986
	 sjjQToVq+ooNg==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55ca0025c1so253913566b.0
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 18:12:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG78UPF7gOufaWz6dVs+2BE1ESh20Red82gAIA51fBXxEyy8trdAJNoB52HArx+GW76LKL6M7PnEdBJ@vger.kernel.org
X-Gm-Message-State: AB4q+uEFUDlFUTzH+5y6DrgQlDfONgQ9XoP7uw8rwtqiBbtly51kWClV
	KCluC7WJ3fiSFpsJzbGNI9xsvZkFYr3lcjjm7kDsUgnZPEtQuGnebm/m1dd+aUVa4+cyAN8OtNp
	+y2a3enJjIfmS1Ckgd4PcnJru3MhJHlI=
X-Received: by 2002:a17:907:9446:b0:c51:268c:a129 with SMTP id
 a640c23a62f3a-c567515ec1bmr41846666b.25.1797387162098; Tue, 15 Dec 2026
 18:12:42 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797337087.git.tanze@kylinos.cn>
In-Reply-To: <cover.1797337087.git.tanze@kylinos.cn>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 16 Dec 2026 11:12:28 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_ByFy2im-QSpxywq_rz-y487+6h5M3csAft0eq1fsMgA@mail.gmail.com>
X-Gm-Features: Aa3M54r3PtVRAIydujo_nWTdLE3GB2cLEkrDiwebE1ISNkr3lQpcGtF-zUsLIrw
Message-ID: <CAKYAXd_ByFy2im-QSpxywq_rz-y487+6h5M3csAft0eq1fsMgA@mail.gmail.com>
Subject: Re: [RFC PATCH 00/29] smb: support SMB3 POSIX v2 namespace-qualified EAs
To: Ze Tan <tanze@kylinos.cn>
Cc: Paulo Alcantara <pc@manguebit.org>, Ralph Boehme <slow@samba.org>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N <sprasad@microsoft.com>, 
	Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org, 
	samba-technical@lists.samba.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 9:43=E2=80=AFPM Ze Tan <tanze@kylinos.cn> wrote:
>
> This RFC series implements SMB3 POSIX extensions v2 negotiation and
> namespace-qualified Extended Attributes (EAs) across fs/smb/common,
> ksmbd, and the Linux SMB client.
I noticed that this patch series contains 29 patches, but only 19 are
visible on the mailing list. It looks like the remaining 10 patches
may not have been delivered. Could you please check and resend them if
necessary?

https://lore.kernel.org/linux-cifs/cover.1797337087.git.tanze@kylinos.cn/T/=
#t
