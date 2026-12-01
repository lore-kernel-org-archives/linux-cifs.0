Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135771;
	b=PbYUE44rUeHzrn9j4j00fSRtJvjipjuE6s0P9mo6BhrawG11r1sx3yU809dmUSx5qAFW
	 3cTYUZ9C7KCglwYHNT/QhNNLfypmuVsgcUoQfrKofYK2EvZcbOT7EkAW5KuIGv3qpGjXk
	 7bZJ9XxLpQmBy9uFxZ0D2qHFZCh0XNSji+1ZNNjLoqyIZ24YdlkwBS3n65rYnwcsKF4Zo
	 cCIcSkpVdftr16is5DpvSrlfd/0QtOv1HqNYYjl/Sx08mAK4OS/2g5lhUgr2XEJQ3krYo
	 V/LhyG01IG3C9nYSDSjrD/hzaMzE4KWG8NTTphfGN4snKeYkNjrS7T1BDOJ0WAPX8PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135771;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Cq6Cque4ef8i6yuIg8lTbs+sbVNLQeFcUe+kCfuNqYg=;
	b=JnT/3nx5Rn6AGxWytk0A1Ejy07iP7qDTLXDFuDfjivkIENq+rWkRSVVGhZwKwQq+dHXZ
	 oF5xi8YQzpE1iHf/HO2pUucFN8c+NKryCY5mlSjY7Hqu/yXiGZXztgU+ZFVXFRT3sClQT
	 VFAm3Z/4El2+1ngA+6iye0qaIwAmeciIj5yXBa157KNx6/Qk1O0ZryfUKFwMk4PsZWkjx
	 h9piur1RkJFTENkmL3xq9Ysv148VpMAah+b5tRA7/tssUXPDDAkAeVcm+8jm/VFPNBrEc
	 1TGXhNj/yhfwBvp+dVvUVOQUXaqyvPPF3YA4EY2mKqqj52JCo5mAypKvHuToprQ1jxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7qk5ABR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718F8606A322
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 14:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7qk5ABR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 367521F0089F
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 14:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135771;
	bh=Cq6Cque4ef8i6yuIg8lTbs+sbVNLQeFcUe+kCfuNqYg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=J7qk5ABRnfbzS7c+RKpljY4uX/MhyyvJqswcq31nKCWmhwW3kfgsqUjVo3SsBqZZ/
	 q1SKtzG545+Yyftrxuxgr+FWNScC6aOONZy1Y8JL7M3E5SlVPeWyRDJv+6PCKzehf2
	 Uwm8YvE30URG1o27w6+7D3I7Y+3WZaBEGU8eH+Gg1kq6M2ZX286Nenn6qx26XrU/Hx
	 DM3Q2wENcJMVtf5zUMCRm8jp5GubPUyZt6BK7mTkfnv1WvtEQSCCcHTPocyUzq/Pj7
	 +S/Bxx/JfSyKZhdsSvki+NXz4t6QfGOAsCtmACFZQZ+Rusu5RDiF61laBOWsFnee4l
	 slEwbVn7ATFHA==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c50e26763a4so1047133166b.1
        for <linux-cifs@vger.kernel.org>; Tue, 01 Dec 2026 06:36:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE8wO90Ylqd4/rK6DzhRksm9e6j3VEECPEjRg2JqpfeWilCIOfCXk/ykrGHeCUrWUHkXsk/Mv1y4shP@vger.kernel.org
X-Gm-Message-State: APuU4Z+1T3yin/jtO/LyMidmdXMZvir94/nG8Y6cQ5k9LkxEdrIjSGni
	gAIzWL+Rx6AaygwVU+YMBUzRucncfqQF5qpgehjp17AreOECa6sOXbM9kGYpyrl7KcHtRzxqhPJ
	bgA4SbwFtDcj8JugO8WmSwVXGrs/0hBM=
X-Received: by 2002:a17:906:ac9:b0:c44:3006:5c3 with SMTP id
 a640c23a62f3a-c513ab0768amr2162927966b.28.1796135769874; Tue, 01 Dec 2026
 06:36:09 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201034720.2178803-1-icb@fastmail.org>
In-Reply-To: <20261201034720.2178803-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 1 Dec 2026 23:35:55 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_40-6awJ9CDfB+9fx2zmzNaOtG=dOL+Jdsr8-++A31Dw@mail.gmail.com>
X-Gm-Features: Aa3M54pNkJ8zfpnTs7aWItho3cSWuzhLko_oeXYLZvUN7Rq4mCvx1J1cHZQNMcs
Message-ID: <CAKYAXd_40-6awJ9CDfB+9fx2zmzNaOtG=dOL+Jdsr8-++A31Dw@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: fail FILE_CREATE of a named stream that exists
To: Ian Bridges <icb@fastmail.org>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:47=E2=80=AFPM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> An open with FILE_CREATE of a named stream that already exists
> succeeds, and the client gets a handle to the existing stream. The
> stream lookup ignores case, so a name that differs only in case also
> opens the existing stream. A client that uses FILE_CREATE to make a new
> stream cannot tell that the stream existed, and its writes change the
> existing data.
>
> Fail an open with FILE_CREATE of an existing named stream with
> STATUS_OBJECT_NAME_COLLISION, as an open with FILE_CREATE of an
> existing file already fails.
>
> The handle gets its stream name before the stream is looked up, so a
> failed open of a stream is closed as a stream handle. When another
> handle of the file has delete-on-close on a stream, that close can
> remove the stream that the failed open named. The new failure would
> then delete the existing stream. Make the handle a stream handle only
> after the stream is opened.
>
> Suggested-by: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
> Signed-off-by: Ian Bridges <icb@fastmail.org>
Applied it with ChenXiaoSong's tags to #ksmbd-for-next.
Thanks!
