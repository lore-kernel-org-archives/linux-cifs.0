Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796475878;
	b=sSMkRMmesmmLToVxbH0Su0ryh468eSnWEPrM5zmu/szn1z30EuXquiJVqt+yaBzNR3so
	 bgc3e12+TyHdpg8bzQXmnz1nItsqFZdbCQDxgqjkf43GvCP7jltzAgH9MOULTAat/JhQF
	 H4YSxJYubTQwYt0cyjrja74BRV3G9H9k6ONLUpYKLNKqx83E16xe9w8dAAOiaS4rnTh9u
	 rb0IuYztoclMgs3+JfCYV1NoyzyPASXf7kLWe2oAxdYgyk9hrL3U+n5DBI07T19TVrZ+w
	 4A/UEi0RLMQZDlHaU5GDiMHTONVFDfnqUhiubpaxc3DI7AAVwARpU78oQ6A35Wvx4Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475878;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3e8q1IC0rz/t0jxXk+LH0y+BT3bIYrUtNyzilpqC8lU=;
	b=OSV2KDeemd+CFGnRp04pSqXqMpGroAXhhAlPPmLEsf6MXEKKqak/oRHWpQ60nqqx+Zga
	 ZE2NS7hfBHl7MKhfp0YKmNgWB/tWivG3EPSmdWTRDf1N2oUkuWqIZgJP1yrb07YTfIR4k
	 o39yW8qhsayc7M8IAfui8zR4U7Q7Qb00cYjLVNjmRYlFek8WM3gsLtVkqF3UIMnprFhqB
	 Q1etdAfjynrKoNRCe0B/0lIvwYiKOP4Y6CC5h6CtfFzu3MixvJ5+tx0q4ggdoOVwcPWr8
	 e/dey2AC0KQQP7mBfMsHZySD6XlTgnuenZAI8jZLw/gFksSSh24wrxf9C0G68pEvpvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcwM813m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2413606A322
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 13:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcwM813m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 377AF1F00A13
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 13:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796475878;
	bh=3e8q1IC0rz/t0jxXk+LH0y+BT3bIYrUtNyzilpqC8lU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QcwM813ma4Gekbtq4aZNModg3F45zoqfY28RRePUuZjblUb5+RaH9c/hWmNsknE52
	 1F1/V4gwmAlvZ70g3qiGbLOCD1+1Pdx4AKGuFYrTCJsFjIeDfDGuTz9m8J7r08cSJ9
	 w61XCfxGq3bBprWsHpJtEG5ZPsHrjxNdK/sj4Cfx/k5ch1IZ+acQaoQSvLVntA98zw
	 ZlYlereICUTN8SVm4Ae3pDV6co6H8khJWWQkNtmAd69XpX8TBNUva3DD58dzU+kzd+
	 rsaKdOrEs1GEyB1GjOPbWWn5rV50dfg/UhSPkZftnZLuzrByffKVBiB7puPfyZuAp9
	 VPaiOP+9Q2zcw==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55410acdb0so25609266b.1
        for <linux-cifs@vger.kernel.org>; Sat, 05 Dec 2026 05:04:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE9Yb9DaxbLJ54Yl8rUATUgyNUEJkznLmbMOI+pz2TWFkau1h1jbUczmjvk8RDl9YGx4d28h79rl9HI@vger.kernel.org
X-Gm-Message-State: APuU4Z8Rnl5U8fbiXpEgtYyM9n9AgB+epjARyhmS3xJeCh9sjqR+GWHE
	CnFBsAmAhXMdOk18AdCPeK7ahc50WmKPTK4LCv+b4EXnMXDvutaP18HxFwaZbGN6X5nRP+tgYDi
	eq59XC9nVndgunXvDxcTEPkgmv+nI9PU=
X-Received: by 2002:a17:906:4fce:b0:c41:1e13:8891 with SMTP id
 a640c23a62f3a-c52621a24edmr332587166b.9.1796475876830; Sat, 05 Dec 2026
 05:04:36 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cifs-spnego-key-lengths.20261205@iiitd.ac.in> <20261205101555.227652-1-piyus@iiitd.ac.in>
In-Reply-To: <20261205101555.227652-1-piyus@iiitd.ac.in>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 5 Dec 2026 22:04:22 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9eoNR94q7D1OM7HmZBFwXDVhQK6D-3sUbbPhBx4_+mzQ@mail.gmail.com>
X-Gm-Features: Aa3M54oDv3KvSa23FsrD7m4oSbuuy-JO_quleLvAzea1VVBGRWKC42Z-ZQoolBE
Message-ID: <CAKYAXd9eoNR94q7D1OM7HmZBFwXDVhQK6D-3sUbbPhBx4_+mzQ@mail.gmail.com>
Subject: Re: [PATCH] smb: client: check the cifs.spnego key lengths against
 its payload
To: Piyus Kedia <piyus@iiitd.ac.in>
Cc: Paulo Alcantara <pc@manguebit.org>, linux-cifs@vger.kernel.org, 
	Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N <sprasad@microsoft.com>, 
	Tom Talpey <tom@talpey.com>, Bharath SM <bharathsm@microsoft.com>, 
	samba-technical@lists.samba.org, linux-kernel@vger.kernel.org, 
	Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 7:16=E2=80=AFPM Piyus Kedia <piyus@iiitd.ac.in> wrot=
e:
>
> The payload of a cifs.spnego key is a struct cifs_spnego_msg followed by
> the session key and the security blob, whose lengths are in the header:
> sesskey_len and secblob_len.  cifs_spnego_key_instantiate() stores the
> payload as the request-key helper sent it, and nothing keeps its length,
> so the session setup code has nothing to check the two against.
> SMB2_auth_kerberos() copies sesskey_len bytes from msg->data into the
> session key and sends secblob_len bytes from msg->data + sesskey_len to
> the server as the security buffer; sess_auth_kerberos() does the same
> for SMB1.  A header that claims more than the payload holds makes both
> read past the end of it:
>
>   BUG: KASAN: slab-out-of-bounds in SMB2_auth_kerberos+0x3a8/0x5b0
>   Read of size 4096 at addr ffff888040f862b0 by task poc/9451
>    __asan_memcpy+0x24/0x60 mm/kasan/shadow.c:105
>    SMB2_auth_kerberos+0x3a8/0x5b0 fs/smb/client/smb2pdu.c:1809
>    SMB2_sess_setup+0x1b4/0x470 fs/smb/client/smb2pdu.c:2087
>    cifs_setup_session+0x49d/0xaf0 fs/smb/client/connect.c:4240
>    cifs_get_smb_ses+0xf4a/0x14e0 fs/smb/client/connect.c:2535
>    cifs_mount_get_session+0xc0/0x2e0 fs/smb/client/connect.c:3660
>   Allocated by task 9458:
>    kmemdup_noprof+0x2b/0x60 mm/util.c:138
>    cifs_spnego_key_instantiate+0x3a/0x80 fs/smb/client/cifs_spnego.c:28
>    key_instantiate_and_link+0x314/0x330 security/keys/key.c:544
>    keyctl_instantiate_key_common+0x240/0x350 security/keys/keyctl.c:1228
>   The buggy address is located 0 bytes to the right of
>    allocated 16-byte region [ffff888040f862a0, ffff888040f862b0)
>
> Check the lengths once, where the payload comes in, so that its readers
> can rely on them: the header has to be there and the session key and
> the blob have to fit in what follows it.  Only an overrun is refused; a
> payload with bytes to spare after the blob is accepted as before.
>
> Only the helper that the kernel runs for the key, holding the key's
> authorisation, can instantiate it, and the type's vet_description
> refuses cifs.spnego keys created from userspace, so this hardens the
> client against a buggy or compromised helper.
>
> We found this with a syzkaller-based fuzzing harness driven by an AI tool=
.
>
> Fixes: f1d662a7d5e5 ("[CIFS] Add upcall files for cifs to use spnego/kerb=
eros")
> Closes: https://lore.kernel.org/r/cifs-spnego-key-lengths.20261205@iiitd.=
ac.in/
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
Looks good to me.
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Thanks.
