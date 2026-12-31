Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684049;
	b=u8U2CIx4A8TR0BGnFPlovWNM24YvTi87Ha+Sq1RgUpTTdOmx1uUD3OUySb2XiZQnVj4d
	 CfZSMYD5TKcJBGUox45dWpv6CTHZnw0Pm14DIavmyW3QOeEAMaj/q7zaJO3REqbxWI0gs
	 Ssg7yvizYW6rp52rJsthtQxOPtBPB+0Tj2uS/Yf1HboqVz3Tm1/vtMtSVXCv3EmdjASWC
	 9ZwPGHByKOr4fE4y1LdaDwX6jd6JDw1DNIZ1SlsxRyR7ZGm3o3K2fEzG5uvC2AG58Q9XE
	 kHELJeZ6MaEfjlED+0X88S8TJ1/olpqDWFNAaE2eZHnzqNNuHxnaCmZBcbD9A6qI0RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684049;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=8OsMmWQUaA+QlGb7jaXIdGQI/W0iUc6VSIAmb73oYdQ=;
	b=HMcQ2mtxuKlQpqpSOY1fsNmat6JRm9SUAc4wPH0cM8hyJDkSREW3M1AELbaGw3JYZcOJ
	 sIGg51xpmH/Dm1fOsk1IuinX1Vx7ZLvijN5KhwUECJNkNZWWykLpUwaRZ/SsVykrMCWGz
	 NgQJJSKqqU1q2jVpJCMzC25r5MFgdz8YeywibvcVZVOzYWq+baq9v719gsXVJwYwBtW4k
	 jbrCo/3xtEUPmpcGj3iQHP1EI1YbB/H/mcVG/lMCFzf+iHOqt+GjYpLkkhQoLE8+vcNum
	 uduP7Bb49Sgd1ygTgA4ERVvcIXRQ7FlrMM81DeRs534tuRgPZhMpCgfWV9Hj9+blM0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=THIVjK5+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oGmHOVf7;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A9C606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 02:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A9C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=THIVjK5+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oGmHOVf7
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id D361C1D00137
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 21:27:27 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 30 Dec 2026 21:27:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798684046; x=
	1798770446; bh=8OsMmWQUaA+QlGb7jaXIdGQI/W0iUc6VSIAmb73oYdQ=; b=T
	HIVjK5+9Ss3ytQtkLdP5j7MX9FJordjpmhgcNUn3wKCwVnLxIQ8Uxl/hIFPdc949
	/MN/EJ+rOH9RakxuibFCzgUnsQIUopR0BWCSh+hw4HSgdj6a1R1KheFb7ZH+4ABU
	UKHQK5yIBMqA6nC9TPQXyQY1SpIqgJXYVi2eKdH82p6L6grQlh3D56tK6towVrWB
	ZtXiBwttqLWjLlBvXEJuHRMqiGjOYJGbx9sA3KA0c5qUUIKxcvWt3fauKNNmqyin
	7mbPp5TOA1sPwHDVX4cF+03ZSUsvc0F+Fh52ewqBDhiF7W4iSqgKKV8mmZ4LW1uM
	8SKiOTdXkW5JgLsQh4eZw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798684046; x=1798770446; bh=8
	OsMmWQUaA+QlGb7jaXIdGQI/W0iUc6VSIAmb73oYdQ=; b=oGmHOVf7fF0xdBtS7
	FgfsY/LjzTwZp+fU/U8b8rh4ymEFMi6SiiavziCj/Rfj0y1ZHJYF6JJiScqBR8Ks
	w+NQdUHhCaaDgN7h5hzwvCHBQINxqelt6CDTEmZ/eiYpKSk2I01zRID9ZUr9wSl8
	UpFtANe7YaPZCaf4+7QL7y7sPBAxXaCKFfBFwLLTXJ4rJXcaTvNV+5autlvB48Nl
	xAF1boBYWVQERxvxV0TH8QMhCPxTwG0qp3gEmWYYL4ORJwrb1as5uyIKDhvdmwFP
	wwo2X5qHWbO+it+GpwZT8aBWAnoYDHmmxcBIGgXQejmKxEfhKTYHKObjxOJJv84G
	I8KyA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798684046; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:JFHG0So7ym/7rLFRTBoMUodmnIWTFdzhcpLD41fe/Yds2Fi
	+ilokBSsmHijP5cAN72s6KgOnXkMPgXobB4wj8lM7aBxk+dWt1VbEfNxD8S8EgRA
	bw/lZkla4thHLydBbf+AAsFZYQrqwGskBqPQ7qGmLvu7GkfbZNae0mdTTsPuJTFX
	D2cAYEmopM2r+Ywrd+cjWigJmc9hxgP8RbnlGpUVJv5D6qE0NieLFnhJsCt+PP5K
	OZHZtCO8jETkw8WmylMXeCft+YGIt+NB8QKcP2X1MFY6lRXs3163INKZPnh75sxS
	XKxoi+9mK51b467paZy43LQBkWp/9yBb+S2yrEg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4yZIzEfBNS1fzrtNbFk18CA9AUzs9nHRBI7E2YVVz7s=:9zs5LgOb48oPTNJFHWFoIVOYUvBrBb6urLOICNU1grQ=;
X-ME-Sender: <xms:jL01a8IOSTQVaPshZ53ifT_IzFDb2dfhgXi66q4thfMkr5xZqJMDbQ>
    <xme:jL01a8lK185XptNQyWtZZ6uo8Exlq8kyP5dj4Z-HobvoJ_eI2zYEaHybO9kB1fBha
    U_CQ1Pkjb2sceswKzLWexJMwe83-ZfK4qypVWbs_z3YP5U1BtX8-wdw>
X-ME-Received: <xmr:jL01a9ZpLocCJVn1b4-3BhwEUTPQx0_HusIBxG9ODN9G_Tb8FN2HK1lvTcsmg1c7>
X-ME-Proxy-Cause: dmFkZTEPIE+QqX4r8tiiDcR5Ca+qsYn4GuQe7ZkErHBNmMQGyAHZT7RKd07fXsDNpMvBo0
    bhx3Ud3wn+xf51L+/DOxMVUVYqVyxXLhficbyKpwq/lt1xIjAyO/qmYflFCNC4GjOtVaH1
    dv4abk68P1zD7xeoEK461AlVOlHTiIn3i5LcyO/q8bEVXeb42ZlcnwTc6lqT1MR5CaAchU
    jHCh7bHOE/hiQoCHoBWT3hlBLOXVkmC/Fz/Tz3AHTWBq7GH/bpA+VOnCLqzE2o5umUmHpA
    NsUngG6Dwh0fj/TcvcSBNFmbTX4FjYTNziDjeXTSULnc/AqVxB8Q9JNOCjQ8RjEDvRKOKE
    coDdc205CCvzxuyONRSsEZBxyPWnyLhVSH5IMbrh6+i29SOWDv5DyHiFmH5r+ngrl6khsm
    +TxiHeKJ8xBLqdcIEJyyP5/MCfGY2/lWzSxBlIkYtTty4QACAiteT2XjvKPs4ZldJeQZ5a
    3bgXXSI4x1y6553KjqQJ8FEuUu8/9UbL3X0c6eonvGKt2zvTJRaenW+ZNSpCgZgHmL6ZFl
    sTUIYTjVm8F3t8XL2l8RfjE39nhCfw9SumGCtKjaplF9vDqAO9Wb0UE180lXkVjfb/+dIs
    6j5clIcGK4nZKtY3IUU9cGD3UsfrTnKCnCJ7GIROeVoKb3Lr8SZoUeNCS4ZQ
X-ME-Proxy: <xmx:jL01aw877d6nUWXKnteZZG85L_C0DZKA-Z4Kh74ocmMUyNnqEG0RCQ>
    <xmx:jL01a0bYi_VCk_MrpZs_HcMxH-GFnRpthSCava_7jb7-ATq204dz4A>
    <xmx:jL01ayf71nUhy6bQ_QjKQSEfTS0BCrCGVBVngqAyMqpbeCKIKG5gQg>
    <xmx:jL01a5nRPwjdBJaEvOlue6F9kIwkcgPFHTogTjAwgqvvhvfCc9OaiQ>
    <xmx:jr01a5V8cUyKLI_BPJWE_uzjpxYBGe9SGyHeBhuhJ_KutLIRk7AIJaHd>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 21:27:23 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Miroslav Cimerman <mc@raidlab.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	"Christian Brauner (Microsoft)" <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: make write-through opens sync their writes again
Date: Wed, 30 Dec 2026 20:27:15 -0600
Message-ID: <20261231022715.1341409-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230012945.2467333-1-mc@raidlab.org>
References: <20261230012945.2467333-1-mc@raidlab.org>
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

Hi Miroslav,

I ran into some problems with this approach when I tested the patch on
ext4. The changes I suggest below are not tested, so please give them
greater scrutiny.

On Wed, Dec 30, 2026 at 01:29:45AM +0000, Miroslav Cimerman wrote:
>  	if (option & FILE_WRITE_THROUGH_LE) {
> +		spin_lock(&filp->f_lock);
>  		filp->f_flags |= O_SYNC;

A client can turn write-through off again with FileModeInformation, but
nothing here clears O_SYNC. The server then reports write-through as off,
and with the patch all writes on that open stay synchronous.

> +		filp->f_iocb_flags = iocb_flags(filp);

This makes every write through the file synchronous, also those that ksmbd
does internally in small pieces. I saw three effects of that:

1. A server-side copy can hide a disk error. This is from
ksmbd_vfs_copy_file_ranges():

		if (ret < 0)
			return ret;
		if (stream_len_mismatch)
			ret = len;

		*chunk_count_written += 1;
		*total_size_written += ret;

On ext4 the copy goes through splice, which writes 64 KiB at a time, and
each piece is now synced. If the sync of a later piece fails,
vfs_copy_file_range() returns the bytes copied so far. The loop takes that
for a complete chunk and goes on with the next one.

I tried this with two chunks of 1 MiB and a disk error in the middle of
the first. The client got STATUS_SUCCESS, but the last 448 KiB of the
first chunk were not copied. A FLUSH after it succeeded as well. On a
Linux mount with cache=none and O_SYNC, copy_file_range() and fsync() both
reported success. Without the patch the page cache had the whole copy and
the FLUSH failed.

2. Zeroing a range is synced every 64 KiB. This is from
ksmbd_vfs_zero_data():

			size_t count = min_t(loff_t, len, SZ_64K);

			written = kernel_write(fp->filp, zero_buf, count, &pos);

Zeroing 64 MiB took 17 ms without the patch and 1.2 s with it. With a
single fsync at the end it took 60 ms. ksmbd_vfs_zero_holes() has the same
loop.

3. A WRITE with SMB2_WRITEFLAG_WRITE_THROUGH on such an open is synced
twice. This is from ksmbd_vfs_write():

	err = kernel_write(filp, buf, count, pos);
	[...]
	if (sync) {
		err = vfs_fsync_range(filp, *pos - *written, *pos, 0);

kernel_write() has already synced the data when vfs_fsync_range() is
called.

As an alternative approach, could ksmbd leave f_iocb_flags alone and
decide this for each request? smb2_write() would set writethrough also if
fp->coption has FILE_WRITE_THROUGH_LE. Zeroing, filling holes and the copy
would sync once before the reply and return the error of that sync. That
would cover the FileModeInformation case too, since fp->coption follows
the client. I am just thinking aloud here and have not tested this.

One problem remains with either approach. This is from smb2_write():

	else if (rsp->hdr.Status == 0)
		rsp->hdr.Status = STATUS_INVALID_HANDLE;

There is no case for -EIO before it, so a failed sync is answered with
STATUS_INVALID_HANDLE. This is older than the patch, but plain writes on a
write-through open now get there. With cache=none the application sees
EBADF instead of EIO. With caching the Linux client takes the handle for
stale and sends the write again. On a hard mount write() did not return
until the disk worked again.

Thanks,
Ian
