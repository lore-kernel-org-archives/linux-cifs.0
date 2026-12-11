Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976841;
	b=uyLdyCuFwTpGbTiAyGXkSt3zlTBDDNo/wmzhzKBoox05Vun//cchyHlRUADZ5QMkO9LP
	 9Rwe1qx2lRzO6LHymFMSWHcfuc4iK5MIFC1ghaSLgRkQpxheIbc5QBchVWMtHiSnBYNzU
	 7YSDpZh4Vo0s5Hn/cYuRIQ1So8GpoUZmHQ8u8A4DCcgmYnl2KaIXVbo4nNOaqjErQLdxN
	 0zh46tZpRMgmk6z2MawIa4niJnLp5+I1TU3jneRKmGpK/faPVYMvWL7VyuJtAz+3yd9qj
	 qrAoP263bf/2n+iD176U+6hMCWtY3y9XUS5U0uIQVaccCsSCNA54NJu4ghTA7owi9ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/xdTwJJoUOtC8lVEa/fkNUR5ZIAQQDpr6XCcd6OkNlg=;
	b=TZKyuAcMHy+skQrIniRdK3F/Kxvxx0KmQpDXY+Z20RBfw/jOsFYDDTPd6aIflM6WhuTz
	 Zz4DgERiBkSUdXl9fndY/Ng7ZJB9NJSoeLvtoREsTvRM842SRx1v4q7xXG9ZBZwsK4UFc
	 AhjU+8GnkAjA+E7KZObylqUTdHKLbImD+kjGvUnVsLPSUkKXLROG5hEysG+P+HJrjNwz/
	 XLRCJxixv7abHF+kVRY+UT+j6p6+n1kmaNC9OzH7avXUo3ZPr5oKh3hYOPKBrgmH6oOzF
	 6UB6jjch+SvA64FCVf7NWBlpj/2Iyqs0ChwoBBEdF6Bkx3cXXCTmEXOqKRYZKzlKB7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=hvPWSoyr;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52EA606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D52EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=hvPWSoyr
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so5736075e9.3
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 00:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796976839; x=1797581639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/xdTwJJoUOtC8lVEa/fkNUR5ZIAQQDpr6XCcd6OkNlg=;
        b=hvPWSoyrSXR8jL4FizYV1m1RxKS2mKOm6ib7yriPEIDRwYFPg7xF8oIiQk3CXO3o/2
         7A7buRm5raNHJn6F4wYMrcugOwlKDd9hv7tParINGbXAfHsWdE9IBLzO/y6EIBtduwwS
         J/d4fo221v8/77xodNfULMRSr3BysCkwyRVaIh3oy8KHhEq69jte9EJfe6Uw8WPZZz05
         dD9yOgl4bmUHzHghqJWiVHG6t4FvoOeQkHGk2yWn6yGuiKq3EUk/gqDe1lQ5xEoYVY50
         FO71CUbXntXMyFWchGandRHC7M4NB4HXDlW/z/KuePcr//svn3wo3Bk93YtJWq+zPVer
         3SEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976839; x=1797581639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/xdTwJJoUOtC8lVEa/fkNUR5ZIAQQDpr6XCcd6OkNlg=;
        b=tH7zFMuncAyQcCUezGfPKMn1tlMK23TjoyuNbyuztc8WFtI4uuWeDd39x7NTGsrp/b
         R1pTQ/LNDlz9441Gjzc8so93ds4wp0HRlDLs4TMEbyCApoo/E5jT+v2cFd44NXa973nZ
         hZywhfepEJ9xp9LMFHn/mj7TKvzBF6BaQjFORe/1AUXLt2wqFowyKnPropHv5N2gZN5B
         eUdJ7gykBi5xjkaRFJ45dka8Q7IbQ2okX5eUtz2TdbvkUwqfFj3eJIT77m4kHO4iRyMx
         zxOxgAk7JhWfEK7Cd55d8DKq2DN/L4vMVPk6z8mPpaIVaspgh2Hnugc2CM60qS8IXRcV
         PMuA==
X-Forwarded-Encrypted: i=1; AL+hErFGIuupPLbUhtBnyzPCutoqEd4F7jPjHujDSA/5ufi/5zzPTwfyMvRM+Ps+0jI4G88uSF/6Jw/CxCtb@vger.kernel.org
X-Gm-Message-State: APuU4Z8u8AkVWRJM91TSAGZK5o12FWuaN28UQhAdCOgcxsVNKtYND0V/
	uGEaJ8wR9Uw0Xuy8xK8Y+BLZlelfnQxoftUwC0RKJ7hvf0r3iocKa/xKgKrFTK4RSGod
X-Gm-Gg: AZFdTZdPQldomtDW4P8Lzb9RuaK/a483OUDKTvhhZ5tcKGryJdqnKSX45JPdGmSd/Ng
	v3QMAK29zcBws+H1yfyuVa+jiDokY/STOT3T8VthOK52y4MXeLVdaOdsZKTh+aM8evRaKCmUlWO
	7MSzrDBh5evDnULVdYwkK7U4AI/meZeAa44R4NaOPULF/F6dDeoK4FCyi2ofZGo+PNxS1Xd//U+
	0cW1uG5LvPm5C5Zb8Zhfe9ZQKdfVBmxB0IpWYts8r37aPHh5vj5vRqm3QOQ8HlHu8VsbWxSE+gH
	G0juZBzmMj9nbicCKbbRfiazFHUUEmDzIrxIkq0DC0vnrHKeSmEWwFYf6gya948AL2+Tm2t3fLt
	c3pHSQ8ISNoI7OaPvg97qBm6Avnnf88yB/4P2mLLi/PfzwBUdm7RK2DwRah/cjedt/24ASwC+B3
	aita/SUSVRXcr5dG5rqvH+S+9JrV/oL/tK3HOU7xndcOw4EZMdvHxZY2AI1ZI8/qCjvHNIoL/0y
	nrUtjVlFbGHjzM0Hzr304WRcDuddW8j+XU0JxRjMXkKL7FIHbNF3dLe3Lrc2eWGoANWvUgdj6Pt
	cenivzSDabnI/Ch1qM6riV21jlCsWJ9jVR5xpD76wcGIzYXsb2LWQ/RdTFrib5QiUFvVSSv4A9Y
	TUm4Ae9d9K2b9tw==
X-Received: by 2002:a05:600c:468a:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bc27a0dea4mr33098465e9.14.1796976839194;
        Fri, 11 Dec 2026 00:13:59 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774f7dsm30354295e9.3.2026.12.11.00.13.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 00:13:58 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: sashiko-bot@kernel.org
Cc: RootSys GmbH Research <research@rootsys.at>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v7 4/7] ksmbd: require signing on sessions that negotiated encryption
Date: Fri, 11 Dec 2026 09:13:57 +0100
Message-ID: <20261211081357.89629-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-262805@kernel.org>
References: <5b85b2cef2b30926fd5cb2f89c64cbad3c13dd19.1796893705.git.research@rootsys.at> <sashiko-outbox-262805@kernel.org>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: RootSys GmbH Research <research@rootsys.at>

> Does clearing work->sess to NULL here skip response encryption for an
> entire encrypted compound?

Yes. With "smb3 encryption = mandatory", the encrypted compound
[CREATE(S1, T1), related READ, related SESSION_SETUP naming an unknown
session] gets an encrypted response without the series and a plaintext
one with v7, which carries the file data the READ returned.

It is not new with the clearing alone: without the series, a related
SESSION_SETUP with SessionId 0 in the same compound installs the new
session in work->sess, which has no keys yet, and the response, READ
data included, goes out in plaintext as well. The response is also
encrypted with work->sess's key and nonce counter while the transform
header names the first session: after a related SESSION_SETUP that
completes a second session's authentication, the response is encrypted
with that session's key under the first session's SessionId.

The next version encrypts the response, and interim responses, with
work->tr_sess, the session whose key decrypted the request, in patch 3.
All three compounds then get a response encrypted with the first
session's key.

> Can ksmbd_echo_without_sess() mistakenly treat a related SessionId-0 ECHO
> as belonging to work->sess after an intervening unrelated SessionId-0
> ECHO?

Yes, the related ECHO is refused with STATUS_ACCESS_DENIED, whether it
carries SessionId 0 or 0xffffffffffffffff. The next version takes the
SessionId of a related ECHO from work->compound_sid, so it is answered,
unsigned, like the unrelated one before it.
