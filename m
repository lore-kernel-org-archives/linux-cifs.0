Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953695;
	b=W0zZC2Du6lK/C1jLACJjDEe1L3Vc4pJ3nVi4TvNaaBOgp71oi84B9eU4wpdB/0sDgYiG
	 GuoGf3WQx+YUiBNFpinl7CSjTRS3Sw0EPf7F8s8meRLbG/uKSobAOyCQZPVENLR5PPyKF
	 JUjzaK97/QMQjXOf2+vBjzQcFrNcdLlMPOF4jdGGbc/eJB97Ea4nYf4ejmxBxvQol7Gqm
	 A9WoDxk1BNYsTQZ19N7qG8icbI6oUNHb5Ri6nwWVto3lokYtuEVtHInoJud987bkOeiqp
	 92sNpAJvtl8548JI8wuiarM0qa39+A6rwxUs5+ub8OC7rxIomB4Fpuz7EZ9RIBb7GMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953695;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Date:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=gqi5RjULl4Odk1rZn9ujsNILzZgVjrSa4CUnniW8WoY=;
	b=CzI0fG33TGOMBvEfOC+DH/3b4LCAdk47vfU/0mH0Ji1AhZxVTmsnD+ZzKOGvKsE0KkNf
	 eDzldSGWL4/uBvlr2rmFxnKDWxw+zf8zTCmBvjA5xRDm1LwgW3xdezHF9wON+iMs+a6P/
	 KXD67buDpPa9xnZGnTDCmopjatzZuQ/7o+xEwKz0BygwzBkDhioLqmAWtSDGT74Pn1mfi
	 aGzg5VlRR+JqkdCuCFlGkMb4r0rWP2q4ei58yNG20DWWJXPao5ASILumKh0MChG5dpIJH
	 1ZmL6//94upTblSRhVnu0/rsO9b7z186fPrlw2PFOiyc8j4XmP6YxV3TyzjS0kpcabg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Mg+KvDOQ;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C366606A31D
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 01:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C366606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Mg+KvDOQ
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAHnkbm1374136
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 17:48:14 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=gqi5RjULl4Odk1rZn9ujsNILzZgVjrSa4CUnn
	iW8WoY=; b=Mg+KvDOQ4YyK6NkYLrlqZcKfaevrujDs/TZG3vlVz7eFZVv+CxoV5
	wG3DTASihhaO/LqkCqOSuVP8LIlLGJOKyoBObFx54/FZYpadvLy+3O6YmfK4UvD3
	OJ9rc4KlHnR+o8VDqfHa85VJgqZj3xyFAZlEIwEqzyB/V3xCe0Sg3ZcIsZF+NMZD
	YsCD/Fnh1nYV5XHiGRfF/bjYIQQ+YzAGJH4kSYQBMNRfWtP3v6mclQ6BOpPpO0z3
	9JEKOVGAEiNyuOFxoHHSrpcAAapK5FVY5G8ZpMKws0ukEnBr5KL8xQEAWhCmsLji
	i+i4TRDA3bkeavKZHmo7cA2WN2imdIoag==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfy56c6ug-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 17:48:14 -0800 (PST)
Received: from twshared3824.54.prn1.facebook.com (2620:10d:c0a8:1c::11) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 11 Dec 2026 01:48:13 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 5B1C23176A7D7; Thu, 10 Dec 2026 17:48:09 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
CC: <linkinjeon@kernel.org>, <stfrench@microsoft.com>, <icb@fastmail.org>,
        <senozhatsky@chromium.org>, <tom@talpey.com>,
        <chenxiaosong@chenxiaosong.com>, <ematsumiya@suse.de>,
        <lsahlber@redhat.com>, <linux-cifs@vger.kernel.org>
Subject: Re: [PATCH v3 0/6] ksmbd: verify session setup requests before
	signing with their key
Message-ID: <20261210155852.98c27685857b@meta.com>
In-Reply-To: <20261109194144.22814-1-mike.michalo@gmail.com>
References: <CAKYAXd-Jo-ObBDs-AdGfaM+QmDsot3gj1g0oJiyDKczoUDg2TA@mail.gmail.com>
	<20261109194144.22814-1-mike.michalo@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 10 Dec 2026 17:48:09 -0800
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwNiBTYWx0ZWRfX6ZPb1UmJ/4Yj
 jMXhoh/pcQSgX3KkPWfjGMC1NaTNeExDMgeMG0oSEJqT6s7o+UXm/CIPUWFCOyBqWcbKz+vnrsU
 KaKp5ylKWQxRDUpzldIN2p7n+rU7o9prrhzPbf4XpM1eMjtHD7K0cRnCTfhJMEvktJ+NuVEKO7C
 rNnoun8WRwcKwZZdyAl4g//u4akM0xZ9ihsVD3t6+NS3KLC5N2sQCO7o0cUVpv70PgL/g3mhUTn
 s8XKVncRkLyOISO7VubF5Zd69QI5hhXeeulKxd81d76thByH6+oGeCumQJTdWKc2GNGagTNX+db
 ZEeIR0OQayda5eaZ7hhRkVEG4Q1hxUnvQzfI/cNFcqATMimmwZNt6DTU7IqmH7yA+tcQRnIiZop
 Iz+/C8SNkgiK5yHEHV3otJ8Wtt7TWeYCUCu0PVqNnVK1pLABi9jFt1nI53jV9c/R5GM09D5RyKK
 JzINSoeUdrBqEcJcnDQ==
X-Proofpoint-ORIG-GUID: smd7btLEIbb_TimAw_dctGB11mvVW2ji
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwNiBTYWx0ZWRfX0cYVKzGWHxAI
 zFhniA1EtpXOJxnq4/HzSgSF1vXenEPX8RrGNnsrmTrsW76/B0rFsSYZtmYvdirlRfoTWNeeKnM
 k9BYSEaSRHq9vSA6C7R6ebSShSKPpP8=
X-Proofpoint-GUID: smd7btLEIbb_TimAw_dctGB11mvVW2ji
X-Authority-Analysis: v=2.4 cv=HMFWhYtv c=1 sm=1 tr=0 ts=6b1b565e cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22 a=VabnemYjAAAA:8
 a=OtysHtFPVe4DnSbXeQwA:9 a=QEXdDO2ut3YA:10 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

Hi Michail,

I ran the v3 series against the failed-binding oracle described
earlier in this thread.

The six patches applied with git am without conflicts on
36727e33dc6a7655d52370afb22696a0b418d70c. I built the result and tested
it with my own standard-library SMB 3.1.1 client probes in an offline
QEMU guest.

Base head: 36727e33dc6a7655d52370afb22696a0b418d70c
Applied head: 15c567f405ff0d6f9dabe16b110c1fb2838453fe

Per-probe results, before and after the series on the same mainline
head:

- A binding request carrying a random signature: before,
  STATUS_INVALID_PARAMETER with the Signed flag set and a CMAC that
  verified with the victim session key; after, STATUS_ACCESS_DENIED,
  Signed clear, an all-zero tag, and verification with the victim
  session key failed.
- Two failed-binding requests differing only in header fields:
  before, two distinct CMACs, both valid under the victim session
  key; after, both replies were unsigned access-denied responses
  and neither verified.
- Unknown SessionId: before and after, STATUS_USER_SESSION_DELETED
  with an all-zero tag that did not verify with the victim session
  key.
- Correct two-leg binding: before and after, the challenge response
  verified with the existing key and the final STATUS_SUCCESS
  verified with the channel key.
- Existing signed session: before and after, a signed ECHO returned
  success and its response verified.
- CIFS smoke test after the series: mount, write, and read-back all
  succeeded.

The v3 series is not sufficient if AES-128-GMAC support later lands.
It prevents an unverified failed binding from obtaining a session-key
tag, but accepted SMB multichannel binds use one session signing key
across independent per-connection MessageId spaces. That permits
protocol-level GMAC nonce reuse during legitimate binding traffic.
GMAC must not be offered, as in Samba's CVE-2026-126983 fix, unless
the protocol changes.

Tested-by: James Burton <jamesburton@meta.com>

