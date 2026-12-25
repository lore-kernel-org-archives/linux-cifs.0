Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798161855;
	b=AzmRcQsvxKCirnBsdfXXOdSSvl23+xTqSFYy2/ICxsPJsxv2JVB7a1gnm913Mzg2CUNs
	 eGtr6a7FkmgGf8wDHeMh3L1AOu03ziwD4x8k9oCVE/f4M3IRzm+CyQ10k+z4tvAInz10g
	 iGHmTDNmzNmdOJqyYLUPWn4ubRJwyhdp77OxDSGOhBgXmwweG/h6exuOnL/Tw/VrCTigl
	 0UxkTsWdXlBBbttr6hSSzUT/oPY/H6G/iD77Gijb6iWlhyZ84iA7eETj+GNUug9lig4oh
	 O5EweTKzx4gFWJom+cEJhCHiEeiriKgaU/JfuGJsQaYsh/TaPLsQKQYfEGN5BYj1JBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798161855;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ytvhHIQvPP/cS8Blxr4mloMRJrBBf31MVXqD8prsR7A=;
	b=Dt4Rg1qDmB/uepWJmLw+m/wIYF/fG2wTYQs7F25SBdOW6VlZrqlJTmPPl30KybOh2xmq
	 cRPLZY4Y0MIb1cWXSHfQ+RAVl2hd8Rie4FSCd0NnYPK23S/R6QKq2ES2KqcqPa8IJF/kB
	 3YB7QVDc4Z2dlDiMPxKJJImARo90Sdw9gdMrKppyBc4WSYIPNekoEE6g8x2Dv39eY0/Ha
	 ETGGvcL/waRpB+fKAKXFCESPjU4lRTLyQ6Uv8+6pG34pavrJoH+730WNLLiWMOyKlXf98
	 ux1KEDiZIy//flECozvil9fVF/hLLy3knjstPPIVSdu2n0CPUVX1mfJqcwlNyINxyZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=wd5N6clL;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E9CC606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 01:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E9CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=wd5N6clL
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 1FF0BC9358; Fri, 25 Dec 2026 10:24:13 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798161853;
	bh=CzZ6U9Ykle5BfiORRznIdTlsyzYtsGEZkqhyjp1efSc=;
	h=From:To:Cc:Subject:Date:From;
	b=wd5N6clL10pl50SXl6acqUx93SGyvvq3IrFtT7N8dKh9K79LTVG/atIJ3ID/O/5dy
	 ytu3hcxzuSi8Iv/MIdZltdkNIhnYe06iCo1P58urlnWEAKz49DZgx25gYyAxv1pl9C
	 N24MFMZsE0NckiFdT7Tv5B8HhojUb1Vfaoym2Ub5uFLjRz90TweKnodxH7lwJupgDR
	 mdw6GGnJPfSspYQpXguj4AvpLGn1uM1F8yiMTlz8KtZuQHtFVWz0YOaf36StWcYk5A
	 tCKty0nJD6OIXDv/rRzaz98Sa0aKN1JSv2aaZwDxFEm/XBDe7CZrfjCv+v4iLxKw7m
	 wLRVaqfDPp+FQ==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
    Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
    Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v3 0/3] smb: client: fix the rights that chmod gives with cifsacl
Date: Fri, 25 Dec 2026 10:24:10 +0900
Message-ID: <20261225-cifs-chmod-v3-0-zakinko@snowrabbit.org>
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

Thanks to Sashiko for the review of v2. All three findings were right,
and I could reproduce them.

The one that matters is in patch 3. It showed the group the bits of the
owner. With gid=, or if the SID does not map to a gid, that group is the
one of the mount, and its members could read a private file of the owner
through the mount. Mainline does not have this, only v2 did. The group
now gets just the bits that others have too. So 0755 shows 0555, and 0750
shows 0500 as it does in mainline.

I set the modes from 0000 to 1777 on a file and on a directory on Windows
Server 2025, and every third of them on Samba 4.19.5 with acl_xattr and
"ignore system acls". No mode gives the owner, the group or others less
than it says, or the group or others more. Users who may not write to a
directory cannot delete files in it on either.

As in v2, the deny ACE of the group comes after the allow ACE of the
owner in 480 of the 1024 modes. In v1 it was 338. Windows follows such an
ACL, but PowerShell refuses to edit it. Samba with its default settings
does not take it, so there chmod 0402 took effect before and does not
now, as is already the case for 0705. I sent a change for that to Samba.
If you would rather keep the order, the first patch of v1 does that.

1755 reads back as 0755, as only the owner can write there. 1777 and 1775
stay as they are. A mount with dir_mode=01755 shows 1755 for both, so
chmod 0755 reads back as 1755 there. It was 0755 before.

For Samba the kernel was mainline at 204d9a62039b with KASAN and UBSAN.
For Windows it was the 6.18 kernel of WSL2 with the same patches.

I can send the test scripts to you directly.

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

v2: https://lore.kernel.org/linux-cifs/20261224-cifs-chmod-v2-0-zakinko@snowrabbit.org/

Showta Ishizaki (3):
  smb: client: use the rights that the mode means in chmod with cifsacl
  smb: client: give FILE_DELETE_CHILD only to those who can write
  smb: client: show the group bits if owner and group have the same SID

 fs/smb/client/cifsacl.c | 138 +++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 108 insertions(+), 30 deletions(-)

-- 
2.54.0
