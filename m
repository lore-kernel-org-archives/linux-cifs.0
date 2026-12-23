Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016127;
	b=WfBdZYYFrCidcnlBuwlQkracoHy2g0MuOmrklbcYWO/q/4zFwTz7YMqTW/lv0zLUp5AP
	 bdgNnhW53NcMhTyG+faIuiGBX1qe4V5saVRXsE6InxX1r1ThtEdj1YA/1f3kAI+2+k0AC
	 LfVb6YJ0ewvbxvFVkk9Cb226vG1dabo++HKs5sqyQQf4wkSyrDSUftHfhOsDcHRS95e9J
	 AGckK7U6I5bcSnEkH0b5tYngZcpiNMMqAYQekw9LXIssUD4pQ26/GU6Jx8CfLtDxmjHks
	 jJ/z7oEi35VnxVd+oxpixoztR9702FjNHYlCaxaXZGKaynrV0z6QyYpDBz4VUcck7rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L2E+TVgEheOjSNBlgj21Fi+TzBAns8b0O7ppZno40wk=;
	b=jjmleSb2uxWAmNCJ1FWdEbpr3qU7RCXFa8sCRQyDBu0lso2Kl1OjrA5nxy3kOK1RpCra
	 AcF6oDoP5mAuhlIZCEH0bP10IuRGlL0tgrMG81gjJpNQepjjK9agErni2oSi7sLG0kUXb
	 4dYpQQYkCPK2B7Jd4QGe+6NuAeDybBkBFQq3S96R7lV05OVlIjX7NHYGUVC8n6ZkULMSa
	 /s7zezKo98TbORw07EoQATV4zZjZ/yzT5ori2Uh3QWEd4PyUbXQeIzEYyeTXXGnBoVovQ
	 WfEys2afAvmEfPUhlBOdY/tey7Of84y2k6+MCqhIjoGJR8pXl3SUrgquXc/XLeaHkQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opvktNTy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C827606A334
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 08:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opvktNTy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D97B71F000DA;
	Wed, 23 Dec 2026 08:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798016127;
	bh=L2E+TVgEheOjSNBlgj21Fi+TzBAns8b0O7ppZno40wk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=opvktNTydOFAWnUR3QxRZRAHmp702wnnOgXViOJxzLmdI0beImWuWFJ94oWrGTijz
	 SnhRaCE4GzaiIzu5IDBxVbR+PFVRAXvYb+c97+BGHFF8ntAXiTHgZd6o4iKXvAK4XI
	 ofWnxCX6vQyePJNA9eaULJHqIAQ4e7aSNNIqF0tTGdemySpsx5WJlBCTMcKk2IYkME
	 kmaKW3/9bD8+/5RCxYBsL43PzWhm5bWcThg+25ERKD7W/KAA4sL3rNkZ420HHDZ0c6
	 c+QaSoX+Z8tC8VtSKGdxT5j6lht+nNbgOSxXMsaKYXGqNc5azEn+OIPHzkhcRf2ex4
	 hd8sg0efTOjhQ==
Message-ID: <sashiko-outbox-285834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223083954.990-1-fleyah33x@gmail.com>
References: <20261223083954.990-1-fleyah33x@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 08:55:26 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223083954.990-=
1-fleyah33x@gmail.com
