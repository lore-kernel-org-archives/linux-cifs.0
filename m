Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381652;
	b=cddnf4Hl9/BGxJp3N8sjt8xecAJA0Ep7pVo18pCu9PQbTuokUFmCf8g19rgXNYD/3RMW
	 io8xuEt9xWq9BuT8aEpjoePrgOKCxxbtDXGehqQqpfe++4zXq6joaZLPf6FBuolxe+t5r
	 5+IrcN8K3+h7Sp+SoPM3j/laqRQNAqq/EVZ93dQ0FGtxTncRFF8e/qVVHFGR+PJt7KAAQ
	 voII4E8A224dlbvJ50H+kQBl9xx5dNeZhPGKnTE0mfpB2uunIrZynEpxZ9KUYtKIXrVZW
	 +68QoVLFaunTS3Ri4O03BKqbXKBH4MSz1Q/MjmQmpVsNFuQQtvkwO+yWsJU2ng5pqpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UBW4CuCWS9Hta/vDz8ojArNj+QCgYn52X1BLv6DackM=;
	b=i+rzci8qm4K9uiqp2eCz5LVRljf/jua6O4TaRM2aDPLwX2B8EIv7GVIfIYVV2+zcskTO
	 XzXsNn9G2n+70m0SkSZ0/Da7MQMfY5T3RsgCfhS/SMH2PSWFdSyGitKHoJbSs5cVVl9p6
	 5LoLTWj+Z/V7KlzaIUzBrStM8YOA/Kp8IP7WAECaakDZeW+u0v6nWJsla7VdzQ4rAF4Tq
	 rsazVYuMzfMpuSiS4IT2LScpOvepYtHoRooyGjjTBU4oi+MkTYByheI5lQcHHE3iRbONu
	 dK1dq3Fk+3mAPHLNtJPQRuu1vMwXhH5sXsS47K6o1NGYhpfEt25GrLK1/k0IRmkVlhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=XMGL7R9R;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F311D606A322
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 10:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F311D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=XMGL7R9R
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso8701015e9.1
        for <linux-cifs@vger.kernel.org>; Fri, 04 Dec 2026 02:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796381650; x=1796986450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UBW4CuCWS9Hta/vDz8ojArNj+QCgYn52X1BLv6DackM=;
        b=XMGL7R9RCmYGh6hDvbq7JGSlOrv+adEg1GhxAB1GptZe+IrTEKezvMsI8gZY8MY5Ln
         sJGWDMcFpGt+Wa22sjXlbWnzDM/csO4ZGuI3Z7v86m0rDFjXaRtXmcidCoM26iXXcdOj
         v2VGNoqW5q4HeN1M5wVezlKmW+CVZhmo31DAOuIsGZ1g3iTGHK5uK11c4EP8gdfPquJs
         O3MBWZXS2USQSyr401VSXicHPP0LnIX+uhhP8GbCHg+7ycFyLQhxeoebnSyAL+LGycd6
         jtKNvoTExpQ07dHSUm6oA2AH9wFR/ZgXrrw2y9yv97oNRFfMbtTRGRxDJII7vxtYmn0z
         eGJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381650; x=1796986450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UBW4CuCWS9Hta/vDz8ojArNj+QCgYn52X1BLv6DackM=;
        b=mLWpFcIdjf1Kr01yKFCxiA+tFNeox6zr8h0tleHLosnLOZV4ZldmJi8qZ7Zpywykq0
         4IxE8PfZGb0JAEZZaN6pa9tkfSsomVZSq3RVCmjTg1LlBvQOghVRAHrSHm5EQtYROWZl
         Emj6xqFDlQd8S131YiuaFFiP/WUoqFtW+XLqDRv1AyPYQ7AY4o/Lhd+HKE3QtMgmiWRW
         s9KITJbYMiEdxJqtCFtPSX+PdK6stZCD/duoEat/c5x7FQdK3Buot5sQr4Ax6PXqt7Dt
         1i6UuC83ab6/NbdQlq9hwAnM1fDca+J+1F37jwWKJQ6mtxASMdhU6+Q/CTYysjSJCmZ5
         5NDQ==
X-Forwarded-Encrypted: i=1; AL+hErEzWX/OgFuEwvSoYpGJhTxiYVCrvm209U+HseYmSay/6erTtXSF3952jLYB13ZVDnikt6+PVxODNsqp@vger.kernel.org
X-Gm-Message-State: APuU4Z9SPE1WiYq5pNvI2LTnRlPl849EKH5qBOXMDFE+QbAuc4gxpsNR
	KiKKIC2JyKVvSF38bfcRIMmz51rMNuMtJpY//6Idya5mttlGrHRJo3JrQmAc5W2X3qCl
X-Gm-Gg: AZFdTZd8CNPZjzSHQ6BzaiF8pv5kCNZTCSHhR+4hg22YwiWDKY172SBz5EIbDTf2/0/
	X6XDm6Kh0RJi+vxKawlxs5mAHc50sbmBuYr+ASmuK+gVDsBb/+i/V4X8CVDq2J/gFypc4uUVHMP
	X0UvwmtgFOGj75Pl+1Yi54Py18QdE9n49wqapDudKeitviPIABWo4tUMiBxsCHEu0rEeHR65Cf2
	Lr0LOQL2DE2ptArU4FOZiPxedwCaoZxruETucW84fv5pOQwnCRy7nQDWZKNKuBt5xf2yXIiKe0Q
	YmjTWfApydFS4j/Rl8ll/G2BJPXxSaegMNPBHIO5pNXm3c9pkTgUR/7jv+3oEQ3xpaJr8ZDMeCr
	MUyk/zyOJ9Lnx8ANQMMJ3Nnqa6I4uneOYv6D4VQfAAJ3Q4IPJ++DoAk9Vel7vpOh1j6BrCCV6jd
	jy6jN1D9TgiKw/X93MCiACHcrXLoJjL1Z3ni8+Kpy5YS5u1f8PTf514M+TTxnEisfU2Q8b/9lb/
	AWsLLNNKcDYfoR9kFdFn8+vi22od8EkmEJnz0K77jcWU7tZ1KsrRIOwQ/iigUULNMCB1LBS+CAB
	ydCkvxOIq4Vy8Pi2gnOqxC+LDxIZ9IO+d8pc1eNsaUA+CFSjJuf2xMvzZS7uBzLDSZTg
X-Received: by 2002:a05:600c:8b10:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bbeb8bf30amr28238995e9.26.1796381650393;
        Fri, 04 Dec 2026 02:54:10 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e3fsm4922113f8f.42.2026.12.04.02.54.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 02:54:10 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Cc: RootSys GmbH Research <research@rootsys.at>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v3 0/5] ksmbd: enforce mandatory signing and encryption on requests
Date: Fri,  4 Dec 2026 11:54:08 +0100
Message-ID: <20261204105408.75891-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <C17F39D3-AF23-4E33-BF9E-A1AE16A46381@gmail.com>
References: <cover.1796365947.git.research@rootsys.at> <C17F39D3-AF23-4E33-BF9E-A1AE16A46381@gmail.com>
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

Hi Michail,

thanks, and you are right about mainline.

> I don't think they always agree. The branch in smb2_sess_setup() that
> refuses a binding request is:
>     } else if ((conn->dialect < SMB30_PROT_ID ||
>             server_conf.flags & KSMBD_GLOBAL_FLAG_SMB3_MULTICHANNEL) &&
>            (req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
> [...] On SMB 3.x with "server multi channel support = no" [...] a
> request with the binding bit and a non-zero SessionId falls through to
> the last branch with conn->binding false.

On 007722b8211f alone, yes. With multichannel off that branch catches
only SMB 2.x, so the SMB 3.x AUTHENTICATE with the bit set reaches
ntlm_authenticate, and patch 3's switch to conn->binding is what makes
it encrypt. We reproduced your two mainline results.

That condition is negated by e1b357794105 ("ksmbd: verify the signature
of session binding requests"):

    } else if ((conn->dialect < SMB30_PROT_ID ||
            !(server_conf.flags & KSMBD_GLOBAL_FLAG_SMB3_MULTICHANNEL)) &&
           (req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {

which is the "it may be worth fixing separately" you suspected, already
done. It is in ksmbd-for-next, the base of this series, and is the first
of the eight commits the cover letter lists for applying on mainline.
With it, a binding request on a non-zero SessionId with multichannel off
is refused at that branch with STATUS_REQUEST_NOT_ACCEPTED before the
authentication paths, so the only binding request that reaches them is a
real channel bind, where conn->binding is true and the bit is set. That
is what the cover-letter sentence means; we will add "on this base" so it
is not read as a claim about bare mainline.

Your case on the series base (ksmbd-for-next 43dc36660aff), multichannel
off, mandatory encryption, with and without the series:

  leg 2 (AUTHENTICATE, pending non-zero SessionId), binding bit set:
      STATUS_REQUEST_NOT_ACCEPTED (0xc00000d0), no session
  control, no binding bit:
      session with SMB2_SESSION_FLAG_ENCRYPT_DATA; a plaintext
      TREE_CONNECT on it is accepted on the base and refused with
      STATUS_ACCESS_DENIED by patch 4.

So on this base patch 3 closes the SessionId-0 variant (the -EINVAL in
smb2_sess_setup(), STATUS_INVALID_PARAMETER) and e1b357794105 closes the
non-zero one; the conn->binding switch in the two authenticate functions
is then behaviour-neutral and kept for consistency. We will add this case
to the test matrix next to the SessionId-0 one.

On the error path going by the bit: on this base the last branch is
reached only with the bit clear, so the unregister/expire checks in
smb2_sess_setup() that test the bit run only for a real binding request,
where they are correct. On bare mainline, as you note, a failed
AUTHENTICATE carrying the bit without binding would leave its
IN_PROGRESS session unexpired; e1b357794105 refuses it before that too.

> Minor: between patches 4 and 5, a guest login under mandatory
> encryption gets sess->enc_required set [...] moving the guest check
> before patch 4 would avoid that state.

Agreed. v4 moves the guest refusal ahead of the enc_required patch, so
the intermediate state does not exist at any point in the series.

Thanks,
RootSys GmbH Research
