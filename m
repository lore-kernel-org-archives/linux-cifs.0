Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425038;
	b=4BT42ZDph8PmebfBJPPTRkXyBmpiOQvGZRrzZT5ZWEb9XtD//FwIkgAUX4Yp30aem6lA
	 9GVwdJHfEufuAhS1x535UAMw1EDCGXw86vmaitp8XoFfGxUVpZ+0pkRgixAD3yjxe7p3e
	 UBbGMK369snSS4WTd5dK7JPl8+VrifOMXXVzbPPb2MZZKuqI9QLB9ZFGkZdTCuTre+1Xe
	 yXAx1HK5ud/0emcx+TUqjl8/Yf+14YmJrLhtlNDWip9VfrQ6KUPUv/wYE404ZWHi21Q/w
	 2FFbEKvmjKKMN22T78tFGtWEA5MTorWgoWxBXqdRQ+U/S2VOxRuvDKfDaYPBDDZakTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425038;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=1mccliTejK2EL0OPokldWH9gRolLa0YbULgUKoRZCP8=;
	b=rbURmi3fp6JpIyYTuWDekKhoRDRC328mqhWyZz9HUELhHyzUfVQUWDqEkYDxdUEbk1Vi
	 n6yo6AB7raYkPCIJ77Ik1QHAQgodVx/lnLBVKAtqnMB6xEAd53oBCeaXd4na+MV/Uuhw3
	 ch5ahtFU8OJ9ouUC9JTgFQuj4rY+JVi6V+tgs36aIHleNnvG4poi429yEWSrj+YgeX4/r
	 hM8zpXtJq3yDnzc+9RDi9G/pBaCLjIl5NEmxU+uF+A62d/+nlDz1LoBvyaShl+CO/JoYR
	 THn1+kU3zrOn0S6iUCDnzcREqOn2HXpdU6bTSSMzjQfOzVqR8SkMmXwq/ijsfHq9RzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=PFQGb6xg;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OdrNixz5;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E324606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 02:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E324606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=PFQGb6xg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OdrNixz5
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id D81117A02CD
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 21:30:36 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Sun, 27 Dec 2026 21:30:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798425035; x=
	1798511435; bh=1mccliTejK2EL0OPokldWH9gRolLa0YbULgUKoRZCP8=; b=P
	FQGb6xgaoo9pqXFNifl4RbVROMXzC7asuO/lLG5gaO6gsLSjRCTi5IofnBejrrhN
	kXRw1ajE4X74QE4hZN3jyGx5zqA9KbQSG1TyrsIX684MMoQQykZ6di62L0hNmT7v
	38vrQN5CnN3+0Uu5AgMS6XVR0xF05Fwys4SNcuLiSzwGFr+A/dGehXyZqqxcvGlb
	EcsaxWpZin4X+P+N3f+iRzVCC1R0a2SUwqfEu23hwbIanzaVJdHXhHUylwdTwbDo
	nRNI5YTOM1UV2l8Pk34kqiFS27NKd0IBbuGASLZWa/3WG1B0Nm00sFrK7I2LcK9i
	G+gcqwTehwmWY5kzxrX4Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798425035; x=1798511435; bh=1
	mccliTejK2EL0OPokldWH9gRolLa0YbULgUKoRZCP8=; b=OdrNixz5yIzd904iM
	M5C4yvE8NIjmAiq9sd4WTb0YhkRgK54gMHPsUshKHmElwooJBEyOeHrRsy00BbCE
	v2m8pJxqFiu4ojM2Fws/J+/ey6LAIxqtwLvlmKTQ75EOEphUQFlPLC85tZ/zLaxH
	BpM8GfYKwzwO2tb/ANiK1DzB7Vj21shc4q4ZghVzknvdGrgQsGCcotApdlqIB3Vc
	HwLV0Jywaj1vxph4HJQOLm9UA7l/ekFP+r/9cz8nFJkTN3vJhkjzApa1iDPNs6RS
	TN0Bkw2skEMoBvmpUfSuZAF83XLpupxUoiOQfWDu7MV+MU10IZFL1rYFPKtg/kD0
	qZJXg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798425035; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:gosV/aqEkjO+M34HKasNPvTcntKvhhxdEsXzvK2ZonECmTS
	94mfhgqBzPJbZcHmhVvbMj1jbNdcwk6lF2/GKlvRgJDbHe+hnZGdlRYf/1qlLfzi
	CJdCAiUtgEi8JAAF/VjtnMEhQ1CM9xsGZYnriPe4GPMmZwhRSrONoPKCaFTGbcOl
	P0MOc0AvVJeeHXCNvsSflqY96PTKChefn7AdFtZ/yl7pPWTp8Oh7Jqsa8GdYJq9L
	iIxLOPqpO38f8zhSx7NMhfDi6VSBg4AxOfA3FtLEQ2qES5O6u5A1JGPwA8XIAMho
	UE88lDAI4zpx1h0MBPYALOk650acaxctwhnjN+w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:FBshn8dX7Ta9CYpWZHFAP4Y0ZhHukA3fY4OPfBePMVk=:CGxRMkFe2eTeWh6kKV0GsDG1gQvwHtO/2nc9hA8cDnU=;
X-ME-Sender: <xms:y8kxa2QFvevqKpiddMwmSlZ1f7WXZI7UobBgfdoNQnIZZ2GtEW-kbg>
    <xme:y8kxa1xBbFeMcHkLcy3Co8rXH7IYNwrQCMG0-wZuqx8zb1bl4iFF5foWFg2SSA1dD
    AmqJOJphUyN8Mxtj_DTEylwLUZq2G6inb2FvLI2SOzXPhevZ5_b3L21>
X-ME-Received: <xmr:y8kxa6cK36zautg4QPoyQTFIjmHFTmJAOcqeOn67bCyIX-1WU7GzfWRnDl7ztggS>
X-ME-Proxy-Cause: dmFkZTEZDZ13Ldx8aSToARiEDWhHiBtvwvPxiz9FIEZ7FJIJAqyPJmS9Zsk8XS490j11Gn
    tSPh7espLQ6V2U3TnJirKFrTMsn4p7WHF8Tyir2QiyOzzLjdluzVOZcwKmotHa1jvF15B6
    hpTSZ2TaBDm3pP59H2bggDncL27rjdHYyELrMNoI+dXrg8S0mjzJh/Q0iDQ0fKC5vtVLvd
    ZlvQ4Wnzk3RQOt/TW/F1ruTSgTxrWF91Tpcb2VReLqMMgvFxWdsgtAsu8lVJISYt2yGaSs
    b4jdBlvtPJirDuv+kRBRSM+LlVVMYROwdvM1b/KJ9mVl/jApOQLSp9cVjFh69w3bpqxXdV
    5sUfz0M6mcGCsJvgDx7rT0/bTnlJDekPs9ugFS1FfVL/wxZUjK9UzujM+m8D3AD8rWAn0l
    cMV4FMx+5gozENprcCZm8+bKuJG47xShSW2waSws1BplKAgXGqdb8bsxx56kZE19fVzsNa
    NVFlpxmaaMGBppAQ35P5BNv3f35n+rlLON8ZVsMT/DzxLm8wQC/7czZHRIjEIaXXoKSdw4
    XWMKw3d3RvbLaFjhvrXYLTCd/tUUCyPtB8H2HSGGE0z9LwygTWxhNZ4i4lWpl14iVYEGFX
    m2mPxPiGCGYeOCoa2m+jsct2dNYYNe2rppWek/iJcYQXpAL0/fOKGkDPvoGw
X-ME-Proxy: <xmx:y8kxawORNYOQvwB5nG5CUnDlpJY_BV_0MWySJAML_gr4glZp7UaL4g>
    <xmx:y8kxa9vAnsm9OaZu8clWnKhuWZuDMyKbSaHzgTeGYWBARI5RxKBvmw>
    <xmx:y8kxa5C_dGAeZ2KW20YSt2EkrvJsD02SjQQTgstxiDLC4t8EaplPfg>
    <xmx:y8kxa0bFrvUGkGqV-3uvlMeH4zBpjQPzNelKrUrH2cx7R4JM1lHWsQ>
    <xmx:y8kxa_1PWYu0boyF-o9HaiqzZKql53KEyWxlgr1hUSNCIk8IigvWZFWL>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 27 Dec 2026 21:30:34 -0500 (EST)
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
Date: Sun, 27 Dec 2026 20:30:30 -0600
Message-ID: <20261228023030.1668326-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227110742.78810-1-mike.michalo@gmail.com>
References: <20261227110742.78810-1-mike.michalo@gmail.com>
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

On Sun, 27 Dec 2026 13:07:41 +0200, Michail Andreas Michalopoulos wrote:
> +	if (!rc)
> +		rc = notify_change(idmap, path->dentry, &newattrs,
> +				   &delegated_inode);
> +	if (!rc)
> +		rc = replace_posix_acls(idmap, path, &fattr, mode);

The first notify_change() already sets the new bits for others. After
that, replace_posix_acls() removes the old ACL and sets the new one, which
denies a named user. Until the new ACL is set, the file has no ACL. A
denied user who is not in the group then gets the bits for others, and
these can already allow the write. The inode lock does not prevent this,
because open() does not take it for an existing file.

I tested this with a 0640 file whose owner sets a DACL that denies one
user Write and allows Everyone Read and Write, on a share without
acl_xattr. In each round, the owner sets the DACL once while three
processes of the denied user keep trying to open the file. The user got a
writable handle in 2904 of 3000 rounds with a local open(), and in 2316 of
10000 rounds over SMB. The handle still works after the ACL is in place.
Without the patches there was none in the same number of rounds. The
kernels had KASAN, so the rates will be different on a normal one.

Could the new access ACL be set directly over the old one, before the
mode gets wider?

> +	if (fattr.cf_posix_mode) {
> +		mode = (inode->i_mode & ~07777) | (fattr.cf_mode & 07777);
> +		newattrs.ia_mode = mode;

With a mode ACE, the first notify_change() sets this full mode while the
old ACL is still there, so the new group bits become its mask. For a
moment an entry that the mask limited gets all its permissions.

I tested this with "user:bob:rw-", "mask::r--" and a mode ACE that changes
0640 to 0660, on a handle opened with the POSIX extensions and a share
without acl_xattr. In each round, the owner changes the mode once while
three processes of bob keep trying to open the file for writing. So bob
can get up to three handles in a round. The test stops once bob has 25
handles. With a local open() this took only 11 rounds, and over SMB it
took 176. Without the patches bob got no handle at all, in 3000 rounds
with a local open() and 4000 over SMB. Neither the old nor the new
permissions let bob write.

Can the wider group bits wait until the old ACL is removed?

> +	/* With the new ACL, the group bits of the mode are its mask */
> +	return notify_change(idmap, dentry, &attr, NULL);

The mask that this sets can now be too small. When an SD gives no POSIX
ACL, the first notify_change() leaves only the permissions of the group in
the group bits of i_mode. The next DACL then gets these bits as its mask.

A new file has "group::r--" and "mask::rwx". The owner first sends an SD
with only a group, and then a DACL that allows the owner and bob Full and
Everyone Read. The mask is now r-- and bob cannot write. Before, it was
rwx and bob could. If the group had no permissions, the mask is "---" and
the ACL is not checked at all. In my test a user with a deny ACE for Write
could then write to the file, because Everyone was allowed to. Before,
this user could not.

All entries of the new ACL come from the SD. Is there a reason to limit
them with the old group bits?

> +	rc = remove_posix_acl(idmap, dentry, ACL_TYPE_ACCESS);
> +	if (!rc && S_ISDIR(inode->i_mode))
> +		rc = remove_posix_acl(idmap, dentry, ACL_TYPE_DEFAULT);
> +	if (rc || !fattr->cf_dacls)
> +		return rc;

An error here leaves the file half changed. The first notify_change() has
set the new mode, and the access ACL can be gone. With acl_xattr, the
stored SD does not match the file any more either, so it is ignored.

I tested this on a full ext4 disk, where the default ACL of a directory
could not be removed, on a share with acl_xattr. SET_INFO returned
STATUS_DISK_FULL, and a user whom both the old and the new DACL deny could
list the directory. Without the patches that user stayed locked out.

The removal is also tried when the file has no ACL. A filesystem that
refuses it then fails the request. I saw this with a FUSE daemon that I
made refuse it. SET_INFO returned STATUS_ACCESS_DENIED, although the new
mode was set. Without the patches it returned success.

Should the old mode and ACL be restored when a later step fails?

> +	if (S_ISDIR(inode->i_mode)) {
> +		rc = set_posix_acl(idmap, dentry, ACL_TYPE_DEFAULT,
> +				   fattr->cf_dacls);

The default ACL is now set before the access ACL. When there is only
space for one of them, the directory now loses its access ACL, and before
it lost the default ACL. With a DACL of about 300 ACEs on ext4 and a share
without acl_xattr, SET_INFO returned success and a denied user could read
a file in the directory. Without the patches this user could not.

Could the access ACL be set first again?

> +		newattrs.ia_mode = (mode & ~0070) | group_mode;

With a DACL that only allows Everyone Full, the group can now have less
access than everybody else. A new file gets 0747, where it got 0777
before. Others can write to it and members of the group cannot. If the
group had no permissions, it gets 0707.

Is this intended? The DACL does not deny the group anything.

> +	/* An SD without a group SID does not change the group */
> +	set_acl_group(fattr->cf_acls, inode->i_gid);

Without a group SID, parse_dacl() takes only a Domain Users ACE for the
ACE of the group. An ACE that names the file's own group is dropped. That
is an older issue, but the ACL was refused before, as its ACL_GROUP entry
had no gid. Now it is set, and the group gets the wrong bits. On a 0660
file, I sent a DACL that allows the owner Full, the file's group Read and
Write, and Domain Users Read. A member of the group could not write any
more, and without the patches they could.

Could the SIDs be compared with the file's own group when the SD has no
group SID?

> +	ia_valid = newattrs.ia_valid | ATTR_MODE;
> [...]
> +	newattrs.ia_valid = ia_valid;

Is this variable needed? notify_change() only changes ia_valid for the
ATTR_KILL_* flags, and they are not used here. ATTR_MODE could be added to
newattrs.ia_valid once before the retry label.

Thanks,
Ian
