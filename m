Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480796;
	b=19dWRIpTjIFiYqrroYh/zlYyShCDHkJpGUwFhrEQ2yN/8nqDzpYsJvroyzOWEd+gGvnU
	 FTJkl2ErvqM0aEXETogJUmebYJAEdiLn0nmvKdGkTaWF+RNgyITQfZdxLKq1kvWKSh1vq
	 3CCwZtPgrJbVyHkxjdmM/Svfkovefk+b4F1Fvo8+ep7BGxATMzQdjcgf4mT26wCGKZty/
	 Hb377zcZhMWC3oFXT7JnpbqHqO1+BIvhpHOMgDS+g0ofL5NTJgmWP/tZd70s58bexWKPc
	 ciaXkaZr9wZHb5H79wmz38semwzkIGkWBw/9VE4inppZvRiwrr5DWS5tJEsEqjJX7/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fem5J7SyBFW+9Z0ODbCqmRCFuhnTBHQmalGl0N9iZPY=;
	b=jEehPIu6diNzlg0wgr56zxHI7+zo3PUWSxqUJt+6wvoe9OZHhYxODNxEPM27bOauTbXK
	 0bliYwINCVEykBaKc4dS0rDXgmBE10IB5VRoJHDAUEOiCEnZo+W9W/DEqz9GBoz5o5Wix
	 iM5cMJ/2atJua3OUeBpjzBu67NFy76+xuOPHjFP829mEjvPm9TN4/iBOA8Chc2ps6ggYg
	 aZDrtvMUNAy3SpNOoOvHx1X/SNcLEvGC1LWnFrk4eAyjfb71iVgM7J5XYTqsm6qL/Cs3i
	 tX3Z6nj7qkDxVDnNaF6BW/LE9QE3OOAFtiP6IWtcl6cpZXY6Bypix/7dteingMRdcWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ag/MlaL4";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8AAB606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 17:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8AAB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ag/MlaL4
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so7378015e9.1
        for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 09:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798480794; x=1799085594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fem5J7SyBFW+9Z0ODbCqmRCFuhnTBHQmalGl0N9iZPY=;
        b=Ag/MlaL4cV0rq2sOhDtvyxxb37iuibQKJTQMu56TO85OfVR9cG9Fx0crl2DZaG/fbQ
         4jrSQxxwDJeObFnUAUnaiYWgfw1gktHgEDAxTcRISRKtgpBq9kw6Wotf6rXMlHjwquQc
         k+TcwHTMwShuJ1Np9LqgZNsOhHgDCIXnIVFlUsg0UkfScMmMrUlg0F2oNalOq6I+4zSW
         jwzimtjMLcPe3F8rI0T7ByCO+DeogMqD5t6+JadbfIVedZzaZF5jrV6uFZQqtjQSML9r
         7oQQy+b3bSOBLkRqfkqjnvzFDJEuyP/P+EQ9Bd9BPTpe6Tga6B3tu5m/a77rWSwfudP5
         zVLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480794; x=1799085594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fem5J7SyBFW+9Z0ODbCqmRCFuhnTBHQmalGl0N9iZPY=;
        b=s7dOVh0Z1FYT4bJo4R48lR3SqTHj7ppE/3qYkhuX1R1B1hzlbYIHW5ZCZBstehsIwJ
         /o/4kBirVfRD9WlBrdTGg3AsHLvgQ5QaIPoNx48Ij6SGiY4ujEFn1q0MWJN2CC3wSL+1
         CLVrSGkKlcRz3lpobb4yYuPDlle79MkCKaAHarMYfTf1qWLOyIMpJgMP34LsvgxFRbLH
         3TkkDg/NA3tWf4JPFjHdfaqPXNVz8I1oSNFU0aaxXSv+VRwExKV19553+XFbO+2xYKPT
         thUHOkNTPnK2pk2IJpp3EvkUiDkRen0Pt/rIPVdjzx+YQh4qbzCttBPlm0Vb9NougiTL
         jV1Q==
X-Forwarded-Encrypted: i=1; AL+hErEnRvRDrZ8o3rk7p9g0TSSEzs3NwsDgdoXAffWkQXLnD29tSiD5NFUvot4IuEcCmt77B2AtQGBYT6V1@vger.kernel.org
X-Gm-Message-State: AB4q+uFSyJxCCmfEHG/7qgOS7yFpA+fC0Ysk8m07lqCJxAskPRzLra67
	rPfLs948MKoRXdrx687FEAbsZyKTPzn/sG+ULyzSlM8g7ZJ4ngzbOWcB
X-Gm-Gg: AZFdTZdoCAtLj9zNzyRffA1mNjXZmUwCx3iibXzFv/CnxiMfd8pJIOzP1RH5I1T89xT
	MUwU/Rg2rxDUa061X38a+wYwseAUHphT6665TnnvGnjHXqCjap8RzZoUDJiEsgIbi06pn6SNqPA
	P0pdgfqO1CvrJZD8M3zxP/BpaFhnYANLJZkrNeVMC/JdvJFS/8DpL2CAqGissRIIhf4bT3G479w
	dotHkG1jvwAdz4D14q4R3PISAkIwTVmxeQDfwQxqOg5MSBcEWObsh7SCbq7VmMYjHDroMig3oHK
	3OTk6rhpR5FyiPnWNJmZwT8MuDbPiDnifTQquzRNQ6UVdVb0YVQfzZJURPrgkESnCqJS+CVg+F5
	OUy2YivGrFJpp3doDTd88LGoKnooFuWUs3G7I0Ifn7nTW/o4en2BvjFVkRj0VA7IDAQwnHs19jz
	2EEuIeEEajtmXqW3cuED7AzqLtiAQNFhPQwCM40je/TKuLBkagxbQYxjfwRk2a8WEsDZnEZ6DxQ
	FJoGK4lBJHd62BtmdeMmWVq6aqmtmfWXxBzXEL1FmQqUOe7UpGSMfvCqGgihd4TjzUqO0/5wWmr
	fOWbK3To/7m2IhKt9E+v4nlGoyAig19kK6/7r6tbNoeuknoxR22/RR0PR4bA6OkAxEuxfyUcYQE
	NAhd+C9BPaqvXz9jpsUne6ABuvdfgA826gt+eiIKbdFuNviW49o361Zz8JJ3lxjhqMw8IXDnxVw
	==
X-Received: by 2002:a05:600c:1d01:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bdcf8d6685mr345180325e9.23.1798480793882;
        Mon, 28 Dec 2026 09:59:53 -0800 (PST)
Received: from blackwall.tailbdbaf1.ts.net (185-73-105-58.static.wolfnet.cz. [185.73.105.58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm494122595e9.2.2026.12.28.09.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:59:53 -0800 (PST)
From: Vladislav Lesnichenko <lesnichenko.study@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Subject: [PATCH 1/3] smb: client: require ownership to set security descriptor xattrs
Date: Mon, 28 Dec 2026 17:59:06 +0000
Message-ID: <20261228175908.462730-2-lesnichenko.study@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228175908.462730-1-lesnichenko.study@gmail.com>
References: <20261228175908.462730-1-lesnichenko.study@gmail.com>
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

An ordinary user can change the security descriptor of a file that belongs
to somebody else, with setxattr() on system.cifs_acl and the other
system.cifs_* and system.smb3_* names. chmod() by the same user fails with
EPERM.

The VFS leaves the check for system.* to the filesystem, and
cifs_xattr_set() has none. Commit b73b9a4ba753 ("[CIFS] Allow to set
extended attribute cifs_acl (try #2)") left the decision to the server, but
without multiuser the server only sees the account of the mount. If that
account may change the descriptor, so may every user who can reach the
file.

With cifsacl or modefromsid the client takes the mode from the DACL. So a
user could read and write a file of root with mode 0600, and with
modefromsid set the setuid bit. On other mounts only the descriptor on the
server changes.

Require what chmod() requires, ownership or CAP_FOWNER, and CAP_CHOWN for
the names that also set the owner and group. Nothing changes with noperm,
which multiuser implies: the client makes no such checks there.

Without noperm, setcifsacl now fails for users who don't own the file on
the client, such as on a mount without uid=, where all files belong to the
user who mounted. An owner can still change the DACL with system.cifs_acl,
but needs CAP_CHOWN for the names that include the owner and group, even if
these stay the same.

Fixes: b73b9a4ba753 ("[CIFS] Allow to set extended attribute cifs_acl (try #2)")
Cc: stable@vger.kernel.org # needs adjustments for <= 6.12
Signed-off-by: Vladislav Lesnichenko <lesnichenko.study@gmail.com>
---
Not covered: with modefromsid, an owner who isn't in the group of the file
can still set setgid through the DACL, where chmod() would drop it.
Rejecting that needs a look at the ACEs, so I left it out.

For 6.12.y: use cifs_sb->mnt_cifs_flags and drop the XATTR_CIFS_NTSD_SACL
line. 6.18.y takes the patch as it is.

 fs/smb/client/xattr.c |   15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/fs/smb/client/xattr.c b/fs/smb/client/xattr.c
index a1048f2355d9..b0af030912eb 100644
--- a/fs/smb/client/xattr.c
+++ b/fs/smb/client/xattr.c
@@ -170,6 +170,21 @@ static int cifs_xattr_set(const struct xattr_handler *handler,
 
 		if (!value)
 			goto out;
+		/*
+		 * The VFS leaves the permission check for system.* to the
+		 * filesystem, and without multiuser the server only sees the
+		 * account of the mount. Require what chmod() requires, and
+		 * CAP_CHOWN if the owner and group are set as well.
+		 */
+		if (!(cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NO_PERM)) {
+			rc = -EPERM;
+			if (!inode_owner_or_capable(idmap, inode))
+				goto out;
+			if (handler->flags != XATTR_CIFS_ACL &&
+			    handler->flags != XATTR_CIFS_NTSD_SACL &&
+			    !capable_wrt_inode_uidgid(idmap, inode, CAP_CHOWN))
+				goto out;
+		}
 		pacl = kmalloc(size, GFP_KERNEL);
 		if (!pacl) {
 			rc = -ENOMEM;
