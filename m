Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963196;
	b=FXWvMDngqTy5AQMiv0b6z2adTxZxeWHcf1LJchE3eUH6D+dw1XKl3kYj97NFS79PmoWA
	 uzgeXPAnSK0AjfpAjBDQS92Mnegwmb1M4U3bwQLtAmrR/hbMWQ5M4yvNp4Dh+DeX4GmBQ
	 I5yVMYBOdHGBSdRh7S7CMCuRNW8xFFckrVxlpSBUiCW5La4QQJhaWK8AtQndWF0T5L6ZW
	 fZVSKNP8TXEXo2wclZcKNuRmtf4POFdnA170SW/U0kpNmC50c3KMPWtl5Y6BMeHOKgkWC
	 YZdvOfIe9sNorNzolBtK8y7/ocDC0v8xwJac0d18+ookgLrLpCAVKeKW8PDAYg/gouQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963196;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hv6uDFsO97IFGBkX7O16xVdx/fRRvlijaeaLN74S70I=;
	b=v1l8Z71ynAM2gOL1z69o4gKw9fSbvkCLmrtJKVzZGZRvFeyoSvP1217OC2SARG3kypPK
	 9QL1DhfbryqP/tj8o7TNiZtQZljvQUOXuSVE+JMiKutrGdcGhviQdcCxTqR8AsDALk9Oc
	 /fY5gbBw42uOZgHppIIGBh4RbiSmFW9aOPoU1GEAlCT09Yrsklt8pNfNcMwOS5zUR2gxl
	 KAASuWFQ2h1cNLpctieD3s8/KKOtK2UiNix+lEPQiCjUSm83yrl4cAL8SRue4S3gp1Uu3
	 jUnkOL2geUoLCTIyS8l8Qu3ey9UCaadrvJ5/et+EzJdT2Dp/hBKTuRm20pAQMS7Eg2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=Z9XYs3ZU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=w6btLMwe;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8A5606A31C
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 14:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B8A5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=Z9XYs3ZU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=w6btLMwe
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 3749014002E5
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 09:39:54 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Sun, 29 Nov 2026 09:39:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1795963194; x=1796049594; bh=Hv6uDFsO97IFGBkX7O16x
	Vdx/fRRvlijaeaLN74S70I=; b=Z9XYs3ZU6wj5/fWe15Zm5RMpF/4aNOdOZUFfE
	n8T5NW/vQcFKMCSQGkXBl3ypKBjNpPgBQ4URKEEs8VIWvMnq1DEOrNcQ5w8uTdwD
	wDIhT+jMznnDDiMtunjMz2y1FqoNQ1KiwlVxKo+/BPfE1Bj9t1xNR769R0qerfEV
	qudHjO65s6gb3c1V4NhzsR3+nLNL02J3kPimDPxGGf082N/FiuoONXo9KCeMc+tl
	59S0prToDsd8sdQ8g/YJrmgWNVgwhYbufYfjeM03nqd7vjxSM13t6EqNbKYcX5NS
	kWotJrcaRv6E/Xql5vYTPjCViSlAALqjqZy6b/GEOWBs2u0fQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1795963194; x=1796049594; bh=Hv6uDFsO97IFGBkX7O16xVdx/fRRvlijaea
	LN74S70I=; b=w6btLMweoYzyEMO9vlnYc8gjyTiKYDQ/9j8pgOcvIQO7JqeBbrS
	q3g2flRiOyCBWxmRusSck0UbMwqZe5+2QS1lzSPKSFKgGIH3P+lHjkMU2rZBLp0F
	0O9EjXB8NyVBcNQot0qn+Rs2dYCUxKlx0q6T8qXsXujJ4GrtElWfTkFtIems881p
	9IMmtc7XYmTcLa2RpYIhxOb0+XykjIbldvQEssKKj2fe6k0TsdLnsPfm2SKkk4GD
	GTmEGEiOIf6p4nM8+lxY4665nIDOXi/o52Lr/rU1D4cZ+JYF/0dkMoP9owIyR7lG
	YKa37GwlxG46gKnklBEbBh4qTroBXq7Gq8A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795963194; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:w8FAJnuFTtWtkToOLtsRD1UVTWr8BclDzDX0fzaH9d+bqr4
	UieZMMeVi2TvSUpY7ts1fIHZFVczdzONQXcZ6Qwz1dF9tuxeDwOH82sK2nMs5kGy
	pmB7tSmk36+eycmpV9PLi7PgvLt1rLhbO568lTFLNMpZg8ykn59X7C4L/2q5fYgP
	eaFsZbD28duwi3vBUDD1kuSEB77GKVSn3ZY0vF82AuDfYZmi5Ut8cT+bQ2kTshMw
	jjd4KyptOnGIRER13BMg/dxVKmPH2qS+hgHxi2S1vVfSVX4wwFbiBFrYoa9ysw4C
	fOtSqT3cH0cXq4WjDT1shAql21NfhY5bq5NV8nA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:OFkk3iYawmiavWxpLtrgXiRtrNQ58CPpIY0hWCvjeCo=:D6kfqAVIRQ+a3JVZ6Q2N0zwJqu07Dw+BZ06x/Bgw26k=;
X-ME-Sender: <xms:OTkMa_HcQMQbhi9Az0WiZM2Xt-C2SHxYEsUmpWU7SOVzl8Jpuhc8UQ>
    <xme:OTkMawDau3kK5y88o92AykS8au3ql1vYOncKi9CIXdy_qsQpRFqWB5b3fH3yzz5_q
    Y9vgxerTH8x-NiglNAjo4s6w4_4usDVeZexUPF1bueGfHJ-wGKvhX7Q>
X-ME-Received: <xmr:OTkMa68sm9uwCs8ljyu8x4v0W7e1jkPolZhpM5Glly64TID7xZWu5pbWV_ICcoCV>
X-ME-Proxy-Cause: dmFkZTFJbdDZ4s9ebqEWjK8VD4cZK23kkDccTsHE4gvws7Xx3SJ3WHrfJWE+0wMcW2pR5s
    6CIkvQlloKkm84RtcEzhp8p6BhcSF7+sVelUs8czAyoBaHSR7y7FCTxptCPv4bqAfhhc/g
    Y+r7h9BcnuskYmSkg1WO7VxmUZ4AFV36VIGe8lD+10XKP55VvZemOzzZngyCLWSGMSYaxC
    yMwDEYABnUh60B4QXUTkG8jnSFiNcAU1orjmODeZ/Tye2mLgyS4DB4q19vPioujm27WRPI
    DPT+evBXFOxKxXZlY5jwey52yr+jvUi8TNg/7cJ56tz4Fqab1zbCTOfeQxbdYBcpucICLv
    szdAHXN4wX/spFA5sEsw1f6vHlVOhKxH3GCKZnXf17i2Nbwyyz8pbmo7otBOZz9ml3owkI
    1xSLoM34bAjemXEBy5dkFGBT2MIpmUVgxQ1jyYxypAc6+V9nWd+2MTPTnCWHiM2rc+KFZW
    FgpBY17HsOUPPp1AGNCqCSljdFqPy2Zw6DvwElaDNRRIvL6seo/MpScDJZTXFl5SXr5Ty1
    teb8emF6cMzcFepx2xigIcbxdpIc6GKYq2TZqIPieNmmTUVO0h15Z8bZLXJLSDygCu1pKY
    +3lBLcUKtzl2CkkVYzh528QIueNUnY3+z8hFTOmeqsDkyqn62WIfaJznwVTA
X-ME-Proxy: <xmx:OTkMa0CweMKExP_oOFvaMI_DQsnP1Pxx_a_o-dAZnsmpFiAZX2JglQ>
    <xmx:OTkMa3RaMp1hy4FZxDK7y8P8eaGX8Qofq57KH3rgQBe_d27M6Uh-tw>
    <xmx:OTkMazva1LUl79kgINMq9Rr4ztmLi8K08fT_dvqkkwlx1Wa7AOzWXQ>
    <xmx:OTkMa71jHg4dPJ48anjngLVLCyydrzQwQaya0guKf7NoSlWltaHRJw>
    <xmx:OjkMa_gY8FSN5iPY2ukhHv1L8GOxwE9R2FmZC8WBxKdhWCmUFvSmD6We>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 09:39:52 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: [PATCH] ksmbd: accept a DACL with ACL revision 3
Date: Sun, 29 Nov 2026 08:39:45 -0600
Message-ID: <20261129143945.1922145-1-icb@fastmail.org>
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

The security descriptor decoder refuses an ACL whose AclRevision is not
2 or 4. Those are the only values that MS-DTYP 2.4.5 allows on the
wire. smbcacls sends revision 3 when it builds a DACL from the command
line, so a set with -S fails with STATUS_INVALID_PARAMETER.

Older ksmbd versions preserved the client's DACL revision in the
stored descriptor. A file can therefore have a stored DACL with
revision 3. The decoder refuses that security descriptor too, and an
open of the file then fails with STATUS_ACCESS_DENIED, for its owner as
well.

Accept revision 3 for a DACL, from a client and from the xattr. The
ACE layouts do not depend on the revision, so no bounds check changes.
The decoded DACL has revision 2, or revision 4 if it contains an object
ACE, so ksmbd does not store or return revision 3. The encoder still
refuses it.

A SACL with revision 3 is still left out of the decoded security
descriptor. smbcacls builds only a DACL that way.

Signed-off-by: Ian Bridges <icb@fastmail.org>
---
 fs/smb/server/secdesc.c             | 33 ++++++++++++++++++++++-------
 fs/smb/server/tests/secdesc_kunit.c | 25 +++++++++++++++++++++-
 2 files changed, 49 insertions(+), 9 deletions(-)

diff --git a/fs/smb/server/secdesc.c b/fs/smb/server/secdesc.c
index 3e3b767..d4a292a 100644
--- a/fs/smb/server/secdesc.c
+++ b/fs/smb/server/secdesc.c
@@ -34,6 +34,7 @@
 
 #define SD_SID_REVISION		1
 #define SD_ACL_REVISION		2
+#define SD_ACL_REVISION_3	3
 #define SD_ACL_REVISION_DS	4
 
 #define SD_ALIGN		4
@@ -240,7 +241,7 @@ sd_parse_ace(const struct sd_in *aces, size_t pos, struct ksmbd_ace *out,
 	return 0;
 }
 
-static int sd_parse_acl(const struct sd_in *src, size_t off,
+static int sd_parse_acl(const struct sd_in *src, size_t off, bool dacl,
 			struct sd_in *acl, struct smb_acl *hdr)
 {
 	const u8 *p = sd_in_at(src, off, sizeof(*hdr));
@@ -250,8 +251,13 @@ static int sd_parse_acl(const struct sd_in *src, size_t off,
 		return sd_malformed("ACL header out of bounds");
 	memcpy(hdr, p, sizeof(*hdr));
 	rev = le16_to_cpu(hdr->revision) & SD_REVISION_MASK;
-	if (rev != SD_ACL_REVISION && rev != SD_ACL_REVISION_DS)
-		return sd_malformed("ACL revision is not 2 or 4");
+	/*
+	 * MS-DTYP 2.4.5 allows revisions 2 and 4. A DACL of revision 3 is
+	 * read too, because smbcacls sends one and ksmbd has stored them.
+	 */
+	if (rev != SD_ACL_REVISION && rev != SD_ACL_REVISION_DS &&
+	    !(dacl && rev == SD_ACL_REVISION_3))
+		return sd_malformed("ACL revision is not valid");
 	size = le16_to_cpu(hdr->size);
 	if (size < sizeof(*hdr) || !sd_in_at(src, off, size))
 		return sd_malformed("ACL size out of bounds");
@@ -281,7 +287,7 @@ static int sd_check_acl(const struct sd_in *src)
 	unsigned int i;
 	int rc;
 
-	rc = sd_parse_acl(src, 0, &acl, &hdr);
+	rc = sd_parse_acl(src, 0, false, &acl, &hdr);
 	if (rc)
 		return rc;
 	aces = sd_acl_aces(&acl);
@@ -364,7 +370,8 @@ static int sd_parse_header(const struct sd_in *src,
 		parsed->dacl_state = KSMBD_ACL_NULL;
 	} else {
 		parsed->dacl_state = KSMBD_ACL_PRESENT;
-		rc = sd_parse_acl(src, dacl, &parsed->dacl, &parsed->dacl_hdr);
+		rc = sd_parse_acl(src, dacl, true, &parsed->dacl,
+				  &parsed->dacl_hdr);
 		if (rc)
 			return rc;
 	}
@@ -381,7 +388,7 @@ static int sd_parse_header(const struct sd_in *src,
 	} else if (sacl < sizeof(hdr)) {
 		sd_malformed("SACL offset inside header");
 		parsed->part_dropped = true;
-	} else if (sd_parse_acl(src, sacl, &parsed->sacl, &sacl_hdr)) {
+	} else if (sd_parse_acl(src, sacl, false, &parsed->sacl, &sacl_hdr)) {
 		parsed->part_dropped = true;
 	} else {
 		parsed->sacl_state = KSMBD_ACL_PRESENT;
@@ -414,8 +421,15 @@ static int sd_decode_dacl(struct ksmbd_sd *sd,
 			object = true;
 		pos += size;
 	}
-	/* A DACL that contains an object ACE has revision 4 (MS-DTYP 2.4.5) */
-	sd->dacl_revision = object ? SD_ACL_REVISION_DS : rev & SD_REVISION_MASK;
+	/*
+	 * A DACL that contains an object ACE has revision 4 (MS-DTYP 2.4.5).
+	 * Revision 3 is not kept, so that ksmbd never writes it.
+	 */
+	sd->dacl_revision = rev & SD_REVISION_MASK;
+	if (object)
+		sd->dacl_revision = SD_ACL_REVISION_DS;
+	else if (sd->dacl_revision == SD_ACL_REVISION_3)
+		sd->dacl_revision = SD_ACL_REVISION;
 	sd->dacl_sbz1 = rev >> SD_SBZ1_SHIFT;
 	sd->dacl_sbz2 = le16_to_cpu(parsed->dacl_hdr.reserved);
 	return 0;
@@ -442,6 +456,9 @@ static const struct smb_sid *sd_keep_sid(const struct sd_in *sid, u8 *kept)
  * The decoded SD is a single allocation, and every pointer in it points
  * into that allocation and not into @buf.
  *
+ * A DACL of revision 3 is decoded as one of revision 2, or of revision 4 if
+ * it contains an object ACE.
+ *
  * A well-formed SACL is kept as bytes in sacl_data. A malformed owner SID,
  * group SID, or SACL does not fail the decode. In that case only, the
  * decoded SD is without that part and part_dropped is set.
diff --git a/fs/smb/server/tests/secdesc_kunit.c b/fs/smb/server/tests/secdesc_kunit.c
index b71ca09..9387dd8 100644
--- a/fs/smb/server/tests/secdesc_kunit.c
+++ b/fs/smb/server/tests/secdesc_kunit.c
@@ -639,7 +639,8 @@ static const struct t_change changes[] = {
 	{ "2.4.6 OffsetDacl past the end", O_SD_DACL + 1, 1, REFUSED },
 	{ "2.4.6 OffsetDacl MUST be 0 without DP",
 	  O_SD_CONTROL, 0x10, REFUSED },
-	{ "2.4.5 DACL AclRevision 3", B_DACL + O_ACL_REVISION, 3, REFUSED },
+	{ "2.4.5 DACL AclRevision 1", B_DACL + O_ACL_REVISION, 1, REFUSED },
+	{ "2.4.5 DACL AclRevision 5", B_DACL + O_ACL_REVISION, 5, REFUSED },
 	{ "2.4.5 DACL AclSize below 8", B_DACL + O_ACL_SIZE, 4, REFUSED },
 	{ "2.4.5 DACL AclSize past the end",
 	  B_DACL + O_ACL_SIZE + 1, 1, REFUSED },
@@ -670,6 +671,7 @@ static const struct t_change changes[] = {
 	  B_GROUP + O_SID_REVISION, 2, NO_GROUP },
 	{ "2.4.6 OffsetSacl inside the header", O_SD_SACL, 12, NO_SACL },
 	{ "2.4.5 SACL AclRevision 0", B_SACL + O_ACL_REVISION, 0, NO_SACL },
+	{ "2.4.5 SACL AclRevision 3", B_SACL + O_ACL_REVISION, 3, NO_SACL },
 	{ "2.4.4.1 SACL AceSize not a multiple of 4",
 	  B_SACE0 + O_ACE_SIZE, 21, NO_SACL },
 	/* An OffsetSacl is not read when SACL_PRESENT is clear */
@@ -680,6 +682,8 @@ static const struct t_change changes[] = {
 	 * not enforce
 	 */
 	{ "2.4.6 SR not set", O_SD_CONTROL + 1, 0x04, AS_BASE },
+	/* The DACL of base_sd holds an object ACE, so it is read as revision 4 */
+	{ "2.4.5 DACL AclRevision 3", B_DACL + O_ACL_REVISION, 3, AS_BASE },
 };
 
 KUNIT_ARRAY_PARAM_DESC(change, changes, name);
@@ -720,6 +724,24 @@ static void ksmbd_sd_decode_byte_change_test(struct kunit *test)
 	t_expect_same(test, sd, want);
 }
 
+/*
+ * A DACL of revision 3 that holds no object ACE is read as revision 2, and
+ * the encoder writes it with revision 2.
+ */
+static void ksmbd_sd_decode_dacl_revision_3_test(struct kunit *test)
+{
+	const size_t len = sizeof(ace_fields_sd);
+	u8 *buf = kunit_kzalloc(test, len, GFP_KERNEL);
+	struct ksmbd_sd *sd;
+
+	KUNIT_ASSERT_NOT_NULL(test, buf);
+	memcpy(buf, ace_fields_sd, len);
+	buf[O_SD_HDR_LEN + O_ACL_REVISION] = 3;
+	sd = t_decode(test, buf, len);
+	KUNIT_EXPECT_EQ(test, sd->dacl_revision, 2);
+	t_expect_encoding(test, sd, ace_fields_sd, len);
+}
+
 /*
  * An owner or a group whose offset points into the header of the SD
  * (MS-DTYP 2.4.6) is left out, even when the bytes there read as a SID. With
@@ -881,6 +903,7 @@ static struct kunit_case ksmbd_secdesc_test_cases[] = {
 	KUNIT_CASE(ksmbd_sd_decode_encode_base_test),
 	KUNIT_CASE_PARAM(ksmbd_sd_decode_accept_test, accept_gen_params),
 	KUNIT_CASE_PARAM(ksmbd_sd_decode_byte_change_test, change_gen_params),
+	KUNIT_CASE(ksmbd_sd_decode_dacl_revision_3_test),
 	KUNIT_CASE(ksmbd_sd_decode_offset_in_header_test),
 	KUNIT_CASE(ksmbd_sd_encode_refuse_test),
 	KUNIT_CASE(ksmbd_sd_decode_encode_max_dacl_test),
-- 
2.47.3

