Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390496;
	b=fhQVFBLXDz8VBLNPziJHS1peLBANXANrHDKZOQ5eN6BZ/Wj0lj4wJfJ0UL/ReBGhx3ov
	 PhdGZka86RyD2ZrX2lFP95cEYwya6dkWGfqcNpf5Qqws9QG2rnXq9u/vmXz4LpLAJJ7oQ
	 hya8QOFmvmrULZjm8eDEnty5tbdofCDc1vkGU2zXta+/XFsrXJAfNRcxchhKt4GIXKNJU
	 6MQxkz0eL4zQXAQRuWISo0q9HwnMRtknnleC9kL+ZUF6AExN4xKKmG3Rkt9LoYbZtUJ1o
	 86HYyk5Pu6E0oYgWL65QowWOBZ5JQDKCCRVlO0MbYY3CHearYjeXgn1i5GjaBBbKYVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390496;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type;
	bh=Ec0k7kUceOtySTNGy6SFpfopjPbCpUJD6Kf3nheVoVM=;
	b=u/M5gmL7Ro+Y9ZSNUKzg2wQFl5uo0H9jTqdc8aDKJTNdAH1SrJYd9+EwHdW8cuW3rIZL
	 iHmFSgHJBgu7WMpZodWjnBAut383G/S5ViRl0lx0aeruTg78N2a3GAZtzZT9JFe1WacGM
	 vdk6XhSgCwZwYSVMjNsu/qpy+AG4wZvx4Uh8S0yWGr5mRqHClZ6yO94Frzc0UyuOnDl60
	 XUPCdCm2idEHxF3kIC4hrvTiQz7D3AuH3yEbQ7lIwwQnTEx6z2xNBIkYSGyqBsUpJnx9K
	 /yeQIiX1WIwMCxTIbgMBbVg9bR9eazzI7NgXxDfTl7c7FEq97+tNJ8ARka1GTkucMJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=1ll8fEzA;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D213606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 16:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D213606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=1ll8fEzA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=From:Cc:To:Date:Message-ID;
	bh=Ec0k7kUceOtySTNGy6SFpfopjPbCpUJD6Kf3nheVoVM=; b=1ll8fEzAa+UnpSkC0wPkcK6W14
	HI1EoN/FkH58QBG8jc5i3qnJHbt0Emp5u6Il+eUDMT4TdaYXQbwPGc8OlbqpGogvVK9HCotuLHvbN
	b7dl8Z1JUEZtxBECOEB5PRz7I29QiSd635We3nAyYzozhzRLStM7ZKaGXhcRDWQKv5G//eMdyX3SC
	TauOQaa3rgL9trQC8oQVTnPhAS1qGcpkSKGGoOVYeRqUKpkc4TH6ESJ+tUG9ijpAJ6iAOODAv3/V2
	KTKrTRhnGg/gFo4omFA0HjpPRUT5sGsnc/df+UrjFaL9I9htefu3BRNWVyGWJ1bJ0y9P8nu+YTxef
	6Bj2oR63Sj8T2llBdq9Wdh/edO639EPmGVb/2nvl3iFw6k+BsjEgk1HAzHnhOZQuNvICSSfAhSBT2
	cMaIvO1zgLSZEHEYYC4KVNkqnRgqIACQbldrQhqtez+mXWQI7ZS7iu8kCNS6PD/O7YULVaQqznA/6
	gwm5VLneG/bbQilMtGLy0el3;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xhrW8-000000009Na-1ysj;
	Sun, 27 Dec 2026 16:54:44 +0000
Message-ID: <88e20bce-3c1f-4842-855d-e311d9a4164b@samba.org>
Date: Sun, 27 Dec 2026 17:54:43 +0100
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH smb3-posix-extensions] FSA: allow rename over files with
 only POSIX opens
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linkinjeon@kernel.org,
 pc@manguebit.org, tom@talpey.com, senozhatsky@chromium.org,
 Stefan Metzmacher <metze@samba.org>
Cc: linux-cifs@vger.kernel.org, samba-technical@lists.samba.org,
 ChenXiaoSong <chenxiaosong@kylinos.cn>
References: <20260805082018.309542-1-chenxiaosong@chenxiaosong.com>
 <20390239-0e72-40ee-95d5-1f6235ff8c46@samba.org>
 <47938248-0b4d-49c3-83b1-88b657f93543@chenxiaosong.com>
 <78984def-1448-4321-8320-1ea86935347d@chenxiaosong.com>
From: Ralph Boehme <slow@samba.org>
Content-Language: en-US, de-DE
Autocrypt: addr=slow@samba.org; keydata=
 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
 rb9LanmjmJltdkLDwbd58Q==
In-Reply-To: <78984def-1448-4321-8320-1ea86935347d@chenxiaosong.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------37QV3r1thoVoy1Odie400JZP"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------37QV3r1thoVoy1Odie400JZP
Content-Type: multipart/mixed; boundary="------------54tTBmrcplc99l5xlmQtGD9H";
 protected-headers="v1"; hp="clear"
Message-ID: <88e20bce-3c1f-4842-855d-e311d9a4164b@samba.org>
Date: Sun, 27 Dec 2026 17:54:43 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH smb3-posix-extensions] FSA: allow rename over files with
 only POSIX opens
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linkinjeon@kernel.org,
 pc@manguebit.org, tom@talpey.com, senozhatsky@chromium.org,
 Stefan Metzmacher <metze@samba.org>
Cc: linux-cifs@vger.kernel.org, samba-technical@lists.samba.org,
 ChenXiaoSong <chenxiaosong@kylinos.cn>
References: <20260805082018.309542-1-chenxiaosong@chenxiaosong.com>
 <20390239-0e72-40ee-95d5-1f6235ff8c46@samba.org>
 <47938248-0b4d-49c3-83b1-88b657f93543@chenxiaosong.com>
 <78984def-1448-4321-8320-1ea86935347d@chenxiaosong.com>
From: Ralph Boehme <slow@samba.org>
Content-Language: en-US, de-DE
Autocrypt: addr=slow@samba.org; keydata=
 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
 rb9LanmjmJltdkLDwbd58Q==
In-Reply-To: <78984def-1448-4321-8320-1ea86935347d@chenxiaosong.com>

--------------54tTBmrcplc99l5xlmQtGD9H
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

SGkgQ2hlblhpYW9Tb25nLA0KDQp0aGVyZSBhcmUgbW9yZSB0aGluZ3MgdG8gdGFrZSBjYXJl
IG9mIGZvciByZW5hbWUuIEkgaGFkIHNvbWUgV0lQIHBhdGNoZXMgDQpzaXR0aW5nIGluIGEg
bG9jYWwgdHJlZSBhbmQgd2FzIHdhaXRpbmcgZm9yIGhhdmluZyBtb3JlIHRpbWUgdG8gd3Jh
cCANCnRoaXMgdXAuDQoNCkN1cnJlbnQgc3RhdGUgaXMgaGVyZToNCg0KPGh0dHBzOi8vZ2l0
bGFiLmNvbS9zbWIzLXBvc2l4LWV4dGVuc2lvbnMvc21iMy1wb3NpeC1leHRlbnNpb25zLy0v
bWVyZ2VfcmVxdWVzdHMvMTI+DQoNCkkgd291bGQgYmUgaG9waW5nIHRvIGZpbmlzaCB0aGlz
IGluIHRoZSBjb21pbmcgZGF5cywgYnV0IEkga2VlcCBzcG90dGluZyANCm1vcmUgc3VidGxl
IGlzc3VlcyB0aGF0IG5lZWQgY2FyZWZ1bCBjb25zaWRlcmF0aW9uLg0KDQpUaGFua3MhDQot
c2xvdw0KDQoNCk9uIDEyLzI1LzI2IDc6NTkgQU0sIENoZW5YaWFvU29uZyB3cm90ZToNCj4g
SGkgUmFscGgsDQo+IA0KPiBUaGUgZml4IHBhdGNoIGhhcyBhbHJlYWR5IGJlZW4gbWVyZ2Vk
OiBodHRwczovL2dpdC5rZXJuZWwub3JnL3B1Yi9zY20vIA0KPiBsaW51eC9rZXJuZWwvZ2l0
L3RvcnZhbGRzL2xpbnV4LmdpdC9jb21taXQvPyANCj4gaWQ9MmQ5OWZiZDdhZDM2ZWYyODg3
MDBmMDAxMDJhYWVlMTFiY2FlMDRiNA0KPiANCj4gSXQgc2VlbXMgdGhhdCB0aGlzIFBSIGlz
IGFsc28gcmVhZHkgdG8gYmUgbWVyZ2VkOiBodHRwczovL2dpdGxhYi5jb20vIA0KPiBzbWIz
LXBvc2l4LWV4dGVuc2lvbnMvc21iMy1wb3NpeC1leHRlbnNpb25zLy0vbWVyZ2VfcmVxdWVz
dHMvMTEvZGlmZnMNCj4gDQo+IE9uIDgvNS8yNiAxNjo0MCwgQ2hlblhpYW9Tb25nIHdyb3Rl
Og0KPj4gSSBoYXZlIGNyZWF0ZWQgdGhlIE1SOg0KPj4gaHR0cHM6Ly9naXRsYWIuY29tL3Nt
YjMtcG9zaXgtZXh0ZW5zaW9ucy9zbWIzLXBvc2l4LWV4dGVuc2lvbnMvLS8gDQo+PiBtZXJn
ZV9yZXF1ZXN0cy8xMS9kaWZmcw0KPj4NCj4+IE9uIDgvNS8yNiAxNjozMCwgUmFscGggQm9l
aG1lIHdyb3RlOg0KPj4+IENhbiB5b3UgcGxlYXNlIGNyZWF0ZSBhIE1SIG9uIGdpdGxhYj8N
Cj4+DQo+IA0KDQo=

--------------54tTBmrcplc99l5xlmQtGD9H--

--------------37QV3r1thoVoy1Odie400JZP
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEE+uLGCIokJSBRxVnkqh6bcSY5nkYFAmsxQtQFAwAAAAAACgkQqh6bcSY5nkYM
HxAAoiEzmf5J+i9Dd3Dc4dfLpKrEr3jzxU36wuTqqg8SEX02SERo2Su4RVA17jAR5jcZkC9ShgiU
q3KKUb7geoZnkYIT9wrLUbnqvMBLzSQd+ojfZs7PMbZ2FIpuWFs5FXFLAp+Eh/UNGvlhKC9zNk/5
gmlMo+3nIjR3AA/8aHjlTTx+hTcMuaTUbQpdvJJcb0BvoXg/l6JvrcIMGRQpDHmvcdpM8nThZ4M6
VIS2sUpwuyeNOWnaLnQDLmRzZnqlCe9gkqg+RkoRWb/T1rcgweceJUps/25dVudAtCTDHGX2H6Ao
tRuGCADO6i2z21oD23U+i7bfRlIlA/rYPlcztgRBR0Fio77wLQzf0iYn6xlq2iqnj28tXrshxCs0
45c1ROTdF0wNYPwAI3d8MVCPBkBM8kM7qqM6TN6e+8c/x66WCXEKW/AH2O36pQqp4mRF4l/HRZdA
jdF74tUh1e0sHBpjWnE6S8XhVDt3WyatWaeEiK3XBAizMXMv8lTjSrbPMqu3lSbDOu72lKtil400
Ic9EUgqe9ZtcXoyqHsGsbInX4V9d4ujAyx8b+D2VrKFtxpkNVeko7qHnNvbtu2iVdUUGKDpA75Nm
W41htVbXWY7FUVA7SDwX0jxKOo5dzJSihLcJhR5sS08RCalaWPKgA6Ph9Mx7RPukJRAOqNdhSMRl
sIU=
=nwr5
-----END PGP SIGNATURE-----

--------------37QV3r1thoVoy1Odie400JZP--
