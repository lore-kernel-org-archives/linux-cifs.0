Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253436;
	b=pTLVwUc/OYJb9R6WpQ+/SUfedFvIydW7TDQcP8WIJ864bvyP3NNAqQB9SLI5uWrhPZnV
	 AApMZoX1Szc8hN3X2OhumnTrurcUkgOUavKBEZTExYmx24SE3GPxb6lb+46RfQZP/Y6Zi
	 p+JZILPiLcqtlZhXWxoJEGIYvixVhuk9EaCDtfyYasailPKj72gXuP31y5T2i8suZaEeN
	 QwZIbGCysi7vX2rDmw6oo6YYYDz98APToXL79MTEr1+5Iw10/AaXGTBdkt7/c+iAlygmx
	 GCus0+NoSq131Dlzgk8QcAGGWvZR0jHd4ubqpaFc7OWSUAdR294ArSN65T1BfemV/fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253436;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=lrUC29Ukjxlmfyi8y2vApKr6prNj9IV+yyKVG730Ox0=;
	b=KBgVpwe8c4LPXUPpW5pUmgzVgpJQXqeEf9AssQtbVNERSyktC0PpNq+W1nIknnfTZ0+J
	 ad9E6FhhP2q5kI9fCregG+1lczdM43QKnAYE0yY0y//jQ5xNo1F+R8Th7BLmid3XPSS3j
	 RVABClRL3IUm9Xm57kfrvpPtWvJCRt7A/VYsKYrd1EXU5gWjQ6OYvqsO6NHaSHDT4/KOI
	 SALr42Wu3X90BBcK5285G8QoIPqmagtbhQyk8096FNG2QMHiIHLGQF1i/7yWzAPgdHlWe
	 7KiqSOq3fMzwek9CCXz9T408jyrhAR9BoG1PSxkRPrEAO5WcsnaxnjNpcn8CaQsUThw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=LgpnJC2i;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1zAIFidx;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEC3606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 02:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=LgpnJC2i;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1zAIFidx
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 38D77EC0414
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 21:50:34 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 25 Dec 2026 21:50:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798253434; x=
	1798339834; bh=lrUC29Ukjxlmfyi8y2vApKr6prNj9IV+yyKVG730Ox0=; b=L
	gpnJC2iBWgBvJG0yUSvWenS1Bk4cexDsikGcIxI/A1uOhPvyyr91iDEDBBj0uOoE
	dMHAHB0uA+KSvuzDSC87ap5PXWLS3Q5C+PCt9X97UIugBVtJe9Ad0HGRxxZr6cO2
	jGL4AtXxw/wiIS457yVFE6g8S08zaiv5upRx58kfeEd1edO5TwSpfmcFXVulpiOi
	UHyAm/bybVR/UbOSSuoBtM3fPqNpHywoEL8/Uj520cwZ15lf9Qg7KCbE7gZj+vnV
	8Uen55YXNGTfzvQj99yWEQaQbgfMaPkAwVB8P/OFOdg///flt6zkjRi46aeL4RBt
	EgUD8alUE/y+y7kjXTnfw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798253434; x=1798339834; bh=l
	rUC29Ukjxlmfyi8y2vApKr6prNj9IV+yyKVG730Ox0=; b=1zAIFidxzUl8hLZha
	2p3NAIZp0QV1Hv09Gl6P/O6CHNCJcCC1UeKlfLg489vYgxFKRT/BTF8KRgfxOzQD
	OB90l6A89MOuOEkSySafBiMWlzbC28+qDA9zZi1w5WlzdQKqg1me1XfOR02aIPkt
	JkzBEInTgvjvREw8WYiEfcG8J7QGwWtokeusdb2jKLNBPD/v5ky/WOQ8i/T6lxyh
	DcszEslWAzNerxgW7HB/P65UbD7qcwPyFdUAIvmHluHXpo9DpB5kmOBD1QitXCMa
	ZBNQO6hTmJcN9mbC9plMhZKBdAdFDeBvRwHlvOfB9eNuzJY1hd3JmgDxqdejUZRM
	jDIkA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798253434; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:PsTN4BzfXnt3FYFs9UcdsBgOanAEZnUOLOXDesn3Sof1xfH
	Y0x4YWY9vH6rDUVrBn9uJUcz3d+tuRWR5Vt1oPn4NZ6Znflj4l5IR1xRAMtcLN15
	FjVbXniVwX/l0n6eWrEpySod+9u/t1RZ86iwwKav0bIywjgFkj3FDXNyPZd8URaF
	4dnw8t3W3yJdhsntiIDhuXRBPiz8FQ/l/cdx/hFzT9YW3SnaGApLlN6LoT2Ek9Hb
	DE+/VUHgmgVaaWzW0FsNxvPTeemqGISC6dS3r6rjntNbOdbS+L7USLN31oB5FQQT
	OaJJvUUgH2SfQbLyk3a5WmXJO3B8vmojmPFzhMg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:HPGN5hDDJM6m3qbBGGMlMIwQldG2sIpduYm38MBmJvE=:xViXLArbxWM05WL6fe1Y6mSyd6gvuVuKX+C7P292uSk=;
X-ME-Sender: <xms:eSsva88KvVmCUQ7NuPTtHzfN1k1NcmUqDeCzuCdqbZ4I6Irs9X3DUA>
    <xme:eSsva-ux8PocbhywpauRBClMcio9t70Jk2kMhczlvFcx1eO-8qyRqmPq4H5s34TSu
    juH5ifAu8TD0udPkRWsUHobcko8x9a_1v3rFQHnmEO0NEAMhXF1Ad_qpw>
X-ME-Received: <xmr:eSsva4pxNw-4UesZaZ-A5TTWl08s2KiNgiI5Al8UogwhssXSo-ETwSBrQQLne7x->
X-ME-Proxy-Cause: dmFkZTE9FXHWHr16xu9Wd7Hv2WQljbrcD2sQnOYlJEvYuBhG5InnqYVr23yaVoR5zwgldp
    xsQZ9cwwtruBC9laameP+NaCMycq50OhbPxP08JcmZqAhN4w+OExCZoAH/4fDX55iqMWrj
    pNZPk8JJyjEJYqiwWAJkRoJTpDocxP9KWLuKwP6mlRyOzRnFcF+z67ifz53UNoFf8dzVbD
    pScXu0a+FtzOWaY7WeMZjHF9ddAJ1XyDsMoKm89gOGwuED9Q/d7wvvAv75F2CjxbfKT56P
    DowHvtt/qcLb9WCG5lqxCCZqnApV+45+aFaWyvnpafbHTA/VKdKfc/Z1KCMy+eS/jW6oNx
    fW+VVsnHi62KtRLCGptIpN6GjzZ9KrLbMcBTVYKsAYj3p9Nc5GyROvHiAVz7itfUnqEtAc
    vdaT1s4LZ5W0/XFMPbS9VjnkjFfueWeDMcPplxfZqF94Zeyrt/+i8pTxdwhGeeBRmkjCRe
    a6xqM9dQmPjR4pBIQjdgN9NksB2s32WpWYSRPvHg76LBfDgACts5dcrf00F7LNxU5RZQjR
    yctVUAAtx65sbSh0iCTj6an5hvuwfh/sE4+qZHPabl7wNULCYqujrRO6sXYBl2pF3tbIiS
    YgE5jLRpaz7KnYocggCY15AT1eRY1rG+gLHU6Cr0kixsHnlW2bHvm+fJzadQ
X-ME-Proxy: <xmx:eSsva6pRjYIHj7S7d9laCIfG2ncKkd9PaUQu7u6LrEIhN50wMRgPTQ>
    <xmx:eSsva_bRBcWwIgUR3cMaXEPcR7TP6bW15FvGlRSY-Viqr3iJBJQbWQ>
    <xmx:eSsvaw9KmTOhovO6zs48aWEmHZ5KjFjIC8SefTvayabTMlu2someGA>
    <xmx:eSsva1nXv387cP_pS1Ii6Vu9C4iw1vTNTnOiFMBzoLBNpvhNxTh5BQ>
    <xmx:eisvayTqW7yLm6f03mPZf-4H25BlcKCSZrFp_1cIdnMLwVXnKYFSWITK>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 25 Dec 2026 21:50:32 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Yonghun Shin <choam2426@78researchlab.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v2] ksmbd: bound the request buffers held per connection
Date: Fri, 25 Dec 2026 20:50:26 -0600
Message-ID: <20261226025026.2696864-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224012006.772-1-choam2426@78researchlab.com>
References: <20261224012006.772-1-choam2426@78researchlab.com>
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

On Thu, 24 Dec 2026 10:20:06 +0900, Yonghun Shin wrote:

The test results below are from ksmbd-for-next at 77633aa6d1cd, with
and without this patch. They come from scripts that send raw SMB2
requests over TCP on loopback in a VM. I did not test with cifs.ko.

> +	return atomic_long_read(&conn->req_bytes) >=
> +		ksmbd_max_allowed_pdu_size(conn);

ksmbd_max_allowed_pdu_size() drops to 16 KiB when the connection is not
in the GOOD state. A failed login of a user with the delay flag does
that to the whole connection, while requests of other sessions still
wait on it.

I tested this with 200 waiting CHANGE_NOTIFY requests, which hold about
20 KB. After the failed login, the server answered the first
SESSION_SETUP of a new login. It did not read the second one in the 13
seconds that I waited. The connection only returns to GOOD when that one
is handled, so the limit stays at 16 KiB. Without the patch the new
login succeeds and the connection works again. With 140 waiting requests
it also works with the patch.

Is it intended that the limit for buffers that are already held changes
with the connection state?

> +		 * request worth of buffers.  The client then waits in TCP flow
> +		 * control, and the other connections are not affected.

The requests that the server has not read yet can be lost when another
session on the same connection ends. I tested this with two sessions on
one connection. The second session sent four 4 MiB WRITEs while the
filesystem was frozen for three seconds. Meanwhile the user of the first
session logged in on a new connection and named the first session in
PreviousSessionId.

With the patch, two WRITEs succeeded. The third was checked against the
16 KiB limit after the connection had left the GOOD state, and the
server closed the connection with "PDU length(4194416) exceeded maximum
allowed pdu size(16384)". The last two WRITEs were not done and got no
reply. Without the patch the server had read all four before the first
session ended. All four succeeded and the connection stayed open.

Is it intended that the end of one session can now drop the WRITEs of
another one?

> +		if (ksmbd_conn_req_bytes_full(conn)) {
> +			if (ksmbd_conn_peer_closed(conn))
> +				break;

This can leave older data in a file when a client breaks its own oplock.
In my test the client holds a batch oplock on a file. On the same
connection it sends two compounds of CREATE, WRITE and CLOSE for that
file, each with a 1 MiB WRITE over SMB 2.1. The CREATEs break the oplock
and wait for the acknowledgment. The two compounds reach the limit, so
the server does not read what the client sends next. That is an 8 KiB
WRITE on the first handle, which stands for the flush of cached data,
and then the acknowledgment.

With the patch, the compounds and an open from another connection
finished after 35 seconds, when the break timed out. The flush was
applied after the compounds, so its 8 KiB had the old data. The
acknowledgment was refused with STATUS_INVALID_OPLOCK_PROTOCOL. Without
the patch everything finished within 0.2 seconds and the file had the
new data. With 512 KiB WRITEs, which stay below the limit, it also works
with the patch.

How should the flush and the acknowledgment get through when the
requests at the limit are waiting for them?

> +			wait_event_interruptible_timeout(conn->req_running_q,
> +							 !ksmbd_conn_req_bytes_full(conn) ||
> +							 !ksmbd_conn_alive(conn),
> +							 HZ);

ksmbd_conn_alive() can sleep, but the condition is evaluated in
TASK_INTERRUPTIBLE. It can call
ksmbd_conn_has_valid_or_expired_session(), which takes sess->chann_lock
with down_read(). I found this by reading the code and did not test it.
It can happen on a connection that is older than 45 seconds and only has
a session that was bound through multichannel, when its last requests
have left req_running but not yet req_bytes. CONFIG_DEBUG_ATOMIC_SLEEP
would warn about it.

Is the full ksmbd_conn_alive() check needed inside the condition?

>  	kvfree(work->request_buf);
> +	ksmbd_conn_charge_request(work, 0);

A finished WRITE stays charged with its whole payload until
ksmbd_conn_write() has returned for its response. This can deadlock with
a client that sends all its requests before it reads any response.

I tested this with six READs followed by nine WRITEs, 4 MiB each. The
READ responses fill the socket while the client is still sending. Two
finished WRITEs wait behind them and are still charged, so the
connection is at the limit and the server stops reading. The client then
blocks in send() and never gets to read the responses. Neither side can
continue until the existing send timeout of 5 seconds expires and the
server closes the connection. Only two of the nine WRITEs were stored.

Without the patch the server keeps reading. The client can finish
sending and starts to read before the timeout, and all 15 requests
succeed.

Does a finished request have to count while it waits to send its
response?

> +	.peer_closed	= smb_direct_peer_closed,

On SMB Direct, sending depends on receiving. I found this one by reading
the code too and did not test it. While the handler does not read, the
received segments stay in the reassembly queue and their buffers are not
posted again. When the client has enough inline data to send, it can use
up all of them. It then has no credits left to send anything, including
new credits for the server. If the server has large inline responses to
send at that time, the worker that is about to use the last send credit
waits in smbdirect_connection_send_single_iter() with conn->srv_mutex
held. The other finished requests wait for that mutex and keep their
buffers. If these reach the limit, the handler does not start to read
again. It looks like only the idle timeout ends this, after about two
minutes.

Can this happen, or is there something that prevents it?

Thanks,
Ian
