Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893036;
	b=wYMvRSgo61A0xYI/IUtxcGF24de65/J95pTll/EgEENnTzfmevbMYq+Fk0PRZiJTxQLN
	 F4+kncFwqDy4vghuWcRLvdyAg4fIRT3ija5Oi7+IFEHIbixHE7tWRudh9CNpGprpzqvH9
	 8m7hTb7I4CXbr4RlIJTgzHT9xWSmRbYMG0AGpe9qpT+cxJRNZrRM/3HK8Ombft5GhjjVi
	 fZawVu8J/70kBoqP1ZyjnoSkDzw9G3zgSZcGfLIt+1J0drRiWmyjuvI1brcJO0PnMybP+
	 mdYc6372E7Hh+JTqhk52Pdo2jUH1Upnvk4fXmipkWk10jhYsRTvf3YZf8FHQV7qNgTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=22CYXVR0FuSWVuOz1LCimtk3QVZTi2EhdTj3ilqk4Ok=;
	b=jb12cyVEWQMWaNw2W8GdOzWC0CdZ1EUZ6sPqhCYk5Nfq48prmrDJQ/fb9mXcaQZyoQaT
	 f2GqNHXXgG3MvqFb07hUi6vogcKOBVU1Y3U4ebZVRYdLgSiLYxfm/cN8kmybacE+leQoi
	 bet3/xOaNwv+O75lQoCshkEdj0qmuob5aAg7QnFtMyEnpXMcbTez9ShH9qKKEXAR23MLo
	 Gose011KONUYr0KLHLwVwnbLUYyqcdsoUfsgNFnvAGxxwEW8FEUnbj3EPNvNV5TJ8qeFg
	 QZFnoXr7Qfy9Vx0y4E3BQoFyMz/Md2hRCBOFWjiHN8oWD/O4dJZC0U0zsf2xdmzMsFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=edDRgpUs;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4676E606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4676E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=edDRgpUs
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1082so2078465e9.3
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 00:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796893034; x=1797497834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=22CYXVR0FuSWVuOz1LCimtk3QVZTi2EhdTj3ilqk4Ok=;
        b=edDRgpUsM6sFcG+SU2uTmzg21o0BSjhPCMhHuTyR59aLt6o4rB1qHOgdb3Q+haeIp5
         t4Ox+lPI38zaVMx325vy41smI85rmA2DlanWzlixhGgBF5Dd09oAPbV+LUxIXc6KDEW2
         JyHZfPvGT9qWdswb57fA/o6993pIWwtY4kNVHFRvyGKPRxr4M5Hfdh8NPe5aKCBKhgMb
         bsNMRhJ3srmgeB8JpKWLY9sX49Ot8iPlErfe2n5KcYrthRVgljX4bV/mV4CWDVLLH8/3
         zL+wClll/dgLEclNIFKuJ3SYXFbEdrdGcoCL5FbqPPbu2VLPOjl/JtNkZkflY8XWN66F
         DojA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893034; x=1797497834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=22CYXVR0FuSWVuOz1LCimtk3QVZTi2EhdTj3ilqk4Ok=;
        b=hYAMpYuW4l0JOcNhCcAPkX9Fdbh5C045vqCI2voc7xou3naPdOISvDKWmeWdSvNDrY
         3Mo8LhiDk+zs42oHSPkbUi/5rHLUB3n/8ZY8Tugbz9I/rJlV7cCLu9qpXtEo4Nx3cJh3
         o0JFrv2Qi3LCZSY+NQhgNm2OwpeVAv9hwIQJEQY0DT+Wo8hB7XfRrGGmECfqoCLh1eM5
         UaUi3DxL9FtDwZwA8dk2FHAinpMHXnR2EPJqJwQtm4AL7iDvNKfh+ZrLA48Us2S6CoxN
         BrOLLo2ARGNBqWeviu98+FoD8CBNVFxC8JmES9uO8qAo5BOTE4fuPA/sAJNmQ5oh5DEy
         ccPg==
X-Forwarded-Encrypted: i=1; AL+hErFqR5DCR+0JgYoDoZ92xIFt2m8aH87qHQTcFnAawD6D72hz91X6+8CjlHjQpA9K4LmTYInclB9GZCQK@vger.kernel.org
X-Gm-Message-State: APuU4Z82KNYJ73YQdBQf+jJAyBacGvWLSDlEoZuaaPfxXKqJjSngApEp
	trEW8/WyvM11TlQgderY/uxB8+T1Y/lHgLkd3CaPFX/G4N7ty8aVqZYp0j3myPvfIcKs
X-Gm-Gg: AZFdTZeGOOGNOkiiFQJ26FwcQAvZnmzf36e+EURE6vZa0iteQUUbDTLGF6X7O/WuL+u
	dHJebNHFj8e312f8eEbEXhYBZjApfSRpLTcRovtOSh5m7mtY5DEEaJz9yOwbVYMHJaYp7N3NBfU
	bnZN1dc4in6bEVY9i+LDn7TToUgVqvZehFenIL4MHappniv/31a5WMwIMAlbQXR7f9b2Cp3CsE7
	pWJhL7kkG0QjEXJ7FigliULN/daeTrC6kx/HsDzmxnPxZmg7EreRVYlJjtPL5mPm5qClse0peG8
	HRe0ZlEcLWV4j9bn284lZWvP33z2pTKrRI3UPwTL9IykVmyDeH6/S0E3bV/UVGsoWVnI0a37VE7
	Q8pfq+Iqb+DWLmHw3aN70uvlP95jh3+OQ6jpnWO3DS+uhCxjdAboGVvVAs6dIqyjGZrnJCaUB4M
	BRlz+fWuUJc4XHLSYb8fpK0QxLy06vciHkzjy2b91ZKyJodnulOSxHtbTkGG2PEyMq5M3/iUKyW
	K6V3/zotayYFcASEUsiWM+7zkgyjd0tfS6ndVm83yQA5xPh0G5MsyZT/RS3vcwHgzJ9+YMR/qn9
	7Q3aMgP/RLCv/FwaOqg2T1D5++ueFbUdBC20K8nuLTvZ/DOfxQJf2aUakGVJbNVZZkao
X-Received: by 2002:a05:600c:83c3:b0:4bc:22df:90b4 with SMTP id 5b1f17b1804b1-4bc22df928bmr5838285e9.20.1796893034560;
        Thu, 10 Dec 2026 00:57:14 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm39331035e9.10.2026.12.10.00.57.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 00:57:14 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: sashiko-bot@kernel.org
Cc: RootSys GmbH Research <research@rootsys.at>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v6 3/7] ksmbd: treat a request as encrypted only for the session that encrypted it
Date: Thu, 10 Dec 2026 09:57:12 +0100
Message-ID: <20261210085712.21534-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-260540@kernel.org>
References: <a590bf33e4d0bbf814ef89d99b4bc8f9c4267bfc.1796889999.git.research@rootsys.at> <sashiko-outbox-260540@kernel.org>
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

Right, the session slot is released in ksmbd_session_destroy(), and
with work->tr_sess holding the last reference that now happens after
ksmbd_conn_write(), so a client at max_sessions_per_connection that
sets up a new session as soon as it sees the LOGOFF response can get
STATUS_INSUFFICIENT_RESOURCES.

The next version drops work->tr_sess in __handle_ksmbd_work() together
with work->sess, before the response is written; the put in
handle_ksmbd_work() stays for the paths that return early.
