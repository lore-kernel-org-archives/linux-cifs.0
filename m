Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042563;
	b=EGKn1rWPFp9uIAaEKRIs2WShPGASAwY9PnN7+rnGaKBxgnL4IcMzO6vQZ04Di2svB6AV
	 qdoysHKUaIGJZcViAsJhNrB6aXuB0mXQ6kh4haUJGBBw0B14bOihisO5HEkvV0VfGLEVN
	 H+n1Pce5DiV6N8aa0f3z7KbS2Mu8ABSOTTg4yQr8/JnM+46K97AmQPAkYVeUTy07o3A3r
	 kGa3HhT9Qvwsm9TBzNKXgvGesH1kozc1S5AOfAS3czd3la3gp/Z/ziCBrEuhT3Z9nXKEL
	 JRdNN1Iop0N+LY4ul5Cd6372+KS1CFt4VfUFHVEdE+KS9iWi2S2ta9XPWpk9CyJJDOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042563;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0nC/jkqGjF1uYIwK0kXRqr2FfL+GIxYjVnH1Ytvw2ok=;
	b=EA3Vlwuo6okUH224kCLi9NB5JgvHora+85Q3hCgFEp9gYzWryTRtJbK8vGTMEC8S6Ch+
	 pNcVvWJlwq1eAohSvGWerAXyYj0DVYSaLx/ZvZ89A/+mJMTXNWFwoSWN2CTlFKWv54OYL
	 ocPf9bGpgWw7vGcs06q31tDlNpNj7BIrRO3o9TtcUUvgZ9DYTvRJoSjMO4FNG6aqySaN2
	 VLXk2LepoU4BA14L8K6PBQqiA3aUtjjf6TB19lSAfbmFNT6NyYofQGkEzKvCxBGt4NgE2
	 yzHetHVcyPV3vtlwL/AXV9XDnLjnb+GYKdFwo4xbo41lNUp13TkHOfcayQBC/2bNhPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJOrTptv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C488606A327
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 12:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJOrTptv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EACC1F0089C
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 12:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796042562;
	bh=0nC/jkqGjF1uYIwK0kXRqr2FfL+GIxYjVnH1Ytvw2ok=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KJOrTptvz2dyQWCHv0wBBWv+pz597Am5nMadaKFvYs2jRYuWxO827tKg/WfwsJcI+
	 dnndmtsK5GeS8bHmfLYPKhbaaqEaQu6HUPau8W4iHZeUAKBKk1LQhTAh1UgUHzESii
	 OW89XImdf3aBKi8ki5WfCxbPjFjYxlsx9ZqmQrSFwIfqZTrTMNZwBtYU87nJdCMHe2
	 wh44XxPrg7DeYoGCMAMLsgk6/6IHKBModMgyas0ML7f0NK7BWQrHZRDgwGK0zrxx/N
	 sWUaMXgcQwBa3l/sLbaMObELVrZYpJWEgW1hG/XMhTzToOt/evHC1oX5winA52GxTQ
	 bRC+bHRS14EQA==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5188e4980fso805884066b.2
        for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 04:42:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEhTFipaN+VC4xwslUKtpGQdtthFNzENnAHzSy7Qbaj0UTHxxcWs/1NW4WzJe9Nab2sUoEbhmgA7Nel@vger.kernel.org
X-Gm-Message-State: APuU4Z+LDOZpn5EjdIe4IpL5fjfJowl4Ns+1I1y/OhQON0HQ3jUOZ4ln
	iK82n3ns2iPZtouSXpNClSHPGz2v5fyU6a0sBOSs1bVaF597Nz3uOhbjo9Trps8oVKbNziX3EqN
	hKzCo1Ktp+DwutnDrb8fDbr9kOAUzbpo=
X-Received: by 2002:a17:907:d8b:b0:c51:1d9a:1510 with SMTP id
 a640c23a62f3a-c513a420152mr2932756266b.6.1796042561058; Mon, 30 Nov 2026
 04:42:41 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796015315.git.icb@fastmail.org>
In-Reply-To: <cover.1796015315.git.icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 30 Nov 2026 21:42:29 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_KiX1usoE5zQoV0PKCoJgEu0SkFVUFMjrtPER_ZbMA9w@mail.gmail.com>
X-Gm-Features: Aa3M54pu3Zp0bUwwJkVjvsW2kM7uIhABR2jU0Cl1e4sAicAciVDPPgBcjE2pm_E
Message-ID: <CAKYAXd_KiX1usoE5zQoV0PKCoJgEu0SkFVUFMjrtPER_ZbMA9w@mail.gmail.com>
Subject: Re: [PATCH 0/4] ksmbd: fix the checks on an open of an existing file
To: Ian Bridges <icb@fastmail.org>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:14=E2=80=AFPM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> These patches fix four bugs in an open of an existing file.
>
> Patch 1 stops a delete-on-close open from deleting a read-only file on a
> share that does not store DOS attributes. Patch 2 fails an overwrite or
> supersede of a directory, which ksmbd lets succeed. Patch 3 fails an
> overwrite of a hidden or system file that leaves the attribute out,
> which ksmbd lets empty the file. Patch 4 refuses write access to a
> read-only file.
>
> Patch 1 adds the attribute read used by patches 3 and 4. Patch 2 adds
> the disposition check used by patch 3. The patches apply in the order
> shown.
>
> Tests
> =3D=3D=3D=3D=3D
>
> I tested the series on ksmbd-for-next b572ec503ef0, on x86_64 with
> KASAN.
>
> - Each patch builds with W=3D1 and sparse. The series adds no smatch
>   warning.
> - A script sent one request for each changed rule to the base and to
>   the tree at each patch. Each request got the status that its patch
>   describes. The requests that are not meant to change, POSIX opens
>   among them, gave the same results as on the base.
> - smbtorture gives the same results at each patch as on the base.
>   KASAN reported nothing.
>
> This series was developed with LLM assistance.
>
> Ian Bridges (4):
>   ksmbd: check the cached read-only attribute for delete-on-close
>   ksmbd: fail an overwrite or supersede of a directory
>   ksmbd: fail an overwrite that would clear the hidden or system
>     attribute
>   ksmbd: refuse write access to a read-only file at open
Applied it to #ksmbd-for-next.
Thanks!
