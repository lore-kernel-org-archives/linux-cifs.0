Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499796;
	b=ZvgZzAb0mXQCY5xl6sDSOd8D/QUn67DSIsRG2P+sLfh7IeQDVI+kRB9qtZ5ryotoLYOd
	 VxXmT5mHTfBGFc8j/Dm0mUo5vrk6ljcWlg3R2oqXUIaC2kquZR+g0LH2PrO9/YH8XfeEi
	 zcnqYXntjE9g+aeWdlMGDJWQ18Xctip5xIXwb+LVB+EFH0hUO6cF2mj/FL2zh67xRF1Zc
	 qEr18bBqWgpWCf39ZjpLzuJwLWo9Q6GE2zIJbMGD7DcM0vRX4O47deMaRjxttUJrCxBKM
	 cUc90ym9qQtVqjNMFYQm7eCLr7grEsLsrVt8Ahc1GABOWgZBUG1fnhQFrE5WXNkjQng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P7PePPR84IwmeXIUdecbGZGwSIpY+Q6updy7uvl+jpY=;
	b=Wkm6udqCfgb5ynwhAsRLI3E5UBSmelTjadxScDiX0YrBoxSKYdewPdpzJ349gO8In5Nn
	 HkQA2u/M0kf/yIktOUIOYGREBhRyyRhZBpF25KMUIy1e1xh03Q4OGyl8ItUExkEKxYVqj
	 G+3vxu263PTPyCAfPnVTsir/JvCk60sElEBSrDxYIy1kWpocDaoWcIbenBYai03rI4GGm
	 4EH2yXyAHPI5suzHRzdqZZEGnheVKGUgWe3v0Oqyxa/mAjolza1u40n537bLoHroysy+0
	 mjvFnhlSeyGD2ZWC8Ics5osJ+IvNbiWRa/LJGEgDMdkUNUng7hFKShwgIVpb1sZXJ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=MwuQKDze;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A164C606A337
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 19:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A164C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=MwuQKDze
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385c497bf94so5001729eec.1
        for <linux-cifs@vger.kernel.org>; Sat, 05 Dec 2026 11:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796499795; x=1797104595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P7PePPR84IwmeXIUdecbGZGwSIpY+Q6updy7uvl+jpY=;
        b=MwuQKDzeBJ12Re4I0MCMQmOJ2lTnL6fsqyJSt1Gz64jEtKOmLdRsE/JO/DPzEn0B9h
         c838sgi4IiUpqbrOAL6EAJod5E0VhGt0q37GbSo40iZM+k7+BFqH/TsKAFKoIpcVLgtt
         uyJL83nuXlMNKicwVwU2ppnKyGu1szCx/qc/Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796499795; x=1797104595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P7PePPR84IwmeXIUdecbGZGwSIpY+Q6updy7uvl+jpY=;
        b=Wf9F6IyHPSJPg6sQ/nYbqUPOF4fWNxZ8VnoNWjbVnMZ+77g2sVuzqwPrTKe9kunyW7
         g+wKIYspOQukQadOISnNRUPH0tO98404DFE5zoiuRplb73c2CJuIQpCRQo60TZd3W3rR
         /lxu5+kV7IH+gDUj7Vk7YynPfZMGcnnUMqsvmy2A7atKdA7VE1qrSmx511NoAzLEiRMU
         /w6bIosgEGoU3TLqza/m+CSJr9rDFageNBXygE0X8fz3WumFM71qBsGRbVKU2IJCozL2
         VtKJ/ZEzydviS0Vxc6/UH/oNfIIk+Ppulsaots2l9uYxnbHuAgQBG9kvFUa1R7zBqqgO
         4kkQ==
X-Forwarded-Encrypted: i=1; AL+hErEIpLcFgzhz/qtWp36jVO8iCG4Nq+o5UHHEjeuhsRYgfZZwJBnrlHE/PWClYzI2tQkWwkToEKtyiQ2x@vger.kernel.org
X-Gm-Message-State: AB4q+uGurGzsk090+h+NBr1cCpRi2IzvgTF0IlB2FPWchcQ9QFa4UUNC
	QJ5BN6ZLHnpUKlimV/neW+Vp0kFWHl8DqlrcyvZCQmBq8V94cujgZ6TXzQDlKS5vWv0=
X-Gm-Gg: AZFdTZd7nzHAYdzabGnO+JUKDAi5BtNVCPMsZGTTp/wsDJ9xZqz844C/JpgigKr+vrg
	Mo/gziGdH3Cd8p3paQRNy3k2Ey66XuUdqegUxH18+l2CQ8lNg0LnJTaXSuc3PqUPjDY1wCuruTy
	NiIRA29ZMLFLw+xBFW8bPRioUsUb4P+7/cJ4ttR/OYF0CEb9j/6/gDGFj27CnNCGShtex8uZ5g7
	U5Bp6zoONiYHtLHRtBm0o2AVSGYMfh6jjq+a43z6026zYwsEfY8n5ULYML9xsWqGX4+TKzFFtWa
	3OHIUrTnswkqqOLM0tc/M8TfbS31POZ3ZIj3wQx2KO+J7V3AvU9r4ek1quI3Xp5sxc5fchDGXB/
	uZfV35Sdp5AjqbEMEBzhdpuLQmdsFCmj0Rdh217JBoklGCAG12VBNcokLcLObRDkAPpkOw2UF0Q
	MIeBygjvdSS+S99Yu7ChiQDF9wUrVZIRlSeVT9uKlnBwYULNhfJR9sgkJi3ILqdMvX+Ii0Ju1yg
	UxaAL92Kofl82QvW1X25hehpfvwsOJWLXFljgKF2GGsaD5Uz9+WFMgtNKJCavZ1eqYUSUk3hR3F
	tLmhn6w6zIBOEGD7QfOae3fa1VinBCMAHjKkGIst1yYdypkxwIkA8liddUM0x/S9xWe77OpGOWJ
	ia2MpOz74sSPrMA/m3SfCWPX+VvhMUF8aVHda8uDdJWRtD1rSDmtpWvPnG88LBehe
X-Received: by 2002:a05:7301:2690:b0:351:2958:1740 with SMTP id 5a478bee46e88-3875220a334mr5946191eec.37.1796499794779;
        Sat, 05 Dec 2026 11:43:14 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm24144830eec.19.2026.12.05.11.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 11:43:14 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] smb: client: refuse strings longer than maxlen in cifs_strndup_to_utf16()
Date: Sun,  6 Dec 2026 01:13:08 +0530
Message-Id: <20261205194308.493629-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cifs-utf16-long-path.20261205@iiitd.ac.in>
References: <cifs-utf16-long-path.20261205@iiitd.ac.in>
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

cifs_strndup_to_utf16() sizes its buffer for at most maxlen bytes of
src, with cifs_local_to_utf16_bytes(src, maxlen, cp), and then converts
src with cifsConvertToUTF16(dst, src, strlen(src), cp, remap).  When
the path is remapped, as it is by default (SFM, or SFU with mapchars),
cifsConvertToUTF16() converts up to the end of src, so a src longer
than maxlen is written past the end of dst: two bytes for every
character after the ones dst was sized for, then the terminator.

cifs_convert_path_to_utf16() and smb2_get_dfs_refer() pass PATH_MAX,
and the path is not bounded by it.  The prefix path of a DFS mount
comes from the target that the server's referral names, and
cifs_is_path_remote() converts it.  A referral to \127.0.0.1\s2\
followed by 5000 'A' makes the client write 10002 bytes into an
8194-byte buffer:

  BUG: KASAN: slab-out-of-bounds in cifsConvertToUTF16.part.0+0x1cb/0x8f0
  Write of size 2 at addr ffff88804d906002 by task poc/9451
   cifsConvertToUTF16.part.0 (fs/smb/client/cifs_unicode.c:562)
   cifs_strndup_to_utf16 (fs/smb/client/cifs_unicode.c:628)
   cifs_convert_path_to_utf16 (fs/smb/client/smb2misc.c:539)
   smb2_is_path_accessible (fs/smb/client/smb2ops.c:984)
   cifs_is_path_remote (fs/smb/client/connect.c:3875)
   dfs_mount_share (fs/smb/client/dfs.c:236 fs/smb/client/dfs.c:274
                    fs/smb/client/dfs.c:291 fs/smb/client/dfs.c:385)
   cifs_mount (fs/smb/client/connect.c:3942)

With three-byte UTF-8 characters the first PATH_MAX bytes hold only
1366 of them, and a target of 1500 U+4E00 is written over 3002 bytes of
a 2734-byte kmalloc-4k object.

Refuse a src longer than maxlen.  The callers treat a NULL return as an
allocation failure, so such a mount now fails with -ENOMEM.  Without
remapping, cifsConvertToUTF16() stops after PATH_MAX characters by
itself, so there was no overflow, but the path was cut to its first
PATH_MAX characters and sent to the server like that; it is refused now
as well.  The other callers pass strlen(src) as maxlen and are not
affected.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 2503a0dba989 ("CIFS: Add SMB2 support for is_path_accessible")
Closes: https://lore.kernel.org/r/cifs-utf16-long-path.20261205@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/smb/client differs
from mainline's only in smbdirect.c, with KASAN; this patch was the
only change between the two builds.  The reproducer is a minimal SMB
3.0 server on loopback whose DFS referral names \127.0.0.1\s2\
followed by N characters, and a mount of it:

  before   5000 'A': the report above, 4 of 4 boots; 1500 U+4E00 with
           iocharset=utf8: the write past the 2734-byte kmalloc-4k
           object, 3 of 3; 5000 'A' with nomapposix: no report, but
           the CREATE carries the first 4096 characters
  after    the same three: no CREATE for the long path, and the mount
           fails with ENOMEM; no report in 9 boots (the first 4
           times, the second 3 times, the third once, and 4100 'A'
           with kasan_multi_shot=1 once)
  both     100 'A': no report, the CREATE carries the 200-byte name and
           the mount fails with ENOENT

The patch applies to cifs-next (9b62aa64ed00) and mainline
(c3500c5ef648).

 fs/smb/client/cifs_unicode.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/smb/client/cifs_unicode.c b/fs/smb/client/cifs_unicode.c
index 264595633b1e..fe458c1f1652 100644
--- a/fs/smb/client/cifs_unicode.c
+++ b/fs/smb/client/cifs_unicode.c
@@ -618,6 +618,16 @@ cifs_strndup_to_utf16(const char *src, const int maxlen, int *utf16_len,
 	if (!src)
 		return NULL;
 
+	/*
+	 * dst is sized for at most maxlen bytes of src, and
+	 * cifsConvertToUTF16() converts up to the end of src, so refuse a
+	 * longer src rather than write past the end of dst.
+	 */
+	if (strlen(src) > maxlen) {
+		*utf16_len = 0;
+		return NULL;
+	}
+
 	len = cifs_local_to_utf16_bytes(src, maxlen, cp);
 	len += 2; /* NULL */
 	dst = kmalloc(len, GFP_KERNEL);
-- 
2.34.1

