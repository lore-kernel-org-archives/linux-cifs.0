Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953596;
	b=B0NFPiKegvRN24HBACdMaUr2Te5fYcQXKQ7wSA4PeRk6Bcl5/7ltQnsX2t+LNzt0fzON
	 nuY+tph6t6uKr+9wbm9C2p9OpALs0PY2GGKy8YVQDQIt688eza6NHtqvZMEFelBz6Sj6N
	 BrN9KXxv3yYTojkZLHjmZNqJrjCp1MxGuG/E3zoWol+pIGakXk/iZktPGGeskHHgukOhp
	 YbzdED50dc6kzo35AYW1T9jqTPUrO3e+A+Ytd46Ry3uzXSw7n3gg1QSFIdslc3/wZxFU2
	 tfcUwFbGUctthABsrpciDa/MiYNCHckCrUJ9FvMDJlM819Cv9D7X04tVKv3Y/viTBqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Date:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=Xks+LROJbiU/GEmRzu9FkfrnUKx8jNpzQCivRaKPUTg=;
	b=A6/cPhml/MqIa/lK8tixHRmeX3twB1EyauMZ5RySHkIICtyyGB7UvdBJZXIgtMtc0/jf
	 Tn75HjyFTBx197xfixNqeIFhfK5Zk2hpeEfibhdnQKHIsPO1eqP3bPGfKCNrK1PdMmcsK
	 hTATGoj9yu4LpjeFeN2rbAb8GDtBpxvjFGSwadtg+LUiXRu37BTfab8YOqB067BPd2CtY
	 leT2dRfx3LStj2Hr2HWypEnBSVq2Y/nJ9mDR3o1iAFPFqV1F8uDsQ5D/XSIQhTly0rcRu
	 lAqADan0PyJNu7DSAyi8qg1obmLq+eDnVaL8NQUQMj5kiVMY56jYCEYtpcNqnhm8PTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ktxHXm+e;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18927606A68C
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 01:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18927606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ktxHXm+e
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAHnuIR1229770
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 17:46:35 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Xks+LROJbiU/GEmRzu9FkfrnUKx8jNpzQCivR
	aKPUTg=; b=ktxHXm+eB2uaiXy6GKu0yqTOgaF7s1OvipmndrFWWwghqSMWZYDxM
	w+PqxYPGrc7F92dhKoSYjJxspbT1o3h0U5ciDxiMUg5RJd4lK9A0ddcHezD522a+
	juB7f3k9H6vToUfq/hKPd/hIeKwRM++U4Sl3F5S3z526B/oXmXZQdwk3aqOoIDex
	RZT5xwVjBd1khjfpq8x7L2R4tH/+x2TH60MIoQzoRLw+uvO3HoUs+TqdIROGjR+T
	86LQAe+eLKiuhmlR2j4d3dmMl5aCB4vRHmAr08a746m6ee7jF229DVv3ZzMp0VAU
	R2T57CWn8SgEXo/iLUc6lPqrahBJ2RjPw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfr376n01-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 17:46:34 -0800 (PST)
Received: from twshared51487.51.prn1.facebook.com (2620:10d:c0a8:1b::2d) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 11 Dec 2026 01:46:19 +0000
X-ThriftRelayHost: devvm45918.cco0.facebook.com
Received: by devvm45918.cco0.facebook.com (Postfix, from userid 235578)
	id 0A00A3176920B; Thu, 10 Dec 2026 17:46:10 -0800 (PST)
From: James Burton <jamesburton@meta.com>
To: Ian Bridges <icb@fastmail.org>
CC: <mike.michalo@gmail.com>, <linkinjeon@kernel.org>,
        <senozhatsky@chromium.org>, <tom@talpey.com>,
        <chenxiaosong@chenxiaosong.com>, <ematsumiya@suse.de>,
        <linux-cifs@vger.kernel.org>, <linux-doc@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/2] ksmbd: add AES-GMAC signing support
Message-ID: <20261210155853.54c49c62af02@meta.com>
In-Reply-To: <20261103171742.18816-1-icb@fastmail.org>
References: <20261103111453.84804-1-mike.michalo@gmail.com>
	<20261103111453.84804-3-mike.michalo@gmail.com>
	<20261103171742.18816-1-icb@fastmail.org>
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
Date: Thu, 10 Dec 2026 17:46:10 -0800
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwNiBTYWx0ZWRfX/djK5xSWN/S+
 hWPqqfQibSaKUpBIdWxvVjSciIIbmIg+/pmlTOrtcZExx+CEbjVUv1wxqwbjx4YXBAckSMlTl/v
 /K1YCI7AS22vQPNe35PiWCk3oP5/k4sI54GXDpfyf6ozcPNY3s4KQxfPg1TSwLkQrBsfYyrv4vj
 EVaph0u6COVoNg+7MvCtPCaVjqiYmGkChiSrBCzZhTahAz7wGoKv7r0BchS6DXha4r583BCkWrH
 LSW2lr6QuvA5iDGQZdjUVhY3OAZZADfVPK0XxjN3ivDjvHBFFQAu/PJUov3Thp94JAV/8Xc4oP8
 fg/j7VVfYj7DQLG0LZ0k1DhQATYbWbwrnbjn2IVQ6soWlqYM/vZyVENBqB/FkcxXIrWrVhPVYCM
 5XEvbVQ6KriWb57y2m6PdskvSirJu2Y7WJLqyBeDQbHxaSc9bau41uIa7yO3JmJr407qZTuUByw
 F+h3Knb9o6/48avsZUw==
X-Proofpoint-GUID: _a8HDOsnKxPIB2as-j7nn57OOsd61OI5
X-Proofpoint-ORIG-GUID: _a8HDOsnKxPIB2as-j7nn57OOsd61OI5
X-Authority-Analysis: v=2.4 cv=f5bdl+yM c=1 sm=1 tr=0 ts=6b1b55fb cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=wpfVPzegXHpEFt3DAXn9:22 a=hGzw-44bAAAA:8
 a=FMa-wb9QxI8EZPyzGBEA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=zZCYzV9kfG8A:10 a=HvKuF1_PTVFglORKqfwH:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwNiBTYWx0ZWRfX+f5RzkpEXHin
 fcWhD1U6GVOgJLhY7NNnPzA0oTpLAcAM2ebrrRTJk/vGX3gen07NxKAPlxX3m+BiqcZ54vCNtXw
 fVa69np6wDqbYVojZRE5eaXmz+caYEY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

Hi Ian,

Samba's 10 December 2026 advisory for CVE-2026-126983,
https://www.samba.org/samba/security/CVE-2026-126983.html, describes
the same two problems: signed error responses to unverified binds, and
nonce reuse across multichannel binds because the bound connections
share one signing key and restart MessageIds. It states that the bind
case cannot be fixed without a protocol change, and Samba removed
AES-128-GMAC from both client and server. If ksmbd adds GMAC, it should
land only after the verify-before-sign series and with the bind-reuse
problem acknowledged, or not at all until the protocol gets a
per-channel nonce.

James

