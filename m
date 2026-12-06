Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796519794;
	b=yGI8atb4jKWNy5+IWj/Y3JbscOUIj93a+/ogE/vH++z5VehszghBDyUMfJHFOgBjkLuH
	 EcYEpTi1lx/JXlLE0Hi+BMTG6uuDexUiQFStqDRXOIanRJSplX0e4X9f0PJQyRIGOm/Zf
	 E5Rh8C6y9XQOyYK0VBdiN/xLu4Q7ygRBKDmGP/vfWXY0pxQLOpaZMNuAqZ4DqT8DgvWEs
	 CdcNZT0cUuaUVdxnbmsRHgv4JdZ3sq0HlwYAp5vmTNk3+Jxh02PtxfPRVQS2ikVdfF9Wd
	 38ydzOVUgAGHHy7355aVe+0mihhvkOaLnTbAOOaidB9u1gKqeDnW+MPVmEKHUlh0Llg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796519794;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zTmeLb9R/sJDB247F0QanD1urk/3O/7EA/6emhC65eU=;
	b=sKTvEbAJK2FXRPwRXhWg7tFlRx0aDtqrozLavKN9nIv4ZvKE0ww928zmKdfdrmUULvey
	 /ezBAOwSNmpUBsMbMzLM+r35wtgWKM+1FXYvVVp5yz/GSIx97iWKNg5kvGkSgj+CNQLnd
	 vDHu7ttewlxkYurfBdmNgdVOFxjUDetMSBl5JUo/M0X5RZhs72qCA6fntGjElM/QfP/jg
	 kk9cOCHkEqOQkPPq9aLfsnxSfdMiCyG8ACFtiF4jIMbhbIhq2/ld0swj4E3bMRsEdYtDu
	 6QAkyugL131qUl7vQ3FCuvKlvgVR2/vgr5/UMfHFO/WEBVWABVqV6uwo4jSBq9zFKbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVL8y31D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AEC606A31F;
	Sun,  6 Dec 2026 01:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVL8y31D
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796519794;
	b=SRpJfyrybxpcQPTpKpvT0b7odEKheYEDY/sokwcN9B21Ih35c1P8DgLiV6UlDaVwNsBK
	 LJ4/6tBAzR1ZThbVTHDq6dF+/VkQswtEKSwK7UQS9ZOlpQewWHFdUMB01adNPyISHFs5f
	 h84ScP8hKPhp34XCoeZuVNtc7/Gvzv139K4IOCO0HUpsDDLWGYpzlJ6zW4kAl8Sd599fa
	 L3/46iVMme2Ou8elfhfClImQWCzvs6ZCa9wHKN7UEFXWt/dLCJK+5ZI8XDX066l7kzg6Z
	 f+GYb1k/STbGR8n7Ed28s0AqBa9rVdDJAi5feLWpIn/g/VGnpkbkobC+XmbeMfsqGGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796519794;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zTmeLb9R/sJDB247F0QanD1urk/3O/7EA/6emhC65eU=;
	b=e5qoGfUyOQsFDWEs0FtFzsjbFp1XaYAL9A1qnGrKAKq+3zRp4/A6FqoiO+VTes8R1Y4y
	 iJmmWybZqRIhQe3lYlLo7TpmrDf1/otu3+LAODR8+AXbegZCtSRnbBbZ7lBOex5qtNGaZ
	 6UMmdek0MvRtehmsUS+qQQ3wsFaenPFLU00eTWozUxUgRfxsVhr9Mhl8FBrXmEKailAK4
	 9mRTFKOD0rxvofNptxOLb9uGqvsazk1HuxvgHuvvC0KE34sztJAm/f0uYZ1OFfAI5Mh1R
	 o8btZELwg5lCiJSktYF4hZWdlUJKfK5SpHYaocrNV5xNxOCA/3qoda7Dm+qqD/w98qw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7947B1F0092B;
	Sun,  6 Dec 2026 01:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796519794;
	bh=zTmeLb9R/sJDB247F0QanD1urk/3O/7EA/6emhC65eU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=LVL8y31DD3LAC2MtMhEuwx6zx476jqqJLurE+QBorTi+SMXcjTGhXeUVQp/GBx9dR
	 1Rm86B4so9x5z4ig+VdluFZTDfbMFupnAmiU+88sdtzg3c0lBaXP28Q3Lrh6X8YDnv
	 iZ+4BqCrGjv5uAVaF2yT/Kdjw4RvW0WM8g6QAeWJexnStzySESPG8cXIEwkYZzrP4n
	 kdTZ4NJI14NuWGA54FYdrB5q8IjQy1j3X4l3eCEESxOAcCL5YRTQeDrkXkxCtdhNX7
	 aKAkmsbXgffBvZ5LHgMD1mX51Lv4zgy40MQlV8iYH+ewizx+5iJ8d1E036NrKnv9iE
	 PsBCVmlgZiz0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBA6F5053D;
	Sun,  6 Dec 2026 01:16:32 +0000 (UTC)
From: Muhammad Abdullah via B4 Relay <devnull+abdullahamjaduae.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 20:16:29 -0500
Subject: [PATCH] smb: common: compress: fix LZ77 match length on big-endian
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
Message-Id: <20261205-smb-lz77-be-match-len-v1-1-7482ced37d0a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQqAIBAAvxJ7biEXSugr0cF0ywWz0Igo+nvSZ
 WAOMw9kTsIZ+uqBxKdk2WIRVVdgvYkLo7jiQA11ipoW8zphuLXGiXE1h/UYOCIZS2YuUNpBaff
 Es1z/dxjf9wOFC59NZwAAAA==
X-Change-ID: 20261205-smb-lz77-be-match-len-2ac2afac217d
To: Namjae Jeon <linkinjeon@kernel.org>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
 ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
 Paulo Alcantara <pc@manguebit.org>, 
 Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
 Shyam Prasad N <sprasad@microsoft.com>, 
 Bharath SM <bharathsm@microsoft.com>, David Howells <dhowells@redhat.com>, 
 Steve French <stfrench@microsoft.com>
Cc: linux-cifs@vger.kernel.org, samba-technical@lists.samba.org, 
 Enzo Matsumiya <ematsumiya@suse.de>, stable@vger.kernel.org, 
 Muhammad Abdullah <abdullahamjaduae@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796519792; l=3645;
 i=abdullahamjaduae@gmail.com; s=20261205; h=from:subject:message-id;
 bh=EU1O/DLWiw94V8f6+hIJ4x70r0SRhD55eQNrtt4K4u0=;
 b=FLCF5H8Zl9iMIyU8Ec89AQ43yfvuAYp1OyaBtV8s2u/kYDs2UidWut6cfqrX4uPKSz+Ae2AsI
 xJHYyzoEL+xC/ez+Xn8KkWAfjZ5mbZcx8HUfWi+EcEGAPiNqr/gw7Ma
X-Developer-Key: i=abdullahamjaduae@gmail.com; a=ed25519;
 pk=ciHWxWm/8OnINg1pprAtCvXKv2Qn3wsuv3UxsnfA078=
X-Endpoint-Received: by B4 Relay for abdullahamjaduae@gmail.com/20261205
 with auth_id=1758
X-Original-From: Muhammad Abdullah <abdullahamjaduae@gmail.com>
Reply-To: abdullahamjaduae@gmail.com
Content-Transfer-Encoding: 7bit

From: Muhammad Abdullah <abdullahamjaduae@gmail.com>

lz77_match_len() XORs two native-endian 64-bit reads and uses
count_trailing_zeros() on the result to find how many leading bytes of
the two windows are equal. This is only correct on little-endian. On
big-endian the trailing zero bits belong to the last bytes in memory, so
the function returns the number of equal bytes at the end of the 8-byte
window instead. That number can be smaller than the 4 bytes the caller
has already verified to match.

A length below 3 underflows in lz77_encode_match() ("len -= 3") and is
encoded as a maximum-size match token of 9 or 10 bytes, while srcp only
advances by 0 to 2 bytes. smb_lz77_compress() does not bounds check @dst
because the output is assumed to never exceed
smb_lz77_compressed_alloc_size(). That assumption no longer holds, so on
big-endian the compressor writes past the end of the destination buffer,
and the stream it produces is corrupt.

ksmbd calls smb_lz77_compress() to compress SMB2 READ responses for any
SMB 3.1.1 client that negotiated LZ77 and sets
SMB2_READFLAG_REQUEST_COMPRESSED, on every architecture. A client that
can read a file whose contents it controls can therefore trigger the
out-of-bounds write on a big-endian server.

cifs.ko reaches the same code for SMB2 WRITE requests when
CONFIG_CIFS_COMPRESSION is enabled and compression was negotiated for
the mount.

Read the windows as little-endian, so that the least significant byte is
always the first byte in memory. Generated code is unchanged on
little-endian.

The problem was found by building lz77.c unmodified for s390x and
running it in user space under qemu-s390x, with the destination buffer
sized by smb_lz77_compressed_alloc_size(). A structured input of about
50 KB caused more than 200 KB to be written past the end of the
destination, and most pseudo-random inputs failed to round-trip through
smb_lz77_decompress(). With this patch the same tests show no
out-of-bounds writes and every compressed buffer round-trips, on s390x
and on arm64. The fix has not been tested in a running big-endian
kernel. A reproducer is available to maintainers on request.

The LZ77 flag accumulator is also shifted by its full width on 32-bit
builds. That is a separate problem, reported in the Link below, and is
not addressed here.

The analysis, the test harness and this patch were produced with the
help of an AI coding assistant (Claude Code).

Fixes: 94ae8c3fee94 ("smb: client: compress: LZ77 code improvements cleanup")
Link: https://lore.kernel.org/linux-cifs/20260709173019.36808-1-acharyalaxman8848@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Muhammad Abdullah <abdullahamjaduae@gmail.com>
---
 fs/smb/common/compress/lz77.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/smb/common/compress/lz77.c b/fs/smb/common/compress/lz77.c
index c915b114a..03836a140 100644
--- a/fs/smb/common/compress/lz77.c
+++ b/fs/smb/common/compress/lz77.c
@@ -56,7 +56,12 @@ static __always_inline u32 lz77_read32(const u32 *ptr)
 
 static __always_inline u64 lz77_read64(const u64 *ptr)
 {
-	return get_unaligned(ptr);
+	/*
+	 * lz77_match_len() counts trailing zero bits of the XOR of two reads to
+	 * find the number of equal leading bytes, which requires the first byte
+	 * in memory to be the least significant one.
+	 */
+	return get_unaligned_le64(ptr);
 }
 
 static __always_inline void lz77_write8(u8 *ptr, u8 v)

---
base-commit: 28a23309c8e40d651faf4cc3cc9b71458a11b987
change-id: 20261205-smb-lz77-be-match-len-2ac2afac217d

Best regards,
-- 
Muhammad Abdullah <abdullahamjaduae@gmail.com>


