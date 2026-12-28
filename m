Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.66.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485090;
	b=VfjNRbbhec/Wle+FpM2+OnmMESwZbwmlrokTcrhkCgNPpQdmJJW7nCr2f0+kDvn9EeKW
	 Uu3z6dLRmf8P8h6XFe+aAipSNQvCwnXlhkcQR3ofJ6sSL2TDVHzxNW/aP7E0rGAvUhJmz
	 QsYHxWE0GQRU5eXnrZA+hnWZ6cHQhBaDfD5KD2XNw50lBKa14GM0F7txSt29q0xFRIsZj
	 9jMFn6hrOD7t+nXGhWwnO8ljexSWCrI5yZHf0s669AO8Nb3toKo2Dh7ckzwJuKbf7jbkH
	 zfb6zZEXxqRzvRkVzDOg5Lm6TE+8BWiyXXfa4DwDsijG6JnEIg6tA7exS+mO2CrY+9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485090;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:
	 X-JNJ;
	bh=SWEJPAvLJsu4eGZ2389NksqNAr4H7oMR3hNKGM1hEds=;
	b=S5XGZSz700eSq72t+2vuwozWEI6CEU8J8+L4OtUkSs+sTg2GQy6Sr5HyyG8NPD+TgDQM
	 GsBkfgClaHgms92KaZQWXaw8k/35TucvsLHD7BYmnwe5h60lW+41BG+y6a483CsSgf0Pa
	 koYG2ibBhedu/4YgphSpR90oeFI7g8GSxKOeAC6PAkOJ82DNFpQNokC2imThz2Z4P2LGi
	 vwyKjrh2tauwOq5ARd3DC2UeHM92qaPPerCMSFT8vu79vCQLFXVZsNoixpesP4zldDj79
	 YB1LmY8CmiGwU7vXYrsT1dzEN+beNTMZLgQdrNlWdIPhAhiTSx2FyjBm0eYv3V5Yb/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cui.to;
	spf=pass smtp.mailfrom=cui.to;
	dkim=pass header.d=cui.to header.i=@cui.to header.a=rsa-sha256 header.s=sig1 header.b=HZr9t+9f;
	arc=none smtp.remote-ip=57.103.66.63
Received: from outbound.pv.icloud.com (pv-2003h-snip4-11.eps.apple.com [57.103.66.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F78606A335
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 19:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F78606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cui.to
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cui.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cui.to header.i=@cui.to header.a=rsa-sha256 header.s=sig1 header.b=HZr9t+9f
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-10 (Postfix) with ESMTPS id 104AB18001B4;
	Mon, 28 Dec 2026 19:11:25 +0000 (UTC)
X-ICL-RepId: 01a2be10-8f0d-75e1-a6fa-775952b81d93
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cui.to; s=sig1; t=1798485089; x=1830021089; bh=SWEJPAvLJsu4eGZ2389NksqNAr4H7oMR3hNKGM1hEds=; h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme; b=HZr9t+9fltVkBiKThCL9ZoWUXMR1oQ7caTyDpr8Da1DYKcvVOQRaIfkkM1DXOVezVUR6xQ+BNg2GcBS3XLdkk0Y+v6xsttrJ58cD5Q+GlkdjFNdCwWwHpqrzxwIssjMjoH2t6XRvhcodd0Ualr0nqYnXfOD6yJafUTvJQHdwrjqLaHuE3PfmuhTFKat5hMGrW952UPCAZVZePxwQ0W8eYYAAz9wy3KAiOCXx1QAHTbRFpRRofDipxnQwdDoLIQ1q1kWlOrqmfWfJnYPJlRYjjKajhcYc5vLiBEMu5+XxF9sM/MBkD2m0WrTkFbWDku5lb6zcBGtlXYFlSIYu9Xa/Ew==
mail-alias-created-date: 1706099734882
Received: from smtpclient.apple (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-10 (Postfix) with ESMTPSA id 2D557180023F;
	Mon, 28 Dec 2026 19:11:23 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] smb: smbdirect: size rw credits for RDMA WRITEs without
 MRs
From: i@cui.to
In-Reply-To: <20261224223857.3216903-1-metze@samba.org>
Date: Tue, 29 Dec 2026 03:11:11 +0800
Cc: linux-cifs@vger.kernel.org,
 samba-technical@lists.samba.org,
 OpenSec Intelligence <security@opensec.in>,
 stable@vger.kernel.org,
 Namjae Jeon <linkinjeon@kernel.org>,
 Namjae Jeon <linkinjeon@samba.org>,
 Paulo Alcantara <pc@manguebit.org>,
 Tom Talpey <tom@talpey.com>,
 Hyunchul Lee <hyc.lee@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <5FFCE86D-8155-48C6-95E9-53079773A39C@cui.to>
References: <20261224223857.3216903-1-metze@samba.org>
To: Stefan Metzmacher <metze@samba.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Proofpoint-ORIG-GUID: ry7t0q8CbXLLBhcOSINaOUwIN0q3j1go
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA3NSBTYWx0ZWRfX4eogRPJU8Sf5
 PlG/XmKdKqMhPwVC4RR26+RgB4mgUq20OmRT4zw2FInY4tXSidX9Do3uHy9Nulq7zvq8xl2gFki
 BsblqhCeeu1MJ0dGxXh1b+dL6NUv74Q=
X-Proofpoint-GUID: ry7t0q8CbXLLBhcOSINaOUwIN0q3j1go
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA3NSBTYWx0ZWRfXxOTve9KdN/8l
 rFME/3P4Y99c5nklm9crxzJIg5SrWNnWCtjLz8tRrmdlwcqMpw9NG0BuubNiU6lnwWcMQU8f0i2
 uRwblv33bkurn2YBK3chZN6JyKU3fP/AI/s0vxlV6rOV7gtwls0y0FEntOXU6kUnvOi88XVK3N6
 WzamVMl39Z0Zj8J9cilsRQ/hY50FWTEEiI+Ch3gbR7r9n8bmyKrF9uXYkaCovJS99IUM95MOiTd
 p0J2llsmLkSZ9MaW9PxkOfOiXYtpHZAUNsnXUZLnD3CSw8RBBnnyociWaU4zqMUsZsfXDeHFmF6
 xU74WlV0YGns4BiZsbdxwQpr48N4NRWHQslx9DyRBUJ/Yc54U+j9xZt8gEiBf8=
X-Authority-Info-Out: v=2.4 cv=R52WitRX c=1 sm=1 tr=0 ts=6b32b45f
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=4Xuvw5ty44FKcjjuTMQI:22 a=QOASFx3vMJ8LQt1gGM8n:22
 a=0lURBTS6KYIszESnrr4A:9 a=CjuIK1q_8ugA:10
X-JNJ: AAAAAAABl0TzXPchZECDhabqPN70bKXBVrofBSBAWHB1qSNk4sU2Jg2Thv5kpsL0esmcqd
 aBJimCjTSMmWXP423HCwN4RzTtFOc5aW7/LSd5GgT6wFv/MMCTpu8wGjSwYmbKeLErHXpi
 c6eK4+ZI8hogt98YzdPklSGp/5pd88wtKUbJ9Ia/PA0QrUZqtl8Hh+Ro2iwBn+kOMhsltC
 xE9/AtOZ3uURSVH+XbjLE7r+ebJHSbwUCeJvp1KU2nzI4juAWtt/qzNTTIe6FWhBXR2y26
 BSWIV1odwMpSklSSXlB70702C7clPzUj5FnV8ppX8NV1KByFcCjkbE6uME+FV/TjJJbP/r
 atJfTuJLJJv8KQ8Z2GxlJIJM1WdT5pd2NE6Pw97680V/qew1jbf2NYUeUH7tBO436usT//
 ocqcqao6MfZoEGY2YTrH7uOLzwicqfsyDp9owWqvMzMUVPb5RMh/KZG9u/Z+6JPI1SSkjY
 KF3Ir2n0i6A4Qrg60/wxI4sj37Ixm1OqZ/VkeVAntp8+r8qgAIvm/6RW69aKmr1/f3Jf6H
 AV8bNAHj2atzoxL4widO86xtp6OPGTCetff8GMK601icVXzyxczYUMCZCgbb+RyF0bZKW3
 rTiuiaGRPpyaVBzg5noO3EZkrtgWPOBhSsEpTsYw1LHR9qSEGGQFHLTIPyNngC6LMeIV2x
 yFuK871fu/jr4/15Untv5Q1GnB73RJS/EaleClfFSh+8Fr5IWx3Ylt42aq76eDgkjHW4tN
 RII3rC/Nd4UQ3zTL20vuWZichhAw938EN/HEOMSWqDCLl3YZGERCykEoM+jPhTBT3+cmv0
 2fYrbUW03MPnbzl38f4BRlBG34u4Lef4/t6tyEbKckf08cx258Wi5DECHSwn018uwR4oJy
 KJWZ/XHu7XrMS97dR19DMGn8CZNooYiqCAop66d3hcZHg9T++us/6BC3gAj5a9RXhoi+2z
 TMFLPefK68NTpSIHPioBwyGH4+KjvPBv8gZLhKkRjASx0JEsYm2zKapu7vctPMlWQa6271
 Dzyv24nd6c0a+viRjSmxbnZAdbPKM8xDo79YGB0UtlnMCjO+z7dbmjLofQSVu56FfsiZFx
 QnbU0gbEIHmNd/+sP6UiJkEQH+wKeyKkjfe7/dykfmCx39k7BuVoApBuOfDufm/H9HMFnw
 2utWvZLpX4s6TM7hc9W7D3dMcjed/Mfwfev43qbT78gmjCYayEef+hsOJip0+TMzv/8pnm
 usF9o5MKT5frWiQ5zuLt/zhm4a5Wsq543gcv4A/Xo+Z7jSFV0vh2Pba2LeoR8KUbB8DPoj
 rL1Hp5zY4MuePKfhH8Ziq8yQ/RZmxVDncfIVNtgcG0bs+ORQy2YWo2+IicaV2Gh1uz+h+9
 VZWI3j1LAy67SledWJRDdc48ZaAUh61Gu97w9bBVJb8b9p8kGP6evvgBfFi2mMA=

Hi Metze,

in the thread of "smb: smbdirect: reject impossible RDMA credit =
requests" you
wrote that you have patches for the real problem. Here is a data point =
from an
ordinary Windows client, in case it helps.

Setup: ksmbd from v6.12.118 with SMB Direct, ConnectX-4 Lx (RoCEv2) on =
both
sides, Windows 10 Pro for Workstations 21H2 as the client, default
max_read_write_size of 8 MiB.

An unbuffered sequential write in steps of 8 MiB makes the client send a
request that needs 16 rw credits, while the pool has 9. The worker waits =
for
ever. The likely reason for 16 is that the client describes the buffer =
with
eight descriptors of 1 MiB that are not page aligned, so each covers 257 =
pages
and takes two credits. I measured the 16; I did not dump the =
descriptors.

Since "reject impossible RDMA credit requests" I expect such a write to =
fail
with -EINVAL instead of hanging, though the client did nothing wrong. I =
have
not tested a current kernel.

If the descriptors are as described, your patch would miss this case by =
one
credit, as far as I can calculate:

  credits.max =3D DIV_ROUND_UP(2048, 6) + 1 =3D 343, num_pages =3D 6
  needed      =3D 8 * DIV_ROUND_UP(257, 6)  =3D 344

The one extra credit covers one unaligned buffer, but every descriptor =
is
rounded up on its own.

What worked here on v6.12 was to transfer the descriptors in batches, =
each of
which fits into the pool. A single descriptor always fits. With that, =
files of
21 sizes and files of 1 and 2 GiB were intact in both directions, and =
uploads
that were broken off left no stuck worker. I can share that change or =
test
your patches, if that is useful.

This analysis was made with the help of an AI assistant.

Thanks,
Samuel Cui=
