Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849325;
	b=couyjMDVT7wrE6agbKFs+3+JTHJ2hS61WKJmt7UsZkmYh1KdAjlTAk5l7sMe//gTpM7A
	 T8V/Gti2XG4WOEvEXeyngxyyGp+LlwNiCYXPpLZ35I1c9LMxJ1XZpiUPYTOufuE1u+m/z
	 0+GNTZRLsRL50CPixWWnZrTLIxI/0ve8BbjslQan1a4MbM33fk40Dn6dnQ/gPdFo3UIoh
	 uhojxGty6adQbulSVg3WUc9mbgymHXAhi8caKB1mHCMn1WXtX4S1JsP/9mdNZU5U1SswS
	 T+yTF59c+tdI3tSBPpjnVvW/RyXeLy4Uw4Ivf29VSaFlcSQllGLXK9YF7GTt4ZgAWFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Content-Type:Mime-Version:Subject:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=R2v7BWPR84nwbXH/GeVTleGhlrdD3UbY8JyLQjaGXQo=;
	b=hbFmx9cDpe0J+3vwyHn3pedJmZdw2h9x61mXBrD0AkZFhrxxSXiWiK8qbDw+SAQ3iL5L
	 ARu0AfwuqCZ2sw3tTlxNI3zStaK4JZybB7GpgH++UJioddR4nKgWfhjQs8nQWHcGYeepB
	 9LGbB2kB43tkdP+bNPit6jK3rJtZVc4cmz55+1Gz3C0PYEXTefFi1AuPD7EoL7VTbvEsp
	 2yosuNf1te/IsRY1HxiWKYIm+cp81cCDq589GTSUNR3+BuJaY0JC6HAIfXrS5M3av3KMN
	 VT47IP3xkOsqbsesmdYRFZeMI8ypb8QtgKKixEdjPBxYEWva62WXI8xqnzFQnA2R8Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t88xoqFG;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362E5606A334
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 20:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362E5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t88xoqFG
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5272b99fabso186954766b.2
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 12:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849323; x=1797454123; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R2v7BWPR84nwbXH/GeVTleGhlrdD3UbY8JyLQjaGXQo=;
        b=t88xoqFGE99VVtTg3EfSCF1cZzj4JiuE+73ikEmqhDUmP11uEA0N2AsbWRKrMUp5Xn
         JtUmVmr45m67J2Mqp9C9EQ2by6aqEqM78tm2ULocMXF02skZMVpzDZaMpNSjnx+/nA0p
         5lT1JXD2hYfeOsH/Ho4al9g2f7ccjgiyOu01/kbiOK4KNJFimDRN601YeXj/wyKCrTyy
         9pDXmwtth8t+6mqP2JuLKNr1+4PlTJb298Fq0IhF9/9IZtUcwL6JMLbOMz8LHNmnQVRA
         w2CMfcCfLTwQXTpmeUziuZve8Z6q6HdcRRi2YtlFrYuVXoW8nDPs848yNBS6aV9seSNg
         SuuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849323; x=1797454123;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R2v7BWPR84nwbXH/GeVTleGhlrdD3UbY8JyLQjaGXQo=;
        b=EvreWVMKKeyuheQiTVFkRidEHm+x23NQlvXInnGWtjq/Xh20k7gebqZQxYnC9PVlLG
         tqAfJtXTtarFvwhyhegUmmMUT6DuN73C/yLAsXofj9ZTa6CVAsFRQPTAgw04Y4rULDBC
         LXC6+YGr1fCQuBvBW+W+JScCkrLwXCVZAicPV+NwRCbgEp8yQYu6pH5yK42nXHUTLi7d
         N6hTtEaUGjTO4GLSyAK3PkNdmUjk47b9PSn4HYUYwl3W2k9hHQdhDR/ADMQZv7MdwpjN
         L9DTm/nRGBTULuMjRu/uyp2BJtuLXN0XM2S40Wn5BjOedQLwYPNEhodKHI8U0K6fwl7A
         s8pQ==
X-Forwarded-Encrypted: i=1; AL+hErF8yxsh29QR9+ALfQR2s+ujpPnSTO/0PcmBSlfz0aZncHyL+KZaRnB1AXFqyBvFlpp22lIoEyDbB0mG@vger.kernel.org
X-Gm-Message-State: AB4q+uEGLlQ8GyP9ExWJV5L5SEUdekhGexGxJvlcFUlTb2NQ/Q6JzfUb
	ZrAIBuEmKlJ3zQBANt9NWfLIuMg0Cr2DRE++W2IqxAyEOg4I6SBR7HIioXDkElAUSFc=
X-Gm-Gg: AZFdTZdtHyCbPyTftKcmin18gJsPJINU2ftNO/x6kEgBTYu8aH3kiGYc78nEV26tdyD
	DvXPXaCS2yUYkLJseOtX96VrLMh0EtwmcrXrUn5G78RK3BzoJmBS88YpOudxxz1FBNxeQlEt3Zu
	iw7ALAswyPgjFYj+eOaMECcL0uSDa4U90QG+uutDc7GN8Ng+SFWUFSidVO8IcD1L4K2eqGaXKu8
	WH2zFAaW7wa7ZLuezE5xNdctZsPmguxs7L4oZSanQyBKhOzidPVx/zWEQserDDOYjW6lWhkQ6+f
	wWJHsY3O17zhngt5o7DxibsNQGOh1F/DqqOYXs5NmN8gwp0VhOL2UELpqq6e6JpoQIwo84AmIlN
	Hrua+rHNEbv+T3ajGmB9Yf4NWFKG8N80U17ABxuph8N9oMnZG6RedMGA/Opu8IzdDAX+Vuiy/m1
	dysJCJUmdUP4dwgEgN2cMdAvWIR+pSpbbNDVIDDPIQz1ElWBq0MLzT/6YmxleN+X8jirAeyp2v0
	+DWY8iC4KKUyU9XUA10b3OAsgpg6zAim6jYVgRdNZQhZ6Sa1ekYGO0s/OsUKJyp2LqdHZfcst+7
	0F0ch6yYgIoyYYFal740gKd8panqlc9t4z2B7B1jpjzya1EcImL00/cTcGKDtH1Cw9Ouwf8qdFy
	xghHorw==
X-Received: by 2002:a17:907:1a84:b0:c55:9daa:8e5f with SMTP id a640c23a62f3a-c559daa950bmr221257566b.49.1796849323384;
        Wed, 09 Dec 2026 12:48:43 -0800 (PST)
Received: from smtpclient.apple ([45.93.75.180])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c912a9sm113183866b.75.2026.12.09.12.48.42
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 09 Dec 2026 12:48:43 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
X-Google-Original-From: Michail Andreas Michalopoulos <Mike.michalo@gmail.com>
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: [PATCH v4 0/7] ksmbd: enforce mandatory signing and encryption on
 requests
In-Reply-To: <cover.1796796235.git.research@rootsys.at>
Date: Wed, 9 Dec 2026 21:48:32 +0100
Cc: Namjae Jeon <linkinjeon@kernel.org>,
 Ian Bridges <icb@fastmail.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Tom Talpey <tom@talpey.com>,
 ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
 linux-cifs@vger.kernel.org,
 RootSys GmbH Research <research@rootsys.at>
Content-Transfer-Encoding: 7bit
Message-Id: <B06217D7-C73F-4453-9527-C5CFCA57AC49@gmail.com>
References: <cover.1796796235.git.research@rootsys.at>
To: RootSys GmbH Research <team@rootsys.at>
X-Mailer: Apple Mail (2.3864.700.51.1.1)

Hi,

I tested v4 against its base (ksmbd-for-next 1779a66b47d8) on a KASAN
and lockdep kernel, with no policy, "server signing = mandatory" and
"smb3 encryption = mandatory".

The series fixes what it says: the compound session switch from the
cover letter (on base the file is created as the second user, v4
refuses the TREE_CONNECT), plaintext sessions for clients that can't
encrypt, the SessionId-0 binding, unsigned/plaintext requests on
protected sessions, and the capability leak between connections.

I can reproduce three of Sashiko's findings:

1) 3/7: after LOGOFF(A) and a failing SESSION_SETUP in one compound,
user B's session gets A's old id and its TREE_CONNECT succeeds on v4
(3.0.2). The CREATE after it fails, so no file access, but the check
can be passed by another session. Comparing session pointers, as
Sashiko suggests, should fix it.

2) 4/7: a guest login with SIGNING_REQUIRED in SESSION_SETUP now gets
ACCESS_DENIED on TREE_CONNECT, even with the default configuration
(works on base). Under mandatory signing, a guest that only sends
SIGNING_ENABLED still gets an unsigned session. Guest should follow
one rule regardless of what the client advertises.

3) 4/7: a standalone unsigned ECHO with the session's id is answered
on base and refused on v4 under mandatory signing. The compound case
is refused on base too.

Also worth noting in 6/7: SMB 2.1 clients are refused under mandatory
encryption (cifs vers=2.1 mounts work on base, EACCES on v4).

Otherwise no regressions: smbtorture gives identical per-test results
on base and v4 in all three configurations, cifs user mounts on 3.x
work on both, there are no KASAN or lockdep reports, and each patch
builds with W=1 without warnings. 
Will test the v5 the same way when it comes too :).



Thanks!

Michalis
