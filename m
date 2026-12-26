Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798324748;
	b=FgDBtW+IRAswP4sDW8YCN3OPSOGkPwK/ZU6KVdpjlAvio9TgKtr7h6JKkxJQ9VgbHRsY
	 XYZ5inbunRGkEMhTDuDhNut1O+OvVG9V3b6GURk0NFaysM7yeKu6T4q005sEuz4qqtl1m
	 GX3lvwBQNg3icr3DW51JJlRJ7brP1P7FDQi+g6/+BKvntCSPspViHvZFrF2zazYSeNa+l
	 JBMo3LRi13xhUa8DibuShgWGjwFPwPqzmnQt9nLtkdvyQVLe3kXF4P72RbQrkVJoS+27s
	 v99eLKN1A0ukiD+8wSSeATo47WjbZLCEXU0VHKkvO70h+azphiJkCiSAZTUT75RaHHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798324748;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=qJtZYM2WAZfNFjsekJGYYAYX9n5wb/E4/qBULWwgxnY=;
	b=BmLD3Rp4cDIbBSyeJhtH57ozhU5f0lod4RYvs5p9Qpj517QvW5pNzmm3jrQANtjcUNou
	 QJg50qHRwKeCHVyIXEM8W3Di5TrNP8UEkS3uvYffkht30JuTUqYvGAQZtdpTwVAt/ztxb
	 plQUuVTrXXv7izDPozC5qF8JemM83o5G1aWAoXElqktUq0uLt+yxbtbdv/7ITwVSxDQqm
	 7VA+0JLfq0uBRMS9GGTTacxtTafXC4vC+8M48mToaLAsHgrwIdR0avSm/KiQOdibzNPrU
	 vNbKezbpJBnsiBTBuuIt+frj9MdUfdWgsOTF/Ixe/KXnMdfZgkvbUhkueNKss7SwPng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=recursion.wtf;
	spf=pass smtp.mailfrom=recursion.wtf;
	dkim=pass header.d=recursion.wtf header.i=@recursion.wtf header.a=rsa-sha256 header.s=fm2 header.b="P7w2v/QS";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="t6/soCXW";
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426AD606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 22:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 426AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=recursion.wtf
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=recursion.wtf
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=recursion.wtf header.i=@recursion.wtf header.a=rsa-sha256 header.s=fm2 header.b=P7w2v/QS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=t6/soCXW
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 4CD45EC02C0
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 17:39:06 -0500 (EST)
Received: from phl-imap-10 ([10.202.2.85])
  by phl-compute-02.internal (MEProxy); Sat, 26 Dec 2026 17:39:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=recursion.wtf;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm2;
	 t=1798324746; x=1798411146; bh=qJtZYM2WAZfNFjsekJGYYAYX9n5wb/E4
	/qBULWwgxnY=; b=P7w2v/QSz/Kul8HiVzdzEIeFDASuWMwRBS6KM/CrBLF5E8Yo
	LC3KuiMrZSilkPDJEi/fc5XIZFF1D1uYkbXOJxEKOdpHa4UW0cmJtv3dtZiRT3QJ
	X1co5XckN89qvrSAteYYqsZLF518+W3i2S+2vjoZUVJeUjXWzDdgrBekXiDicuUe
	FwG3gY9j+k2cFUX8LevAmTKl00Ip5sXP8I9uExCSoHTVcjoTDRG+N4BQtPhR0zkl
	B8IPoyJWK+VtZz40cuomO61YIzBU3/TAPM+NMJoFg5DEq8qH/lnbz0RmwelPSWao
	59P7rPqHMVx/z//2JMLQ2kS2FuLU9Usu9iYJXA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798324746; x=
	1798411146; bh=qJtZYM2WAZfNFjsekJGYYAYX9n5wb/E4/qBULWwgxnY=; b=t
	6/soCXWZwTMpuKHE+Gl9wJrRssSUvxS4dC/3G2IUfPUOpCHZKpXM9xJIHNE+BEEv
	vx8UcqciMn/Z1m1bJr5XOpgE0DVMiI8X8Qnf6/I/M+2wZrMMJmwI37OAesGnxqlo
	FtMlV2Ae6lkY1uMhNgla8fv8WGudcq2gj+pRqk3Gkpik28asru40UaOxBCdGbE1x
	2K0Y8FTqWkaaIMbGLoD6BFsaItZgzeQJzk4KkvRzK6aa2RgtKgkzgmTZPASmAEM5
	kOdpDkJQO9cfK2ONhHox+DZwlQofPQGNflfxLWWfpZypeaU8mPO/Jui1s00Ng4od
	7ORlY74jasjhjIe9bcFyQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=recursion.wtf a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798324746; d=recursion.wtf;
	mf=PGluYW5uYUByZWN1cnNpb24ud3RmPg==;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm2:rsa-sha256:ieOmNRHYJTOlUud567F921sD4yG0p4AIz534ynam5dJBc1z
	Z0kIK/yCE5Z0DdGsXBg4/oRIY92KLY9LbfGXloWlfbmY5jIV9rZ49dC+uaoHPP/K
	/xAEi5K55fmYHytztYN1kmr7AOpH75g9J68LNrg+OgycOFkgQXr98ywvxCLSi10O
	61xbjozZ1u4YEy8Cje1lGWXxDdUh8dzif+7W7jcO3GmiU1yVUvWpuo46k9RAMyiW
	d1fpVriITW9soez6RUJ54h2/z/7u2/otVqpd0OlfH/t4MgIa/ufOZgpifsTUPaLZ
	LmZWtqcHsBQtRaOS3dxdfRNMG5X5oTCo0Iql1tw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:RxcVbOC6NDQmBcRvlF1kCSM/n/xArKPgIF4W2zmHSEs=:55Zmc6L8Gqt7tdwL8uWaJhEWE8i2MrTE4gYqW6KaypM=;
X-ME-Sender: <xms:CUIwaz_3LstnehkC_BeIc94pvMJr2JqtsVlfaP_jJkIUbm7gruAPJA>
    <xme:CUIwa6izxCDW6CgAqxVvGfhZGtbsjz9r0_qqIIZ3rzIKYQJH6IY8saF49Fn17ApcK
    F_esmOG2LRXJC5my9cRX4lKCM5cIIjPxKb0kDrT3E3N0l64xniBLXjA>
X-ME-Proxy-Cause: dmFkZTEAoXr9VkmImqUH+SJG6H+s07HHCkpr7Q9kYfQTYFynQKh9Q0ANQG+fKpXeByC1by
    txyaAQCCU5EXxeifa8VvVas4jBle4yj3BclHPy4+LER9TYRyLe2OLkwYuRFlwBpwMViCYG
    SRmG1iGk9qH3WC0vtlXO+ZM/5LnQwqLWNpddx6sPtmBMFZ4sgwxWQmI0FNK/He8NKPouLj
    /YpVVF6cl9y9hSAmu427v3TlLQIGc+Y5N313u+iSwd4Evfu36UKfQ4KPR2d7xxo9chJHjY
    JGU+GMYgdUAeUf8niy938Zu/tprUIvOxtBbHwiuiaTw8PEOoIr/z7GAHWXOP6BiqIiMCmE
    5WUOZHrFwrnDKwnuF+WQnN5l3LJa3pHlEQ4TW6chOw8/f6A0g47sPrVt/UPPgGb/hq4U8P
    3NfsplEdjXDx+w+04y9Ht6l2zTLW6XLmNXln7KVR9DL1+luqQpTrAKq3RzBbqLdthK/yaD
    ajfyibjFdklGbxrdKsF4rvEaB0Z9mLvoLOnGCm8VneB97LG0dW9YTtXdQopCkjPpxq6upZ
    aIahHfX2u/aSYVTWL9BHOckBcC8IXPC3a7ulG+9UqU2jJNN7Dt6ueWM5gG7eg5n+mT5NH/
    vfqTqjIhRaACx2Tq9R7f101Aj3ECX/cpPQFhF9GLChupUQh+MDcSzVudGL1g
X-ME-Proxy: <xmx:CUIwa1ogCk35zQwTcXVhskzKE3H18jfIY7yzwCJjlxSTjkuAFIZiUw>
    <xmx:CUIwaw8SRqlnQ17ZBuVCroGIATql3gFzVqbEVKTozYQi-R_lhgjUsg>
    <xmx:CUIwa5f5WBV6cY1mgVJC7hWHYf_FNYQ5V7ZkMcoMvbNV9kSFisgWAw>
    <xmx:CUIwayIOhJ_kR9Z94Yruy7BBfMihzmH3e6DOx6bWl7FOqYbLEn1Rqw>
    <xmx:CkIwa1dMLul1CMExKEoqn5ILKczIncAia0HFtZ9PGgM8Pwi8A7ZCxAfz>
Feedback-ID: i5cd146fc:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 5368C216008A; Sat, 26 Dec 2026 17:39:05 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AJbhjcgo7uZo
Date: Sat, 26 Dec 2026 14:38:45 -0800
From: "Inanna Malick" <inanna@recursion.wtf>
To: "Ian Bridges" <icb@fastmail.org>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>,
 "Sergey Senozhatsky" <senozhatsky@chromium.org>,
 "Tom Talpey" <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
 linux-cifs@vger.kernel.org
Message-Id: <eba16cf1-ddce-4584-a98b-9357e4e30848@slotpi10m24>
In-Reply-To: <20261226001003.2304005-1-icb@fastmail.org>
References: <60bca7de-af32-441e-bb35-4618e650b888@slotpi10m24>
 <20261226001003.2304005-1-icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: drop inherited tcon on compound SESSION_SETUP switch
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Ian,

Thanks for testing this on ksmbd-for-next and for the detailed repro.

1. Log message wording:
Good catch -- once a mid-compound SESSION_SETUP can clear work->tcon,
"The first operation in the compound does not have tcon" is misleading.
Updating that message to something like "The compound operation does
not have a valid tcon" makes sense for v2.

2. Unrelated command with a valid TreeId after a session switch:
Refusing it was intentional given ksmbd's current single-tcon-per-
compound model in smb2_get_ksmbd_tcon() (when work->next_smb2_rcv_hdr_off
is non-zero, it only checks work->tcon->id == tree_id rather than doing
a fresh lookup).  As your repro notes, without the patch that unrelated
CLOSE only succeeded when both sessions happened to have the same
numeric TreeId, and it was still executing against session A's tcon
rather than session B's.

Namjae, Ian -- for v2, would you prefer:
  (a) keep failing closed after a mid-compound session switch and just
      update the pr_err() message, or
  (b) for unrelated compound commands (!(req_hdr->Flags &
      SMB2_FLAGS_RELATED_OPERATIONS)), drop any prior work->tcon and
      re-lookup tree_id in work->sess?

Happy to send v2 either way.

Thanks,
Inanna

On 2026-12-25T18:10:03-06:00, Ian Bridges wrote:
> On Thu, Dec 24, 2026 at 08:51:15AM -0800, Inanna Malick wrote:
>
> The results below are from ksmbd-for-next at d22e11cbcd39, with and
> without this patch, using SMB 2.1 and no signing. Sessions A and B are
> on the same connection, and each has its own tree connection. Both are
> set up before each compound is sent.
>
>>  		if (!work->tcon) {
>>  			pr_err("The first operation in the compound does not have tcon\n");
>
> This message is now also logged when the first command did have a tree
> connection. One example is a CREATE on session A, a SESSION_SETUP that
> starts a reauthentication of session B, a related CREATE and a related
> CLOSE. The second CREATE is refused and logs the message. Without the
> patch it is only logged when work->tcon was never set in the compound.
>
> Could the text also cover a tree connection that was dropped by a
> session switch?
>
>> +	if (prev_sess && (installed || !work->sess)) {
>> +		if (work->tcon && work->sess != prev_sess) {
>> +			ksmbd_tree_connect_put(work->tcon);
>> +			work->tcon = NULL;
>> +		}
>
> smb2_get_ksmbd_tcon() looks up the TreeId of the header only for the
> first command of a compound. Once work->tcon is cleared here, every
> later command that needs a tree connection is refused. This includes an
> unrelated command with a valid SessionId and TreeId of session B.
>
> I reproduced this behavior with a CREATE on session A, a SESSION_SETUP
> that completes a reauthentication of session B, and an unrelated CLOSE
> of a handle opened by session B. With the patch the CLOSE gets
> STATUS_INVALID_PARAMETER. Without the patch it succeeds, but only when
> both tree connections have the same TreeId.
>
> Is it intended that a request with its own valid TreeId fails after the
> switch?
>
> Thanks,
> Ian
