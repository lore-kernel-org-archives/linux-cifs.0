Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858033;
	b=gW8IsNhWI5QZn4I3S9TKR1MFTuVBUAUuWal8P1q56of5QKq5pkkX76klwi4SM2xUPMic
	 bw3KqLD7dWpGIB9W26Te5r75dHdMgrtjXIKeoPTu1OxQVzLBWGDNV8TKHnYZdpXV8PvmQ
	 jv7qy/YQKSrRflQ66RQMM5IUbUZap/U72zoNBrZjF/iTx8l7QontsNT4MtTbCykgpFl8g
	 hvglPGByq7Ds+1op5XHaP1dicvqe2BByWQllUGhMZOetq0GHlLIjS6jcChopgyp1SNkgh
	 piaEe7vM5fvxp3RBGUeJ4i0v5uSkFEqSjI0HiDhBuku2i5OO3i3OtSSPyStmjoYJRiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858033;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=ovFSPAuQjzHi8MyzQOSARe+ZpYlQ/ejBuyIL8cMLdP0=;
	b=X2Jh2DBHXuW7lqtBbZDTOqabG0g2s60E34ODZF9PwI4QptRrmn5MxCWYcisdOXDihbXv
	 foIRRB9jyDvdFzMbumTGpGeZ8MTah2cS7yonaFZgbFbnRtiqK3B4b4Kad40BrXGLN+Lww
	 LU3ngT0d+hCAoTuJ/75LTBBSdeIzI0BQS3zvgfr0p3qOUsf1rzlpwGAxZQF6IMa9KOYMO
	 q+6C8cBLHWSt+mSnkKLqIc0AU9op0d31op/5+dkcXMxw9wa7AwIOO4uua86lJdtKKc4aa
	 /+qFIt+pXRCW71r8uFEgR8Hke14N5qjbP2JWgyUEU1tuqLlgKhiND5xipQqf4vRskWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buaU9u+E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898B3606A685;
	Mon, 21 Dec 2026 13:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buaU9u+E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8A2B1F000D9;
	Mon, 21 Dec 2026 13:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858033;
	bh=ovFSPAuQjzHi8MyzQOSARe+ZpYlQ/ejBuyIL8cMLdP0=;
	h=Date:From:To:Cc:Subject;
	b=buaU9u+EkeZWEc3jxp1NntQJlERSA/GzAVtPC/RZqcdiyfOcizih/SAfzCisYWhhJ
	 C/PuK9ej2buQE6k8iTqxYzeaMCYpAYRJuL/ZoR0219MzgW2y6aNZpvY5GV02DNM0Aj
	 h+OKSddLhe8oLW4tWlddVmM6ykpgj2MnzUcbPma50qnMwlfkfd3oRAxcRkMh8rl/+W
	 GAQkZw7ZUryKZuYPh7+h+Kf9KLCHGuIzezcDCL4khQO6uToO6/oQ1qN6bdGC7lM3Mk
	 aLdu79XiMoCtR56bfkPle+ue/MHvrZ8gHmDotmEbYG6R05gs3lzHNYZNG6pE4LkdiM
	 86lOW3MmCh62w==
Date: Mon, 21 Dec 2026 13:00:29 +0000
From: Mark Brown <broonie@kernel.org>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>,
	CIFS <linux-cifs@vger.kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Peter Graham <petegeeg@gmail.com>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: build failure after merge of the cifs tree
Message-ID: <ayki7cjQvg3OJMSm@sirena.org.uk>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="BsBZHYAD4IKn2cWg"
Content-Disposition: inline


--BsBZHYAD4IKn2cWg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

After merging the cifs tree, today's linux-next build (x86_64
allmodconfig) failed like this:

/tmp/next/build/fs/smb/client/file.c:3891:31: error: too few arguments to f=
unction call, expected 8, have 7
 3889 |                 if (cifs_find_lock_conflict(cfile, *ppos, len,
      |                     ~~~~~~~~~~~~~~~~~~~~~~~
 3890 |                                             server->vals->shared_lo=
ck_type,
 3891 |                                             0, NULL, CIFS_READ_OP))
      |                                                                  ^
/tmp/next/build/fs/smb/client/file.c:2278:1: note: 'cifs_find_lock_conflict=
' declared here
 2278 | cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, _=
_u64 length,
      | ^                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~~~~~~~~~~~
 2279 |                         __u8 type, __u16 flags, fl_owner_t owner,
      |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2280 |                         struct cifsLockInfo **conf_lock, int rw_che=
ck)
      |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~

Caused by commit

   9c1a2a2baef5a (smb: client: check read caching and mandatory locks in st=
rict splice_read)

interacting with commit

   d7980e3448cd0 (smb: client: compare lock owners in byte-range lock confl=
ict checks)

=66rom Linus' tree.  I have fixed this up as below and can carry as
needed.

=46rom e26066ab5f295654fb9c16d381949dc87018d49f Mon Sep 17 00:00:00 2001
=46rom: Mark Brown <broonie@kernel.org>
Date: Mon, 21 Dec 2026 12:58:58 +0000
Subject: [PATCH] cifs: Fix semantic conflict with Linus' tree

/tmp/next/build/fs/smb/client/file.c:3891:31: error: too few arguments to f=
unction call, expected 8, have 7
 3889 |                 if (cifs_find_lock_conflict(cfile, *ppos, len,
      |                     ~~~~~~~~~~~~~~~~~~~~~~~
 3890 |                                             server->vals->shared_lo=
ck_type,
 3891 |                                             0, NULL, CIFS_READ_OP))
      |                                                                  ^
/tmp/next/build/fs/smb/client/file.c:2278:1: note: 'cifs_find_lock_conflict=
' declared here
 2278 | cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, _=
_u64 length,
      | ^                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~~~~~~~~~~~
 2279 |                         __u8 type, __u16 flags, fl_owner_t owner,
      |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2280 |                         struct cifsLockInfo **conf_lock, int rw_che=
ck)
      |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~=
~~

Caused by commit

   9c1a2a2baef5a (smb: client: check read caching and mandatory locks in st=
rict splice_read)

interacting with commit

   d7980e3448cd0 (smb: client: compare lock owners in byte-range lock confl=
ict checks)

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 fs/smb/client/file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 5ee49da9b1dfd..1518323515449 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -3888,7 +3888,7 @@ ssize_t cifs_strict_splice_read(struct file *in, loff=
_t *ppos,
 		}
 		if (cifs_find_lock_conflict(cfile, *ppos, len,
 					    server->vals->shared_lock_type,
-					    0, NULL, CIFS_READ_OP))
+					    0, NULL, NULL, CIFS_READ_OP))
 			rc =3D -EACCES;
 		else
 			rc =3D filemap_splice_read(in, ppos, pipe, len, flags);
--=20
2.47.3


--BsBZHYAD4IKn2cWg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmspIuwACgkQJNaLcl1U
h9BhEQf+KTqtrq9meQsX+E5QjfdE/Nz96jW7qNb8ur3ZKvUTt87+V6B4RcxUkUbb
2eYxroRqIjyJOtYBEApj72WKFDWqCIQ5PmWLRgn923VnOFKGWzh1Psss5s/QjH+E
7g4nGnWm4QsLuRof0FshR9klzN/yJ2HHQiTIkxBgpw/MYUNFlx7785ReCOZ5djqC
CsvKIDbhVRzzSyqa6X7qnDOI8tVlbwWetR5gZcKcHTIm9kiLdkmUncXkSTW7Q1ns
nd8gM7zvlM+gWE4DToD/cZklv3LySOIhQpAxYtTrj3yGX7sPIiERO+aGIUgm0UJ7
IREs5LmBh+VgmbtZ6xGfPZgBsF/JPA==
=N3II
-----END PGP SIGNATURE-----

--BsBZHYAD4IKn2cWg--
