Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809054;
	b=rxEbAsKR6xXpksMDwZwLXPKLUzg0+4ij63V+OGZDssF2Vo/o+7KUVxV3V9lNkA+Pk6/5
	 kRXjRz6hQ2gUFooFh0J9qVMGHDMtyOo4modOI34UT3EfKcupDLq/9kXnIvX92TTHQPAgh
	 sdgJWHodoqus+MUGloTBaqG2Kfgi685PhJCN9DnPxNv2EoRG3tTkptdwkHHmcgpEU2DXM
	 DmvXu7iyxNE8l/jtIpi5C/rL/qgwfWq2s4vadfTrMcCrb2waa1DLhB7InCxYILf/D7sXL
	 lCNX+rQ7tqM98BasAfNaJxUwCHem0nc5+uZVjC4+zeFlrRV8wSaiHRrDtgFIOu7QknQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Content-Type:Mime-Version:Subject:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=Hrk+dSfOVsAq/ArTxUG6YF/YaBuWZojsnjqIpxRpHS8=;
	b=whyf/R0KhYDme4b+YqqewgsvCCchPdyWe3APr5nk31mlLo+fCTbm4XwZNt31yG/2MDDA
	 EQpiwpAdy+OjT8XwJzlVSPTHMESAR4DiubwaMb9Uy8QP21DJsg6IMH3Cj0zfdGP4c09xa
	 U+zfrnkRzzfFysxjQBElGAKK/RXsjN1ZvtUYlQPbNHemyo9GDN9DzIztxBFgHtoDahuTd
	 se7JugBOK/LVvWAIYm4T5kGjk0IzO7rWDg7IIw7nlbrVkE/3XSVCC8QSrh4nWylDJrXNn
	 3cR7rutHMcuV0SAWaljb2RlM5H9si2pUOZF3p9l8ogrr4mA09T2RuK4brd11smTpdGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUJUDEjc;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4918C606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 09:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4918C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUJUDEjc
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so909787a12.0
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 01:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796809053; x=1797413853; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hrk+dSfOVsAq/ArTxUG6YF/YaBuWZojsnjqIpxRpHS8=;
        b=tUJUDEjcCJwQ0Hemuf2VWwnVIEaED5VbfeE1CEc7MhB3hmA63FapPE6tN2z3Kokok7
         j3twG2qUTznUvOYiwjdCLtXpCEx3njli/tI8UetgN3jx3RAyEsKlFD/XbB6tI+tk4q98
         mtxkKqohLKXbAQV505HHhhpFLGeDueKGABu8W+FfR1b67/4XLsoS+Kkm29JI0A4sF6L/
         wABtg5x1EvN3ryUGwUarItLwg7HJDgf03ds455VNsxs6yv0ylMdOl3jUd2B4AZqxoI7W
         zTBhcWCSRkxbMhGVVsJZ2U8Z1ErMoRaZMu/7umA8Lhvh5oTfThRnfWpoRRG3xZcNJz3W
         YiNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809053; x=1797413853;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hrk+dSfOVsAq/ArTxUG6YF/YaBuWZojsnjqIpxRpHS8=;
        b=Z6vIzED+CtQFAfTeUMFsf0zhJzW/il+9QSpBkrn0kPnBY05w0Pj0eNnOUgsTFhq+g+
         bV9eLftQ81GWKTETxo8u2/XcTJpeJ9YrdfwXJFNQRubRuLLLbFfX5oFgyt8n9H3vF86R
         FDwFOi5ut6EnTqOru8/pk3ZiR77b+1Jqs+BrUSzBdDVh6Y2qzi8F+vGft8y5xmMGV0V3
         pLM1jD0L24cMlce1vTAxur3EuX08NagoTZIPxApwWrSku7qW8wWt8ySA92hNCD085MdY
         +1tiLNhKKCTjuxAf8VgHRaALyKBBQVmsc5wOfWt5Hyy4ar8CAq03Oy7JhZBUGTid8654
         7isg==
X-Forwarded-Encrypted: i=1; AL+hErHYTIbdpAFfReGVzZfOdw0E51tQD62H7l9dqmqwb0RZPa+mHCPNajLlpJuIm7dbLDEefcR+fehWTA6H@vger.kernel.org
X-Gm-Message-State: AB4q+uGzsARn61d8TDXHI8OxLb0qtwnbwMrPFRwtJ9gE7B95R+OpAZwQ
	t2DwuTBU5+R0WkCvr+7m4UW4MJVppsR0dPJCEY4E9gkBOL+wRCCmqRVP
X-Gm-Gg: AZFdTZd8dhM6ZxD/fDepcQjlmX3/Hx6R1a3yjp1JJe+M9RZ0XBxq2zaA3gBjmhQIQk2
	jRh7U4b+C0daeLiN6cw6c01wkmQth1EiuAhdOTZmi32YKS5xBD7o3m7LJEZYwwPbvVFNC5pqkPR
	9OffmMrO4JBL5EXUCvKQaXYU/YPmeBzZKw6VWL8nW9aXbD1CgWEdAGOUarpA2gRlMantCFbhWz2
	V+b/ESgnzNnxumo1fnZI01xM5UYqfD4LcwpH+t+6vd1pek0lJSdepmkKfnvjJjqNXvQ5QwayNWb
	Wldspb4lr5ia/cHxZONoUzcz86F36plvH/9J10GHzr5pU0M+fyh98WU+AdtMtKVe8laKs74wgJv
	2VSgAOo2bUdQwv58/MscmolUjexPzRgrl4nv701DlJN0WEK7CwBGTNHEMG0v8MIV+rjaXVomySd
	QoDa+RXd/I1E04JG8oAUXUbpvnMfufx+osdAJXHdQ5jZraT17gMxgtQv2hKe2udrQFYvtyG7T/F
	gBE1abzuIqy30iLiBX7kANQqRQd4PEsDaxIywvD2Dh4/oW8VWoKPYvh1coz9eD23NNo5gJYbhkn
	59VMQRWE4bBr8b133DFtjAm7PCEKhMBRDtP0E/duOcfKZxjtkAwaN+zXHNvDJqV2ecHJ7kkq+Cr
	dfiD/8BgHqQdIvzp7BeAvcgTqlTrlMg9f
X-Received: by 2002:a05:6402:2806:b0:6bc:ab23:6feb with SMTP id 4fb4d7f45d1cf-6be5d693c25mr1158037a12.3.1796809052473;
        Wed, 09 Dec 2026 01:37:32 -0800 (PST)
Received: from smtpclient.apple (wlan-197237.nbw.tue.nl. [131.155.197.237])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be69ce4d38sm541005a12.36.2026.12.09.01.37.30
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:37:31 -0800 (PST)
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
Subject: Re: [PATCH v3 0/5] ksmbd: enforce mandatory signing and encryption on
 requests
In-Reply-To: <20261209083617.50685-1-team@rootsys.at>
Date: Wed, 9 Dec 2026 10:37:20 +0100
Cc: Namjae Jeon <linkinjeon@kernel.org>,
 RootSys GmbH Research <research@rootsys.at>,
 Ian Bridges <icb@fastmail.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Tom Talpey <tom@talpey.com>,
 ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
 linux-cifs@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <C5972F2E-0A6B-41EA-A82C-F2974ADDB9F9@gmail.com>
References: <cover.1796365947.git.research@rootsys.at>
 <CAKYAXd_Oosp7h9H+OoYetPDZjKcjiyFehBoo4xMi6oAqwEDOyA@mail.gmail.com>
 <20261209083617.50685-1-team@rootsys.at>
To: RootSys GmbH Research <team@rootsys.at>
X-Mailer: Apple Mail (2.3864.700.51.1.1)

Hi,

>=20
> Sashiko also asks about the Signed-off-by. As we wrote to Michail on
> v1, RootSys GmbH Research is the security research team of RootSys
> GmbH in Innsbruck, Austria, and research@rootsys.at is the team's
> address. If the tree needs an individual's name there, please let us
> know.
>=20

I believe this is up to Namjae but generally the usual is the name of =
the person responsible patch plus the company affiliation.=20
Will give the new series a look.

Thanks! :)

(This email might appear as a duplicate, I messed up the first one, =
whoops and sorry!)=
