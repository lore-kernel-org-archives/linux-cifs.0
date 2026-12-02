Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796241354;
	b=iFTyP8u7G8zQz/RXG9gFD8vR3XcwF3PF7HL2Zlbt39tN5n/np4AHuyP4FPTL0Sc35kfe
	 IXnV3J/9bims1NQNB7+YTKTIeVEQWCDEjWTvd/C1k8ETS9K+kBQnaoRJ6cYjgAk2GGgbR
	 w35++8PInBELcU0K9qKkRPNY5R0FEuUSMSJwyI2x06oHMco2DgRhQkYAnGTcoMXry320Q
	 sYpox76vX3LK5sQ/FXFxERATz0EI1RjOj1mMpLwRUdo7Ir2Q7oUZxdEwV4hDwPdoaygbR
	 4XBS8zFaaDi2whnuh+wODLbglRiYgc1mh0TPXjVyXnFZCBCcg4Rr4slxjFMEw9+ZArw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241354;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZJO82hmezKNEvsPx3QWyjy8yQnrdu0XQhDcN6lj8qWs=;
	b=y+tkNZUDG3RiEcgrfJZTonm4BGzH6uUL98UtNphCLP/dw7OleS1hLoeJawCDYzvCPnV2
	 miwqw71Flr7l9MWrLrPhWis0J28nNA2j/WFIvOxstdaumA60LT5e5rrvjeE4YaFBphOHF
	 EuF03LfW18UggTjJyM+Gjk00pPd4LLOc830IeebEzDhmClG0n+J8mrdpfymUQEAuKGZ0J
	 NS8VNA/rQRZUO3FpxV+j8riyIrYei/pJ5WNqSzPDjbuRofu7ibp+5op1A7JwJPnPYGkx/
	 4d8pgYoFf3iPkGS0XNCQPj2ZhiE0SEVuUFT38mxeN+8Zp48kqKwOwPfudYxAkjw2L2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Utv6MiIa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461C7606A322
	for <linux-cifs@vger.kernel.org>; Wed,  2 Dec 2026 19:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Utv6MiIa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796241354;
	b=1FJQBWYw8Vo2v/Hfz0PuO3vNQrhr46BkZ2YgXq9H0e+ESeCaQAJhMHx+NVsGU9zfHIL8
	 v7uPtd5Dlz3ONw3WitQ+zQ+vxRyD65NZrZ+FGatavyar0jXgRyL7WKCZtUP6J2Oik5dTw
	 qYuzn2/xghiRKFFreO5/mkaMIgzPjce31CYYUBiftcLvTdUtmcxlUgLwKVUlR+LKAswHd
	 vUGfS5zS6k7WNlGs3W8L21WE3I5HVxor+Gy6z3IiAt0pgKmLpE9qwGGguTsWMEYPad2X4
	 g7NHDxYhivxO5S6NnIp88jyn9Mog9Cs514ogz+gENOKV3IYXMSqTKVMb7BqWEghsW1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796241354;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZJO82hmezKNEvsPx3QWyjy8yQnrdu0XQhDcN6lj8qWs=;
	b=QJmg84ZyZPwZdFpjNOIJz8UDaQjXW3bKgINRlF5InT5bXc9aWz9B0GxOMs51C1d1Kwnn
	 GAZ1en2/gcTfJa5EftVgv5w+6mDDWkkD7gpN7gDxSlNtFFFCEG2NzGrFqvk3cYyVcNYKZ
	 A8hPv8rie5n5wybEMNny2jD8u+QrY/iijbWv6HYtdk5htrIbzEu/dQ7z4jKtxFbBbiPAI
	 mIji+e/YnUulP0WtCHWuyqMSImWKIQnkkEQ+NsD6/ihFrnt+Xvsw5HI9ys1/oucTmEcVp
	 EgVYYSCFdQP9WjKG7ehkq4XeySU5m+dEX+PlIc5IXUr+iQIHt1WEG0r8EH9F/eaEMhg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6F5341F00893;
	Wed,  2 Dec 2026 19:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796241354;
	bh=ZJO82hmezKNEvsPx3QWyjy8yQnrdu0XQhDcN6lj8qWs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Utv6MiIaACNam95u4udo1xyYEapYhGmbkreBn1HcC6VaWZYxGRbeFE43WxIUKF6UP
	 e0dTOedTbjyUgw3ia2AzYjkeQG0NNIJsRtb7+Mbv08ba1yZ1DSMcKEe8JTLxRe0nX+
	 zPD0Pq7btJyX3YPQvRAyGprblz4ou3IWs+OA/aEDm0ocQ2MIKgTkOdNSlT0DlgEuKq
	 XLTaGB8EzsTY0b0HqhjXWtH4koCW2Bv9HzqjP9EAc4kObJZV46w3SXfIng4j64yYLF
	 HjQ+m3+vFTkynqkhxfycdKhTnvYz4ONTiFk/NKXERo49mS6uW6y3Ka2VRlfOwm/2z+
	 Q+i/Qr7UV45gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EFA134F61B;
	Wed,  2 Dec 2026 19:55:36 +0000 (UTC)
From: bob via B4 Relay <devnull+bobmcd.tuta.io@kernel.org>
Date: Thu, 03 Dec 2026 01:25:36 +0530
Subject: [PATCH] smb: client: don't let the mfsymlinks probe overwrite an
 earlier error
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-fix-c1-cifs-mfsymlinks-rc-v1-1-96b7d8892123@tuta.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXM0Q6CMAyF4VchvbYJ64zJfBXjhZROCjLNigZCe
 HenXH7JOf8KJlnF4FytkOWjps9U4A4VcHdLd0Fti4FqOjmqPUadkR2yRsMx2jI+NA2GmTE0R+9
 JQmiFoPxfWcr4375cd9u76YWnXxC27Quh9/QyfQAAAA==
X-Change-ID: 20261203-fix-c1-cifs-mfsymlinks-rc-9b4332e99de2
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>, 
 Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
 Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
 Bharath SM <bharathsm@microsoft.com>, David Howells <dhowells@redhat.com>
Cc: linux-cifs@vger.kernel.org, samba-technical@lists.samba.org, 
 bob <bobmcd@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796241336; l=3520;
 i=bobmcd@tuta.io; s=bobkernel; h=from:subject:message-id;
 bh=RwnCEtWf8FzjIrvnXA6Ye6QwO4S+GdUhawsF0bSyQCQ=;
 b=TPuIor7kT1DDZdcohACjxKXqledV6lHt7JbKW6Zzcq48Kl6fQR/iYRBkMAuC7QBMVLfx1OQnt
 R6LYg+0FiZEA0lV69iGRLpUWbXqYveDk6dHkDvpmqHzZmXwsiEYizdo
X-Developer-Key: i=bobmcd@tuta.io; a=ed25519;
 pk=1I3MOmmgXLU7ne0uZsAkBoECke8R/Utq8jOgu673kT8=
X-Endpoint-Received: by B4 Relay for bobmcd@tuta.io/bobkernel with
 auth_id=1726
X-Original-From: bob <bobmcd@tuta.io>
Reply-To: bobmcd@tuta.io
Content-Transfer-Encoding: 7bit

From: bob <bobmcd@tuta.io>

Commit 7c4bf530aefa ("smb: client: avoid breaking the file lease when
probing mfsymlinks") switched the Minshall+French symlink probe in
cifs_get_fattr() and smb311_posix_get_fattr() from storing its result in
a throw-away 'tmprc' to assigning it to 'rc':

	if (sbflags & CIFS_MOUNT_MF_SYMLINKS) {
		rc = cifs_check_mf_symlink(...);
	}

At that point 'rc' may already hold an error from the reparse point
handling above (reparse_info_to_fattr() or the reparse handling in
smb311_posix_get_fattr()), which fills in the fattr and still returns
the error. cifs_check_mf_symlink() returns 0 for everything that does
not look like an mfsymlink (it only fails with -ENOMEM), so the earlier
error is lost.

Example, on a mount with "mfsymlinks": the server returns a malformed
symlink reparse point and parse_reparse_point() fails with -EIO.
reparse_info_to_fattr() still fills the fattr afterwards, with the mode
taken from the reparse tag (S_IFLNK) and no target. The probe is skipped
by couldbe_mf_symlink() and returns 0, so the caller sees success. A new
lookup then instantiates a symlink without a target (readlink() fails
with -EOPNOTSUPP instead of the lookup failing), and a revalidation
keeps serving the previously cached target. Before the commit above the
probe result was ignored, so without the cifsacl and modefromsid mount
options the reparse error was returned.

With those options the same error can already be overwritten by the
following cifs_acl_to_fattr() assignment in cifs_get_fattr(). That is
older than the commit above and is not addressed here.

Only run the probe when no error has been seen so far, so that the
earlier error is returned as it was before.

This issue was found by manual code review with the help of an AI coding
assistant (Claude Opus 5.5), which also drafted this patch. It has been
compile-tested with W=1 and smatch on x86_64 allmodconfig (no new
warnings; smatch reports the same two pre-existing warnings in this file
before and after). It has not been runtime-tested and no reproducer was
built: the failure needs a server returning a malformed reparse point on
an mfsymlinks mount.

Fixes: 7c4bf530aefa ("smb: client: avoid breaking the file lease when probing mfsymlinks")
Signed-off-by: bob <bobmcd@tuta.io>
---
smb: client: don't let the mfsymlinks probe overwrite an earlier error
---
 fs/smb/client/inode.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/inode.c b/fs/smb/client/inode.c
index 2647785ec1e4..70f3a86014a5 100644
--- a/fs/smb/client/inode.c
+++ b/fs/smb/client/inode.c
@@ -1440,7 +1440,7 @@ static int cifs_get_fattr(struct cifs_open_info_data *data,
 
 
 	/* check for Minshall+French symlinks */
-	if (sbflags & CIFS_MOUNT_MF_SYMLINKS) {
+	if (!rc && (sbflags & CIFS_MOUNT_MF_SYMLINKS)) {
 		rc = cifs_check_mf_symlink(xid, tcon, cifs_sb, full_path,
 					   *inode, fattr);
 	}
@@ -1540,7 +1540,7 @@ static int smb311_posix_get_fattr(struct cifs_open_info_data *data,
 	 * 3. Tweak fattr based on mount options
 	 */
 	/* check for Minshall+French symlinks */
-	if (cifs_sb_flags(cifs_sb) & CIFS_MOUNT_MF_SYMLINKS) {
+	if (!rc && (cifs_sb_flags(cifs_sb) & CIFS_MOUNT_MF_SYMLINKS)) {
 		rc = cifs_check_mf_symlink(xid, tcon, cifs_sb, full_path,
 					   inode, fattr);
 	}

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-fix-c1-cifs-mfsymlinks-rc-9b4332e99de2

Best regards,
--  
bob <bobmcd@tuta.io>


