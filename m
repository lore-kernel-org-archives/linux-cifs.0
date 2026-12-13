Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150896;
	b=lxUNToSd9PoXJyxDhBvCYsc50DIf2lXNX6MB9pR2pgbMvxayCBZdjweW+iUZJ/TkVjbX
	 ujdUbAJmQtFC8VNwAcjlNuGVxxd3l8+y5tSH+NU+79lql50SIJdURIMbwfTBANgTHHt/D
	 2/GP03YVMIGjUtzQprl/ZuS4DEUxGERksNNFZU+OABA5ppa2m/ZHL4IFgSOhG+OE3kH7b
	 t/H/DzjLsriDUK09gZ6XoqGtNP98yL+FoV50fsyfW3IUhgYwOJfC7D6ki63ISvr6geORG
	 TeWEYArkzXTIvOuqp/PTQAJTan4BvSRyJ8vu86x9CCuy7k/ptSkB32M46khrvBCRcew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150896;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bziXQN06Y6/tBb1gluDbw6nPjL3JwHjprjzdzWUmArA=;
	b=KlwpHK80P6ppvmM+7rRP9MQUs9posJ3O71BJPL7QvErd4TVQOFpGNRRwT8fga8qaPeu1
	 pkgAOOww5BuTxOtRziDIc/0J1KZnbtUt2q3DRwni4CuN/MZ/T9v3zU1ju1zxqkbZCoC1I
	 Krj1H2YC3VPQYUtHRkd0Ja9L8PfV8eor98eQdI48Sv5kh0QTwCwQ/jem4p7DHKm0pVYHI
	 nje6AqxHQ2/71WXWyXmWLrw7p7T9MU+Dl0LrzY+q5zmd7s6Fmo5hgvpbFJz74jbrSb+EB
	 TC5I4PDl0OtXNI+v1JS4WfD55YspCNfa8l5eexoLd/x1rFG5YZFxPJLqjTYJAV24yMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=tcaWg7J5;
	arc=none smtp.remote-ip=95.215.58.109
Received: from mta1.migadu.com (out-109.mta1.migadu.com [95.215.58.109])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5599606B2AE
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 08:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5599606B2AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=tcaWg7J5
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=P3UO/9QU7HsvkJ34gpxpGSyhweNR/LEp3pgWprHEq7U=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797150893; v=1; x=1797755693;
 b=tcaWg7J5rjGjl99A2l1wEplATUeHUxK/OvtFNloiRRa/14pjuBKVrBF04CHI9v5HCcCISTw0
 8MiOQovXnCgjmwcTiCY7eZAp94Mcq3MX464eZJIxPviXC39DXTWisqfQ9AKWS8gdiZrsejz9nsl
 VqZPQJ/sOju4vaY8S/tMiXQG09YyMuM/cBtKdagI8/gPeXHftymivdfC2sVoyG7dk/1SUT76jk8
 XOvpN9wUDXuZUrmorn1AbMfnTjEomf9jSzuAIvUj0weYaRQqxc0uLvseMyBX49xjru3jBSqgy2t
 KW9Ys7IXbOAewWQvwl3AjRXBBpjHUFUIQDlfwcyX+GisQ==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 899cff86ae300241;
	Sun, 13 Dec 2026 08:34:53 +0000
X-Mizu-Trace-ID: 899cff86ae300241
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [RFC PATCH 3/5] smb/server: use small reply buffers for fixed-size FSCTLs
Date: Sun, 13 Dec 2026 08:34:22 +0000
Message-ID: <20261213083424.422715-4-chenxiaosong@chenxiaosong.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213083424.422715-1-chenxiaosong@chenxiaosong.com>
References: <20261213083424.422715-1-chenxiaosong@chenxiaosong.com>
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

From: ChenXiaoSong <chenxiaosong@kylinos.cn>

Test steps (client):

  mount -t cifs //$server_ip/test /mnt -o vers=3.1.1,nohandlecache,noposix # or posix
  dd if=/dev/urandom of=src bs=4096 count=1000 conv=fsync status=none
  args=$(awk 'BEGIN {
      for (i = 0; i < 1000; i++)
          printf " -c \"copy_range -s %d -d %d -l 4096 src\"", i*4096, i*4096
  }')
  hyperfine --shell=bash --warmup 1 --runs 5 \
      --prepare 'dd if=/dev/zero of=dst bs=4096 count=1000 conv=fsync status=none' \
      -n copy_file_range \
      "for i in {1..10}; do xfs_io $args dst || exit 1; done"

Test results:

  Mount      Before (s)  After (s)  Change
  noposix    12.343      10.063     -18.47%
  posix      12.607      10.275     -18.50%

Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 2b63c325cab4..b3638dc58e32 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1051,6 +1051,30 @@ static size_t smb2_rsp_bound(const struct smb_version_values *vals,
 	case SMB2_CLOSE:
 		*req_size = sizeof(struct smb2_close_req);
 		break;
+	case SMB2_IOCTL: {
+		const struct smb2_ioctl_req *req = (const void *)hdr;
+
+		*req_size = sizeof(*req);
+		if (len < *req_size)
+			return 0;
+		/* These FSCTLs return at most a 64-byte object ID buffer. */
+		switch (le32_to_cpu(req->CtlCode)) {
+		case FSCTL_GET_COMPRESSION:
+		case FSCTL_SET_COMPRESSION:
+		case FSCTL_CREATE_OR_GET_OBJECT_ID:
+		case FSCTL_VALIDATE_NEGOTIATE_INFO:
+		case FSCTL_SRV_REQUEST_RESUME_KEY:
+		case FSCTL_SRV_COPYCHUNK:
+		case FSCTL_SRV_COPYCHUNK_WRITE:
+		case FSCTL_SET_SPARSE:
+		case FSCTL_SET_ZERO_DATA:
+		case FSCTL_FILE_LEVEL_TRIM:
+		case FSCTL_DUPLICATE_EXTENTS_TO_FILE:
+			return min_payload;
+		default:
+			return 0;
+		}
+	}
 	case SMB2_QUERY_DIRECTORY: {
 		const struct smb2_query_directory_req *req = (const void *)hdr;
 
@@ -1135,9 +1159,6 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 	size_t sz = smb2_min_rsp_size(vals, hdr->Command), pad_sz = 0;
 	int cmd = le16_to_cpu(hdr->Command);
 
-	if (cmd == SMB2_IOCTL_HE)
-		sz = large_sz;
-
 	if (cmd == SMB2_QUERY_INFO_HE) {
 		struct smb2_query_info_req *req;
 
@@ -1165,7 +1186,7 @@ int smb2_allocate_rsp_buf(struct ksmbd_work *work)
 		 * Leave room for the padding. kvzalloc() zeroes it.
 		 */
 		pad_sz = ALIGN(sz - sizeof(__be32), 8) - (sz - sizeof(__be32));
-	} else if (cmd == SMB2_QUERY_DIRECTORY_HE) {
+	} else if (cmd == SMB2_QUERY_DIRECTORY_HE || cmd == SMB2_IOCTL_HE) {
 		unsigned int len = get_rfc1002_len(work->request_buf);
 		unsigned int req_size;
 		size_t bound = smb2_rsp_bound(vals, hdr, len, &req_size);
-- 
2.55.0

