Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164340;
	b=FpBKYylJ3OyNIQ9ddhu+e+WfebR6xD9/RgjXQc24KRdt+LvjD7eLs70WPBq3jMlu3qWA
	 9qs3zjoqw00oGTiwlPQGHQnPgiEPgBJR4qhgTzbN62r+k523nUo8LSLrVfv/jDFehZdQE
	 dV41MmuJKXWGWt5FTuIi/gOoV+czBsfLLX8b0Pyd7wT/mWL0hWjjI6kphkDg5rzjjth3d
	 BdrYqjKsw9iZyGVj1X7p+gpOOZx4NmAmj4zM4zyrnUAAwYvpNG/ltN65ASPGV3Y0QPaHz
	 y5Vq5WBgXiaNjeyuptpjhG0gj8cK6gL9m89P61YNgMil0wiYPzYiZyxN2ApIsyrcU1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164340;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H33GHc8LjvfuF98nk7B/PGJHZTu3MrGwtyNK4RcmK20=;
	b=q8SE6Lr+61SwJWr1EWkS5vzd4ZJKBiIWWYK/ypRuMNInqI3jq54XDH1OY+4wJizJPQPB
	 J/0KqmxWfFN/bMoOwkv+0NBtaoUtNCJEJDvAhpRZGk3BfJs63GTjANK7d1ODS7SH+MXDv
	 YcqkChq7wA9imsQfpKs2Tv/dvizjh80g1B2aZoIymB4+X5wewpHErSoNFyRGfQM3ucB9B
	 LhlHwdhknZArnDAznWwOXERFps/zBDOttG9awnsNxojRBm1UyL8yFyDFXgZsTGt+2owLO
	 cyqWsV41eCSigS1cnkIkxUlBNdz0UHVp7vnbjs8xM2uf6nnFpIiDj6nCrmug5LYstAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzmujCUs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEAD7606A31A
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 22:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzmujCUs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA9A21F00897
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 22:32:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796164340;
	bh=H33GHc8LjvfuF98nk7B/PGJHZTu3MrGwtyNK4RcmK20=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MzmujCUsNsmEyJxWlEPxpLGYXgpNYYwVY3BAJbc4wv5d24VwIF7COr1KhRaHpEzVb
	 i05mkxtpHPNuowOGyjB7zYY9GbqMHdOqKtO4lnmn76z2E5eLIVTiBlqe0rTlgjoxMU
	 qCFyANnl6Gk1bVj5DwnwGuuFCfg3AXyufsOfBD2i4BOAPsubhJKamDaTBh/jzJY9lN
	 QyVmqexjOyVrI0njswNSdvU3hckKvSdW48RyrFHx7c6VKsY7U91cTYX4Kvrd0kzVUx
	 9ai+PChxAkzLVun9eHj/m/6kOuNRB0duiLafxNATvsVKy+U1va38i0ffRY0zHStWmw
	 UjhYWSPcauBtg==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5188e4980fso1115462566b.2
        for <linux-cifs@vger.kernel.org>; Tue, 01 Dec 2026 14:32:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGvNze9OpGFKFnVqkRI0/kYHWHSibDa3ZnkuIBo4A83lWCMHGnfqKioy4kTLP/c8hXbLIX+LH3E+mPk@vger.kernel.org
X-Gm-Message-State: APuU4Z/J23uQh/qldIA15toKcYApUyOQJyrEwTlW/ZJ5V7NWaVibT9Ht
	BhC3EjDo/rvNSXTEmK05IxmL+VKHVEoTk3fj/r4SxoSnk0Bb/FKx6+tYlpYOmd4nVrGOf6GF6A8
	r1NZhdfVs+fF1eD4BM7F8KGDArJGfn+8=
X-Received: by 2002:a17:906:c2d7:b0:c49:b952:5425 with SMTP id
 a640c23a62f3a-c513ab253eemr2226547766b.45.1796164339395; Tue, 01 Dec 2026
 14:32:19 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-ksmbd-write-fmode-v1-1-2848c4e5b36b@aclaesson.com> <20261201150346.2224260-1-icb@fastmail.org>
In-Reply-To: <20261201150346.2224260-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 2 Dec 2026 07:32:07 +0900
X-Gmail-Original-Message-ID: <CAKYAXd__7FNG4wwqK4FXuTYCf7POzRE00n=boUUnfZr6481R6A@mail.gmail.com>
X-Gm-Features: Aa3M54rUefyddOBVJX_Ep3zGirbSK1eftU3G77zC9y2paptelBqs1xzj6BZGedE
Message-ID: <CAKYAXd__7FNG4wwqK4FXuTYCf7POzRE00n=boUUnfZr6481R6A@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: refuse to write to a handle that is not open for writing
To: andreas@aclaesson.com, Ian Bridges <icb@fastmail.org>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:03=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> I tested this on ksmbd-for-next 87ff512becd4 on x86_64 with KASAN. A
> client opened a character device node and a block device node in a
> share with read and write access and sent a WRITE to each. Without
> the patch the warning above appeared and both WRITEs failed with
> STATUS_INVALID_HANDLE. With the patch both failed with
> STATUS_ACCESS_DENIED and no warning appeared. A WRITE to a FIFO and
> to a regular file still succeeded. smbtorture gives the same results
> as on the base, and KASAN reported nothing.
>
> Reviewed-by: Ian Bridges <icb@fastmail.org>
> Tested-by: Ian Bridges <icb@fastmail.org>
Applied it to #ksmbd-for-next.
Thanks!
