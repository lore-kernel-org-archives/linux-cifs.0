Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213141;
	b=fre7p2Bq84j7517bXpFi6hiA1R+LQ59wfAQGVmF4lPQ/oT3xyLg9pZx8728jAx619LhG
	 DYEi+V0kVa8TNbHeEU8+RJw1tbA9CQCtURWAgfkYOLAyL03TH+iN5ZIwNZ3OnDSx5C6Ix
	 XPqfwdSUbRwuY0d+cJT2tQXDKS5qhopIv8NkMUqnr3ZKXi7mco9jqXVD75Wni8OaYJPgW
	 KmH2GxQ10UiuvyQwIAmyxUvUtPmSwms3J6yf4+n8pY5N+KugezxRbN/+aKplpZp9QvPLV
	 rIXTaxvXOqwe7ISKzCm7FOVeB3v95iVje/MlRWokMoGA+x0Wmu8cXXE2MMv8+KEUt0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213141;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=bhB3i4SqJQuf2hGy8GO8va21fL54iG/h5RqI1xAnsTA=;
	b=BwyfysJoiCCXIGAT3UKCy0yKNabwqb/R7ADosk1sPXGYDaDDrqzaWSHvalpDY9Z5A6L0
	 e2PsjZRABpwULU8/RPk2xRG2IYRA+RnF2oAZBMidI419cmuMya9rwGhy80wKOcyDOW6v8
	 +QinX9Ss3RtEVlumJykQ/TVKM9wzAXjBvnZDSogBuI6QyF0a72CzQ3hdnQ+SLZu/r3UU8
	 Si7E0+rbS8XLplIpedBdQNgM1WDyAD/KAeKV8fBBcqWkMF7iMbJhps+herkAJu3s1BrBN
	 N0vyaootEP7xaHeozgjmGOuInLJzTNzA4OE3IGCuvdVk9g5HPU86OS50jCsYB+mt+nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fD1BDeSD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A69606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 01:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fD1BDeSD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17C871F01566
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 01:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797213141;
	bh=bhB3i4SqJQuf2hGy8GO8va21fL54iG/h5RqI1xAnsTA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fD1BDeSDcYDWIDSpa/cdUb/XWa/ZA27wn5dBS4LCK87w1bRmt0u4Z8c4CK3IjuqF5
	 nMn97HBXnLod4X6ys46tP+3KWYYkc4xu9kmILrJtMLoeO2N6Mi1Nf+7uYq30bzX27g
	 JqntE6jJUPVjZNelihhkKQ9iTev9hShh+sFG1Cy5fOX3Obzz77Mn1FKu4wDrCZvijM
	 +pb2Ulw2R3VBznklLcij/8umXiEvjrx9nzRI2xOxcLaCzn7Cq5yYLY4CFoxHINwXpA
	 l9dVtHeHReNv/bSl3DJV1aNMuGXcgrCeSvxltOJ8eTqh+/Rp5+WUJ1y0BW2sow3p1P
	 CsfzgInO0x8Wg==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso2750621a12.0
        for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 17:52:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGa7Im7SlEOOORwCMvMhgPCy7V7KcRO8YJz3LPs78KcXMn4cHRPlvabvxsrYBAubwGuBW49CISoRkSx@vger.kernel.org
X-Gm-Message-State: AB4q+uGL9ZEYWcmwwoq2BZC2YOROPrKclpWCQqnC0DViMnqMv6srB5Zf
	KnSPjsolgXTom+LmWhP0I8PhObS3top/Qr0OtGnu7ydCniRGcG9YxWvW9r13YThN9RBcgV4iGjJ
	DgEwqIhd2m4EVa5POJz1ccVWUq96c8V0=
X-Received: by 2002:a05:6402:c748:b0:6bc:d93f:b63e with SMTP id
 4fb4d7f45d1cf-6c30c0550cdmr3163740a12.7.1797213139748; Sun, 13 Dec 2026
 17:52:19 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213083424.422715-1-chenxiaosong@chenxiaosong.com> <20261213083424.422715-5-chenxiaosong@chenxiaosong.com>
In-Reply-To: <20261213083424.422715-5-chenxiaosong@chenxiaosong.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 14 Dec 2026 10:52:07 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9x_k7_Z6NjJ7iD4i9xEKVhWz1FivE7xU_bsB9=BWoP0A@mail.gmail.com>
X-Gm-Features: Aa3M54q6E_GlCCRTvd3dOqOXRMlJtUgJ5X13ag0TefqjtuSck8oG8mEopvrSXbk
Message-ID: <CAKYAXd9x_k7_Z6NjJ7iD4i9xEKVhWz1FivE7xU_bsB9=BWoP0A@mail.gmail.com>
Subject: Re: [RFC PATCH 4/5] smb/server: limit stream information replies to
 the requested length
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: tom@talpey.com, senozhatsky@chromium.org, linux-cifs@vger.kernel.org, 
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"

> @@ -1171,10 +1178,12 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
>                     req->FileInfoClass == FILE_ALL_INFORMATION)
>                         sz = min(large_sz, sizeof(__be32) +
>                                  smb2_query_info_rsp_bound(req->InfoType, req->FileInfoClass));
> +               else if (req->InfoType == SMB2_O_INFO_FILE &&
> +                        req->FileInfoClass == FILE_STREAM_INFORMATION)
> +                       stream_info = true;
>                 else if (req->InfoType == SMB2_O_INFO_FILE &&
>                          (req->FileInfoClass == FILE_FULL_EA_INFORMATION ||
> -                         req->FileInfoClass == FILE_NORMALIZED_NAME_INFORMATION ||
> -                         req->FileInfoClass == FILE_STREAM_INFORMATION))
> +                         req->FileInfoClass == FILE_NORMALIZED_NAME_INFORMATION))
>                         sz = large_sz;
>         }
>
> @@ -1186,7 +1195,7 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
>                  * Leave room for the padding. kvzalloc() zeroes it.
>                  */
>                 pad_sz = ALIGN(sz - sizeof(__be32), 8) - (sz - sizeof(__be32));
> -       } else if (cmd == SMB2_QUERY_DIRECTORY_HE || cmd == SMB2_IOCTL_HE) {
> +       } else if (cmd == SMB2_QUERY_DIRECTORY_HE || cmd == SMB2_IOCTL_HE || stream_info) {
Could we call smb2_rsp_bound() for QUERY_INFO requests in the common
sizing path and remove stream_info? The helper already handles
FILE_STREAM_INFORMATION, so this avoids checking the same class twice.

>                 unsigned int len = get_rfc1002_len(work->request_buf);
>                 unsigned int req_size;
>                 size_t bound = smb2_rsp_bound(vals, hdr, len, &req_size);
> --
> 2.55.0
>
