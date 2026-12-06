Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526570;
	b=BkkIerNkbRd++4wosLcriqV3FLzKrangwD4FqhRYV0YwKvVLrVFcczkN2/vlSo8QeFsJ
	 u0XtBvol1J/M1RawzrQH7Tb8L6gQ0EBDQwXd1P/w7oQJBJN+kOJCpzj77PbonT8Kqbw40
	 MAKqFr5+CXGi6WJtgXYXcCeXba6Nt/0ntyJx6+YP11kuM6F19VxEYSD8oZttj71NUTnZS
	 mmkv90IfOq9/KyASsi6FjNZ7KrcKaL/E/CkcvTiwHGmlqBs5tj9SMa2a01gTe82243vWs
	 UEq5cKlvuopMwU5wcRfbJwBZv3isyAJsQc6XaX/WVwykVJOxXK0eQ44C+rKxILOb88A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526570;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=m9IAq6d/s6dhHrzoo6NsYnJh5oGED3IPT27pivs53Oc=;
	b=bZHNGn1B+0qu1vNh536d4FzrXA4+ajjyWdMf0abc1Pfy0SPvkYD8GQqqMvEcQ+c2fu0p
	 HGObBInNdIQ9LDHdSiXspGwgDURJfIH/Dppny/ojfv71ezZuAenBwVxNKq17hE0yToRNE
	 lhMwseWfxtPuzPq5mcfeLyBWRpsocWoyZD9x2Tnqzv8dSZuecYebVXdZlGNRKWkxdIuT1
	 pKBKH/AcOdpVrw7BnLVPA1VdFR0jY6UoNHvKxc9P9ns44sSxFIKMWZ6bi+GZw4wpKYhY8
	 DNKq89xDKLWggRa65/xs1wLyXezug8zBhs8oY8zvAUCrDZcl1FWvTZYtvyLCHmDhdog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTWVhGoV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A72D606A321
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 03:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTWVhGoV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 789821F00A1C
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 03:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796526570;
	bh=m9IAq6d/s6dhHrzoo6NsYnJh5oGED3IPT27pivs53Oc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kTWVhGoVFpoFbPxfohHIooLGsNZ7JJWApXZ50QMxsBVKU5EME46uTAV4nXszq+5kb
	 lX56Rj1F0b8xLLM+5anqsYfKvqm9GmFpF7vBHT03O6ooSyKvc5sSJeDkdAOzEqLwMy
	 deognm+/FupY27HmZm/Sncn1RznUzEKKDVM+Ye/OKGx9quUEOF+zv59wIrNQKhq6pp
	 +XX47mAYdiY1LfVQGtsRcUGDvv8HdDNicm3bv57vE+Ym06tgRSvVg5YHZcNEA2FrPC
	 jjS1N9XkjKWyNN0i3bNdvCPw/lb4A3uTQLtWqDqcuatjBjB1WqrldmmVLTy/C64KZr
	 Ds4nDNNzzLsjA==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5552751333so1718266b.3
        for <linux-cifs@vger.kernel.org>; Sat, 05 Dec 2026 19:09:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHF0haQ+Mbkg9BXkPsDueBfrNmGUeo6ZCIKfckvBLbwqRLXOKwH8EJBvGhQVlFOqbzdNd0IylmP7P/+@vger.kernel.org
X-Gm-Message-State: APuU4Z+Boq8ZkaNKK7b34fYM1/n9e5QYnuGJVWlJMJre+d+y7z0m3zXj
	Br4cCmc2hYk341eRGEzQ68PBKC/NDUI4y9fdl1fyLoT1T6/68SZsZQg2aqwPBsZ71DDYeP1Usxj
	lPUy5Odb2E9aZeekc76at8LINXuSE9eQ=
X-Received: by 2002:a17:907:9281:b0:c52:4214:1de with SMTP id
 a640c23a62f3a-c52626a15e8mr431100266b.45.1796526569082; Sat, 05 Dec 2026
 19:09:29 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-smb-lz77-be-match-len-v1-1-7482ced37d0a@gmail.com>
In-Reply-To: <20261205-smb-lz77-be-match-len-v1-1-7482ced37d0a@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 6 Dec 2026 12:09:15 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8ZndfQZ1bpEBvGz_eE0fvT=aEYEhO=jj3o5_uRsRMPbw@mail.gmail.com>
X-Gm-Features: Aa3M54ph3agMZmaHb6UIL293nSfIXimsLMcpvfiQOyooSbkOc7dr2MpW-W5Fedk
Message-ID: <CAKYAXd8ZndfQZ1bpEBvGz_eE0fvT=aEYEhO=jj3o5_uRsRMPbw@mail.gmail.com>
Subject: Re: [PATCH] smb: common: compress: fix LZ77 match length on big-endian
To: abdullahamjaduae@gmail.com
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Paulo Alcantara <pc@manguebit.org>, 
	Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N <sprasad@microsoft.com>, 
	Bharath SM <bharathsm@microsoft.com>, David Howells <dhowells@redhat.com>, 
	Steve French <stfrench@microsoft.com>, linux-cifs@vger.kernel.org, 
	samba-technical@lists.samba.org, Enzo Matsumiya <ematsumiya@suse.de>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 10:16=E2=80=AFAM Muhammad Abdullah via B4 Relay
<devnull+abdullahamjaduae.gmail.com@kernel.org> wrote:
>
> From: Muhammad Abdullah <abdullahamjaduae@gmail.com>
>
> lz77_match_len() XORs two native-endian 64-bit reads and uses
> count_trailing_zeros() on the result to find how many leading bytes of
> the two windows are equal. This is only correct on little-endian. On
> big-endian the trailing zero bits belong to the last bytes in memory, so
> the function returns the number of equal bytes at the end of the 8-byte
> window instead. That number can be smaller than the 4 bytes the caller
> has already verified to match.
>
> A length below 3 underflows in lz77_encode_match() ("len -=3D 3") and is
> encoded as a maximum-size match token of 9 or 10 bytes, while srcp only
> advances by 0 to 2 bytes. smb_lz77_compress() does not bounds check @dst
> because the output is assumed to never exceed
> smb_lz77_compressed_alloc_size(). That assumption no longer holds, so on
> big-endian the compressor writes past the end of the destination buffer,
> and the stream it produces is corrupt.
>
> ksmbd calls smb_lz77_compress() to compress SMB2 READ responses for any
> SMB 3.1.1 client that negotiated LZ77 and sets
> SMB2_READFLAG_REQUEST_COMPRESSED, on every architecture. A client that
> can read a file whose contents it controls can therefore trigger the
> out-of-bounds write on a big-endian server.
>
> cifs.ko reaches the same code for SMB2 WRITE requests when
> CONFIG_CIFS_COMPRESSION is enabled and compression was negotiated for
> the mount.
>
> Read the windows as little-endian, so that the least significant byte is
> always the first byte in memory. Generated code is unchanged on
> little-endian.
>
> The problem was found by building lz77.c unmodified for s390x and
> running it in user space under qemu-s390x, with the destination buffer
> sized by smb_lz77_compressed_alloc_size(). A structured input of about
> 50 KB caused more than 200 KB to be written past the end of the
> destination, and most pseudo-random inputs failed to round-trip through
> smb_lz77_decompress(). With this patch the same tests show no
> out-of-bounds writes and every compressed buffer round-trips, on s390x
> and on arm64. The fix has not been tested in a running big-endian
> kernel. A reproducer is available to maintainers on request.
>
> The LZ77 flag accumulator is also shifted by its full width on 32-bit
> builds. That is a separate problem, reported in the Link below, and is
> not addressed here.
>
> The analysis, the test harness and this patch were produced with the
> help of an AI coding assistant (Claude Code).
>
> Fixes: 94ae8c3fee94 ("smb: client: compress: LZ77 code improvements clean=
up")
> Link: https://lore.kernel.org/linux-cifs/20260709173019.36808-1-acharyala=
xman8848@gmail.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Muhammad Abdullah <abdullahamjaduae@gmail.com>
The same issue had already been reported by someone else, and the
following fix has already been applied.

https://git.manguebit.org/linux.git/commit/?h=3Dcifs-next&id=3D9b62aa64ed00=
237526f4ac67358d742e192c7a00

Thanks.
