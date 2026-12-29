Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502582;
	b=Bcnlsu8QnpNgVLV+eA7h4OiJUDT60BcZb8jcbyK3OH+fMtngd18Eo4MhXnBagDwhkabd
	 zb8GjN/OKVm4siq7y7pVZK4RjlVq92ofhd03qwKJx0/fquAmKy3AEhXO876HMH5xXaizn
	 jff/UuYqEYTzMmU6anp5UdYS952ltmVJFL3Tf9th5qqzMsTwTp5FGjnp9lvX9peaFAsp7
	 6TEG21vTk93uVhbGb9nhjOAzo86talHDKlaKAuadNoufRPuj6Tt3neT8f3Ut5J9Cke+y3
	 cRrEtmtUEK4olr4BcM8AyhbyL8Yc1wHBibOaxXmKQ8fqXVCXMvlSVeY1x5Qg2Fsq2Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502582;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=d6Lwdrb1eEKiTIy6kGFUajTcSxNagjRqOOshG+eU1as=;
	b=KcAk3eKwjpz5HyAnelFZCsTvy0RCKHEYUPuhQ3LvLj4JDcG1h2/mFbOyG+WhGFRL5pcf
	 pFT1leOnOvPAdJ7VlAbfGAI0iFKNoKIXJCHto5X3oSwfwh6eQWiv8eG9fEAl1nnudBKvN
	 SAcc69v7iGsnulODoXLqNLC5j3+9aDdLRTuv7enxC3CTPvmdM8xUevn6vvO5clMzUpCt3
	 tij3JiAY/bpMHpL0Oc8YJWhCj2XxTdvHiLs+/mkopMFm2NThpfAUQvfxpbwVIcpOqXjnE
	 1wNF5clWr1QFU96sWlUrp+/95zafPMvL8BzdbdLV4Ein/8YLrZttVSXwUXcZPUT5IyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=sUBXDDKp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LY0K7IZL;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0176606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 00:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0176606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=sUBXDDKp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LY0K7IZL
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 59BB91D000F4
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 19:02:56 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 28 Dec 2026 19:02:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798502575; x=
	1798588975; bh=d6Lwdrb1eEKiTIy6kGFUajTcSxNagjRqOOshG+eU1as=; b=s
	UBXDDKpweWYdDmd7o570gBcez9lluXrggXmiEqrjfjQV4ztjmCsRjb+9825Mhe2G
	1vJHxb1clms6RadYH3sZOfe98rGX0skrP3SuXy2RxGhH/e1oTizTNoudihlx8+yw
	mDyCjvPztgEdUkSuBaBKNzLj0yYV4xKlEwU57jH5kRrd5sVVtj2QZP6D47iX1D59
	9MyPnl5yBg7ytl4QcXA4mBYHVlBMeaxH8TkMYhmOpXM0VXjAlFPMcHlbZtJuNYXj
	iiSQW8jH/pu1Hcz/jQU27Db5uf9xap+966f3et0Htk7zVpm7Q+foNlD0UWu0tbgQ
	j/sYmgTM6pIKBfoZKWFQw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798502575; x=1798588975; bh=d
	6Lwdrb1eEKiTIy6kGFUajTcSxNagjRqOOshG+eU1as=; b=LY0K7IZL92r442Ur+
	7jkm2XfOV4dG2Omn470uFTq8oC5GhlRLxNiJ5ka2sUV145nsHCJgl/+HdENSb0zH
	l+ARbJ+qn5uTIO90i29FgJ3A20iCRwoEKZMo2gtx5AgOT2/cYmCfZJ3+DyOO7jBg
	XH7GB6AUF5/duPt3wBDhn9Lu10QzvsYJgAlKJX4I+hhLQVuefAZdMd+8FOYlxJPs
	P88ZO22PTSADFVDUgaFo7tE/MjjGD2k+c9JbLWK2K/VLV7N3wdHTRooTyx+qpfTa
	oWVcHmzEP5uXXL2O2gjIpCT/XLxOGFrjlCPQU7luu6IMfnRdwOuMNCvzVyMBzfVu
	Jcykg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798502575; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:YHa2AMzxAefSjltgaji14zQs99GdOBH3jYr316tBMRdKdkH
	gh4U2c/W/hQwoDIrfNU259oFl0USCGaFNi8HIRsognMPFDe6D91zdPgEHtdiefa4
	IhbMV94HviY/k8xNqM07xkJoYrlpuVwXk1DHACOggnJ6WKKJJGVqw9wUkBWujYyp
	KLUnwOaUhJlDXQ6deZN8J7GWvyNIPwyplytGvBZ8nHRs64Hr9Mmqof9neE37xoz/
	A5zFUPoWxmoK5p5kI5oHRFvX6D3sEpIiF5oifvAz85k9nCguavvU0hZmPsKEYwbO
	uwxfez2I7wIedvLYYlGd3ZPvZOiWBLTo9r99nEA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:RLI5BXgF7sZ77dcCDOKh703VO0bk82KUNwmNwABvTqU=:f12xQlH7XaiUKekroX+cJ9asOIfa6MfaDeSoMpQZ2FY=;
X-ME-Sender: <xms:rvgyay0kq1xvF5silrtxKCxU3BzRDBNF5rOPcz9aRjt8q0ixxqaOVg>
    <xme:rvgyayqxHoLq5PqiSDYB9tv8wJqKLpIjL31WJLFLSiyB9LDVswH3gWvc2TIxd_RhF
    -vI6v3loaektvGZlzQCGQsHSD9txXcFwn6kwgVs6PvI2VWM5JNoZgM>
X-ME-Received: <xmr:rvgyaxWZpEdNhioKFpD6Sx19CSxxiTMBHQHdNQjVenpo_3l-Q_bnH3zq0OQjdMAt>
X-ME-Proxy-Cause: dmFkZTEPFrirEn0MNYZ3nWrpHM4gAgTiuiQW5yNf/djPSpfUGdks29LfOGl4eb2NTei4xl
    b0D8qOVoSPawOOLxcFH7m5d5Jwq+F2nS9mP/S1Ddf2LSfOAHl3yQcowVqPY5AqCzTF4fh1
    c7iLJgrizUBWJZGcP3ySp2XpIbFEZt33fjmWk9COMHUZtUlJxYEmSvWGdxCCnWPKJCUECh
    H1GQmOSOUe66fbDiCFVIxhQ4PxS08doma5DQkp6A6jAn/sldcfCgERtkhMV9W/fWnL1aj8
    xCg7MA4DkaPWBOU5uRpAqqDPJQCG9VdkQDmkNKbiwd0fCdam0TdOKD+xA+HtsbvsQqaED1
    XJzRqBJDpQZ2fxqO9kt2d/2b9hkdd8MbyMery429wCsJg2zp/LzWTD4NYSV0NTsXwuXNac
    ygYY8glx4Y/itOax8RmPhkzuI/G65hFxV4H/B2eQPbAe8+gS78YPcuGgJmOdoBxBaR7n0y
    WbuKhWX+fyy7Q/Jhqopdc1A8199LCgtBnGkX9eMKvQ+VAYesCGtpfKCgIw9+WeKz/V90lF
    Yctof9XowRj7J6OlEcWDM/GLoaJELhZSRIT1HvqSZEyN0LDeN7xi9Xd5lfXrCcfcerjXgy
    MpvCRm4JRpg2/znrEuNS8LKGUpeHAZFijsS12cjvZh7wb9UmfBLC+v0viHMw
X-ME-Proxy: <xmx:rvgya1bgrv_hp3nfzsg2_Rspg9qtswpXWj24_wjYMMHuJhAePUU0sA>
    <xmx:rvgya2comLCTEFJfvHl5OQX1HoTMsW2sC3Ado0FqsMAlwn8dKZx4gQ>
    <xmx:rvgya30Z5Onf50v4WZdIyu4Ey1EmF8UF3y4o1EiUsYndmuvFJ1E0vA>
    <xmx:rvgya1IjqvjnssFh4YA43qGACh780R9icdwQU-4twI9L1fWnHp94ig>
    <xmx:r_gya1ZnNACIrJYRYLjBQqK355R4S7gyv7mITueawxkyrUf1tLcKn5e0>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:02:54 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [RFC PATCH v2 12/17] smb/server: bound normalized name replies by OutputBufferLength
Date: Mon, 28 Dec 2026 18:02:45 -0600
Message-ID: <20261229000245.130919-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219063408.660226-13-chenxiaosong@chenxiaosong.com>
References: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com> <20261219063408.660226-13-chenxiaosong@chenxiaosong.com>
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

> +		fallthrough;
>  	case FILE_FULL_EA_INFORMATION:

A normalized name in a compound is sized by OutputBufferLength alone. With
a limit of 1 MiB, CREATE + QUERY_INFO + CLOSE allocates 1049668 bytes, and
856 are used for a name of 500 bytes. The longest name I could create took
8638 bytes. Could this be capped at the longest path plus XATTR_NAME_MAX
for the stream name, like the POSIX class is capped at its path?

> +	name = filename + (filename[0] == '\\');

find_file_posix_info() removes the same backslash with memmove(), as this
function did before. The new form also needs the extra variable name, and
normalized holds the raw path when there is no stream. Could the old two
lines stay? One variable is then enough for the name.

> +		    (work->next_smb2_rcv_hdr_off || req->hdr.NextCommand)) {

This check for a compound is now in several places, in 2/17 for example.
Could it be a small helper? The NextCommand of the first header is enough
for it.

> +			if (avail < 0 || name_iov.iov_len > avail) {
> +				kfree(name_iov.iov_base);
> +				return -EINVAL;
> +			}

buffer_check_err() may already have set STATUS_BUFFER_OVERFLOW here, and
smb2_query_info() then keeps it. A compound with a READ of 4194224 bytes
and a normalized name query with an OutputBufferLength of 400, for a name
of 500 bytes, now gets STATUS_BUFFER_OVERFLOW with an empty error body.
Before this patch it got STATUS_INVALID_PARAMETER. This needs a READ that
nearly fills the reply buffer.

Could get_file_normalized_name_info() get the request and handle the limit
and the compound case itself, like find_file_posix_info() does? The
shortening of name_iov and the copy back in smb2_get_info_file() can then
go, and the status is right again.

Thanks,
Ian
