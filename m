Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.160
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356492;
	b=sKaaEhTDVQiAYkFRJCZ8eSI/WbTGRT7Vcy9jNMOkExvU8SOY71a91QzQEVNvf+7S5pZt
	 HjxwSxXf5Wg/A72+reLbvBHUFYAWeNOnRZFl/xFReRON89zVs9pNSH8n+NKO9H4QGrdyc
	 6DJkX0uz7tTAvSNEjXMKcC9kQ7XGi1uEGHYYDGkhZ9q7djr9yUwOJlxqVN/+VbAZDlCvi
	 eI7rpOtUe3ka/PYNXuOXiLhxZbNNtdiUBsvFAH8Urh6QaqNRYkb6ZpZ1Oz3p7KCFSOLuO
	 3A374OVYiWMr32xTAKuH94wGrrq9kyJYZvLt/gb4SEkwCrgI2LqPCqNsL+pag71K5Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356492;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VrJHHTUn/E0wvQk9zJgNmlM9e9MHu1o/Odfip/urutU=;
	b=KRt2GQeVz5OnP9fSDaO53CxDp0RPpyIwgu/YmgvFXt65shgSkZTwELK8SFUNha31cfXy
	 ALp+RwjhNNCVOw96eWi+JRjKOJl4JNd/HeTAVXei7WDC83utg3LX1rxKgWinulPK+6jze
	 sHAp3025CnNrlJxz9KqXKcXpdAVXziGR+v6HntnN6FP/qP89ttlq0VnneyTY1UZER3gpq
	 YIEmVuMTujG+TKQRTHSlvuJUDY4muWwp3a085+C+zoNqYpa0eI6H5lWusej6TuUx7SR5E
	 w3CuwZxrlYTlerlOt/x6tgvJ99Xj8mCJDULnoeu2yLq83iReMcN0al20CLwja/qKH5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=y4sh.dev;
	spf=pass smtp.mailfrom=cf-bounce.y4sh.dev;
	dkim=pass header.d=y4sh.dev header.i=@y4sh.dev header.a=rsa-sha256 header.s=cf-bounce header.b=OlnKuL1t;
	dkim=pass header.d=cloudflare-smtp.org header.i=@cloudflare-smtp.org header.a=rsa-sha256 header.s=cf2024-1 header.b=SLsnVeQp;
	arc=none smtp.remote-ip=104.30.16.160
Received: from bg-bga.cloudflare-smtp.org (bg-bga.cloudflare-smtp.org [104.30.16.160])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA04606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 17:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=y4sh.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.y4sh.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=y4sh.dev header.i=@y4sh.dev header.a=rsa-sha256 header.s=cf-bounce header.b=OlnKuL1t;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.org header.i=@cloudflare-smtp.org header.a=rsa-sha256 header.s=cf2024-1 header.b=SLsnVeQp
DKIM2-Signature: i=1; m=1; t=1797356491; d=y4sh.dev; mf=PGJvdW5jZXNAY2Yt
	Ym91bmNlLnk0c2guZGV2Pg==; rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:Noqp/ENgIvbUI7T2eWTPLD6v369EOdQ+U7Wta/H6VeHcE/n1oRCO
	A65fJ3lr2wA4DnYjePr9Epoy26wgRzBlUV42pNERjt3hkQG1hyuxMOfRr2RY8yM4xGhuL6wG
	D7LrPCWooI1eLJ26FEF9WtCg3p0cciTHQr5ZMgxR02CmS9/xreZlyQuaN/n7MQxgxLA5/e4f
	1hCMPNzkYbK8Ff6ZWhjUsY+im0FISAc3Sbb4vA4DUeMuC1Nci4W9pXlzAi0u5CC9YrLeCHB+
	hOuVEfWAHpW7MpVDNUTpOdPrrzM5TRpUB1KVRzGiyunbovcZ+M5ajkpJoRkbyVwZb+t7WSTT
	oQ==;
Message-Instance: m=1; h=sha256:da7nnN4OOV2nG4b+fB9Ju6jgQ8Yf2b8k9eyIziVT
	C6U=:VrJHHTUn/E0wvQk9zJgNmlM9e9MHu1o/Odfip/urutU=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=y4sh.dev; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797356491; x=1797961291; bh=
	VrJHHTUn/E0wvQk9zJgNmlM9e9MHu1o/Odfip/urutU=; b=OlnKuL1tXwP3mF1VR9G1x/184Zl
	y5rK6vI08Jz1/e8gL/LJfIfHOWpdk8yBdgIx8vkv0zl0TrmTLdUXnxSOoULnSxHhxkyz3RIWR/e
	KURVVbRGUTqzW9NUKkI5aD70LsMUh5TxzrHq4si96ES2CnWWxcezzpc8fzGsh8WbFE1eXXfY1az
	MvQdTaxHf5/cGoT13J8UmhvNLnr8gAp2Ey+1W82+Ek8dwB5JXUTG+FBGkeb2snp6fdq5aI+OgvY
	NscTs8XkrddMbF+KBqCYZVzwmVphoFrtkhpazwkuUs+/JSeVVQ/DsfgoHYglqrcl6DH+LAvB+Qa
	9xbkbOxypBZjIPg==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.org; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797356491; x=1797961291; bh=
	VrJHHTUn/E0wvQk9zJgNmlM9e9MHu1o/Odfip/urutU=; b=SLsnVeQphwMAU/s5TLX457H5DA3
	8T8v1Uy7kwgaegOQc+mif42y0fuh8NikY9xacAXP+3jWYAsv32VXNreLS6T8M1iXIO7XCcZOGnj
	48/PHIX8KHSTsUeT2l8LcQaHO06KupSjXuDXnvWEuwx7PAG7cKhTwmOeuU3iZD4MZjaxP4s3Qqp
	aZS3WkSmKs23owP8kIrcB4CDsLCRkVnujyNQBhrUZQ57J3YtnZCDp67XucZq4dSr6CBHyhPUj+f
	E2JqaK6lpBx78dr5H7ROw96RH4D7lQx4fL7C6WmbYJHOBaStdcx99L5i2QM1igfr/pLoRtdSiVt
	EHnXwJC74/ii/dA==;
Feedback-ID: y4sh.dev:5:6:Cloudflare
From: Yash <_@y4sh.dev>
Message-ID: <A3IRmHuAkT84yYlmPsEiLD1dqVZyneAI3p40@y4sh.dev>
Date: Tue, 15 Dec 2026 17:41:23 +0000
Subject: Re: [PATCH] ksmbd: update fp->conn under fp->f_lock in the durable
 unbind and rebind paths
To: "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Tom Talpey" <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, bobmcd@tuta.io
In-Reply-To: <20261203-fix-k1-ksmbd-fp-conn-flock-v1-1-8b9a9957e6c1@tuta.io>
References: <20261203-fix-k1-ksmbd-fp-conn-flock-v1-1-8b9a9957e6c1@tuta.io>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit

Hi Namjae,

Gentle ping on this one. Ian Bridges added Reviewed-by and Tested-by
earlier in the thread. Let me know if you want it rebased on
ksmbd-for-next.

(Writing from my other address; the patch was sent from bobmcd@tuta.io.)

Thanks,
Yashvardhan

