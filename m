Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112775;
	b=LDh2W26YQ1Cq0wvc+YwX35aszlhllaWQGKxAuieGOZctohWvHbodpPNywJAgKg3rr97W
	 GCr3yR4b1pbuFoeY1mqidxdkWbZ0OzTqaLgOmE1JQ7aIvY9nNSt2oU7cC69mC4p3RGi7d
	 vjW65fmLaNEaOM9RB2rEzX/mjLmDsVd9AsfHoWgB8vjzljs5LnXht3Jj75uuhk5VjEMp1
	 SXijZ6A/DrmstzVOmejZ7C6BlS/Vfu4qrL2XUFWw+Mq15AF6sLBo2+J0OeCistlfQhXIy
	 sxC8+5mJuMD0cmAulAiq7bQJKu8CS/EABczL8HEYNW9YSikkFvBfQxSu0qVHq2uaZMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112775;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8GRItznH99f47sxuKAeVXzlZQBABQfAyQWxUNf+lHQA=;
	b=TjOPCoCKjPTCataW6pi6gaoGebRyu+UJd7x3ZPDP5F4f3GST8K5l7dU8Zzj3NsDf/HNo
	 Rsyw6S13yAViXxumdqHptPvAPLYux4pMA/2b88adWUokOeV53z9ZkiPZDqgk4FaDP6ntM
	 Qn+TZ8vzUmrNWsjzQH7da1CsrhxCXBsk7V0urNPMKpSsbuHUljoi4rPxwGp+XgXErA5ch
	 UfCsOBBmmZpnCLAgJ6hejEw4oKsKT3ABZwsgKK583FAx+MwPLzHa8EoVVmBUxMCW6ocZU
	 UeyZcogmvCYy8hWhRybTGWBgNvpQiL3q3uOVGMtOpRXsKyG5eV8bDy+2HSdK/tBnDXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=QeaQamh2;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B95B3606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 11:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B95B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=QeaQamh2
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id DEF09C9313; Thu, 24 Dec 2026 20:46:11 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798112771;
	bh=zV6gQzdw0r1Pn+BF9onZDBZ5YZnMdxpgn6g3NVnylZo=;
	h=From:To:Cc:Subject:Date:From;
	b=QeaQamh2Qp78Fxv8amCmg0qUL5LljTO3FqDzR0IAcA713whbzO8yeBl6CQsXqJZtN
	 xRnEzGGa/ZPXWx0O3ybqAOHC5Vk5QpQgdmcbRaxP7evqVoNTZQ55NrPs2iHVm2t3Bj
	 dwj987jaVvJiQ4dBCb3ZSINPqnztx8X+1Txi243MRWfCvLXfT3VaQjELHFF7sF7X1s
	 mcTkWPK/9W7ZQDDWDcnfjbx9gH00lkm1TDzNvf5FKsmjHkYdHRZq0O8drmUBApWNKs
	 PzAtDLwj6KGHx2Bt7pk/uXvPLd5+QpN5u9nlhQLnvzAPD0L9prD2b0pZOUPGB06pxh
	 nLOWQzuR38t6Q==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
    Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
    Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 0/3] smb: client: fix the rights that chmod gives with cifsacl
Date: Thu, 24 Dec 2026 20:46:03 +0900
Message-ID: <20261224-cifs-chmod-v2-0-zakinko@snowrabbit.org>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a mount with cifsacl, chmod can give the group and everyone more than
the mode says. After chmod 0755 on a directory, anyone can delete the
files in it, and any of r, w and x comes with DELETE, WRITE_DAC and
WRITE_OWNER. Some modes also give less: with 0624 the group cannot open
the file to write.

The first patch fixes the rights for r, w and x. The second one is about
FILE_DELETE_CHILD, which also marks the sticky bit, so I kept it apart.
The third one is new. If the owner and the group of a file are the same
SID, stat showed no group bits: 0505 after chmod 0755, which sets 0555.

Sashiko found that with v1 an owner who is also in the group can lose
rights to the deny ACE of the group. That is right. With 0402 the owner
could not set the times of the file. My test had only looked at r, w and
x for the owner. It now looks at the other rights too, and with v2 the
owner has them all.

I set the modes from 0000 to 1777 on a file and on a directory on Windows
Server 2025, and every third of them on Samba 4.19.5 with acl_xattr and
"ignore system acls". No mode gives the owner, the group or others less
than it says, or the group or others more. Users who may not write to a
directory cannot delete files in it on either.

For this v2 puts the deny ACE of the group after the allow ACE of the
owner in more modes, 480 of the 1024 and not 338. All of them give others
something that the owner or the group does not have, so 0755 or 0640 are
not among them. Windows follows such an ACL, but PowerShell refuses to
edit it. Samba with its default settings does not take it: 4.19.5 and
4.23.6 report success and change nothing, and 4.25.4 answers with access
denied. So there chmod 0402 took effect before and does not now, as is
already the case for 0705. If you would rather keep the order, v1 does
that.

1755 reads back as 0755, as only the owner can write there. 1777 and 1775
stay as they are. A mount with dir_mode=01755 shows 1755 for both, so
chmod 0755 reads back as 1755 there. It was 0755 before.

For Samba the kernel was mainline at 204d9a62039b with KASAN and UBSAN.
For Windows it was the 6.18 kernel of WSL2 with the same patches.

I can send the test scripts to you directly.

v2:
 - Patch 1: decide where the deny ACE of the group goes by the rights in
   the ACEs, and not by r, w and x only. Correct a comment.
 - Patch 2: keep a sticky bit that comes from file_mode or dir_mode.
 - Patch 3: new.

Showta Ishizaki (3):
  smb: client: use the rights that the mode means in chmod with cifsacl
  smb: client: give FILE_DELETE_CHILD only to those who can write
  smb: client: show the group bits if owner and group have the same SID

 fs/smb/client/cifsacl.c | 129 +++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 100 insertions(+), 29 deletions(-)

-- 
2.54.0
