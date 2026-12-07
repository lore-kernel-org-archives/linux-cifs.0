Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663409;
	b=ZLEZ2Mh2yIBn5DVwa7tYg6KFzH5bgmTBpS5H4gdydCcgpaZBEaPeEshFfXD21S/Ys7Pn
	 GUuDyCRTsdGgVvF/+DZn3gWYdLSNHJQN0M546a9y36uyFWMTwUSCvVskMvNI8O5SCkG6A
	 FZZBFymKTC2Vzj8/yLohsgBY+LJQ9OjFN6I26VqvB5ejKz8wISaV1BZTqluRYXmwodNsa
	 xQSGMndE5khcgCccOZUxWHxky6FDrhcnJ0LMsMEH5p1bx0umTSNvf0/FFIBQHQV0o94aJ
	 0k4MLHrTQs7XOf6X1FsXa+zHIf04OXyrNoA3H2ezCRKSN8rid357tn1wVTmNi3LGARQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663409;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JXwupoIqJeIfu0VygRS8JkcL0fHcqYAuJFfm3jFDQrY=;
	b=IwKFpNcJxbhfIJvS7YOdvTT9alGOuOAISVxukGATgr7DWGb5TThjUatD9NbcyEIrRqHu
	 wLdvH1RZBKBx69ubCJPdM9RBhO9jx8CEd0TEdLO01Wp0eR5sgd2SEdv/2BVQ9+1GAt+Mb
	 b6b+LsSyxALQuf+kiuNFo8bU3j9vobLWcWM/Z4M4H76K6yjq8sJJNDge/ArSLSf2TjMGE
	 Ecpnp2mxOSMiRiiVGtO/WfQMNVjJWgF0JezPGcR237Kt2vFif3HUQ6K+d9vxToioyg6Ra
	 oVgYaoaN7v46U3wtf/aJZEp3DecNEiO44TgjC4MKD03y9BneCZNC1fXbCr04bqbtuZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=ir1+KC2o;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PR0zrMTb;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38FD606A31F
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 17:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A38FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=ir1+KC2o;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PR0zrMTb
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 732907A02E3
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 12:10:07 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 12:10:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1796663406; x=1796749806; bh=JXwupoIqJeIfu0VygRS8J
	kcL0fHcqYAuJFfm3jFDQrY=; b=ir1+KC2ooSEOFOTLNn6hyyICDF9Weh2bTJd4b
	wu/55D0kS4zXkT9NarVoN/rcNtu9RLARsvsRr9nbzmBiI6/BVnXWI9UmkyVLR5qX
	EZyLrtw2AzxzSxQM3+o+6ksbXeMK61udl9smS1QMkwGSG9Eutakk6e5lFFSmI9b7
	Nt+Wf46AAQ2sX004YfJ6J0I01Ichz36T66+lGnYsC/D2uoPCxD+vPW4/A3OThI1b
	bQAgWzQGLOv3DNDet1Sr51TKMq8TQdEQzPYp0QeRAJITBwszUZdf/71op0LVURNK
	O0KuP+vpOuEqLDapcHUEFq8n2My4b90+cy8iE7oVaeC0B+Qqg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796663406; x=1796749806; bh=JXwupoIqJeIfu0VygRS8JkcL0fHcqYAuJFf
	m3jFDQrY=; b=PR0zrMTbLWBzb5vLoZryTMaEEnh5Pxrkwg8UF3Zo9C0DV10cqoi
	8K1MfxjE9Andt+OAGyUzB7/zrl7+F9iMdNBLYyzq2NlpMEf76rnebO0xkietDjhj
	qlXwzZS8B4XuMWL2gW9VomW8zXEHdBM4Zfh2/SCrDYofonXB4Kn2iWGzBpzoH0bw
	gHarpl56xJCNX/hX1p+EETITkCq0Ini9LmYzUCrvdCKo6uByEaWtvtn8gZaHFGjj
	BvN079+jcmGFlQ5IAoxEA+XE1asmtu2CPG16FQ1CDmSqO/Ix6ayitdv7JX6P6JkZ
	P2AH3Yh1qsZ/D9dIEGuw2F6Gtdtnlhm8w5A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796663406; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:YcoAAA/mvXLexHFu7TG75CvvVEAHw7ojq023o3ufdUymgt5
	MyHDYV5NwG4jikTzGwi+H/oFs17h0FF0tVA+Emo+LkvD8HSAKOWfeWk+UVeDjL8Z
	DixmAqi/2pUs4nQtMfK7esEwmdF3SBRjrKTcI3bJ+ygDNwqH6h2cqhsmUCUx7Mb5
	UbJ+sLz2fqLYj8P4k9CgPSchXlZyXo3fFalxtI4SDUYRPuy4FvUEMkjpaex/fQDO
	N+3VL5SaCGYaaE+Mgnf0WiNwGzPBcLN/AZElMO+Tq0ZDJv5kT48g8gRAmLNysAcn
	QVxXbkiYwzpmVnS4ZbsU/br7B6vnfCpK6jvhjPw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:elfEHssSzCH6ffLOFlJLJ523/JkK6uFTSi2rhGyvmE8=:f/aJ9+85n9+ffp+mxmdwRtdJVITREMC36pLzGZqP1mg=;
X-ME-Sender: <xms:bugWa_bzGxh4iXC1YrGY_FY45DEeXSOCGlPZ4rC8TtUclvjmQ0e71w>
    <xme:bugWa4YBxxA6_DufMQtrOQkqlQXevtyF9MKuDZekyicHIrxIocNSmyl_alTO6jQ3J
    DyvSlC-TKFWz68DuhTOopUXPEF8fyB8dm-TRQiaKZ-aekAbOPM_WUJP6g>
X-ME-Received: <xmr:bugWa4mY4LOaDbI6KMk6Ykb2A7vAS0S90LCwIo-fySNZ4TG5JhWKxibtUvJjBwCQ>
X-ME-Proxy-Cause: dmFkZTF2aK2Ghz2/uUaRdIlM1h2U0u0gbapN15tFS4OlRHTXV6fmqkTey7mGxa4kcuzB2Q
    PbtBZgbSymHypNoh8Mip632lfDMMReSO6YAJaBrwDxWT+NV0YCetS2vpzjdg6YFymII8OW
    iEKYZbFpSsfmYFIEXvMqWKSF8lsFfItiyAuRlYQgTJHRlvuH2vaRi2s0PbR++hnRbxlM63
    Me5ymqGBlMb5DX247rmI03ARY23jVsHccTpkOkJ0Lmbv/5aVEdyJRyMihHXvL3kBWCAXCZ
    MGA+m72Pz+OVRWRFbrCDAeaou3W8chuIW4MpKDAzZeta6RiomSsFvNJOGh3IKWh2nq04aH
    sCvnvLrZY0BrxfwQR6FPEwNS/Q7uCTmHJ0Ve/cj604BKWZjiJbBnf73k2EWwYRnPXfyZvc
    LnX6iTAmV7Na6vGb1KIEWLQ8Vokv+X18lUyRpRK9u6wXoIVON8lkJbMEShhlyTe1EEzOcj
    haJbZF+/T3cXtA7vv/OHfDLqQaQxsiveGbAltnWIGOX2dAfMR7OSYYR48OZr69ooROT/eV
    7dLMPxGnz+tq+pQim3HK3kdhvcENemlT+rHANKDMujP/a2JbQrOoltf8Q7bYVHMn0zsMLs
    mcgczja7OpjLTWz3dirGcasyOdGYaoETGlwPYQ8+Tr38ytIvxx9+JFSl+zAw
X-ME-Proxy: <xmx:bugWaz0GsKxLosUAYeHmysU4JVndieWc8plK4qkcdz4FZx5MbQfeGg>
    <xmx:bugWa43GjNW-1bg3oLpH_TTzBtBsxhC4QTrxxZpC673TtuoY2xolRg>
    <xmx:bugWa1oYA-qoztKSZUWQ2OwLISUILzvnnM8VBwCOnn-DzSz5jb2qIA>
    <xmx:bugWa0gPSHEBePn8dnbOAgF7Lxywc3qNgM5KdkiondZHR-qPHUTrMQ>
    <xmx:bugWa19XMSWqjgg0n-TkI9M17It93ZSowGUzHgohOHZn8LyA02Q0n0Si>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 12:10:04 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Gael Blivet <gael.blivet@gmail.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH v4] ksmbd: delete only the stream whose handle has delete-on-close
Date: Mon,  7 Dec 2026 11:09:58 -0600
Message-ID: <20261207170958.3058447-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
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

A delete-on-close open of a named stream sets a flag on the inode, not
on the handle. The next stream handle of the file to close takes the
flag and deletes its own stream, with its own credentials. So the wrong
stream can be deleted, and a user who cannot write the file can make
another user's handle delete it. A stream that is marked with
FileDispositionInformation is also removed when the marking handle
closes, while other handles of the stream are still open.

Keep the deletion mark on a stream object that all handles of the
stream share, as MS-FSA does. A delete-on-close handle marks the stream
when it closes. The last close of a marked stream removes it, with the
credentials of the handle that marked it first. A new open of a marked
stream fails with STATUS_DELETE_PENDING, and an open that must create
it still fails with STATUS_OBJECT_NAME_COLLISION.

The stream object is kept per file name, like the other state of an
open file. So a handle opened through another hard link does not see
the mark. A new mutex orders the opens of the streams of a file against
the removal of a stream, and against an overwrite that removes them.

Because the mark now belongs to the stream, some other behaviour
changes with it.

- A failed delete-on-close CREATE no longer deletes a stream that
  existed before it.
- A delete-on-close open of a stream no longer closes the disconnected
  durable handles of the file, since deleting a stream never removes
  the file.
- A stream handle reports DeletePending when any handle marked the
  stream, not only when it marked the stream itself.
- A handle with DELETE access can clear the mark that another handle of
  the stream set. Before, a handle could clear only its own mark.
- A delete-on-close or disposition request on a stream fails with
  STATUS_ACCESS_DENIED when the file permissions do not allow the
  removal. Before, the request was not checked, and the removal could
  fail at close. For an open, the check comes before the share mode
  check and the oplock break, like the other access checks.
- A stream can be removed while it has handles, by an overwrite of the
  file, through another hard link, or outside ksmbd. Its mark does not
  pass to a stream that a later open through the same file name
  creates. That open is not refused, and the handles of the removed
  stream do not remove the new stream.

Fixes: f44158485826 ("cifsd: add file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
v4:
- Patches 1 to 3 of v3 are applied, so this patch is sent alone.
- The permission check of a delete-on-close open of a stream comes
  before the share mode check and the oplock break. In v3 it came after
  them, so an open that was refused could break an oplock first.
  Sashiko reported this [1]. An open that fails this check and the
  share mode check now gets STATUS_ACCESS_DENIED.

v3:
- v2 patch 1 is folded into this patch.
- The removal keeps the credentials of the first mark.
- The stream object is allocated before the stream is created.
- A delete-on-close or disposition request on a stream fails with
  STATUS_ACCESS_DENIED when the file permissions do not allow the
  removal.
- An open that creates a stream again does not take the object of a
  removed stream with the same name.
- The stream lock is a mutex. Opens of the streams of a file take it in
  turn, from the lookup of the stream until the handle is attached. A
  close takes it only to remove a marked stream.
- A request that creates or removes a stream waits for a frozen file
  system before it takes the stream lock, so it does not hold up other
  opens of the streams of the file. The removal at close waits at the
  same point as before, after the handle has released its other state.

An open of a stream can wait for an oplock break while the handle that
holds the oplock closes with delete-on-close. That close marks the
stream. The waiting open was attached to the stream before the mark, so
it succeeds and shares the stream, and the stream is removed when its
last handle closes. ksmbd treats a file the same way. Without this
patch, that close removes the stream at once, and the waiting open
succeeds on a stream that no longer exists.

One race gives a worse result with this patch. A delete-on-close open
creates the file, and another open then creates the stream of the new
file before the delete-on-close open does. If the user of the
delete-on-close open may not write the new file, that open now fails
with STATUS_ACCESS_DENIED before the leases on the parent directory are
broken, and the new file stays. Without this patch, that open succeeds
and the leases are broken. Without the race, the open cannot create the
stream. It fails with STATUS_ACCESS_DENIED and the new file stays, with
and without this patch.

On overlayfs, a freeze of the upper file system alone is not visible
to ksmbd. The creation or the removal of a stream xattr meets the
freeze inside overlayfs and waits there for the thaw. It holds the
inode lock of the file by then, so other writes to the file wait behind
it. That is the same with and without this patch. With this patch it
also holds the stream lock, so opens of the streams of that file wait
too, also opens that only read. This is a wait and not a deadlock. The
freeze does not wait for the request, and everything continues at the
thaw.

Tested on ksmbd-for-next 5144810f9d77 with KASAN and with lockdep.
Scripts opened, marked, and closed stream handles in different orders,
also as different users. A delete-on-close open of a stream by a user
who may not write the file was refused, and the oplock of another
handle of the stream was not broken. A freeze of the file system during
a stream request did not hold up opens of the other streams of the
file. smbtorture gives the same results with and without the patch, and
lockdep and KASAN reported nothing new. The tests of v3 that hold
requests in their race windows with test delays were not run again.

This patch was developed with LLM assistance.

v1: https://lore.kernel.org/linux-cifs/20261201041029.2181504-1-icb@fastmail.org/
v2: https://lore.kernel.org/linux-cifs/20261202012941.2332340-1-icb@fastmail.org/
v3: https://lore.kernel.org/linux-cifs/20261206232750.2157914-1-icb@fastmail.org/

[1] https://sashiko.dev/#/patchset/20261206232750.2157914-1-icb%40fastmail.org

 fs/smb/server/smb2pdu.c   | 243 +++++++++++++++++++--------
 fs/smb/server/vfs.c       |  34 ++++
 fs/smb/server/vfs.h       |   2 +
 fs/smb/server/vfs_cache.c | 341 +++++++++++++++++++++++++++++++-------
 fs/smb/server/vfs_cache.h |  53 +++++-
 5 files changed, 534 insertions(+), 139 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 3b71456da4d..a9de94f1fd4 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3719,32 +3719,19 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 	return rc;
 }
 
-static noinline int smb2_set_stream_name_xattr(const struct path *path,
-					       struct ksmbd_file *fp,
-					       char *stream_name, int s_type,
-					       struct stream *stream,
-					       bool *created)
+/*
+ * Look up the xattr of a named stream, and keep its case in @stream->name.
+ * Returns 1 when the xattr has to be written, by smb2_create_stream_xattr().
+ */
+static int smb2_find_stream_xattr(const struct path *path,
+				  struct ksmbd_file *fp, char *stream_name,
+				  struct stream *stream)
 {
-	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
-	size_t xattr_stream_size;
-	char *xattr_stream_name;
 	int rc;
 
-	rc = ksmbd_vfs_xattr_stream_name(stream_name,
-					 &xattr_stream_name,
-					 &xattr_stream_size,
-					 s_type);
-	if (rc)
-		return rc;
-
-	stream->name = xattr_stream_name;
-	stream->size = xattr_stream_size;
-
 	/* Keep the existing xattr's case for subsequent writes and removal. */
-	rc = ksmbd_vfs_casexattr_len(idmap,
-				     path->dentry,
-				     xattr_stream_name,
-				     xattr_stream_size, xattr_stream_name);
+	rc = ksmbd_vfs_casexattr_len(mnt_idmap(path->mnt), path->dentry,
+				     stream->name, stream->size, stream->name);
 	if (rc >= 0)
 		return fp->cdoption == FILE_CREATE_LE ? -EEXIST : 0;
 	if (rc != -ENOENT && rc != -ENODATA)
@@ -3754,33 +3741,8 @@ static noinline int smb2_set_stream_name_xattr(const struct path *path,
 		if (!strcmp(stream_name, "AFP_AfpInfo") &&
 		    test_share_config_flag(fp->tcon->share_conf,
 					   KSMBD_SHARE_FLAG_TIME_MACHINE) &&
-		    test_tree_conn_flag(fp->tcon, KSMBD_TREE_CONN_FLAG_WRITABLE)) {
-			/*
-			 * Synthesize an empty AFP_AfpInfo xattr on first access.
-			 * type=0/creator=0 tells macOS to use the file extension
-			 * for icon and type detection.
-			 *
-			 * Scoped to TIME_MACHINE shares, matching the rest of
-			 * the AAPL series -- conn->is_aapl alone isn't a safe
-			 * gate here, since the pre-existing narrow UniqueId=0
-			 * path can also set it on ordinary, non-Time-Machine
-			 * shares whenever a Mac client happens to negotiate
-			 * AAPL there too.
-			 */
-			static const u8 afpinfo_empty[60] = {
-				'A', 'F', 'P', 0x00,	/* signature */
-				0x00, 0x00, 0x01, 0x00,	/* version */
-				[15] = 0x80,		/* backup time */
-			};
-			rc = ksmbd_vfs_setxattr(idmap, path, xattr_stream_name,
-						(void *)afpinfo_empty,
-						sizeof(afpinfo_empty),
-						XATTR_CREATE, true);
-			/* Created since the lookup, with this name */
-			if (rc == -EEXIST)
-				return 0;
-			return rc < 0 ? rc : 0;
-		}
+		    test_tree_conn_flag(fp->tcon, KSMBD_TREE_CONN_FLAG_WRITABLE))
+			return 1;
 		ksmbd_debug(SMB, "XATTR stream name lookup failed: %d\n", rc);
 		return -EBADF;
 	}
@@ -3791,18 +3753,53 @@ static noinline int smb2_set_stream_name_xattr(const struct path *path,
 
 	if (!test_tree_conn_flag(fp->tcon, KSMBD_TREE_CONN_FLAG_WRITABLE))
 		return -EACCES;
+	return 1;
+}
 
-	rc = ksmbd_vfs_setxattr(idmap, path, xattr_stream_name, NULL, 0,
-				XATTR_CREATE, true);
+/*
+ * Write the xattr of a named stream that smb2_find_stream_xattr() did not
+ * find. @werr is the result of mnt_want_write() for the mount of @path.
+ */
+static int smb2_create_stream_xattr(const struct path *path,
+				    struct ksmbd_file *fp, struct stream *stream,
+				    int werr, bool *wrote)
+{
+	/*
+	 * Synthesize an empty AFP_AfpInfo xattr on first access.
+	 * type=0/creator=0 tells macOS to use the file extension
+	 * for icon and type detection.
+	 *
+	 * Scoped to TIME_MACHINE shares, matching the rest of
+	 * the AAPL series -- conn->is_aapl alone isn't a safe
+	 * gate here, since the pre-existing narrow UniqueId=0
+	 * path can also set it on ordinary, non-Time-Machine
+	 * shares whenever a Mac client happens to negotiate
+	 * AAPL there too.
+	 */
+	static const u8 afpinfo_empty[60] = {
+		'A', 'F', 'P', 0x00,	/* signature */
+		0x00, 0x00, 0x01, 0x00,	/* version */
+		[15] = 0x80,		/* backup time */
+	};
+	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
+	bool afp = fp->cdoption == FILE_OPEN_LE;
+	void *value = afp ? (void *)afpinfo_empty : NULL;
+	size_t size = afp ? sizeof(afpinfo_empty) : 0;
+	int rc;
+
+	rc = werr ?: ksmbd_vfs_setxattr(idmap, path, stream->name, value, size,
+					XATTR_CREATE, false);
 	/* Created since the lookup, with this name */
 	if (rc == -EEXIST)
 		return fp->cdoption == FILE_CREATE_LE ? -EEXIST : 0;
 	if (rc < 0) {
+		if (afp)
+			return rc;
 		pr_err("Failed to store XATTR stream name :%d\n", rc);
 		/* smb2_open() reports -EPERM as a sharing violation */
 		return rc == -EPERM ? -EACCES : rc;
 	}
-	*created = true;
+	*wrote = true;
 	return 0;
 }
 
@@ -3822,13 +3819,42 @@ static loff_t ksmbd_stream_eof(struct ksmbd_file *fp)
 	return slen < 0 ? 0 : (loff_t)slen;
 }
 
-static int smb2_remove_smb_xattrs(const struct path *path)
+static bool smb2_is_stream_xattr(const char *name)
+{
+	return !strncmp(name, XATTR_USER_PREFIX, XATTR_USER_PREFIX_LEN) &&
+	       !strncmp(&name[XATTR_USER_PREFIX_LEN], STREAM_PREFIX,
+			STREAM_PREFIX_LEN);
+}
+
+static bool smb2_has_stream_xattrs(const struct path *path)
+{
+	char *name, *xattr_list = NULL;
+	ssize_t xattr_list_len;
+	bool found = false;
+
+	xattr_list_len = ksmbd_vfs_listxattr(path->dentry, &xattr_list);
+	for (name = xattr_list; name - xattr_list < xattr_list_len;
+	     name += strlen(name) + 1) {
+		if (smb2_is_stream_xattr(name)) {
+			found = true;
+			break;
+		}
+	}
+	kvfree(xattr_list);
+	return found;
+}
+
+/* Called with write access to the mount of @path */
+static int smb2_remove_smb_xattrs(const struct path *path,
+				  struct ksmbd_inode *ci)
 {
 	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
 	char *name, *xattr_list = NULL;
 	ssize_t xattr_list_len;
 	int err = 0;
 
+	lockdep_assert_held(&ci->m_stream_lock);
+
 	xattr_list_len = ksmbd_vfs_listxattr(path->dentry, &xattr_list);
 	if (xattr_list_len < 0) {
 		goto out;
@@ -3841,14 +3867,13 @@ static int smb2_remove_smb_xattrs(const struct path *path)
 			name += strlen(name) + 1) {
 		ksmbd_debug(SMB, "%s, len %zd\n", name, strlen(name));
 
-		if (!strncmp(name, XATTR_USER_PREFIX, XATTR_USER_PREFIX_LEN) &&
-		    !strncmp(&name[XATTR_USER_PREFIX_LEN], STREAM_PREFIX,
-			     STREAM_PREFIX_LEN)) {
-			err = ksmbd_vfs_remove_xattr(idmap, path,
-						     name, true);
+		if (smb2_is_stream_xattr(name)) {
+			err = ksmbd_vfs_remove_xattr(idmap, path, name, false);
 			if (err)
 				ksmbd_debug(SMB, "remove xattr failed : %s\n",
 					    name);
+			else
+				ksmbd_stream_removed(ci, name);
 		}
 	}
 out:
@@ -3856,7 +3881,8 @@ static int smb2_remove_smb_xattrs(const struct path *path)
 	return err;
 }
 
-static int smb2_create_truncate(const struct path *path)
+static int smb2_create_truncate(const struct path *path,
+				struct ksmbd_inode *ci)
 {
 	int rc = vfs_truncate(path, 0);
 
@@ -3865,7 +3891,16 @@ static int smb2_create_truncate(const struct path *path)
 		return rc;
 	}
 
-	rc = smb2_remove_smb_xattrs(path);
+	/* Write access comes before m_stream_lock, and only if it is needed */
+	if (!smb2_has_stream_xattrs(path))
+		return 0;
+	rc = mnt_want_write(path->mnt);
+	if (!rc) {
+		mutex_lock(&ci->m_stream_lock);
+		rc = smb2_remove_smb_xattrs(path, ci);
+		mutex_unlock(&ci->m_stream_lock);
+		mnt_drop_write(path->mnt);
+	}
 	if (rc == -EOPNOTSUPP)
 		rc = 0;
 	if (rc)
@@ -4612,7 +4647,7 @@ int smb2_open(struct ksmbd_work *work)
 	char *stream_name = NULL;
 	bool file_present = false, created = false, already_permitted = false;
 	bool app_instance_id_checked = false, app_instance_closed;
-	bool stream_created = false, overwrite = false;
+	bool stream_created = false, stream_wrote = false, overwrite = false;
 	int share_ret, need_truncate = 0;
 	u64 time, alloc_size = 0;
 	umode_t posix_mode = 0;
@@ -5412,23 +5447,63 @@ int smb2_open(struct ksmbd_work *work)
 	}
 
 	if (stream_name) {
+		struct ksmbd_inode *ci = fp->f_ci;
 		struct stream stream = {};
+		struct ksmbd_stream *st;
+		size_t xattr_size;
+		bool write = false, missing = false;
 
-		rc = smb2_set_stream_name_xattr(&path,
-						fp,
-						stream_name,
-						s_type,
-						&stream,
-						&stream_created);
+		/* Allocated first, so that no failure follows a creation */
+		st = kzalloc_obj(struct ksmbd_stream, KSMBD_DEFAULT_GFP);
+		if (!st) {
+			rc = -ENOMEM;
+			goto err_out;
+		}
+		rc = ksmbd_vfs_xattr_stream_name(stream_name, &stream.name,
+						 &xattr_size, s_type);
 		if (rc) {
-			kfree(stream.name);
+			kfree(st);
 			goto err_out;
 		}
+		stream.size = xattr_size;
+
+		mutex_lock(&ci->m_stream_lock);
+		rc = smb2_find_stream_xattr(&path, fp, stream_name, &stream);
+		if (rc == 1) {
+			int werr;
+
+			/* Write access comes before m_stream_lock */
+			mutex_unlock(&ci->m_stream_lock);
+			werr = mnt_want_write(path.mnt);
+			write = !werr;
+			mutex_lock(&ci->m_stream_lock);
+			rc = smb2_find_stream_xattr(&path, fp, stream_name,
+						    &stream);
+			if (rc == 1) {
+				missing = true;
+				rc = smb2_create_stream_xattr(&path, fp,
+							      &stream, werr,
+							      &stream_wrote);
+				/* Not for a synthesized AFP_AfpInfo */
+				stream_created = stream_wrote &&
+						 fp->cdoption != FILE_OPEN_LE;
+			}
+		}
 		/*
 		 * Attach the stream only on success, so that a failed lookup
 		 * or creation cannot delete a stream when fp is closed.
 		 */
-		fp->stream = stream;
+		if (!rc) {
+			rc = ksmbd_stream_attach(fp, &stream, missing, st);
+		} else {
+			kfree(stream.name);
+			kfree(st);
+		}
+		mutex_unlock(&ci->m_stream_lock);
+		if (write)
+			mnt_drop_write(path.mnt);
+		if (rc)
+			goto err_out;
 		file_info = FILE_CREATED;
 	}
 
@@ -5470,6 +5545,19 @@ int smb2_open(struct ksmbd_work *work)
 		goto err_out;
 	}
 
+	/*
+	 * A delete-on-close open needs the rights to remove the stream. An
+	 * open that wrote the stream already had them. Check before the share
+	 * mode check and the oplock break, like the other access checks.
+	 */
+	if (stream_name && req->CreateOptions & FILE_DELETE_ON_CLOSE_LE &&
+	    !stream_wrote &&
+	    ksmbd_vfs_may_remove_stream(&fp->filp->f_path, fp->filp->f_cred)) {
+		rsp->hdr.Status = STATUS_ACCESS_DENIED;
+		rc = -EACCES;
+		goto err_out;
+	}
+
 	if (file_present || created)
 		path_put(&path);
 
@@ -5528,7 +5616,7 @@ int smb2_open(struct ksmbd_work *work)
 	}
 
 	if (need_truncate) {
-		rc = smb2_create_truncate(&fp->filp->f_path);
+		rc = smb2_create_truncate(&fp->filp->f_path, fp->f_ci);
 		if (rc)
 			goto err_out1;
 	}
@@ -5966,6 +6054,12 @@ int smb2_open(struct ksmbd_work *work)
 			rsp->hdr.Status = STATUS_UNEXPECTED_IO_ERROR;
 
 		if (fp && !dh_info.replay) {
+			/*
+			 * Leave an existing stream as it was. A stream that
+			 * this CREATE wrote still goes through delete-on-close.
+			 */
+			if (!dh_info.reconnected && !stream_wrote)
+				fp->stream_del_on_close = false;
 			if (work->request_open == fp) {
 				ksmbd_close_fd(work, fp->volatile_id);
 				smb2_complete_request_open(work);
@@ -7486,7 +7580,7 @@ static int get_file_standard_info(struct smb2_query_info_rsp *rsp,
 
 	sinfo = (struct smb2_file_standard_info *)rsp->Buffer;
 	file_pending = ksmbd_inode_file_pending_delete(fp);
-	delete_pending = file_pending || ksmbd_fd_stream_pending_delete(fp);
+	delete_pending = file_pending || ksmbd_stream_pending_delete(fp);
 
 	if (ksmbd_stream_fd(fp) == false) {
 		sinfo->AllocationSize = cpu_to_le64(fp->allocation_size);
@@ -7559,7 +7653,7 @@ static int get_file_all_info(struct ksmbd_work *work,
 
 	ksmbd_debug(SMB, "filename = %s\n", filename);
 	file_pending = ksmbd_inode_file_pending_delete(fp);
-	delete_pending = file_pending || ksmbd_fd_stream_pending_delete(fp);
+	delete_pending = file_pending || ksmbd_stream_pending_delete(fp);
 	file_info = (struct smb2_file_all_info *)rsp->Buffer;
 
 	file_info->CreationTime = cpu_to_le64(fp->create_time);
@@ -9385,6 +9479,11 @@ static int set_file_disposition_info(struct ksmbd_work *work,
 			return -EACCES;
 		}
 
+		if (ksmbd_stream_fd(fp) &&
+		    ksmbd_vfs_may_remove_stream(&fp->filp->f_path,
+						fp->filp->f_cred))
+			return -EACCES;
+
 		if (ksmbd_has_stream_without_delete_share(fp))
 			return -ESHARE;
 
diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 47681d3f3be..3b1a2c0a4bd 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1308,6 +1308,40 @@ int ksmbd_vfs_remove_xattr(const struct mnt_idmap *idmap,
 	return err;
 }
 
+/**
+ * ksmbd_vfs_may_remove_stream() - check the right to remove a stream
+ * @path:	path of the file that has the stream
+ * @cred:	credentials that the removal will run with
+ *
+ * Apply the checks of vfs_removexattr() to the xattr of the stream, so that
+ * a deletion that would fail at close is refused when it is requested.
+ *
+ * Return:	0 if the stream may be removed, otherwise error
+ */
+int ksmbd_vfs_may_remove_stream(const struct path *path,
+				const struct cred *cred)
+{
+	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
+	struct inode *inode = d_inode(path->dentry);
+	const struct cred *saved_cred;
+	int err;
+
+	if (__mnt_is_readonly(path->mnt))
+		return -EROFS;
+	if (IS_IMMUTABLE(inode) || IS_APPEND(inode) ||
+	    HAS_UNMAPPED_ID(idmap, inode))
+		return -EPERM;
+
+	saved_cred = override_creds(cred);
+	if (S_ISDIR(inode->i_mode) && inode->i_mode & S_ISVTX &&
+	    !inode_owner_or_capable(idmap, inode))
+		err = -EPERM;
+	else
+		err = inode_permission(idmap, inode, MAY_WRITE);
+	revert_creds(saved_cred);
+	return err;
+}
+
 int ksmbd_vfs_unlink(struct file *filp)
 {
 	const struct cred *saved_cred;
diff --git a/fs/smb/server/vfs.h b/fs/smb/server/vfs.h
index 7d522aa6578..d4ddd2166db 100644
--- a/fs/smb/server/vfs.h
+++ b/fs/smb/server/vfs.h
@@ -125,6 +125,8 @@ int ksmbd_vfs_xattr_stream_name(char *stream_name, char **xattr_stream_name,
 int ksmbd_vfs_remove_xattr(const struct mnt_idmap *idmap,
 			   const struct path *path, char *attr_name,
 			   bool get_write);
+int ksmbd_vfs_may_remove_stream(const struct path *path,
+				const struct cred *cred);
 int ksmbd_vfs_kern_path(struct ksmbd_work *work, char *name,
 			unsigned int flags,
 			struct path *path, bool caseless);
diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index 6d237a30419..26cb1f12ab9 100644
--- a/fs/smb/server/vfs_cache.c
+++ b/fs/smb/server/vfs_cache.c
@@ -12,6 +12,7 @@
 #include <linux/freezer.h>
 #include <linux/dcache.h>
 #include <linux/hashtable.h>
+#include <linux/stringhash.h>
 #include <linux/jiffies.h>
 
 #include "glob.h"
@@ -29,7 +30,6 @@
 
 #define S_DEL_PENDING			1
 #define S_DEL_ON_CLS			2
-#define S_DEL_ON_CLS_STREAM		8
 
 static unsigned int inode_hash_mask __read_mostly;
 static unsigned int inode_hash_shift __read_mostly;
@@ -410,7 +410,7 @@ bool ksmbd_inode_file_pending_delete(struct ksmbd_file *fp)
 }
 
 /* Whether fp is a stream handle that marked its stream for deletion */
-bool ksmbd_fd_stream_pending_delete(struct ksmbd_file *fp)
+static bool ksmbd_fd_stream_pending_delete(struct ksmbd_file *fp)
 {
 	bool ret;
 
@@ -429,6 +429,235 @@ bool ksmbd_inode_pending_delete(struct ksmbd_file *fp)
 	       ksmbd_fd_stream_pending_delete(fp);
 }
 
+/*
+ * Whether the stream of a stream handle is marked for deletion, through any
+ * of its handles
+ */
+bool ksmbd_stream_pending_delete(struct ksmbd_file *fp)
+{
+	struct ksmbd_inode *ci = fp->f_ci;
+	bool ret;
+
+	if (!ksmbd_stream_fd(fp))
+		return false;
+
+	down_read(&ci->m_lock);
+	ret = fp->f_stream->deleted;
+	up_read(&ci->m_lock);
+	return ret;
+}
+
+static struct ksmbd_stream *ksmbd_stream_find(struct ksmbd_inode *ci,
+					      const char *name, u64 hash_len)
+{
+	struct ksmbd_stream *st;
+
+	lockdep_assert_held(&ci->m_lock);
+
+	list_for_each_entry(st, &ci->m_streams, entry) {
+		if (st->hash_len == hash_len &&
+		    !strncmp(st->name, name, hashlen_len(hash_len)))
+			return st;
+	}
+	return NULL;
+}
+
+/*
+ * Marking an unmarked stream sets the credentials and mount of the removal.
+ * Called with m_lock held for writing.
+ */
+static void ksmbd_stream_mark(struct ksmbd_stream *st, struct file *filp)
+{
+	if (st->deleted || st->removed)
+		return;
+	st->deleted = true;
+	st->del_cred = get_cred(filp->f_cred);
+	st->del_path = filp->f_path;
+	path_get(&st->del_path);
+}
+
+/* Called with m_lock held for writing. */
+static void ksmbd_stream_unmark(struct ksmbd_stream *st)
+{
+	if (!st->deleted)
+		return;
+	st->deleted = false;
+	put_cred(st->del_cred);
+	st->del_cred = NULL;
+	path_put(&st->del_path);
+}
+
+/*
+ * The xattr of the stream was removed other than by ksmbd_stream_remove().
+ * Its open handles can no longer mark it, and a stream created later with
+ * the same name gets its own state. Called with m_lock held for writing.
+ */
+static void ksmbd_stream_retire(struct ksmbd_stream *st)
+{
+	ksmbd_stream_unmark(st);
+	st->removed = true;
+	list_del_init(&st->entry);
+}
+
+/**
+ * ksmbd_stream_attach() - attach a named stream handle to the stream state
+ * @fp:		handle being opened, not on m_fp_list yet
+ * @stream:	the stream that was looked up or created for @fp
+ * @missing:	whether the xattr was missing at the lookup under m_stream_lock
+ * @new:	state allocated by the caller, used if the stream has none yet
+ *
+ * Takes over @stream->name and @new, also on failure. The caller holds
+ * m_stream_lock.
+ *
+ * Return: 0, or -EBUSY if the stream is marked for deletion. A new open of a
+ * marked stream fails, and @fp is not attached then.
+ */
+int ksmbd_stream_attach(struct ksmbd_file *fp, struct stream *stream,
+			bool missing, struct ksmbd_stream *new)
+{
+	struct ksmbd_inode *ci = fp->f_ci;
+	u64 hash_len = hashlen_string(NULL, stream->name);
+	struct ksmbd_stream *st;
+	int rc = 0;
+
+	lockdep_assert_held(&ci->m_stream_lock);
+	down_write(&ci->m_lock);
+	st = ksmbd_stream_find(ci, stream->name, hash_len);
+	if (st && missing) {
+		/*
+		 * A removal through this name takes the state off m_streams,
+		 * so the stream of this state was removed through another
+		 * hard link or outside ksmbd. The new stream gets its own
+		 * state.
+		 */
+		ksmbd_stream_retire(st);
+		st = NULL;
+	}
+	if (st && st->deleted) {
+		rc = -EBUSY;
+		goto out;
+	}
+	if (st) {
+		refcount_inc(&st->refs);
+		st->opens++;
+	} else {
+		st = new;
+		new = NULL;
+		st->name = stream->name;
+		stream->name = NULL;
+		st->hash_len = hash_len;
+		refcount_set(&st->refs, 1);
+		st->opens = 1;
+		list_add(&st->entry, &ci->m_streams);
+	}
+	fp->f_stream = st;
+	fp->stream.name = st->name;
+	fp->stream.size = stream->size;
+out:
+	up_write(&ci->m_lock);
+
+	kfree(stream->name);
+	kfree(new);
+	return rc;
+}
+
+/* An overwrite of the file removed the xattr of the stream */
+void ksmbd_stream_removed(struct ksmbd_inode *ci, const char *name)
+{
+	struct ksmbd_stream *st;
+
+	lockdep_assert_held(&ci->m_stream_lock);
+
+	down_write(&ci->m_lock);
+	st = ksmbd_stream_find(ci, name, hashlen_string(NULL, name));
+	if (st)
+		ksmbd_stream_retire(st);
+	up_write(&ci->m_lock);
+}
+
+/*
+ * Close of a named stream handle. Delete-on-close marks the stream. If fp is
+ * still on m_fp_list, it leaves it in the same step, so an open sees fp until
+ * the stream is marked, and not after. Returns true when this was the last
+ * open of a marked stream. The stream then stays on m_streams, so that new
+ * opens are refused until ksmbd_stream_remove() removes it. An open that
+ * attaches before the mark shares the stream. One that attaches after it is
+ * refused.
+ */
+static bool ksmbd_stream_close(struct ksmbd_file *fp)
+{
+	struct ksmbd_inode *ci = fp->f_ci;
+	struct ksmbd_stream *st = fp->f_stream;
+	bool remove = false;
+
+	down_write(&ci->m_lock);
+	if (fp->stream_del_on_close)
+		ksmbd_stream_mark(st, fp->filp);
+	list_del_init(&fp->node);
+	if (!--st->opens) {
+		remove = st->deleted;
+		if (!remove)
+			list_del_init(&st->entry);
+	}
+	up_write(&ci->m_lock);
+	return remove;
+}
+
+/*
+ * Remove the stream that ksmbd_stream_close() left marked, once fp has
+ * released its other state, as for the deletion of a file. Freeze protection
+ * comes first, so that a freeze is not waited for with m_stream_lock.
+ */
+static void ksmbd_stream_remove(struct ksmbd_file *fp)
+{
+	struct ksmbd_inode *ci = fp->f_ci;
+	struct ksmbd_stream *st = fp->f_stream;
+	struct super_block *sb = file_inode(fp->filp)->i_sb;
+	const struct cred *saved_cred;
+	bool remove;
+	int err;
+
+	sb_start_write(sb);
+	mutex_lock(&ci->m_stream_lock);
+	/* An overwrite or a new stream of this name may have unmarked it */
+	down_read(&ci->m_lock);
+	remove = st->deleted;
+	up_read(&ci->m_lock);
+	if (remove) {
+		err = mnt_get_write_access(st->del_path.mnt);
+		if (!err) {
+			saved_cred = override_creds(st->del_cred);
+			err = ksmbd_vfs_remove_xattr(mnt_idmap(st->del_path.mnt),
+						     &st->del_path, st->name,
+						     false);
+			revert_creds(saved_cred);
+			mnt_put_write_access(st->del_path.mnt);
+		}
+		if (err)
+			pr_err("remove xattr failed : %s\n", st->name);
+	}
+	down_write(&ci->m_lock);
+	list_del_init(&st->entry);
+	up_write(&ci->m_lock);
+	mutex_unlock(&ci->m_stream_lock);
+	sb_end_write(sb);
+}
+
+static void ksmbd_stream_put(struct ksmbd_file *fp)
+{
+	struct ksmbd_stream *st = fp->f_stream;
+
+	/* ksmbd_stream_close() or ksmbd_stream_remove() took it off m_streams */
+	if (!refcount_dec_and_test(&st->refs))
+		return;
+	if (st->deleted) {
+		put_cred(st->del_cred);
+		path_put(&st->del_path);
+	}
+	kfree(st->name);
+	kfree(st);
+}
+
 void ksmbd_set_inode_pending_delete(struct ksmbd_file *fp)
 {
 	struct ksmbd_inode *ci = fp->f_ci;
@@ -484,11 +713,19 @@ void ksmbd_fd_set_delete_on_close(struct ksmbd_file *fp,
 {
 	struct ksmbd_inode *ci = fp->f_ci;
 
+	if (ksmbd_stream_fd(fp)) {
+		/*
+		 * Set only by the initial CREATE, cleared again if that CREATE
+		 * fails on an existing stream, and read only at final close.
+		 * The opener holds a reference, so the read cannot race with
+		 * these writes.
+		 */
+		fp->stream_del_on_close = true;
+		return;
+	}
+
 	down_write(&ci->m_lock);
-	if (ksmbd_stream_fd(fp))
-		ci->m_flags |= S_DEL_ON_CLS_STREAM;
-	else
-		ci->m_flags |= S_DEL_ON_CLS;
+	ci->m_flags |= S_DEL_ON_CLS;
 	up_write(&ci->m_lock);
 }
 
@@ -498,32 +735,43 @@ void ksmbd_fd_set_delete_on_close(struct ksmbd_file *fp,
  * deleting a single alternate data stream (e.g. AFP_AfpInfo) deletes
  * the entire file's data along with it.
  *
- * This is tracked on fp itself (stream_del_pending), not the shared
- * ksmbd_inode: the inode-wide S_DEL_ON_CLS_STREAM flag used by
- * ksmbd_fd_set_delete_on_close() can't record *which* stream should be
- * deleted, so if a different stream handle on the same file closed
- * first, it would delete the wrong stream.
+ * The mark is kept on the stream state that the handles of the stream
+ * share, see struct ksmbd_stream.
  */
 void ksmbd_fd_set_delete_pending(struct ksmbd_file *fp)
 {
-	if (ksmbd_stream_fd(fp)) {
-		spin_lock(&fp->f_lock);
-		fp->stream_del_pending = true;
-		spin_unlock(&fp->f_lock);
-	} else {
+	struct ksmbd_inode *ci = fp->f_ci;
+
+	if (!ksmbd_stream_fd(fp)) {
 		ksmbd_set_inode_pending_delete(fp);
+		return;
 	}
+
+	spin_lock(&fp->f_lock);
+	fp->stream_del_pending = true;
+	spin_unlock(&fp->f_lock);
+
+	down_write(&ci->m_lock);
+	ksmbd_stream_mark(fp->f_stream, fp->filp);
+	up_write(&ci->m_lock);
 }
 
 void ksmbd_fd_clear_delete_pending(struct ksmbd_file *fp)
 {
-	if (ksmbd_stream_fd(fp)) {
-		spin_lock(&fp->f_lock);
-		fp->stream_del_pending = false;
-		spin_unlock(&fp->f_lock);
-	} else {
+	struct ksmbd_inode *ci = fp->f_ci;
+
+	if (!ksmbd_stream_fd(fp)) {
 		ksmbd_clear_inode_pending_delete(fp);
+		return;
 	}
+
+	spin_lock(&fp->f_lock);
+	fp->stream_del_pending = false;
+	spin_unlock(&fp->f_lock);
+
+	down_write(&ci->m_lock);
+	ksmbd_stream_unmark(fp->f_stream);
+	up_write(&ci->m_lock);
 }
 
 static void ksmbd_inode_hash(struct ksmbd_inode *ci)
@@ -550,7 +798,9 @@ static int ksmbd_inode_init(struct ksmbd_inode *ci, struct ksmbd_file *fp)
 	ci->m_fattr = 0;
 	INIT_LIST_HEAD(&ci->m_fp_list);
 	INIT_LIST_HEAD(&ci->m_op_list);
+	INIT_LIST_HEAD(&ci->m_streams);
 	init_rwsem(&ci->m_lock);
+	mutex_init(&ci->m_stream_lock);
 	ci->m_de = fp->filp->f_path.dentry;
 	return 0;
 }
@@ -591,6 +841,7 @@ static struct ksmbd_inode *ksmbd_inode_get(struct ksmbd_file *fp)
 
 static void ksmbd_inode_free(struct ksmbd_inode *ci)
 {
+	WARN_ON_ONCE(!list_empty(&ci->m_streams));
 	ksmbd_inode_unhash(ci);
 	kfree(ci);
 }
@@ -631,49 +882,10 @@ void ksmbd_release_inode_hash(void)
 static void __ksmbd_inode_close(struct ksmbd_file *fp)
 {
 	struct ksmbd_inode *ci = fp->f_ci;
-	int err;
 	struct file *filp;
 
 	filp = fp->filp;
 
-	if (ksmbd_stream_fd(fp)) {
-		bool remove_stream_xattr = false;
-
-		down_write(&ci->m_lock);
-		if (ci->m_flags & S_DEL_ON_CLS_STREAM) {
-			ci->m_flags &= ~S_DEL_ON_CLS_STREAM;
-			remove_stream_xattr = true;
-		}
-		up_write(&ci->m_lock);
-
-		/*
-		 * Per-handle delete-pending from ksmbd_fd_set_delete_pending()
-		 * (FileDispositionInformation on this stream) -- separate from
-		 * the inode-wide flag above, which only ever meant "some
-		 * stream on this file" with no way to say which one.
-		 */
-		spin_lock(&fp->f_lock);
-		if (fp->stream_del_pending) {
-			fp->stream_del_pending = false;
-			remove_stream_xattr = true;
-		}
-		spin_unlock(&fp->f_lock);
-
-		if (remove_stream_xattr) {
-			const struct cred *saved_cred;
-
-			saved_cred = override_creds(filp->f_cred);
-			err = ksmbd_vfs_remove_xattr(file_mnt_idmap(filp),
-						     &filp->f_path,
-						     fp->stream.name,
-						     true);
-			revert_creds(saved_cred);
-			if (err)
-				pr_err("remove xattr failed : %s\n",
-				       fp->stream.name);
-		}
-	}
-
 	down_write(&ci->m_lock);
 	/* Promote S_DEL_ON_CLS to S_DEL_PENDING when close */
 	if (ci->m_flags & S_DEL_ON_CLS) {
@@ -953,9 +1165,12 @@ static void ksmbd_file_lock_clear(struct ksmbd_file *fp)
 static void __ksmbd_close_fd(struct ksmbd_file_table *ft, struct ksmbd_file *fp)
 {
 	struct file *filp;
+	bool stream_remove = false;
 
 	fd_limit_close();
 	ksmbd_remove_durable_fd(fp);
+	if (ksmbd_stream_fd(fp))
+		stream_remove = ksmbd_stream_close(fp);
 	__ksmbd_remove_fd(ft, fp);
 
 	close_id_del_oplock(fp);
@@ -963,6 +1178,8 @@ static void __ksmbd_close_fd(struct ksmbd_file_table *ft, struct ksmbd_file *fp)
 
 	/* Remove lookup entries before dropping the file's inode reference. */
 	ksmbd_file_lock_clear(fp);
+	if (stream_remove)
+		ksmbd_stream_remove(fp);
 	__ksmbd_inode_close(fp);
 	if (!IS_ERR_OR_NULL(filp))
 		fput(filp);
@@ -982,7 +1199,7 @@ static void __ksmbd_close_fd(struct ksmbd_file_table *ft, struct ksmbd_file *fp)
 	}
 
 	if (ksmbd_stream_fd(fp))
-		kfree(fp->stream.name);
+		ksmbd_stream_put(fp);
 	ksmbd_share_config_put(fp->share_conf);
 	kfree(fp->owner.name);
 
@@ -1018,7 +1235,7 @@ bool ksmbd_close_disconnected_durable_delete_on_close(struct dentry *dentry)
 		return false;
 
 	down_write(&ci->m_lock);
-	if (ci->m_flags & (S_DEL_ON_CLS | S_DEL_ON_CLS_STREAM | S_DEL_PENDING)) {
+	if (ci->m_flags & (S_DEL_ON_CLS | S_DEL_PENDING)) {
 		list_for_each_entry_safe(fp, tmp, &ci->m_fp_list, node) {
 			if (fp->conn || !fp->is_durable ||
 			    fp->f_state != FP_INITED)
diff --git a/fs/smb/server/vfs_cache.h b/fs/smb/server/vfs_cache.h
index 54b5b65ee9e..9c847b4af02 100644
--- a/fs/smb/server/vfs_cache.h
+++ b/fs/smb/server/vfs_cache.h
@@ -9,6 +9,7 @@
 #include <linux/file.h>
 #include <linux/fs.h>
 #include <linux/mutex.h>
+#include <linux/refcount.h>
 #include <linux/rwsem.h>
 #include <linux/spinlock.h>
 #include <linux/idr.h>
@@ -66,6 +67,32 @@ struct stream {
 	loff_t pos;
 };
 
+/*
+ * State of a named stream that its handles share, so that a deletion mark
+ * holds for all of them (MS-FSA Stream.IsDeleted). Like ksmbd_inode, it is
+ * kept per file name. It is on ksmbd_inode.m_streams while it has opens,
+ * and after a last close that found it marked, until the removal. It leaves
+ * earlier when its xattr is removed otherwise. entry, opens and the mark are
+ * protected by m_lock. Once opens is zero, only holders of m_stream_lock can
+ * unmark it.
+ */
+struct ksmbd_stream {
+	struct list_head	entry;
+	/* Attached handles. The last of them frees the object at its close. */
+	refcount_t		refs;
+	/* Attached handles whose close has not run yet */
+	unsigned int		opens;
+	u64			hash_len;
+	/* The xattr name, which is stream.name of every attached handle */
+	char			*name;
+	bool			deleted;
+	/* The xattr was removed while the stream had opens */
+	bool			removed;
+	/* Credentials and path of the handle that marked the stream */
+	const struct cred	*del_cred;
+	struct path		del_path;
+};
+
 struct ksmbd_inode {
 	struct rw_semaphore		m_lock;
 	atomic_t			m_count;
@@ -77,6 +104,17 @@ struct ksmbd_inode {
 	struct hlist_node		m_hash;
 	struct list_head		m_fp_list;
 	struct list_head		m_op_list;
+	/* Named streams with open handles, struct ksmbd_stream */
+	struct list_head		m_streams;
+	/*
+	 * Held by an open of a named stream from its lookup of the xattr until
+	 * it is attached, by the removal of a marked stream at close, and by an
+	 * overwrite that removes the streams.
+	 * Taken after freeze protection when that is needed, so that a freeze
+	 * is not waited for with it, and before m_lock and the inode lock of
+	 * an xattr operation.
+	 */
+	struct mutex			m_stream_lock;
 	struct oplock_info		*m_opinfo;
 	__le32				m_fattr;
 };
@@ -140,14 +178,16 @@ struct ksmbd_file {
 	char				app_instance_id[16];
 
 	struct stream			stream;
+	struct ksmbd_stream		*f_stream;
+	/* Delete-on-close of a named stream, applied when the handle closes */
+	bool				stream_del_on_close;
 	struct list_head		node;
 	struct list_head		blocked_works;
 	struct list_head		lock_list;
 	/*
-	 * Per-handle FileDispositionInformation delete-pending state for a
-	 * stream handle -- separate from ksmbd_inode's inode-wide m_flags,
-	 * which have no way to record which stream on a multi-stream file
-	 * was actually marked for deletion. See ksmbd_fd_set_delete_pending().
+	 * FileDispositionInformation set through this stream handle. It
+	 * matters only for the durable reconnect. The deletion follows
+	 * f_stream.
 	 */
 	bool				stream_del_pending;
 
@@ -269,8 +309,11 @@ enum KSMBD_INODE_STATUS {
 
 int ksmbd_query_inode_status(struct dentry *dentry);
 bool ksmbd_inode_file_pending_delete(struct ksmbd_file *fp);
-bool ksmbd_fd_stream_pending_delete(struct ksmbd_file *fp);
 bool ksmbd_inode_pending_delete(struct ksmbd_file *fp);
+bool ksmbd_stream_pending_delete(struct ksmbd_file *fp);
+int ksmbd_stream_attach(struct ksmbd_file *fp, struct stream *stream,
+			bool missing, struct ksmbd_stream *new);
+void ksmbd_stream_removed(struct ksmbd_inode *ci, const char *name);
 void ksmbd_set_inode_pending_delete(struct ksmbd_file *fp);
 void ksmbd_clear_inode_pending_delete(struct ksmbd_file *fp);
 void ksmbd_fd_set_delete_on_close(struct ksmbd_file *fp,

base-commit: 5144810f9d7777c81c7120f7bb2850d9f5df0bea
-- 
2.47.3

