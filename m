Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425077;
	b=xfsAmj59EGu0B0VXZntYb6EpkYiojxQBSK/mFVWFm8fPGKMoRtvj2oJ7Wu50YCg+fwOj
	 u6OzwAlli3FrXXuCE1SBkdhoWyWLvEVmNmWxvTOt1KKoni1irv4ieiHUL3ynZwzi5lOpy
	 FNRmq/XDOBGVG5JNgsAz9+2U9umuirdVga+BDErlNF4RrLMfMtdSCoSbKcE/bULFWn4zi
	 tZ5zTBjUlmTSmrMsEoUk0DssVQOf1cZJ8O1a9h78w+WjWKRWYiHJd6hYeOnyD+x0OX0L6
	 fAXnSbvGyezSeJFe/d/k0lPxHa9w7V+jQszvHr130ZWmZQA72Fpg1FQbsZ2U/OCta9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425077;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=1nKos4ORbvXUQSe3wD1+lJlP2dLcK7yjJ0Hd/gCvLUs=;
	b=MAOaqsiqQ1seVc1HTYUnvVxgKaLy6sB4vWe4wLuDfT+KcucEojUxcUp5rXibVKV1fr8I
	 T1W9JBXifOmFXgy3z5FUGmqVkKV/4TgEs45DBPnKPXDmhl+Nw43stW0ln2rnMNXNnlyba
	 1KkgRkDKGsN3aroRXOTNCWBUgC/yz+g+CpFUVQwgSfLXQRHNbxrxuGJvnCPg/1bur38bK
	 u48XCXb/845YaPIrTJF8SxKeTgDaZp68JSmuFQ+qUH8d1G4Mac1n6d/40RSpahKESAYj6
	 hL92ebX5nssiPq7uYN+/4lOogavrPdmEn29RvP/k67bcM0SAKUmIgfX+Gvn9FEVZd+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=CLHn8xxP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=A7O+21Ao;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC05606A682
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 02:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CC05606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=CLHn8xxP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=A7O+21Ao
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 885947A02B9
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 21:31:16 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Sun, 27 Dec 2026 21:31:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798425075; x=
	1798511475; bh=1nKos4ORbvXUQSe3wD1+lJlP2dLcK7yjJ0Hd/gCvLUs=; b=C
	LHn8xxPMe3bVmxUowkLtmCctVcWm1tkvZt2HRnFpQo106K7E0zEx1PfsL6bqxnzR
	qupTzNnujKvUwWdyU2+erdpTulJmCwPYhpAuHeQnMY+3/RzsED5o+VlzjauXtSto
	GqqzW1Uofy+oYy6G5ObOVYYOnakIhWNbT/eguaBu0ybvitKJseB33CmySfUlNUpG
	JNL8nsw6bpQil/cM9sM12FmwI8suH2GBM833j375LJ/hMHCTJxH9TyApc303MuNJ
	Uo8k87ocEmPB+Mf2PdxZi8Tr575X997Vi6ItzPMn0UDyFI+2vbj3Em+IL8AXM88P
	DazYDt91k+0DrVTCG/u8Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798425075; x=1798511475; bh=1
	nKos4ORbvXUQSe3wD1+lJlP2dLcK7yjJ0Hd/gCvLUs=; b=A7O+21Aoe+THyN6GI
	R+Qt3h96DZ+F5IcULd06jGUqvY++JMH5CvhW+wnZVYBul7JXYvZOrDTzstXmC7+x
	CJ6nAHz/rTPNm72/R4CHbuQNQ9k2Mrs6eXPsMMnYRRYZMhATQPxC2iqFndf4ykC8
	62feZPZU+BC5nD5PwXFZ3yzSHDfiVBozPCnJSarf1jTYaegL8yIILfVey1uUEt+u
	0NJv9TLvinrM3LRkngBwtewoMLhU1ozAKyt6CyoivTYYa7DIj1xPx4Gx/TGrS3J6
	1GGYZ+sgA2xKN38HdbIS0ao+DtIeu6/0EjOs6U+ppOaDJIfjhWfMmaCFpgdb69C2
	glXPA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798425075; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:NVJVVaDWZ265hKEbz13fFrO7ut68ouuKK+4MiR+R2aTNbcG
	FsSYNlOfCk23LqnkN9/nlXJnrgdL/UdGOQgvOroLs0aevBEqhF6VUNMn2qbbPPlU
	ddE4AoMCwuJ3EWXBmsxIMZ63I8QIsH7STtirm8JSSYEqApoBYAwuWPcp8HHfw5Xv
	KYRYJENExFsi0RqMZcDidhPty2n4EdRIg3qSbWBjx7Q+aRXwf0jUM7CNwDpTn9iX
	AFh2LXP58aU9GygA4qBMBF44Dw8V5p00oW3LfFGU9R+WK0qVY694VYpj4WHKkvvJ
	ghydT0cbQX0oWzUguXgKS/kvgIxI8Cwj/48HzLQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ZYDF+g2k6l0pT4b1Ri/CYX+j1HoGLczGwxfnvHzLIF0=:Q2keNwgL/YdhKBHGbgGKwginG7soALBB2tzzsNqamJg=;
X-ME-Sender: <xms:88kxazZZd6SbqKtrJYoF2Oh6hdQpjl2sGaxzANyBwXVGH4wwGlvFig>
    <xme:88kxa8adqMfqMiIfL7szADuapu2vmpqKMcps60U4VAAUPoXkkAHh-5yAn9fosyxeI
    2YHvEDI4mqPtGL5uzgbo9bYdkwWpSLi9MF6rHZAtjRLWTfW2LTHA0al>
X-ME-Received: <xmr:88kxa8mfUc--8wP8Ka_D6fqZWL6e_4pItj21222CLO6PKseRqqtjEOcx1Yc1UXCd>
X-ME-Proxy-Cause: dmFkZTEQgC5yEU0JcqaqT6BUm4RARcyj19EG+AE+Acczh/h5zH0MXpyfkIt5srPZmfWgEV
    ycBTVbWgApL0LeGQnVd0PBcykjgtYPxsRl91lY7uhxzEZ+6ecmsJHvEn2929BYuRbtzl5E
    pO6yomKu5vgjUvQkQqO7JbZWuMzPKNTi/WZK1CktUn32xHnK5u+wv5FjsSpsqc6a2HlV0e
    zB7pYNLhYoUkVR2JwwsArwie2yQdM4X6d0xkR5XJQC8VXPmTG7luFqtzDrED5iWOfvttgp
    0t+OvpHaYc3F0DiNjANrNGmo2xIXAG22/GngLgJ4/DVcMwXtf8NpoicaDRc/Rr7z3BfMj+
    Q6xxzsSSKVt6H45OPd+v13XLqnBVsVB0F4vVQtH1nHhTkqtbkR+rxC9Tg+/uvA1qjdWdkD
    L/oF60qSvIEtNVGRv08hQsSD89d8nbuuuu2/3PpV/AXrWgMg6fJhaDG5zIToM1UWvTxzzd
    Ffosj8f/XjDVQ95kFzgwtd6G3Qchp6AhVAr7HC4qICRBuR6tKF803MOIITRtjNzJSfJHT0
    JsbED09kiZk8Ksc6tfqmVsEjt/msYYVXcvvIBsehzxgRsJtC5mwvATHZ/YBxrnlsSxlz7X
    /NTOKK/twDuWNP42xuhaFfwQttMzalmvxPgCNrjFSotitKy+m/831POEq1xg
X-ME-Proxy: <xmx:88kxa32cUxeNCXYdaUPMXa79Ujm4oz1kH4FgaHZ4zCOdDt85IX51tQ>
    <xmx:88kxa80_MTliHOmhf0t4IGaO5jrhTQPp2QTFpH4cLdRlPQUUrkiAwA>
    <xmx:88kxa5o4-mIP7Zswi4hEbTqBm9W7v1HhP3hpEPiCvfklGxtsPh2sYQ>
    <xmx:88kxa4hKejROaAgnmcsp4jEceQmsg6rl350u1iUbgZ0zTQ-xK9Notg>
    <xmx:88kxa5_OwexHKoCeX7WBkjN7fDtnWWNVyZSHO0Z76yEIDi2pXCVYGt67>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 27 Dec 2026 21:31:14 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v5 2/2] ksmbd: do not grant access for a deny ACE
Date: Sun, 27 Dec 2026 20:31:09 -0600
Message-ID: <20261228023109.1668363-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227110742.78810-2-mike.michalo@gmail.com>
References: <20261227110742.78810-1-mike.michalo@gmail.com> <20261227110742.78810-2-mike.michalo@gmail.com>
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
The results compare a kernel with both patches to one without them.

On Sun, 27 Dec 2026 13:07:42 +0200, Michail Andreas Michalopoulos wrote:
> +		deny = ace->type == ACCESS_DENIED_ACE_TYPE ||
> +		       ace->type == ACCESS_DENIED_CALLBACK_ACE_TYPE;

Every other type counts as an allow ACE here, audit ACEs and conditional
allow ACEs included. smb_check_perm_dacl() grants nothing for these. That
is an older issue, but now such an ACE also takes the place of the real
allow ACE when it comes between a deny and an allow ACE.

With "deny Everyone Write", a conditional "allow Everyone Write" and
"allow Everyone Read", others get no access. Before, they could read. An
audit ACE in the middle has the same effect.

The inherit flags are not checked either. An inherit-only "deny bob Read"
in front of "allow bob Full" now keeps bob from listing the directory
itself. Before, this worked.

Should the loop skip the types that grant nothing, and inherit-only ACEs
for the access ACL?

> +	if (*allowed & class)
> +		return;

Only the first allow ACE counts. "deny Everyone Execute, allow Everyone
Read, allow Everyone Write" now gives r--, where others could read and
write before. The same happens to bob with "deny bob Delete, allow bob
Read, allow bob Write".

Could the allow ACEs of a SID be added up?

> +		else
> +			user->perms.allow = other & ~user->perms.deny;

A named user with only deny ACEs gets the bits of others, whatever the
group has. Bob is a member of the group of a 0660 file. With "deny bob
Write, allow group Read and Write", bob now also loses read. Before, bob
could still read.

It can also give access. A directory has mode 0755 and "user:bob:---",
and its owner sets "deny bob Write, allow owner Full" on a share without
acl_xattr. Bob now gets r-x and can read files in the directory. Before,
the entry was r--, without search, and bob could not read them.

Is this intended?

> +		if (S_ISDIR(fattr->cf_mode) && !deny)
>  			mode |= 0111;

An allow ACE for Write still adds search when a deny ACE takes the write
away. On a 0750 directory, "deny Everyone Write, allow Everyone Read and
Write" now gives others r-x, and they can read files in it. Before, they
got r-- and could not.

Should the search go away together with the write?

> +	if (deny)
> +		*denied |= ace_mode & class;

access_flags_to_mode() returns all of r for the right to read attributes
or EAs. So "deny bob Read EA, allow bob Full" now takes read from bob.
Before, bob could read.

Should a deny ACE take away r or w only when it names the right to read or
write data?

> +	if (deny)
> +		ace_mode = cur_mode;

The result now depends on what the file had before. With "deny group
Write, allow Everyone Full" the group gets nothing if an earlier DACL had
left it without permissions. Others get rwx. Before, the group could read.

The denied bits also do not come back. After "deny Everyone Read" and
then "deny Everyone Write", others cannot read. On a file that only got
the second DACL, they can.

Should a group with only deny ACEs start from what Everyone is allowed?

> +		if (allowed & 0700)
> +			acl_mode |= 0004 & ~(denied >> 6);

The default ACL now also loses the denied bits. When an SD with an owner
SID denies the owner of a directory Read, the entry is
"default:user::-wx", and it was rwx before. It applies to whoever creates
a file there, so other users cannot open their own new files for reading
again. This also happens when the deny ACE is for this folder only.

Should the deny ACE stay out of "default:user::"?

> +			if (!deny)
> +				acl_state.owner.allow = acl_mode | 0004;

This is the ACE of another user. With "allow bob Read, deny carol Read"
and no ACE for the owner, the default ACL gets "user::r--", and it was rwx
before. The owner can then not open their new files in the directory for
writing again.

Should this be dropped, now that the owner falls back to the current bits?

> +/* Set in perms.allow of a named user once an allow ACE for it is found */
> +#define USER_HAS_ALLOW_ACE	0010

The rule for allow and deny ACEs is now there twice, in set_class_mode()
and in set_user_perms() with set_user_modes(). struct posix_acl_state
already has allow and deny for the owner, the group, others and each named
user. With a bool for "has an allow ACE" next to them, could one pair of
helpers do it for all? The flag in perms.allow would then not be needed.

> +/* The same for a named user. set_user_modes() sets the final bits. */

This is not quite the same. With only deny ACEs, a class keeps its own
current bits, and a named user gets those of others.

> +	for (i = 0; i < state->users->n; i++, user++) {
> +		if (uid_eq(user->uid, uid))
> +			break;
> +	}

nfsd has this lookup as find_uid(), for structs of the same name. Could it
be a function here too?

> +	umode_t cur_mode = (fattr->cf_mode & ~0070) | fattr->cf_group_mode;

parse_dacl() now has 18 local variables. The current bits are added in
three places, in set_class_mode(), for the owner after the loop, and for
named users. Would it be simpler to start from the current bits, and to
move the part after the loop into a function?

> +			set_class_mode(cur_mode, 0700, acl_mode, deny, &mode,
> +				       &allowed, &denied);
> [...]
> +			set_class_mode(cur_mode, 0070, acl_mode, deny, &mode,
> +				       &allowed, &denied);
> [...]
> +			set_class_mode(cur_mode, 0007, acl_mode, deny, &mode,
> +				       &allowed, &denied);

These three calls differ only in the class. Could there be one call, after
the class is known?

> + * earlier deny ACE names. Without an allow ACE, the class keeps its current
> + * bits, except for the denied ones.

The older comment above the ACE loop in parse_dacl() does not fit this. It
still says "reset rwx permissions for user/group/other". Could it be
updated too?

> +	default_acl_state.owner = acl_state.owner;

After this copy the two states differ only in what a named user with only
deny ACEs gets. Is the second state still needed?

> +int parse_sec_desc(const struct mnt_idmap *idmap, const struct path *path,

The path already gives the idmap. smb_inherit_dacl(),
smb_check_perm_dacl() and set_info_sec() take only the path and use
mnt_idmap(path->mnt).

> +	umode_t	cf_group_mode;	/* group bits without the POSIX ACL mask */

Only parse_sec_desc() sets this and only parse_dacl() reads it. Could it
be an argument instead? The comment is also wrong, because
get_group_mode() does apply the mask.

Thanks,
Ian
