Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078695;
	b=dJNlyYzMSGFBabr6M8E+H4yzkbZr7VeDJz2FfdJ1N1aFFmkaYQwMavnRc/Ql6sRFrbuJ
	 Txu83eTexkh5hr265ABr2TkbQ2M2m7iZM1fIYE6217EjfHLReK9GEV+r6fLrN3jD2ddd8
	 YZwBAInhCBKDzb84SuZEniFaW9bBwzVjFeA5Y0CSNLV6982TSG0tDCHUXsu9ntAZf7sny
	 46yOWn+RGWe2Rqe1OuD8FlrnXobP0QFEssEbuddnkkKrRLBdH/Tm14gA5WmiyFRkgIY1b
	 tM8SolMq9WbJ6dd9A7nTV3dWwty7iwwA/X+daMOJtsVSwNr36TQRInhTZIgo7Hjs+NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078695;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2vAr2kKwT26LhWnuJUNRB4nCUc49aDzJthpsIswqjaQ=;
	b=xO8GKSi7ea/tJ6Y0Gy/aim4l/Y8hLpAawrwbMC1QDP2EP9E4pdnWDXrPJ5Ue7O5o1s7S
	 U95I50QMGppwrC3ZfCFHYDszpOpBK7WQoXohNTM7vPPpFUPWW3Q18bnGImTaOxMSYLncG
	 68KpLKToc1b+M2w1+9bdafTIAn3SzNiMK+/rTjEFhStoKyCXMQXyVTzFrqdxW+R0YAX9R
	 4KTrGIYI+rBkLZ+6gOjG4f1FGr9ZV//mFaUszqowGYSWoz231CQ2pOaZPDiysXETMHt8G
	 De+5qvIg1jlDxXDCmhHaodplPi/23ahVA8VZTzoNFvSzJucaMHmKyviUTyTztb0Ggug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=rM7ikzgE;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D1EE606A33C
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D1EE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=rM7ikzgE
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 0DFCBC9313; Thu, 24 Dec 2026 11:18:07 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798078687;
	bh=Qh3h4cGSgcAf6y+kQt8M8FlRQAgAz3p4em5U23qnHsE=;
	h=From:To:Cc:Subject:Date:From;
	b=rM7ikzgEdFqRAPHvchVGbbsZHk+WWq1hIZrV/akIom1bJ1VV/3fYeSMOLsnYS4ICy
	 aVsSyqPhWPgyyffYb2nU6/LYBqMDh3IcB99QL4B8SzheRNVQ5htnhTjxfachYWefVl
	 1Mz0R3I1u0zVCWuT8cRbD2edj48rmahMMPzouO72xeMEZrUy/B+yyQ6qZC9WZ12Z5l
	 kpOvScVXmbLWhaS14+Gwt3/bUN/3j8o0ZNQ2OjOjbgHtBkuvucAGoy4J20adKwQuqE
	 ITeQ+YkUhumFVKYEl6BMfOijMqZXqFwH5UaEwRW/8hFhcT7zTa5j3K72rNh0dZUt4H
	 gZZq3q4icCADw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
    Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
    Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 0/2] smb: client: fix the rights that chmod gives with cifsacl
Date: Thu, 24 Dec 2026 11:13:51 +0900
Message-ID: <20261224-cifs-chmod-v1-0-zakinko@snowrabbit.org>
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

I set the modes from 0000 to 1777 on a file and on a directory, and
compared the rights in the ACL with the mode, before and after. I did
this with Windows Server 2025 and with Samba 4.19.5 using acl_xattr. With
the patches no mode gives more or less than it says on either. I also
tried to delete files as users who may not write to the directory. On
Windows 7 of 24 tries succeeded before, and none do now. On Samba it was
12 of 32, and none now.

One thing looks different afterwards: 1755 reads back as 0755, as only
the owner can write there. 1777 and 1775 stay as they are.

For Samba the kernel was mainline at 204d9a62039b with KASAN and UBSAN.
For Windows it was the 6.18 kernel of WSL2 with the same two patches.
cifsacl.c in cifs-next is the same as in the tree that I tested.

I can send the test scripts to you directly.

Showta Ishizaki (2):
  smb: client: use the rights that the mode means in chmod with cifsacl
  smb: client: give FILE_DELETE_CHILD only to those who can write

 fs/smb/client/cifsacl.c | 107 ++++++++++++++++++++++++++++++++++++------------
 1 file changed, 80 insertions(+), 27 deletions(-)

-- 
2.54.0
