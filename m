Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212887;
	b=4RHZ3sn9YXAbx8GHmS9crine3yu28A4Wa9+knsUFcdf9j8ZerUDweBLB45m08oxi3gP5
	 yLOWE4WlxcqiZD1xCeLyfOzYdVw0gV0LM1i4qkgDnYiA3FoK3G5BamcvpzR5/sGikbSq2
	 tkHQT4+SuC67AVKqN8Vh72BLkjRpb4LH0/ZRA2rFnQ6EfqqayYYr9sVigzXdcdtfPfbb4
	 d59eCYtzgoY1d66CdL6SyXlvRJQ9v967SOZDLBnTCRKuclpsNzog/DFBSszZJ8Aevgq0m
	 a2J1/tyJUNfBnIr8WjQkkRz13AI3aZJFXrhgXJoIuESYxSnNJJg1mggYXnWZWoVUK3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212887;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=AnuEAg6JHbDLOc+1kqsGHj2D0dQgxGJS7EppAHRmGIs=;
	b=pwrGqRZ6Qx98ptlL8YV1lMmIAeyICORnd25dv2DMY+lMwQI4yXAU901WQ6wm932fVVdc
	 QWQZ30pl4+BiVpC+RJOKm0eOj2hxUVLYCsL9QjedamzvgClcS+umc95UA4IOw3HbQsWHH
	 bVz1NDBgF65mBxTSlTm/GPxU19hpbbobEvdoExbp7qobHFQYYOu2tz9ye62NMnTHHk+wu
	 6e4g9/u0u+wyfurmzwuDi7lzCCi0BimuPkuPdbOQEadkAJMHjT1eJUrmBDCKnkpn3c/ea
	 bB5tbKb0ja06N4wfTcs44+nO7z73aCVxEt8h9/32h6c5Exvt3grynx3zz8O0mJhODPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gs7B99os;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19016606A32E
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 01:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gs7B99os
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E21721F01567
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 01:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797212886;
	bh=AnuEAg6JHbDLOc+1kqsGHj2D0dQgxGJS7EppAHRmGIs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gs7B99osNC8uP9CX5WLZTa8CvLyRPXa7+m+6jWUp4qYTizpO+ndNIUg8rZcENexny
	 4zuDWb1n9f2buFF49R7XzWPRWytrQ/uoCnfiHGMORNjZ3yB04ZaXG68eW4eiyu25M7
	 FT1sOLloXfcWCH6531MHqS8LwOjHaT6DQRMi8PjI7v1HYNDrPnn6G9NSDD9fKfVtSB
	 EUT2Tf/HiVxUIAmJiiEUfvNAm65FYlwNc8VEikT2Q2BGxw7tR7CDNLsV15qTF0p0e8
	 oyVuCJqMi3W/GHGENAreL9oMCJky+pVb2HLaDvbbACyp9Qi1fiXbagz29X5d23MTA0
	 TlLBkI57HNcjg==
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so3914056a12.2
        for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 17:48:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHOfrIRELgTntu+jHvd1EukmFd0f0lyIfSSk2U8Mmvw7jnFfPTZazmvXFSPysVbKPP5vtJueH9EQLA@vger.kernel.org
X-Gm-Message-State: AB4q+uEJtP6dZk+DweNp2DPfyzPABeda/VZNC3MSjBfwwj8VovoaQXBO
	66X0mZMInvper9mSsq0ud/TZ1ISK5VkGAmtVH6+wEEc9VAI4GPC1G0KO5Rq5s5wxIisSvj08akT
	DCOXkj4qlRrFec/+y61uroHxjosf+f0Y=
X-Received: by 2002:a05:6402:1cc8:b0:6c5:93f7:41a with SMTP id
 4fb4d7f45d1cf-6c59406476bmr855333a12.28.1797212885494; Sun, 13 Dec 2026
 17:48:05 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213083424.422715-1-chenxiaosong@chenxiaosong.com> <20261213083424.422715-6-chenxiaosong@chenxiaosong.com>
In-Reply-To: <20261213083424.422715-6-chenxiaosong@chenxiaosong.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 14 Dec 2026 10:47:52 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-CHfa-oiWNzRdCZr4RRKg270_u6kLAAkHSJuUGi_nbuA@mail.gmail.com>
X-Gm-Features: Aa3M54qY_VtbQd1M6fjwUuQXONNWxNdHGdXTtXr9Q3GRad1JDc0vtERlhhLGCSQ
Message-ID: <CAKYAXd-CHfa-oiWNzRdCZr4RRKg270_u6kLAAkHSJuUGi_nbuA@mail.gmail.com>
Subject: Re: [RFC PATCH 5/5] smb/server: bound compound reply space for short reads
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: tom@talpey.com, senozhatsky@chromium.org, linux-cifs@vger.kernel.org, 
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"

> @@ -1051,6 +1051,17 @@ static size_t smb2_rsp_bound(const struct smb_version_values *vals,
>         case SMB2_CLOSE:
>                 *req_size = sizeof(struct smb2_close_req);
>                 break;
> +       case SMB2_READ: {
> +               const struct smb2_read_req *req = (const void *)hdr;
> +
> +               *req_size = sizeof(*req);
> +               if (len < *req_size || req->Channel != SMB2_CHANNEL_NONE ||
> +                   le32_to_cpu(req->Length) > vals->max_read_size)
> +                       return 0;
> +               /* The next header offset includes the separate data iov. */
> +               bound = offsetof(struct smb2_read_rsp, Buffer) + le32_to_cpu(req->Length);
The READ payload is carried in a separate iov...

> +               return max(min_payload, bound);
> +       }
>         case SMB2_IOCTL: {
>                 const struct smb2_ioctl_req *req = (const void *)hdr;
>
> --
> 2.55.0
>
