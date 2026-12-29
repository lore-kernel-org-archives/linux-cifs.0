Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502566;
	b=njxqjzzQLUr+wVQMo8+GZQ+EvAwo5JJS7iTg5McuqFrtu6cjhJap3ooh/nxQ+W1rx3wF
	 aYTbfzoD4ioW1EvDbAUPJgYv3sKDvrduoGe7ZKpoeU45nQ3wODyvdDemKEbufYhCz1LLF
	 O7nNaYRqg2ZVhcXeANEQlv723f4+TOipDsMqjuEh89usWs/Npx2FmAGtEx+JPTYHhACqH
	 vg4UlcdULAu6h/5It8QIieG1aUPBCgHFjpfy9/+14ONQ0aKyXhJ6rYK4qXWqQyC7e6INk
	 e80XchWjA/Yj35DCHoeFz3K1Qc8daHoGbYOeuhQ9iVkcFTA3zvWAWBOTf0vgOVM9/qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502566;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Qq0C+I4tdQZMUQzxVnyw8GTOgG9DKrXV8a7Uld1OfPc=;
	b=pON81oETzktFow1tdPB+vwA90Yno93MnilqlpyZxkYYrJcXwcY4+C1mSXi6ug5miBPAR
	 DOqgHfkw8CnHO0KxlQZPKgob5O/ze6m1wFTPMQsKkzlTBYlsKcJUJ43sLm7b0h6VqUYXN
	 F9/G2nAp6zKgGRKTs3yroK4pBkYMaNFEknWAdvuom/ZDMNvY8++1X+AOdXSQHQUp/NHK+
	 7zdxIT8MV5s8xgiYflVP/WGOgEO527S2XkyV0L8VNfH10ISpDq8e7QMfuF77UrVtsldVv
	 vGOOW+lbCxVnu5OOezOZb5VFjqGaCpIve83zjcbwQ0l+2y8GYK5iGn3K4GqVJRTC+aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=DZztVGJR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bT0iz85+;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC756606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 00:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC756606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=DZztVGJR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bT0iz85+
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 2EE167A00DD
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 19:02:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Mon, 28 Dec 2026 19:02:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798502564; x=
	1798588964; bh=Qq0C+I4tdQZMUQzxVnyw8GTOgG9DKrXV8a7Uld1OfPc=; b=D
	ZztVGJR0fFxMKV4vlT8NM+4Slu4hIVDLYPg9H3+VAFcEjfW7RyxOeNBrfIIMpaan
	mAg3eUFfGfRj2dfaMher4OCVHb9OFycQW87T4E0AgC/r5mHJfjFyV3a+qB2XoAod
	Fx3TufgPxUkei6InGRvFGBe5zpWrs/lLrLVVfPTO1q7Jyqe8XJ0weAuGBbNHVopX
	xQlxLkEOKScGjEdlZOc09oLWgbPl6cnkYJaLGL/fRjA9DfXzl916ehdKE6lBv7MH
	dYeZbAWXf/YcoLvAyZ1w+F+oLxbCtcGK/Mnrv85X1k9cxlGteOKuWSngbTURw5mM
	otmp5lUcLIjTPptZBJZLQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798502564; x=1798588964; bh=Q
	q0C+I4tdQZMUQzxVnyw8GTOgG9DKrXV8a7Uld1OfPc=; b=bT0iz85+NAgtMxC65
	54ZoksYrOJspAsjZjceNxhWOHWOS5z2A3Obf2ZbMbW3uUOAen0qHWBHborbtriq0
	n6PXL/ACSTsa86eAWBLT0rldajPXCYhiBfxBXnzgWuawqNOQeT6qIeoj6+b8flGx
	O7zjTd5X9rdb3TpmqSLfwYztVN279DpIl4aSxwwgVBBEkiilAY3cldDMjRh2KkXT
	wpv6DL3K48tW2+yXHEV6egp9F5Vk/3D1WyVVl6VeHyAXrQrPclaZ7nyLEWAVxI+g
	r0tUQGbIOhv3AG5+XMlsrA2ji8rLdQWrsrzaauqzS90Xs3ddzeUlb0BZRrXlyE8z
	rCzrg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798502564; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Tasj3FHPxqUxf8JhZN1UNjmTZm1t2Fj1t+Km3L4GLWU+xtM
	9CGzzD9QtM2AyaDirA5TQFtPJ3dQ4SXikZg4p7GuO/UAepV+9hp2Gen1x9nFTCx4
	xMClAFPXHMlIqSrK7mLYbX5JR8byN0rZZjWU8fNcUnDQ3Gp5OHFzGxvuO5zQ3Pe7
	Jn/KH6bNSXL44Jfs/kulHF5deAPRBzG+2NAHnCKQdXbQfD1G+AWsQhylQBh6fOBe
	cGm6N/Esszd6j0ks0AZRjRpxRbhxhmTKwkY6cL08JqgkAfWD7jTKRC9dXOIY0YHE
	o53yAVBt1XWcC6Ous0CTczIHelQaxHQ8wb9a2WQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:8LkU0Ib5ZOlTlQUw24idR68+vRKfsmBnen0uPYTZgm4=:rDxeHfSd3kc9Nrf3PZsYV6pj+jZ1kju9tD8eHC7O2Qw=;
X-ME-Sender: <xms:o_gya28KTQ7dRW7RPxhp7cIEnhYj6XZIVcwuM5JNpygkrrIrQfFfHw>
    <xme:o_gya48vTy0_5VmRCEqpncmSzl8I1kCK1j4HiZ39VcqXQBEmWAfGMkRNFMbPWnp1C
    J-CNIsf3yGdLmIqDiL7Bmg9Z6DK4xHL8LjouI1VZGvATYq_PVV_Kq8>
X-ME-Received: <xmr:o_gya-SViTQa_aJgauCGES89aLjZdhdbaXtC3taNYnOO4uWJLEmIjMDDScP1R9s8>
X-ME-Proxy-Cause: dmFkZTEPFrirEn0MNYZ3nWrpHM4gAgTiuiQW5yNf/djPSpfUGdks29LfOGl4eb2NTei4xl
    b0D8qOVoSPawOOLxcFH7m5d5Jwq+F2nS9mP/S1Ddf2LSfOAHl3yQcowVqPY5AqCzTF4fh1
    c7iLJgrizUBWJZGcP3ySp2XpIbFEZt33fjmWk9COMHUZtUlJxYEmSvWGdxCCnWPKJCUECh
    H1GQmOSOUe66fbDiCFVIxhQ4PxS08doma5DQkp6A6jAn/sldcfCgERtkhMV9W/fWnL1aj8
    xCg7MA4DkaPWBOU5uRpAqqDPJQCG9VdkQDmkNKbiwd0fCdam0TdOKD+xA+HtsbvsQqaEjF
    YRU0MjgD1snYE1/3N6vOeARXV5i/svvILi9EnKu0ZCmHio5hugZWXwlxcOx5aj5MDRveWx
    c+Llk+I3hZQ/Is+a69BJFz6utI2K3xJ6lLOp+VixRgeYs+WBTwnu3ocgBn1RrJMcbk7fu4
    V1tS8Cqr6Nbny4wwya+/rQCEqhbL+UzXyPOerJT40P65XcL30OVWj4aWaSxx7Y1ApNuniz
    rraXVcGAv7EKV/aLnpcc2TG7iouzIIsWp/eBOAtfAWndPi2N3hZLF3sNaTyqzaK9qujaQm
    9DhUI7TB3k3CBq0fzaGs7qHM5yXXzCHLdK9bZ3bmSv6M3aOpXJmF8gckoYWw
X-ME-Proxy: <xmx:o_gya0cYH3Agx7WOulQX497Z0YAJp5fTXXBxnWCXmnlH4goK3g3B0Q>
    <xmx:o_gya6D0Negl0SeSq021UtntuZ5oG9X7SJHB2_EGNodUB1vQu3qtNw>
    <xmx:o_gya-lHju7e-CyAKgdiMVezS1EPctd2FAXd_LFDDPZckt_m43bjAQ>
    <xmx:o_gya9dP1jOTk7zMVGlu17fgSaz4oZk8o37VgPt8RZREBcIaDUGahA>
    <xmx:pPgya5QaAFDDC0mKdXojg9NYxPIW9-gVmmFWfCwrgCvaBqtyp2TrfHcU>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:02:43 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [RFC PATCH v2 06/17] smb/server: bound compound reply space for short reads
Date: Mon, 28 Dec 2026 18:01:30 -0600
Message-ID: <20261229000130.114816-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219063408.660226-7-chenxiaosong@chenxiaosong.com>
References: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com> <20261219063408.660226-7-chenxiaosong@chenxiaosong.com>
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

> +		bound = offsetof(struct smb2_read_rsp, Buffer) + le32_to_cpu(req->Length);

This also reserves the data length when the READ is the last command,
although no header follows the data then. CREATE + READ of 1 MiB allocates
1049228 bytes and uses 236 of them. Could it return min_payload when
NextCommand is 0, like the security case does? The same compound then takes
1020 bytes.

Thanks,
Ian
