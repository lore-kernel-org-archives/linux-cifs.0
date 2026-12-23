Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991105;
	b=tneKRWYW0a+8wPK9j28EKynwV+U5H2CwMFF+/yxN7J1Cd+qgaZbaWxSASBsqijGoZl70
	 bnDCyHWnEeZVyAR2wsDffnmsE2PeDc6OqIgBlFf9tE/yJZGbjKcS+X/Akeo95Ug3T1QSc
	 IdPbBPMGuiU3C+KLFbfFaqc+/v/mFjHYiwVPguv0fpJkcuhifcIJl/whVlj8olgapnkjy
	 oRhHQYC1jOimu6zqTLfiQUriH/+T/FAPiHZhgF7ryt+xcEHhXivBQPUzGGlIt1VoyRRux
	 65FQ8t8RfpuegbPUqi+Zx+BotEQD1pwSs/3WZ4RmS3qRfaRRURnjvkn8Hc2XI/VZVlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6PM3DNnD1u+4A0AX2ZDS+FzvC6UnU5WBVkIngc/JiFc=;
	b=dR9KzbfZ5elpwzmEuxvgRgpQ8O6AJeusFpJoG7S1tmLPY21dpB71SMVA2FPRNV/YqW86
	 /I0iF3dhVd4kYbvZh0iwtuWdWzPdXFFA/uSi5WUhgFn0wsGYbU+ECwWHZUidKUOT4VVaN
	 S7cUYD000UhdUpPVD5J6HZlt5Ugq+hpqmLpApPiLywWJv+HVrn99iA5c/dC/2nxquC0Y2
	 ozJ1zVLmy/qYrvGNxloOq6bKb59p0M4K0/EOLa/xwr1saA9qJv1cpWi50NIK292nS3r5/
	 GTgOnGCdDvC0fLWveEk0LvGQFT0TtqdHcPEXR/IVFoW7AvJhqj2Sb/erRjkSponxKuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="ITgW/LS2";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF58606A33D
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 01:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DF58606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ITgW/LS2
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so3198026eec.0
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 17:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797991105; x=1798595905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6PM3DNnD1u+4A0AX2ZDS+FzvC6UnU5WBVkIngc/JiFc=;
        b=ITgW/LS28KIonLc3utX5/1N1Xsvt6nF51GipmZ2QJQ7bOrsG/I49qwn8HMLf6q7OtK
         l1y6GZ6aRSWXbQkmsPaDIacNu3lwqsCrpcdkIMipdIMpcP3c26NsJr5Iyj/GooNtzMQG
         8SIB9AfJwYybDW+oyZYmb4/lK+TjL+dgjNU/IDfoMOetO6WBZAWxH8fA6kozwZk4IgCs
         rDf47ygmI5V5MUfzbEBlVgCOdYxg6fKP8KW0gld4h+sj2CitNEo+rFxtIHRJmBPTxB1h
         YAcjPVQe3hoysIQ7W+zmXLseaD7a/OpFHxJIkL468Ff2TS6MB1PQW8jySRQHFPUmQmDa
         NpPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797991105; x=1798595905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6PM3DNnD1u+4A0AX2ZDS+FzvC6UnU5WBVkIngc/JiFc=;
        b=Kbxba/84zif7yhzveVBZ6tk3AgeGlqf5LcuMyei1XnMIjM3/lo5cJo91R9XflAiGR3
         JDT5VlTdChslX3aPTqBVi/idh9U0suD7HbbmdE7p/GUPcgZWm3Br2fZn8zB2Yr7msuWt
         2uQoKa7FcnwDacr56K3ut2x/uGwZ79Z8DPzb7bqJisezPmZnnaHmgQwlXQQtmEu79uDC
         jweciEj3e/rUPn3erPskGC2V015xgDFyo71lJpSrnS/bh2HLM9btZRDNppcI4457MJwB
         QA3jVSLjKq8U/OH+ES9jTefp2aQmVGfEVV8lWG4R4KpB1/XSdyMADqSFwNFcDzSb/QNr
         EIiA==
X-Forwarded-Encrypted: i=1; AL+hErGEovREHqHz48fQ+RXi+l5fJCbpoW2IF/CsXLo4gwlVY3zbCzaEjIwMgw7u/Ev/9Nqajuv/uGWefJEC@vger.kernel.org
X-Gm-Message-State: AB4q+uHQXYjpEtclzTSrDsBy6YxjU3lUbFofvEJIGf0+71aGiFJnawqF
	GLcRGV6Aqolu3P8gsX9AbXE9MntzPV3jleG4DfmiaJVgc9zY2dUDsXbMFiRC1j2tETg=
X-Gm-Gg: AZFdTZeMgAuolaIFob5JhqfLb4o7USvvgdHfT7tFB8mcC675MyZWNAX3jnmCrDceNSP
	yYuaBu+WF1T1Nm6Z4LNbEIs1jTr5GM7Yqace1ObMDnX4KOrSgjg3s3ro62Z9ojuC1NGXF71TA/H
	0FP4FzGmeI5beQVjaMTJ+q0odNzez2nprEJ3sQ0ksiFWa+3CihJmI/Jz506EhMLqk/HoVCb/lQ2
	TqvQaAiZ6hEiUnFSUAk1Lc8kRv5v2d2nFY0o/T58A4fQpqzUOmeaz153thfXmrMUDFnhxMuN9r1
	8HBVOyvBSSZelD9Ptr1CrecIfKlZjYCRFDHv1KgsrCK6KaMqlyDcIrRFs5Li4ToVNqjBBaxKv2V
	Kbe0tSsTGRFP5SDqrKq4WlacjVVSnOshbIwDo5NFy7h+4xnWXRNvEQMGB0wCANqoAUQrcS88YoD
	jTOlR3CBgY7Wz0fSTbggJpNFS1QYBRx/T9nECEdpgXM2cUJklpBDv2CO30lZGGy9dZN9MFzTT3C
	JkhLdI1tTrF8lqkLclxuiR9Nd5GwQ/mX+qK8aDnUiN0aNlcT0347Qr+1suupLTb9V+QUSoR7pfa
	zaiLNaK1lafnQWF3VSCU+wLc13JomDNdzalwXLSmHTps4j8c41Z3lX9lKUmceXhIi7eeD6KPXwh
	jWY6s2R9cIZ2GREX6qjWL0w==
X-Received: by 2002:a05:7301:2f98:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-38b278cfbf5mr5186715eec.13.1797991104511;
        Tue, 22 Dec 2026 17:58:24 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm37531270eec.20.2026.12.22.17.58.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:58:24 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	Jan Koester <jan.koester@tuxist.de>,
	Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH 2/2] ksmbd: add a KUnit test for SIDs that match a DACL ACE by prefix
Date: Wed, 23 Dec 2026 10:58:04 +0900
Message-ID: <20261223015804.18298-3-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223015804.18298-1-choam2426@78researchlab.com>
References: <20261223015804.18298-1-choam2426@78researchlab.com>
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

Add a case to the smbacl KUnit suite. For each of S-1-1-0-123,
S-1-5-11-1, S-1-22-1 and S-1-22-1-0-1 it stores a DACL with one ACE
that allows FILE_READ_DATA and FILE_WRITE_DATA to that SID, asks
smb_check_perm_dacl() for maximal access as uid 0 (S-1-22-1-0) and
checks that neither right is granted. An ACE for S-1-22-1-0 and one
for Everyone still grant FILE_READ_DATA.

Without the previous patch each of the four SIDs is granted both
rights; with it the suite passes.

The problem was found, and this test written, with the help of an AI
assistant.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
 fs/smb/server/tests/smbacl_kunit.c | 105 +++++++++++++++++++++++++++++
 1 file changed, 105 insertions(+)

diff --git a/fs/smb/server/tests/smbacl_kunit.c b/fs/smb/server/tests/smbacl_kunit.c
index b5c379f8f..ad15d1650 100644
--- a/fs/smb/server/tests/smbacl_kunit.c
+++ b/fs/smb/server/tests/smbacl_kunit.c
@@ -17,6 +17,10 @@
  *   smb_check_perm_dacl() with a descriptor stored through ksmbd's own
  *   NTACL xattr path on a tmpfs file, and assert that a post-boundary
  *   ACE is not selected for either a regular or maximal access check.
+ *
+ * - ksmbd_smb_check_perm_dacl_maximal_sid_prefix_test: an ACE whose SID
+ *   only starts like the caller's SID, Everyone or Authenticated Users,
+ *   or is a prefix of them, must not grant a maximal access request.
  */
 
 #include <kunit/test.h>
@@ -356,12 +360,113 @@ static void ksmbd_vfs_set_sd_xattr_keeps_caller_sd_test(struct kunit *test)
 	fput(file);
 }
 
+/* S-1-1-0 */
+static const struct smb_sid test_everyone_sid = {
+	1, 1, {0, 0, 0, 0, 0, 1}, { cpu_to_le32(0) }
+};
+
+/* SIDs that match test_owner_sid, Everyone or S-1-5-11 only by prefix */
+static const struct smb_sid test_prefix_sids[] = {
+	/* S-1-1-0-123 */
+	{ 1, 2, {0, 0, 0, 0, 0, 1}, { cpu_to_le32(0), cpu_to_le32(123) } },
+	/* S-1-5-11-1 */
+	{ 1, 2, {0, 0, 0, 0, 0, 5}, { cpu_to_le32(11), cpu_to_le32(1) } },
+	/* S-1-22-1 */
+	{ 1, 1, {0, 0, 0, 0, 0, 22}, { cpu_to_le32(1) } },
+	/* S-1-22-1-0-1 */
+	{ 1, 3, {0, 0, 0, 0, 0, 22},
+	  { cpu_to_le32(1), cpu_to_le32(0), cpu_to_le32(1) } },
+};
+
+/* An NTSD whose DACL has one ACE that allows @access to @sid */
+static struct smb_ntsd *build_one_ace_ntsd(struct kunit *test,
+					   const struct smb_sid *sid,
+					   u32 access, int *ntsd_size)
+{
+	struct smb_ntsd *pntsd;
+	struct smb_acl *pdacl;
+	u16 ace_size = test_ace_size(sid);
+
+	*ntsd_size = sizeof(struct smb_ntsd) + sizeof(struct smb_acl) +
+		     ace_size;
+	pntsd = kunit_kzalloc(test, *ntsd_size, GFP_KERNEL);
+	if (!pntsd)
+		return NULL;
+
+	pntsd->revision = cpu_to_le16(SD_REVISION);
+	pntsd->type = cpu_to_le16(DACL_PRESENT);
+	pntsd->dacloffset = cpu_to_le32(sizeof(struct smb_ntsd));
+
+	pdacl = (struct smb_acl *)((char *)pntsd + sizeof(struct smb_ntsd));
+	pdacl->revision = cpu_to_le16(2);
+	pdacl->num_aces = cpu_to_le16(1);
+	pdacl->size = cpu_to_le16(sizeof(struct smb_acl) + ace_size);
+	fill_test_ace((struct smb_ace *)((char *)pdacl + sizeof(struct smb_acl)),
+		      sid, access);
+	return pntsd;
+}
+
+/* Store a one-ACE DACL for @sid and ask for maximal access as uid 0 */
+static int test_maximal_access(struct kunit *test, const struct smb_sid *sid,
+			       __le32 *daccess)
+{
+	struct file *file;
+	struct smb_ntsd *pntsd;
+	int ntsd_size, rc;
+
+	pntsd = build_one_ace_ntsd(test, sid, FILE_READ_DATA | FILE_WRITE_DATA,
+				   &ntsd_size);
+	KUNIT_ASSERT_NOT_NULL(test, pntsd);
+
+	file = shmem_file_setup("ksmbd-kunit-dacl-prefix", 0,
+				mk_vma_flags(VMA_NORESERVE_BIT));
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, file);
+
+	rc = ksmbd_vfs_set_sd_xattr(NULL, mnt_idmap(file->f_path.mnt),
+				    &file->f_path, pntsd, ntsd_size);
+	KUNIT_EXPECT_EQ(test, 0, rc);
+	if (!rc) {
+		*daccess = FILE_MAXIMAL_ACCESS_LE;
+		rc = smb_check_perm_dacl(NULL, &file->f_path, daccess,
+					 FILE_MAXIMAL_ACCESS_LE, 0, true,
+					 false);
+	}
+	fput(file);
+	return rc;
+}
+
+static void
+ksmbd_smb_check_perm_dacl_maximal_sid_prefix_test(struct kunit *test)
+{
+	__le32 daccess = 0;
+	int i, rc;
+
+	for (i = 0; i < ARRAY_SIZE(test_prefix_sids); i++) {
+		rc = test_maximal_access(test, &test_prefix_sids[i], &daccess);
+		/* The ACE is not for the caller, so it grants nothing */
+		KUNIT_EXPECT_FALSE_MSG(test, !rc && le32_to_cpu(daccess) &
+				       (FILE_READ_DATA | FILE_WRITE_DATA),
+				       "SID %d: granted 0x%x", i,
+				       le32_to_cpu(daccess));
+	}
+
+	/* ACEs for the caller's SID and Everyone still grant their rights */
+	rc = test_maximal_access(test, &test_owner_sid, &daccess);
+	KUNIT_EXPECT_EQ(test, 0, rc);
+	KUNIT_EXPECT_TRUE(test, le32_to_cpu(daccess) & FILE_READ_DATA);
+
+	rc = test_maximal_access(test, &test_everyone_sid, &daccess);
+	KUNIT_EXPECT_EQ(test, 0, rc);
+	KUNIT_EXPECT_TRUE(test, le32_to_cpu(daccess) & FILE_READ_DATA);
+}
+
 static struct kunit_case ksmbd_smbacl_test_cases[] = {
 	KUNIT_CASE(ksmbd_dacl_walk_must_stop_at_declared_size),
 	KUNIT_CASE(ksmbd_smb_check_perm_dacl_boundary_test),
 	KUNIT_CASE(ksmbd_smb_check_perm_dacl_maximal_boundary_test),
 	KUNIT_CASE(ksmbd_smb_check_perm_dacl_maximal_test),
 	KUNIT_CASE(ksmbd_vfs_set_sd_xattr_keeps_caller_sd_test),
+	KUNIT_CASE(ksmbd_smb_check_perm_dacl_maximal_sid_prefix_test),
 	{}
 };
 
-- 
2.47.3

