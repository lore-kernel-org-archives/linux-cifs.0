Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378681;
	b=BuFra/NNAfyusF255+hOMRtSOKgXMXKDBmMT4OSVNCnCUNoUhVpmQf0xaueE6MKA3QId
	 499rBqG3NKadb8qd4s2K2pzqFJdwuoObvP2N7HfCtOyoOp3JLXqHOmT4lZ+z7KifPMcxV
	 Dw3vqhzRbmfews3WIeE6W2IHFjVwqVACywkqPqVU90txEgcVrQTHSctM473Ohm9h5jfYN
	 dpR70mTqaQgOo1MLkTZXhfGKSpYkPSPSeYSJWHtW1FNKIL4yfDIABL82H6OzHJTYs56/7
	 l5WUvZebC4xM3hGMRKLBoipadSn9a/ndZBi//2FPA+y8pBVsbuUICuVoGcQ614GmkMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Content-Type:Mime-Version:Subject:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=tLE22pZf5nRhOEV5ZKuO9CjMkjBhzeN1u3nwnRmQVsA=;
	b=aSF/cYFi2xz1L01RgWVVq9q9PHPTAUqbKW8k2WLN5NKuj9EPGRIkSe8SqfsWjQ+KvYcV
	 //KhsT65JEN7w4n8jd1G1DN81JrHDMV4yuHhtg1LMuVoOxU9ZeEV9uUaMk7+ppyB+O3Ep
	 0Rg8FmUpH4OtD9+2AO29633H/s4Ew42I2cbaTBC9U1uhOWzgq+sIL91RJuS0ikxsb5ZWn
	 Ff7UsnJ1C7BBLz0GgYFOb3iZX3GUTFWdMdORpAXQfj8bUFcYQAuSYSwAzcOTrEJx6VDXb
	 Eec8SyYzvDUS7sAVNUX8viApzMGhhH/BuAHDlrPv3dGxAEB5aHuD+DzX73Fh7SiRDpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+jRJEcf;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D451606A334
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 10:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D451606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+jRJEcf
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5235be7be9so115525366b.2
        for <linux-cifs@vger.kernel.org>; Fri, 04 Dec 2026 02:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378680; x=1796983480; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tLE22pZf5nRhOEV5ZKuO9CjMkjBhzeN1u3nwnRmQVsA=;
        b=g+jRJEcfSBmW1TZINrTm0Q8VkHi0sFrUwYORggYTJpRCTG1YflKRyPHSFcymUhLZu0
         SI6+Vm8zNkxjfjAFZJP8tBz089YvrpAZJ2zmX7sj/1CA/FY0Nhc84sgHjnPxijO5rtVt
         CWmkcj6R+B9tVmkCH8XynaG0X5pVA46bOqGyM4GpjLv88lb9R0DX7cwgikYh/mPiYA1J
         4SmCKQpJZmZspaGVeLBb1XMkwaLShsFVC+vkqDwQMytYq+PsTTk15aAK5+o7AtUOzS1u
         hCHOJlaZAnqwd886/zNaQGlpYm2uCIRyPGFRoCzTUhoX4Oi/PZum4vYDTwo6MlivH9xS
         Rvyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378680; x=1796983480;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tLE22pZf5nRhOEV5ZKuO9CjMkjBhzeN1u3nwnRmQVsA=;
        b=d9DizfEo3k+bYI///1kkEWuLnlV0xV3ayexoNcKdnlyRgQXd0E/ZS1HPuLunjrXoLj
         tiWXvOcSsQiz1Ku8BVY7doFmFtAQ28kBVy9XjPZa2Q3leuT8i3O/borTAjG/3O3/6qTa
         rP6p/0aidJ8d7vRc+ZK1u+CM1Wt9saZFVNeaFPwlAYN4ClY91bPDrdrmzo1UwcRhP+s3
         jqxLdSWhH4AmUJDWYnZ92XdIuiQcTBj9Oid3cczvd/WQpgQydfNDV7jvbH4bo/ziHo2R
         t+joLtuP79r3XC4bAhBUHRK6q5fJuh2C6EaVHOJorfqsCcyZoVGy2R4bK5LfFPPs/mBd
         +mMg==
X-Forwarded-Encrypted: i=1; AL+hErH/zyq3JHq1Nt+lq6+58FmAMX7A9QvlJzdlPiM2wlfBJTYbH+opBgRoi+hL9/sesYkB4FYShAyFs+1u@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZVW+ofEPczbIgqrtTczBUR/b6muI2OHEfqbnpMDWqktpnc/Mo
	/XS/Wv9+0R8PYflKhQprrSRefayvVDkmzYYcx0pga3QaUVoik935761X
X-Gm-Gg: AZFdTZcBXXmlEPFsd3eOJCzq3+YECx2osD91/CiZwRWAr9ysYqTnFg1exRzDOCGjaP3
	8ZgvPzMns6Gh4Y0bEk/pIVxOpWe3abmIOjP9D42iwqBAmkyBLNrLLv/uNnwxBSy8Jv1OIRvvZei
	4E00OwiZViWRBdi3aDQuzKFdauQFIwwzoC0Mn7FxK0aWPFk9AaRejNdZV7f+KY6ODhFcP4seAhi
	RuVgTUkWzG7sa9OL2S5swfbaCTKAPuA+5vYy3VJ7GtyLITYNugmbh4x4IKDumeGj3q7Avvc4PbK
	jplaCBlCwe55OJRcd2k1f5BiMNEDSoB+dOSHfoSZkmTt0tjG2JUL7TizzgozMdthAPqaCKGq94w
	iunjQnLeTCKJZuCpiBgP2DO2rCaIqhfruWWTRvOhiA1cLWyt64dZVjMrjZJWnDEoMlnt4RWshwL
	GSKQHVgAlDKnNjm5IN3JdQXif6M7uB7fPpp8vZxEciK03zi/PhNvF5owZAOVMj1aBzYxPPVQaIh
	iOVNRJRtHJ4ujP9bq1nhZFozwV8nuTT9a0M4QR/Av4RV7HjBpYEKgC06yAeX4weJgSs9jmpycbU
	TsIk0bYMmJZxr8aRmc+67oXEgaEmKgxgT0KdLptHHmkrurzKdfC8YdmbIUF12o6DtxbNGk3Nje2
	klN1eFRneE19dm8Xq5es7czjSgOHKAjOClhw9Sa97lP4+Y0+165ks
X-Received: by 2002:a17:906:3c4f:b0:c52:640d:b233 with SMTP id a640c23a62f3a-c52640db5dbmr60934066b.37.1796378679745;
        Fri, 04 Dec 2026 02:04:39 -0800 (PST)
Received: from smtpclient.apple (ip-80-113-117-72.ip.prioritytelecom.net. [80.113.117.72])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64d9fasm97687766b.80.2026.12.04.02.04.38
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:04:39 -0800 (PST)
From: mixalhs <mike.michalo@gmail.com>
X-Google-Original-From: mixalhs <Mike.michalo@gmail.com>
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
In-Reply-To: <cover.1796365947.git.research@rootsys.at>
Date: Fri, 4 Dec 2026 11:04:28 +0100
Cc: Namjae Jeon <linkinjeon@kernel.org>,
 Ian Bridges <icb@fastmail.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Tom Talpey <tom@talpey.com>,
 ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
 linux-cifs@vger.kernel.org,
 RootSys GmbH Research <research@rootsys.at>
Content-Transfer-Encoding: 7bit
Message-Id: <C17F39D3-AF23-4E33-BF9E-A1AE16A46381@gmail.com>
References: <cover.1796365947.git.research@rootsys.at>
To: RootSys GmbH Research <team@rootsys.at>
X-Mailer: Apple Mail (2.3864.700.51.1.1)

Hi,

> - New patch 3: smb2_sess_setup() treats SessionId 0 as a new session
>   and clears conn->binding, but ntlm_authenticate() and
>   krb5_authenticate() looked at the request's
>   SMB2_SESSION_REQ_FLAG_BINDING bit to skip the encryption setup.
[...]
>   On every other path that reaches them, conn->binding and the bit
>   agree.

I don't think they always agree. The branch in smb2_sess_setup() that
refuses a binding request is:

	} else if ((conn->dialect < SMB30_PROT_ID ||
		    server_conf.flags & KSMBD_GLOBAL_FLAG_SMB3_MULTICHANNEL) &&
		   (req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {

With multichannel enabled, the branch above it already takes an SMB 3.x
binding request, so this one only catches SMB 2.x. On SMB 3.x with
"server multi channel support = no", the default in ksmbd.conf(5), a
request with the binding bit and a non-zero SessionId falls through to
the last branch with conn->binding false. That includes the
AUTHENTICATE leg of an ordinary NTLM login, whose SessionId is the
pending session from the first leg, so nothing has to fail first.

I checked this with "smb3 encryption = mandatory", NTLM over SMB 3.1.1:

- mainline 007722b8211f, multichannel off, binding bit set on the
  AUTHENTICATE leg: the response has SessionFlags 0; without the bit
  it carries SMB2_SESSION_FLAG_ENCRYPT_DATA
- multichannel on: the same request fails with
  STATUS_INVALID_PARAMETER
- 007722b8211f with patch 3 applied by hand (its auth-path hunks
  need fuzz without the ksmbd-for-next commits), multichannel off:
  the response carries SMB2_SESSION_FLAG_ENCRYPT_DATA

So patch 3 already closes this through the switch to conn->binding.
Without that switch, patch 4 would not set sess->enc_required on such
a session and would still take plaintext requests on it. Could the
commit message and the cover letter describe this case as well, and
could your tests cover it? It needs only the default multichannel
setting, so it is the more likely of the two.

The condition itself looks like it was meant to test
!(server_conf.flags & KSMBD_GLOBAL_FLAG_SMB3_MULTICHANNEL). It may be
worth fixing separately, since the error path in smb2_sess_setup() also
goes by the bit: a failed request that carries it without binding is
neither unpublished nor expired, so its pending session stays.

Minor: between patches 4 and 5, a guest login under mandatory
encryption gets sess->enc_required set, with keys derived from a zero
session key, until patch 5 refuses it. It is not a regression, but
moving the guest check before patch 4 would avoid that state.


Thanks,
Michail
