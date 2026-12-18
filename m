Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567648;
	b=0DxGQapAz490kyY8OR6YYradcgSI6MzE3LWiFM2w7VgJ7+wZE5mqaEEGaDfbvTQTv940
	 3LZF8wQEdpkbfhpp9ueQlZKC4CTcU+9berBESqNkuxOcLD8IZ9nn2V2tjjt5drGsIMeCZ
	 dyppDcVAp3RJsCFFx14RRftCldqCUMz/2hWVYETpw0Om7JT9le5js8a0TWcHfLk3UrBoh
	 eJ6Jqb5r8VcMh2iRa+1r1+6dDk2XLzPa6iGQ5ddopyN/dFOCriAKqDOz2G2MyMJPn8RF4
	 DVxzMf+lGELtT4m7yowtLD6o8x6pIWKaIrSpGKocWGFqw0YnkqNWug6HezIBZygFNkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567648;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Y7El+DXYt3U3jp84PtuRPEVGARXHCnvf+VXjAW3CJ08=;
	b=UUjeQr35NJ4dn1wKBlaRRIjRYCrPCpqmyMIntU9qTu1YDOl1iFFPetVSRdLpY4Cr2mK9
	 Ic0YRWD3ToNK4qqIlLroXk0VTFzRDrS0UCT+G03sEzZWyhZcth7t4foU6ouWCLzbTA8R7
	 UlK8EGpiOwTtJ4dxOG2H1yZ7yc94nI1mK/2mIyFZxzx25bULZptP1GHYidRnWXNAbMKkm
	 vTT7Wo1gLeqBwmxkgTFq4Ec5BoJ4FMXEkU/f3bZlv1na7g6EIJdUOsNe2CkEmekT/GCzD
	 gGYfEtVbIUrgqFxUMVbv1MVXAkrQ33KhNBh7xnTnvpWgp+WGEWPxAn0Zvf3t7PDXZxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/hsDNad";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA808606A31D
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 04:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/hsDNad
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CDC81F000D9
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 04:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797567648;
	bh=Y7El+DXYt3U3jp84PtuRPEVGARXHCnvf+VXjAW3CJ08=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=U/hsDNad/s5lN5Tn/00+jfpsGWgZ5YiIWYmC0zPESaYPBCQrmmlyhnYCLC2KSJxaF
	 0JZta76BuM0yQRfcnY/zVcir1xYwd3Gf1sLszaNCfvSL0leygv3t1EwXnfzx9DZusq
	 fLQsj9t2M+tFkhi4/J6DN1SGWe2Hlgv61DWsfydZoVeZikPD9qsGJZBuk9sqj2Noq6
	 2dEpTn/L4/jJz+F+48kN9cbQ/CwYG2FyzoBT9Cwq94jLQVqEixRyzur70MFUZw7g75
	 xwQwqJbPeWF5Ox4Z3tJ15JIuP+HwtN9FCtx8wqcUGiia9wqmYdSfWGmHst5VMLXRQ3
	 O502ARso8c9jQ==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c567956a12fso275778866b.2
        for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 20:20:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG9lSaiiZDgAHD3n5PwgPDqClTZRS6YjLCcpJ3sx4Sk0lgXKaldYoeoxwutPv/E23rhe5QZrxDO31bX@vger.kernel.org
X-Gm-Message-State: AB4q+uFR5bu4ETxGaVw71NqE/yZM06VfjXoZ1fti2UAA4GUkiz8zQCU/
	fuMnA9LO4UsCKm3UUtx73Xk5B+IqWvkIa6e3dxadxIiStQbRhsh2ddq83i4oioaMq4Z2KVMMQB4
	3KReDWgT2MJvcl75cTn+jfuFRZ+UEvyo=
X-Received: by 2002:a17:907:d28:b0:c46:6a50:40c2 with SMTP id
 a640c23a62f3a-c56a3767caamr264080766b.39.1797567647213; Thu, 17 Dec 2026
 20:20:47 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217130357.2740874-1-sashal@kernel.org>
In-Reply-To: <20261217130357.2740874-1-sashal@kernel.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 18 Dec 2026 13:20:34 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8dv=B9-5Bks1QsXCK4hdjVwQ_jS6323NP7QkVDxD9C_Q@mail.gmail.com>
X-Gm-Features: Aa3M54o-KgO-BodV3KdR5LtBo1v7kDuqrVZWhVE6W1xJtS9jZoHt8NU-eJ7I2o0
Message-ID: <CAKYAXd8dv=B9-5Bks1QsXCK4hdjVwQ_jS6323NP7QkVDxD9C_Q@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] ksmbd: destroy the request workqueues after the
 transports are stopped
To: Sasha Levin <sashal@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Hyunchul Lee <hyc.lee@gmail.com>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -619,6 +621,10 @@ static void *ipc_msg_send_request(struct ksmbd_ipc_msg *msg, unsigned int handle
>         init_waitqueue_head(&entry.wait);
>
>         down_write(&ipc_msg_table_lock);
> +       if (ipc_msg_stopped) {
> +               up_write(&ipc_msg_table_lock);
This also drops RPC_CLOSE when IPC is stopped, leaving a stale pipe in
mountd. We can send the RPC_CLOSE request to mountd even when
ipc_msg_stopped is set, but do not wait for a response.

Thanks for the patch!
> +               return NULL;
> +       }
>         entry.handle = handle;
>         hash_add(ipc_msg_table, &entry.ipc_table_hlist, entry.handle);
>         up_write(&ipc_msg_table_lock);
> @@ -630,7 +636,8 @@ static void *ipc_msg_send_request(struct ksmbd_ipc_msg *msg, unsigned int handle
>         }
>
>         ret = wait_event_interruptible_timeout(entry.wait,
> -                                              entry.response != NULL,
> +                                              entry.response ||
> +                                              READ_ONCE(ipc_msg_stopped),
>                                                IPC_WAIT_TIMEOUT);
>
>         down_write(&ipc_msg_table_lock);
