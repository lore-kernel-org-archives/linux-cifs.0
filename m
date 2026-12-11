Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975514;
	b=3a9hzf9C2RKxhE1/jVX+vhoRZpGkxUJAjX5BjKY961GJaFRNzYTbMiD05D5TXvvzZYga
	 CvgVChfnv5X8LfOqX/icCyHLjiscYuNvW5VMaBhciYt/0JX3aWfKk95tC0Due4HZehx7Z
	 xsHP7KzIoegd356GL9lHr6bzOWo/B2XT2mJKdFeRp9j/St4a7ou7jbPlXeAhq85XCtczZ
	 qsrtcJXxkbjhoABSrTgei7IPIuCJz5STWZs2NUwkoMHSV9x9RbfW1eMoCfM91nA7KjXb1
	 QVrD0Lq0E+H3431w/3G2OjDIZblco7+ToMt+rYNN5Jc6RzKGxqbjjwOK/hPGj2zu1Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eq9zZkl67CVztnGFirDHizxa7eeySIjdsDJjjCBj070=;
	b=O8Ouj92In3AGSgTaJM7coem/uw9+y39RNXrFk9o5k5PIjSVQShkQ1p9tesY6+aqtXspx
	 HTXSXl6Z0/3oz+rtNnUel4Il9p8x4jaKyQfQhc1UEIp6uBsMcOBQRXc9rMKDM/a0+/Fkx
	 /tmDMHOyvoXMKdoj5cQ+bz/aj6ETrJWBYZvXLr9Vw2+hsafpoo5KA+QefUfCOI4fuRNy9
	 TDrtj4rzruvqqkB7OasAb2O/Fd0wK38bWbjpPshjtzDAIMC9rAR19sZZJ7h23tm2DxOq0
	 Sry8jWWTpKmHpfjM/t4pbReq1R8S1E+hrmVTMAjmK/yAPh/vd+XuR9HcWYzt3ku3EeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=cDLXFTvp;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38925606A31D
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38925606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=cDLXFTvp
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso6419365e9.0
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 23:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796975512; x=1797580312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eq9zZkl67CVztnGFirDHizxa7eeySIjdsDJjjCBj070=;
        b=cDLXFTvpQV1K53gPdxFOuLvCjLSOXpfRgIh11a18MNo9rw5iE4htX1gF8VZiyWnzFk
         wxc8fbpfMTfh+qV5gPSsPUJ0PhZjsJlYMAcDW8uaGbKIy7tUuES5O/L7bdk9CTgoyPxv
         i8M0WAY+Cn1P8F0Msac1iHx0YwrwK3Q4rJVhDQb6uTs2DiBsHv2Sr7UIuwhskQvOaD2O
         MbBlcF0+k5LGeU/mzCAt23JlxzJy92hXym77eHGSRxLosVVFAqk9N15pZnUqjoabjKtl
         x0WyVqZOI+3XEa+gN5n1vnAzfaT5sQlio/LIZQepT2UfnGOZrAH94B1ZghXYminPOlJQ
         aKTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975512; x=1797580312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eq9zZkl67CVztnGFirDHizxa7eeySIjdsDJjjCBj070=;
        b=ilw6QC61C2muyPu4FJdXNSHF7hC+S8BcDBjVGyZuLYVvAn62OfOE5n02eH5PfK603s
         s+CiAiEaLhPTKEFRkCCgQtiLobe34fAyFkJard2JqF1Rr8Bu+rFb1iF/5WEfpCtvaAAm
         JWNVo/5IEMAscrES9dRebi/mcRblF0btEqn7aNninRXUmHXdYQbRKvbBCIuKrzMFo6b4
         HxcuNU3MhlbagtEBVLwMNv7VfAkkBRI4BEbhL03+ErCpY8KbElj0ATnhMZPR/Xu969+e
         pfHUSSDLXJHMR3V2IBnJED7CtoRf/ypGcA/GCOcSIf5JooB2DoCcNeoy/pDdGMy2XMuE
         X/Wg==
X-Forwarded-Encrypted: i=1; AL+hErETAxsTpl2S8gCM02LCaXN1/9ftYfjXmjKVqwPreDF6mDC5irrvfESBUJGSELXw32D7yGdspdkq9Dhv@vger.kernel.org
X-Gm-Message-State: APuU4Z8BS80WgUr58JBhM5Le0qsXxFWHPfXr91sSjdyeHD/wGYMLRQ1o
	OaFfZJ8w+6XDAfX67w0YZb5dWmRBGNThUd5GfXIsKF1qHeV01A6EhDj0T3mB+zEe1H9C
X-Gm-Gg: AZFdTZdYboYg4dHAmDUeWKmPgHuYFMsSQOOaidSIj9jHwaQEN15V3y6MHsek4TkETHs
	sTw7dgmYtdwoVdh9DK7stlfU2l6g3RSM4s1zxYUGEOhOcXU4OL0+xS9gjK+YglQC7DqqC49005a
	aIVqXCSeEmP6lSCb8AR5wI8UmNTk7SMOKwexaikKmmg4tGTii7qo1MZkPzND+1VRWH/+NKm8lwl
	1uU1OdVKldqGB+YhEFa2OtYZLdQTe1uMlSR2qBLEibl6VVN0H2FhIl4l8D5g0WbYnN5YvA71JYO
	eUDvc+0iMvZ1R9An+70XxQMPmw0KVguzcxjyL4ZexXxTABS3B4kc66bQWO/mK180fETUdCihNr7
	PwIWuKR7xfLl3ymF6IBG8B1Z1/h+XjkERnXsZKCBEZHafo7o9dq73ev4oIPhGLdD94Viebxhcja
	5v8ObTem8hata+WS5LihjSpUTAX0BjFEOp1jGODqHPwS6xRNOwwFFTVgxrZDdjnVZglD1ZgvXN6
	vXMS8UEcYjciAprDZDy18q5gTBW6eT5wcNSR0CTrClqydKDZAo62j4KTX72X0Ko4Tk9D1Q6DNl7
	Knx2H12GrE30/urDv3Qc/VeFIUXwKjm6Gr42VKQ7B+xV2329QZxEXNjyvRiiKFGyXg18keayglp
	qohl695piSQyqUg==
X-Received: by 2002:a05:600c:870e:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bc28255814mr27818845e9.8.1796975512714;
        Thu, 10 Dec 2026 23:51:52 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70df31sm42446975e9.2.2026.12.10.23.51.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 23:51:52 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: sashiko-bot@kernel.org
Cc: RootSys GmbH Research <research@rootsys.at>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v7 6/7] ksmbd: refuse session setup without encryption when it is mandatory
Date: Fri, 11 Dec 2026 08:51:50 +0100
Message-ID: <20261211075151.60167-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-262798@kernel.org>
References: <a20956efc98f9b9a3e76f06a774b88efb36352a9.1796893705.git.research@rootsys.at> <sashiko-outbox-262798@kernel.org>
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

> Can a stale conn->cipher_type from a failed negotiate bypass
> smb3_encryption_negotiated() and the mandatory-encryption check in
> smb2_sess_setup()?

Yes. With "smb3 encryption = mandatory", a 3.1.1 NEGOTIATE with only an
AES-128-GCM context fails with STATUS_INVALID_PARAMETER and leaves the
cipher in conn->cipher_type. An SMB 3.0 NEGOTIATE without
SMB2_GLOBAL_CAP_ENCRYPTION after it, or a 3.1.1 NEGOTIATE with only a
preauth integrity context, then gets a session with
SMB2_SESSION_FLAG_ENCRYPT_DATA instead of STATUS_ACCESS_DENIED. Patch 7
still refuses the plaintext TREE_CONNECT on that session with
STATUS_ACCESS_DENIED, but the session should not be set up at all.

The next version clears conn->cipher_type at the start of
smb2_handle_negotiate(), as deassemble_neg_contexts() already does for
conn->signing_negotiated. That covers every dialect, so the cipher_type
test in smb3_encryption_negotiated() needs no dialect check. With it,
both sequences get STATUS_ACCESS_DENIED at SESSION_SETUP.
