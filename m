Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425148;
	b=xQmARpcPJP4vhGk0/ZcazL+GvujLtOKVhMVHS/C5ExdggTsqdzdwgi3wLRMMIde+TLG5
	 mUAbUEGkY9PCeG97IbvCisIHoBHgPkGte8Ms6cl99FL26TWclbBH2f7JzxGQcxKX5B0Vx
	 l2SZs2JHdcu1VuCgqcfezJO/JAaolqZXESjxdhh6nrMD6lE/MHlT4tfBod8C9wlk3NxCe
	 rpSpIcF7iAMAM3zt7LGs70ng+UPFGdXLhm7tDqwbjKcqULWvvsABCPAnQL7Iux0Lw/bct
	 lrbwJZMyLZpRdVQwKmtO7clvTT1oRTqwjI82C+kMj6Mn6VcmztI6t5NSb1EjtX2QtWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425148;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=GXW86zMrlAOuCJWOQvBoMNxThhyJlDjRL+Ijky+9A6A=;
	b=lDYLgUgUmWXrtaA+dF8nBAGrJSRbM0gf3djy2VqIdSHAN8ACAdmMqXd6g0dR0n4Vvi+u
	 2zhTtlyw0eGAYYlNSVJI1WMIWN/cbgfAW80plcWKdRHr5uOUmQ5MCw/aeZIuwlC3gRSnp
	 Jyj5/d3WhmmRYCsednnlTD2Mx+ctbV5T2TDA+4KN4FUADoFPTgssmqbalzvFTw/noPlj8
	 Q6wgneFKpDJEw150bYVZ2amKlkz3Rf8452NsA3+YK8AjoMtoPA66YgwuQBX6bNSBjTYV+
	 XW7iOq5TznWSN6yoWWfkk0lESD1sBsc4uSTGYJtViv0M90ClsuvU3YOy0gMb+3cSdOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=q2QgmTYd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=E7kph4tL;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565D8606A683
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 02:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 565D8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=q2QgmTYd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=E7kph4tL
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id A10597A02C9
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 21:32:27 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Sun, 27 Dec 2026 21:32:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798425146; x=
	1798511546; bh=GXW86zMrlAOuCJWOQvBoMNxThhyJlDjRL+Ijky+9A6A=; b=q
	2QgmTYdpgeVrJAxD5xEvz86+qfmyVfqoxyjMtD3tVXllPm32r/nzVfkGWJv2II5C
	V7A+atlh9s6268PwZgYP1tyUOZiQNgKJPse+VeEk+TpE3tKyVnT6NokdBEvC0PSJ
	n8Wta8+aWF3jGtzrAsT8CEa9B0/rsFMZbHY+d2753u0wGWxPIu0QOftO0iw1RKwN
	j+isiKQ2d7EDHT8hI0Z3GtCo2exdw4JhcVXnfUTPPZNRXc8Sdock/YVl2e9PL54q
	z7PTm1E5NzuDrAjz5a9rTN2bZdkV/clicihQfubssl48qffgWH/hJyMGgANdfyMw
	Dz5L6Q9zvWB2K0yv8QOJA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798425146; x=1798511546; bh=G
	XW86zMrlAOuCJWOQvBoMNxThhyJlDjRL+Ijky+9A6A=; b=E7kph4tLOuYQUulRp
	v2OYJBMRtj/ltYLk2zgjNQSxwNP8izUZHfVI55TGxgRqzCa2riSekdUsN6654IIz
	+Fez20+e7VoVNOwbEVewkPceYgZrYCAUxa5rJhdHG3fUkx6tipbNt7QE6fY3n0Ys
	SE22WDw9yshAoLdjdqaPfbhJqvT6zqr3bawQBxadNDn+VnyoFKRDwtNs+ZoPgj0/
	XvX2J0uQIVxLwXTukaLYBecHTIgqtvB1K4MEES4byptKjY8+CLnG/b02AndLzOIV
	nQyEd4N77JvXgT5osv0TSmS/dCSMI0ZSstkbcRN2hjRlJ+8Gm4QzlCq9uX2oy4A3
	FDnrA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798425146; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:T6YHaTyCZGTEiSf4L5lNYxhd9KScWklTFsB7PvxFaO/3F0R
	3G81rCT+k3DuD7ZKNYPdcmJkf4Px3O6Tb7xAQOp0JLsWSHKJQFXmJniJrpKnDPAS
	mxI/KNUhobxkWxGRJMn6G3eDCg6wrqn5TathgzlH75gF9GM0Yo2+2I+SN8RQVnR2
	JcwHsq0j9s1BErGOituttpqUCTmul5/feQO6kCtp4zxhMbdnx9xRon57eSb3V9Lq
	gqvTAlcERm0BKJ7N7nb0BOJ3xOXa5G/tJ3WUhiVknIj4F790ueLslxUcXQvdEyha
	3arHnK2JqoTCNma/lGm2daThKbonlxFjS6LEqRA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kH9U/0nXn9U1SRKvMUO2ZY4NRoMHZFaNvRhYRbTxPPs=:GXW86zMrlAOuCJWOQvBoMNxThhyJlDjRL+Ijky+9A6A=;
X-ME-Sender: <xms:Osoxa-p9OvisaJIKIZYXev5IG5nt6EIUPhJpdoy-sTRWx16Ijty5sA>
    <xme:Osoxa2r2qLJpQcMjPz23qGYlHtOMDH9UiVLIhAXVn90-e1ZsfoWsA5hOcfAAbg3Tj
    5nVDcI8r3byW7TwYP_dA6ykxGxqgon0jAeLtSCzda5d4ac9TLBjLppP>
X-ME-Received: <xmr:Osoxa521Sh3g2BlGFokLDCMRTuE0RkQeusM213SbmnTlS3VVgQb3SbJ5F8I3mWUY>
X-ME-Proxy-Cause: dmFkZTEZDZ13Ldx8aSToARiEDWhHiBtvwvPxiz9FIEZ7FJIJAqyPJmS9Zsk8XS490j11Gn
    tSPh7espLQ6V2U3TnJirKFrTMsn4p7WHF8Tyir2QiyOzzLjdluzVOZcwKmotHa1jvF15B6
    hpTSZ2TaBDm3pP59H2bggDncL27rjdHYyELrMNoI+dXrg8S0mjzJh/Q0iDQ0fKC5vtVLvd
    ZlvQ4Wnzk3RQOt/TW/F1ruTSgTxrWF91Tpcb2VReLqMMgvFxWdsgtAsu8lVJISYt2yGaSs
    b4jdBlvtPJirDuv+kRBRSM+LlVVMYROwdvM1b/KJ9mVl/jApOQLSp9cVjFh69w3bpqxXmt
    f1OOcNi/lJcb6kHUeAoIeVFN4+aBItqH/tgtFqhu5NPYHwPaFNHSk6ZnTbhgBkcz75tin6
    9I1GvMUIxMUKBprC+JU86rdF6RcaDIVFTAs63TAb3GSBzWbqUJCHXDwuqgl3W1yZLJ8d9M
    uOa3bJOmyScUaWRt9Stydn0MdgSl2fHke5/wB2shMJmcZKsjQ9HcUfwhOrNopU0WpmTsbN
    HcNsqF3W3pVLxmYSWoRIdnBbqn9scTDaH57I6L7BCF6qPQExEFs8HYmpb4MH4UIQn47nek
    A1ZGgGhMUQGb4ZTCirAOPYMYlQikhOJ9J5ST2K96n7HFfoyCOtVdJuZTRJYA
X-ME-Proxy: <xmx:Osoxa8FfbgsEn0q8KRF6UonhFvH3aJuqrD28siV6kbxZxWQBd7X_VA>
    <xmx:Osoxa8F7tS5-tvu8D2DsqchiwZlHMp53ycM_vkC9_zgwG0jHkfkJ0A>
    <xmx:Osoxa373FJdAxzwEKIUT4SmuO5hd-1HI2A0KpGanu-m0J6v64TUfwQ>
    <xmx:Osoxa5xpjh3-hEf8IXbAjgTi8ZbHLOdxb2SjOBfhJOYk08_wMiI3QQ>
    <xmx:Osoxa3PjG7pzZfK53yLqyeWbBirIJfuqOkQ-tkGZilt81F4TW59XVD5E>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 27 Dec 2026 21:32:25 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v5 1/2] ksmbd: do not turn the ACL mask into group permissions
Date: Sun, 27 Dec 2026 20:31:38 -0600
Message-ID: <20261228023138.1668395-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <75D781B0-6A52-44DC-BC02-7988748F6725@gmail.com>
References: <20261227110742.78810-1-mike.michalo@gmail.com> <75D781B0-6A52-44DC-BC02-7988748F6725@gmail.com>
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

Note that I have not tested any of the changes I suggest below.

On Sun, 27 Dec 2026 13:33:14 +0200, Michail Andreas Michalopoulos wrote:
> I think this is minor. The old code already set the new ACL with
> set_posix_acl(), without these hooks, and nfsd does the same. The EVM
> checksum does not go stale either, as it does not cover POSIX ACLs.

I believe it can go stale, because it covers i_mode. The first
notify_change() in set_info_sec() updates the checksum for a mode without
the old mask. set_posix_acl() then changes the group bits to the mask of
the new ACL without the hooks, so the checksum no longer matches. The
second notify_change(), in replace_posix_acls(), then fails with -EPERM.

I tested this with an EVM HMAC key on a 0770 file that has a
security.capability xattr, "group::r-x" and "mask::rwx". The DACL allows
another user Read and Execute and then the owner Full, without an owner
SID. SET_INFO returns STATUS_ACCESS_DENIED, but the new ACL stays on the
file. After that even root cannot chmod the file. Without the patches the
request works and the checksum stays valid.

Some cases failed like this without the patches too. One is the same file
with the two ACEs in the other order, as this changes the bits of the
owner. Another is a 0740 file without an ACL, when EVM has no cached
result for it. I have not tested IMA or immutable signatures.

> On 2/2, Sashiko is right that there is a small race. For a SID with only
> deny ACEs, the current mode is read before set_info_sec() takes the inode
> lock, so a chmod at the same time can be lost. I can fix that in a v6, or
> in a patch on top.

It is not so small when an NFS client holds a delegation, and it does not
need a deny ACE. After the wait, set_info_sec() tries again with the mode
from before it. I tested this with a local process that held the
delegation in place of an NFS client, a 0644 file without a POSIX ACL, and
a DACL that only allows the owner Full. A chmod to 0600 that waited at the
same time returned success, and the file ended up with 0644 in 20 of 20
rounds. Without the patches I only saw this on files with a POSIX ACL.

Should set_info_sec() read the mode and map the DACL after it takes the
inode lock, each time it tries? That should fix both cases.
parse_sec_desc() takes the inode lock too, so its locking would have to
change.

Thanks,
Ian
