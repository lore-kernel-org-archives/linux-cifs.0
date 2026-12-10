Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890052;
	b=yRZ6UFloVKfzIa71gJnRIQOl/VBQ5vU1hdTOiSVEdB1qffkiHxeTfzknyeCj2rSlJeFR
	 fYM7Ow1VADNrgkTQQ3HalARl4oj1nCs4Hr8pEQcEBrQlSAwuF8o6JCLUQqmSENM/DEmAe
	 FqBV7wEF+aEzqOhwMyxdu8oujX9uHe0O4r6lORWpFgCsogE/3rDaVSqXMU+Aeo44RwXnk
	 epcGhq9Oeyel+ayid8njhWgm4v5JtrGaJPp3Xwro/1OZ4e9jeNiezkmEBR6Qb3vviqLbU
	 sGYgUnb6iFn3rislZjf5B05xUT7DNA/1CO0Kehxwa9NDa0RHVO1Q2aoTBVAe4Cx36Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Owtfmv4JCQnZ9fUicKIjK5GrrjlQ8N6rON4NjdbIyzI=;
	b=gYp0y7ydiXTXLSX12fpBtodbyoLPMOYBDArdr0ORw+OuqPIsBhlzjdrRZahQwwj83Xr3
	 /MGUoDgxSrSG6yH+6EdW1U8mt6XU9pRCzuYnowL7+IyEDCY3N/HvvkZux6wT/paqseKx1
	 WY/dw3rTOcjs7TJbOouPKBkiDy6zqD8x5sbs3V1exN5xZ7nEISxlbcc1R+h/E5GtIU5n0
	 XzAFKzn0NpxkcqgRVLxBXNS+NUV4YiocHqJ9ytqv+5jkAsIio+KuQP2BXs+uvCSZyDoYZ
	 yV1TCTV669KgWCq3r5JYXfcPLyq6y30UbF5NFVnMS/pV4u2ELewmeW9YDvipO+KWjlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b="BL8pw/Vv";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B942A606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B942A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=BL8pw/Vv
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so3457335e9.3
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 00:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796890050; x=1797494850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Owtfmv4JCQnZ9fUicKIjK5GrrjlQ8N6rON4NjdbIyzI=;
        b=BL8pw/VvwxL2Ti3JmzEoTPoKttYPnWMDauzY+QzWttLEZet9JihhN0kEpOUizhAPgJ
         /4UcTy6SLUelQRi5Ac6UZq1M7+lefYw96Ir4DHb6lZ5nb5y10GQ5XKUA2vOX+fufRNua
         1YyEpU/XALipjxtewlqp94rRax2eEuLTPuHfhuVd2oNiJzSIRzk+cvs45hfOqpoYSSYc
         mtKXuSLhOB5aCMEuBe6Lg8O2GicxhqutVImor3NkmxQj0i12yXlHTp7A36FV+ef/3kjp
         FgJLVb0APWVbYvJRq76c9N5uvsSltm2pONzb12Hz+G3qzhA/9Z+AWqta2gs1fCNikt0V
         e3mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890050; x=1797494850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Owtfmv4JCQnZ9fUicKIjK5GrrjlQ8N6rON4NjdbIyzI=;
        b=LdzVuIbTF77cqE8/2Py99PGSHsCT6immSaJY6Z8LYYnwVjtYThINIVAweXTXwFR0o5
         I2iyNOhSvw/+Q1VWCvjPeNoCKyZU/QL6Mzu9kGFoaJbMSO4zJazir/5O5q+l8+vwROhA
         dbnW0sK9zVf0jRK6D4yyvIjHIIUCObBsXl8Kf69AnAaJsXSMty+YByBGMBblKlwB2M6D
         TqW2LENS4TIxCcOwr8Sdw9hKTi+8f4OtoX4m6r2jhWEQmEOjFOfqR/wmdBTTXfeLLSMK
         FVSrnwAQHP8f1MijzRrZF91WIpxu0UGbE6Fnpp93TwZHlTRNSiHrj3Hdhv9ZMJewf8hA
         +UWw==
X-Forwarded-Encrypted: i=1; AL+hErEyLHYVts7xDq7wyjk2kiCUyAV5A+QsB0mLAMTTW7fS/BOq16jRkSazjpZ9piWKMtqZKIoowfToEumk@vger.kernel.org
X-Gm-Message-State: APuU4Z+cA1/B2ChOuomx5KWqOZYzqKctLky4dhqEioGxtTDWPWD8NQvu
	zMXh/jyYvcOlvq7azkAA5GichDStDZmIMNRBfis5aAU9HRQqPptYHhX71tvIy7u06zRr
X-Gm-Gg: AZFdTZe7cYHwPCFXOg7RfLH25jO0ESAYJ6phJlv864gnA/qd3OaZ0DbjNxEq5GL4xtC
	7k1fcT0sYuFoZSEjnx+AOCgLdw5NuLHOpSrIhkptWMErEg1pCZVvIOuL0YpRxEQpIe5gZNKLtDe
	XNboPP4k6mUisFBa2t1nnVkfqm9JrnOs0+uXiZGfB7WewB7XFyrJIBHyZFhjIlRCFHkSppsnjYw
	BtUR0vtoJDZR8b8o/qyrmy/D8BVXh4Hx2wYPW7dDBTJgVKxGpP1jaLyoJhcZd2Z8bgubAZIGDsV
	jYj49xYhn+VnjF+zI3CxxB9Wev4KIz+sTw9tL8mvHJtezwKdABEyPhjSXqTlY0FP1h/DXNx6rTg
	iClmB1ZsedW1CS56p2VEdoRq6SAN792boP7vEOCpLBiSi0vWk7dyMvspiQbaXcKmbQEvoK02aLH
	b+vY3JuREQHy/sgA1+KPnyLGjyCpdhSxZ6ryd4fJ3yRDwz8k8OR2bSqkHwPVB4f0nEzXUGtE+V9
	wv21XPmRpm1q95rH+1Zq9LZKToN7jVqYZiHVlbax4gy6VKlPfZvUy/Hz9teAEyT/wArYeGDjrPO
	1SIt6UHlNRKlUvrYUljCcI9DhkfnnQgbSJ+N0bIbtmD7OsA5ttpmF1KIwZGCCZb88/EK
X-Received: by 2002:a05:600c:4eca:b0:4bb:f744:73d5 with SMTP id 5b1f17b1804b1-4bc0ed40570mr91195765e9.18.1796890050064;
        Thu, 10 Dec 2026 00:07:30 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm11112784f8f.48.2026.12.10.00.07.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 00:07:29 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: sashiko-bot@kernel.org
Cc: RootSys GmbH Research <research@rootsys.at>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v5 7/7] ksmbd: reject plaintext requests on sessions that must be encrypted
Date: Thu, 10 Dec 2026 09:07:28 +0100
Message-ID: <20261210080728.72477-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-260404@kernel.org>
References: <34ef2909d69d266c73e2f2d0eb85df7a2b2c644e.1796885680.git.research@rootsys.at> <sashiko-outbox-260404@kernel.org>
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

> Should ksmbd_plaintext_refused() also exempt SMB2_NEGOTIATE_HE?

Yes. A plaintext [final SESSION_SETUP, NEGOTIATE] under mandatory
encryption gets STATUS_ACCESS_DENIED for the NEGOTIATE with v5, and the
connection stays up. The next version leaves NEGOTIATE out of both
checks, as on 4/7, and the connection is then dropped as for any second
NEGOTIATE.

Thanks,
RootSys GmbH Research
