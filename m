Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455264;
	b=W/h6yRq+7DWILwhnW5/ZxfQgWbLPeVqOIPjSu9P/XjngyuA6GJS0+i3zTDuIvUwkz3ui
	 kQx2prJWXVx76Y0vfmXxLt+a8XR1tjqMFfdIh8SY0Y7sXYK+V8fE3b5qPMHpqj8wK65pD
	 nR77qwn22smdGdFNAM01bAxycszhLECCO3nFSRM5xDlkG17cH3YDeSyKfbm5+bKB45NmC
	 lLBEAtUHUr5CyNK4DIpLq137nC2pobxeG/YG+k1bAJQZ/eI9aJbYJKqMdGdYhXqTo4i3X
	 b4T6TyzLxtnup8QV9wvJXa5dg0hurWR+xtg4Hy1o+I8zDd8ZiAL+NEB6WRYE7ZBrPog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455264;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fA6WLmC4RJmWjVbuTn20LKpfSOfR8Bn0Cw0dXRqhWOE=;
	b=WRfohDD14CpgZ1nF5A+sYGZ3+/+G9GaBP+vfqvzZze84rXIN0akRQyEefNnqux0rr/wK
	 PRBItEUwK/yEBJvcLGtYdDoUGJ0KDvAALARs/BwmUZMfgNedbH71+YpG2SojnSwC1O+zJ
	 FdnTcr0aWHjgbkhzbAsBzD1YdVu80YAtoZQinONLVqgeEfpGhcZFZ2mW4ZeEAOh+hzKho
	 D9SUgk561zTcFc5mtLFtorCsvcFqEOFKFaXrmpfI+rRGCObHH+Fuiqu0XsA1JAMSODdUS
	 8smk1MieLKma4SxiEoCQRWJyX1Ojb7Szyqkd7PZo47vr2Tpk7F6zbTFM4prEfYxE5aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3vSzdtJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1D7606A32F
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 07:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3vSzdtJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB64A1F00A18
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 07:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796455263;
	bh=fA6WLmC4RJmWjVbuTn20LKpfSOfR8Bn0Cw0dXRqhWOE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=d3vSzdtJpaE9kgxe4jTGorzyMLDbu48SueV2f6SwdZZ10mT2ycCwHijhFFacGKFRd
	 6AEXa8lDZzwZm70FFzt4D8feAItlebEcu9Xd0oVuMX2CS7zIEcqTb/RugtrQt/M6HZ
	 8DQB67CCEzqMqlBA7zdWfGi/iVf4Ovsli+a+sSEGiIvkvRnHnod9bl5ZK2kVo+We59
	 yf6msrXPdHNf13wPD787kx4g2m03CijqyJtAuZzrrTQWNRAWsl86rqAeHb838Lcelr
	 cTM4El8h3vUeh4VkbRzwq74OiKRlt0xhhjU01Qz6bjQI9mzkalf0ShoFztp8UemsoY
	 qexS40tpzAw2A==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c525912ac21so294458566b.0
        for <linux-cifs@vger.kernel.org>; Fri, 04 Dec 2026 23:21:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFnIRNO4XrOtwN1GIHIqSKmZkke7qxRIfqzm5KZa4q2ogyeEMyRYhnNfLa8kNca3NF6I6i2LdrBOLAF@vger.kernel.org
X-Gm-Message-State: APuU4Z+JbvDYjICqxZdIve7ENKmz0/2tYN94qB+GyBzkM3whdnq/irOy
	GLuKE+oi/Ulr6Wq7dxcYpj9NZ24jNMVYLOfZ0JXWdb87uKFr5j/gAP8PEGEnkdpgrCs+n5UQHAY
	e14a7k6X9Pr+46kaCGkIVAQEQcuHCOnA=
X-Received: by 2002:a17:907:ea8f:b0:c52:5860:87f6 with SMTP id
 a640c23a62f3a-c52624d27a8mr330301766b.22.1796455262428; Fri, 04 Dec 2026
 23:21:02 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cifs-encrypt-without-cipher.20261205@iiitd.ac.in> <20261205043142.4004783-1-piyus@iiitd.ac.in>
In-Reply-To: <20261205043142.4004783-1-piyus@iiitd.ac.in>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 5 Dec 2026 16:20:50 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_1esYwiFksPZ5nUuB9k4aWrqeOzs2eGxWcTU5c2GUvrg@mail.gmail.com>
X-Gm-Features: Aa3M54pdTE9zdbrpqTD_Tl5H_fUm4PUiHJT9wxzrnaMIKa8Z4ZVr1KIK-jLNfbA
Message-ID: <CAKYAXd_1esYwiFksPZ5nUuB9k4aWrqeOzs2eGxWcTU5c2GUvrg@mail.gmail.com>
Subject: Re: [PATCH] smb: client: allocate the encryption AEAD before
 encrypting a request
To: Piyus Kedia <piyus@iiitd.ac.in>
Cc: Paulo Alcantara <pc@manguebit.org>, linux-cifs@vger.kernel.org, 
	Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N <sprasad@microsoft.com>, 
	Tom Talpey <tom@talpey.com>, Bharath SM <bharathsm@microsoft.com>, 
	samba-technical@lists.samba.org, linux-kernel@vger.kernel.org, 
	Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 1:31=E2=80=AFPM Piyus Kedia <piyus@iiitd.ac.in> wrot=
e:
>
> crypt_message() is handed server->secmech.enc for every request that is
> encrypted, and that AEAD is only allocated at negotiate time, by
> SMB2_negotiate(), when the server named a cipher:
>
>         if (server->cipher_type && !rc)
>                 rc =3D smb3_crypto_aead_allocate(server);
>
> Whether a request is encrypted is decided separately, by
> smb3_encryption_required(), from the session's SessionFlags, the share's
> ShareFlags and the server's SMB2_GLOBAL_CAP_ENCRYPTION, all of which the
> server sets.  A server that negotiates SMB 3.1.1 without an encryption
> context, so that no cipher is negotiated, and then sets
> SMB2_SESSION_FLAG_ENCRYPT_DATA in the final SESSION_SETUP response or
> SHI1005_FLAGS_ENCRYPT_DATA in a TREE_CONNECT response, or sets
> SMB2_GLOBAL_CAP_ENCRYPTION in the NEGOTIATE response for a "seal" mount,
> makes the client encrypt the next request with a NULL tfm:
>
>   BUG: KASAN: null-ptr-deref in crypto_aead_setkey+0x2c/0x170
>   Read of size 8 at addr 0000000000000020 by task poc/9466
>    crypto_aead_setkey+0x2c/0x170 crypto/aead.c:47
>    crypt_message+0x27b/0x1300 fs/smb/client/smb2ops.c:4876
>    smb3_init_transform_rq+0x4bf/0x610 fs/smb/client/smb2ops.c:5003
>    smb_send_rqst+0x187/0x300 fs/smb/client/transport.c:419
>    compound_send_recv+0x89a/0x1fc0 fs/smb/client/transport.c:1014
>    cifs_send_recv+0x43/0x60 fs/smb/client/transport.c:1197
>    SMB2_tcon+0x42f/0x1080 fs/smb/client/smb2pdu.c:2252
>    cifs_setup_ipc+0x276/0x600 fs/smb/client/connect.c:2099
>    cifs_get_smb_ses+0x1070/0x14e0 fs/smb/client/connect.c:2565
>
> Until commit b0abcd65ec54 ("smb: client: fix UAF in async decryption")
> crypt_message() called smb3_crypto_aead_allocate() itself, for both
> directions.  That commit moved the call into decrypt_raw_data(), for the
> receive side, and left the send side to rely on the allocation at
> negotiate time.  Allocate in smb3_init_transform_rq() too, as the
> receive side does.
>
> We found this with a syzkaller-based fuzzing harness driven by an AI tool=
.
>
> Fixes: b0abcd65ec54 ("smb: client: fix UAF in async decryption")
> Closes: https://lore.kernel.org/linux-cifs/cifs-encrypt-without-cipher.20=
261205@iiitd.ac.in/
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
Please check Sashiko's review comments.

https://sashiko.dev/#/patchset/20261205043142.4004783-1-piyus%40iiitd.ac.in

Thanks.
