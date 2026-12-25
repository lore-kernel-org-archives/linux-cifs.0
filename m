Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189178;
	b=APyx6A7g2epo7BgL099erHPyd5qnvR81o97cH944omEqva+fMVX1204gKbwFtzuBrWdV
	 OXDbJJONwGOv/MnydAZuutJPrsea3CU4N8lJhaSsG4F4Xj1erpsbyibP7aN4gW4hCzVZn
	 56lsdZHVe8FCpp2BBdnR33YZcBrduMlWd/ual7SRrOTazIpNFYdoeXf5CiI8/fuTYpA+K
	 ctukBBFmeZ8ICeQchCDdUBDilejtW8/RBfObctsy4GJBupzLO4Ll0aEFfCvEH3u5z8h8F
	 DY0ZbZRPxD+dizlC/uhE5aj7i8XGSEgDliFN+QKzM6PIcdYaqEXayIizKpF0/KxWerw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189178;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JM2+Lv37Sa8CFln3Nqgyiu5FuuCQ+pR3Uyr4VPiBK20=;
	b=wPjYE0Wt2LJdM725LqVSnpal3MPPSreVYKtWOVQkWdh+KbqK7u6YojonO0aIIIiyXGp0
	 VEYWqS1VNAR00r/7I24vjRhKv4mLTgdbARiCEe43wfAes6iDnYjooDYkwBsbQxrdE+4TE
	 EgUey4zF7AThghe7JKqji+4oWOz3fmSMkwRK3DQaAm9f6Td3wsYccFzV2vxvhKn3Ugskj
	 kxEGNF6Wsm9qtXfGaS5YxC6H9r+wPi1QN/EcBwCKYDIMjgcY5AWTlrIaaRCyt2XRu4qWW
	 GRlAgnES7oTy2yST2lKVqakVLGmpZlC7BjWx8q2kTdrVoWfVU/o+bZSpgx1ExoU09DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=Vh00Kyjq;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2F9B606A323
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 08:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2F9B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=Vh00Kyjq
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 5F5E6C92FC; Fri, 25 Dec 2026 17:59:30 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798189170;
	bh=eU0ADuR24CU0nahlqmCZ01lfbzGuHD0vkuhU95IUm4s=;
	h=From:To:Cc:Subject:Date:From;
	b=Vh00Kyjq3SjYfhkk2N+UZvq08hN6GRIhH80CQNz6Kjy+oRpC88fbu/QNFBd93O9BV
	 Dw+AvDwvPeQaV1CwZKL9SZYRGAi6GnGV4884QPuKPttCNoriWis7UZ9BQdcDfK5Pom
	 XAAYSt5Jz92bJa87HKX5EIm3cPfiTyKTO3nNfwmzZH/58F7EC1+TdhBQjOrNT3muu+
	 0enOcJVjxyitMz4uGqEQ+aQUoGFQ13TEnO9kkr+3BX6dxDxtCvXVVU71IpSSsBJ1Ld
	 4tkHk77UMRil849tvQfu2Jid4Cw0vF97vo/rWxKgjNRh/ECpzHe1JY0NHK3NhN60dm
	 734HxzHC3DzVw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
    Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
    Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v4 0/3] smb: client: fix the rights that chmod gives with cifsacl
Date: Fri, 25 Dec 2026 17:59:24 +0900
Message-ID: <20261225-cifs-chmod-v4-0-zakinko@snowrabbit.org>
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
The third one is for files whose owner and group are the same SID. stat
showed no group bits there: 0505 after chmod 0755, which sets 0555.

Thanks to Sashiko for the review of v3. The finding was right. The owner
of a directory got FILE_DELETE_CHILD with any mode, so on a mount where
the server checks the access, as with multiuser or noperm, the owner
could delete the files of others in a directory with 0555. Mainline does
this too. Now the owner gets it only along with w. The exception is a
sticky directory where the group or others can write and the owner
cannot, such as 1577: there it is what marks the sticky bit.

I set the modes from 0000 to 1777 on a file and on a directory on
Windows Server 2025, and every third of them on Samba 4.19.5 with
acl_xattr and "ignore system acls". No mode gives the owner, the group
or others less than it says, or the group or others more. Users who may
not write to a directory cannot delete files in it on either. For the
owner I tried 256 modes with a file of another user. The owner can now
delete it only where the mode allows it, or to mark a sticky bit as
above. On Samba, mainline and v3 allowed it in 80 more.

The deny ACE of the group comes after the allow ACE of the owner in 464
of the 1024 modes. It was 480 in v3 and is 338 in mainline. Windows
follows such an ACL, but PowerShell refuses to edit it. Samba with its
default settings does not take it, so there chmod 0402 took effect
before and does not now, as is already the case for 0705. There is a
merge request for that at Samba. If you would rather keep the order, the
first patch of v1 does that.

1755 reads back as 0755, as only the owner can write there. 1777 and 1775
stay as they are. A mount with dir_mode=01755 shows 1755 for both, so
chmod 0755 reads back as 1755 there. It was 0755 before.

For Samba the kernel was mainline at 204d9a62039b with KASAN and UBSAN.
For Windows it was the 6.18 kernel of WSL2 with the same patches.

I can send the test scripts to you directly.

v4:
 - Patch 1: no change.
 - Patch 2: give FILE_DELETE_CHILD to the owner only along with w, or to
   mark a sticky bit.
 - Patch 3: no change.

v3:
 - Patch 1: no change.
 - Patch 2: with a sticky bit in dir_mode or file_mode, leave the mode in
   the inode that is also shown when the ACL is read again.
 - Patch 3: show the group only the bits that others have too. Send the
   same ACL for 0775 and 1775.

v2:
 - Patch 1: decide where the deny ACE of the group goes by the rights in
   the ACEs, and not by r, w and x only. Correct a comment.
 - Patch 2: keep a sticky bit that comes from file_mode or dir_mode.
 - Patch 3: new.

v3: https://lore.kernel.org/linux-cifs/20261225-cifs-chmod-v3-0-zakinko@snowrabbit.org/
v2: https://lore.kernel.org/linux-cifs/20261224-cifs-chmod-v2-0-zakinko@snowrabbit.org/

Showta Ishizaki (3):
  smb: client: use the rights that the mode means in chmod with cifsacl
  smb: client: give FILE_DELETE_CHILD only to those who can write
  smb: client: show the group bits if owner and group have the same SID

 fs/smb/client/cifsacl.c | 142 ++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 112 insertions(+), 30 deletions(-)

-- 
2.54.0
