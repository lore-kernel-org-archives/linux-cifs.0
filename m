Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075203;
	b=FEFCkpt/WOdz05D3qE6Mi1ou3x1tRFrQ6bRWNFFV7fcAbLOyK6/ue3x2LYFLeHYQoBen
	 J5312QX44mYRwBiLhqR5TWICb6Pu18s6fAAz3xQuiIC2E1cVqbM6aWdFLdrXWU8R7CxU3
	 g9vE9eKO9prOdrXLmsMqejSZrgPqoAPDmt4M8y7u80SDUuARH0fITWop+Df8owonO7wTt
	 SrUnQmramZU4cYKkQUAcclR/+4tOSIFjgzOJ9RYcmdNFn3wAokRxhR35h05rlFb6fopYh
	 NCS6hKJct6zcYmq/ibZUAjgE4biMqKn7tgj9u9jB5TMy4aW07SVR5itasFiTE5O0ZuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RWU8E0de/h9555QQ1u7zktEggRpyPvAGG+7r2u6cOlQ=;
	b=4l7JPxdHEVPKvUN4BnW1IMGkfJ4n5Gmv3kzysSWLJsg1LDpW5rffENPh4sLbVeWir4sV
	 LhSHLu2Sw3+4GSlonhqZk+3r0mS5/RXTTz7mIqbWpwAl8ve12Q53wxBzjMH0B56eOb5zx
	 RG7ifvVN0qvBnJ1dIQAMeRlykK0New6dzRky1O/HRwLclh1OlaxUnETyzQcu3OKT+a1qg
	 oHrKxJNS5qKw5ZgXpxlKK1s+59K6FKD2+urSC1JnGSdEF5Oc5F8YmCws7iJGUuyCMbTC5
	 hufMFb1BjbLDzJY/O+NNh+5xc9KUz8i5YsyLuPZpO0dGkZwh/HmGHBPeBgR92tXq+8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I4jsB4FF;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B727606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B727606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I4jsB4FF
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so2851382eec.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 17:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798075202; x=1798680002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RWU8E0de/h9555QQ1u7zktEggRpyPvAGG+7r2u6cOlQ=;
        b=I4jsB4FF4XIzcO8QoKSWW74Zh9NLJpCW3ymLVfAm6gsp/y+jBa7eTRhEivpT+6ATYY
         BDhxXj+1vDiuX6mwWmP6p4u5UHaspTV1jLBQi5/LwJt0d41RmGFp+xuslR4UZQiUqNsL
         o9FSbyhGEdShnMUc6KhUjRJY+mVWPL3z0qY/VdaKPEdgrXcsbJYutTTore+zTMFug++h
         l75GozPbb4s34dkxiM2LvtKXX6BtTNKLS+LKZm7orT2Xb5GeFgndWClEdHF2m4RHmqLM
         dnRnDiKjfnkqVSodY9NmZr4cxET9Ayvh4R64IwlWUXIGxvQsDCYC7jrUVfRAvgqu5Tjb
         iJRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075202; x=1798680002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RWU8E0de/h9555QQ1u7zktEggRpyPvAGG+7r2u6cOlQ=;
        b=qJdBZYWfEVqBBH+KSxZGnp4BZt5pYV/BqER5Caj4ghVMFcHRKtIcES46lupIDSV4/7
         P/3rwjMN2MiPx0FjHixakSl3rak3rDAAfvd+lsdQQTg8ggcZVkH/RAgABEOycE3oxFsC
         4hAT9VMuGZ25588168KBDGY0pjlF5/eCmk8tL+SFparqIpa6PAfgqOAuOUsV4jHwUE42
         sl43sXiyZ/6wieRWbZJWuRT5JTmcqiaoyPJHoeWhDc8XyMGZOnGe0GfcAf06jc0N7D7P
         aGfyJh6iIkRRvO9/Ri9RE6LVQz7kWsnq41ZsZc2dRw3f7Y5exQfU5E7DO1IuAofE6Jkf
         kz5A==
X-Forwarded-Encrypted: i=1; AL+hErFIKeBPXS+5qJHgojXbxJTJxBzQxGaCme0yRv4Rcny2DUbyw6G9StuNLpaZIbGKEJRgg+RtAVyzneq7@vger.kernel.org
X-Gm-Message-State: AB4q+uEW2pzdXYi/m/UD6xK2wnwP5CuMHh50/HpJ6Hrq0B2nzHd5UhTe
	B6kk1h0mB+r8IptceFfVd+JGjh8SSFWMuNgqA+KLLMM+Eryop9tQd39vMA4g1rWfvqk=
X-Gm-Gg: AZFdTZcUYP7ETfwSPdvU2rRzROxoESAwbkMwnW8FVEdbLBH50C+/lACCrvhRcKbUfHi
	vK25Xb0nhcvZsvTFRVQVCQyPX07DqyMRj2hCzE0xtcpEvcjadfXKrsAeU4pKw9ZKe5RwO1+2nEp
	6iTmHpmnUFX6Rlm4D/3k7c/4H/R9t2n8CT2PWEx/n9ohps+xIubft0kfX1eEGwVClQmSCByG1n3
	QFyCeOV/e1zHaSFc/IcnRugEU7TugLURXotn1slmg3be0fxQ8cO09Fal7N9foqV5xRXbLSPYXsG
	UJ3Ps9cFQfRA8a/LoJfHsQeyeLRVPfs7gxyKFh3Q/GDnosT/l2EfefYiisFgpKrNydYv1/XHgsX
	1MQwqtO2I8N3JMDLulvdXlkDBArME2zae2oMP6O8HM06rpuzKR9qO+sC/uKPqbHWxuETdj+7y2P
	BOcW1XR+KRJqbozkpljUv3VsbUiSVSIuLGTJGbew+AYUXyGx4EYZUeDE3slPpc5o7zJL0AnAdeA
	9wkhxU6sMZTkKlz9zTBEo8OmBenvMP24zIW5ZusGq0Oud3ctlTH1ElM4oMr1aYCP7qc9sflq7Bz
	kL4Uk/GUBfMoJeHQawKGJ3Wdpz+XGMQXwgO/oFKqCS6jLCwvyx8mV5VNnQnrCJhLuD+Dpn+Hq4b
	4ChIDLWVpV17VMrEXfvOFwA==
X-Received: by 2002:a05:7300:541:b0:38a:b962:e631 with SMTP id 5a478bee46e88-38b2796e5c4mr9616136eec.28.1798075202463;
        Wed, 23 Dec 2026 17:20:02 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm46387809eec.11.2026.12.23.17.20.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:20:02 -0800 (PST)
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
Subject: [PATCH v2 2/2] ksmbd: add a KUnit test for SIDs that match a DACL ACE by prefix
Date: Thu, 24 Dec 2026 10:19:48 +0900
Message-ID: <20261224011948.750-3-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224011948.750-1-choam2426@78researchlab.com>
References: <20261224011948.750-1-choam2426@78researchlab.com>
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
checks that neither right is granted. An ACE for S-1-22-1-0, one for
Everyone and one for the NFS mode SID S-1-5-88-3-420 still grant
FILE_READ_DATA, and the NFS mode ACE does not grant an explicit
FILE_READ_DATA request.

Without the previous patch each of the four SIDs is granted both
rights; with it the suite passes.

The problem was found, and this test written, with the help of an AI
assistant.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
Changes in v2:
- Also check that an ACE for the NFS mode SID S-1-5-88-3-420 still
  grants FILE_READ_DATA to a maximal request but not to an explicit
  one, as 1/2 now decides in its first check which requests count
  that ACE.

On ksmbd-for-next 14be9d75aaad with the series, the ksmbd KUnit suites
pass (52 of 52, ksmbd-smbacl 6 of 6, UML). With this patch and without
1/2, the new case fails for the four prefix SIDs (granted 0x70083) and
the NFS mode checks pass. It also fails if 1/2 counts the NFS mode ACE
for all requests, or for all requests but open_max.

v1: https://lore.kernel.org/linux-cifs/20261223015804.18298-3-choam2426@78researchlab.com/

 fs/smb/server/tests/smbacl_kunit.c | 134 +++++++++++++++++++++++++++++
 1 file changed, 134 insertions(+)

diff --git a/fs/smb/server/tests/smbacl_kunit.c b/fs/smb/server/tests/smbacl_kunit.c
index b5c379f8f4e5..5bcd5add791c 100644
--- a/fs/smb/server/tests/smbacl_kunit.c
+++ b/fs/smb/server/tests/smbacl_kunit.c
@@ -17,6 +17,12 @@
  *   smb_check_perm_dacl() with a descriptor stored through ksmbd's own
  *   NTACL xattr path on a tmpfs file, and assert that a post-boundary
  *   ACE is not selected for either a regular or maximal access check.
+ *
+ * - ksmbd_smb_check_perm_dacl_maximal_sid_prefix_test: an ACE whose SID
+ *   only starts like the caller's SID, Everyone or Authenticated Users,
+ *   or is a prefix of them, must not grant a maximal access request.
+ *   An ACE for the NFS mode SID S-1-5-88-3-<mode> still does, but it
+ *   does not grant an explicit request.
  */
 
 #include <kunit/test.h>
@@ -356,12 +362,140 @@ static void ksmbd_vfs_set_sd_xattr_keeps_caller_sd_test(struct kunit *test)
 	fput(file);
 }
 
+/* S-1-1-0 */
+static const struct smb_sid test_everyone_sid = {
+	1, 1, {0, 0, 0, 0, 0, 1}, { cpu_to_le32(0) }
+};
+
+/* S-1-5-88-3-420, the NFS mode ACE for mode 0644 */
+static const struct smb_sid test_nfs_mode_sid = {
+	1, 3, {0, 0, 0, 0, 0, 5},
+	{ cpu_to_le32(88), cpu_to_le32(3), cpu_to_le32(0644) }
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
+/* Store a one-ACE DACL for @sid and check @request as uid 0 */
+static int test_check_access(struct kunit *test, const struct smb_sid *sid,
+			     __le32 request, __le32 *daccess)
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
+		*daccess = request;
+		rc = smb_check_perm_dacl(NULL, &file->f_path, daccess,
+					 request, 0, true, false);
+	}
+	fput(file);
+	return rc;
+}
+
+static int test_maximal_access(struct kunit *test, const struct smb_sid *sid,
+			       __le32 *daccess)
+{
+	return test_check_access(test, sid, FILE_MAXIMAL_ACCESS_LE, daccess);
+}
+
+static int test_explicit_read(struct kunit *test, const struct smb_sid *sid)
+{
+	__le32 daccess;
+
+	return test_check_access(test, sid, FILE_READ_DATA_LE, &daccess);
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
+
+	/* The NFS mode ACE carries the mode in its SID and still applies */
+	rc = test_maximal_access(test, &test_nfs_mode_sid, &daccess);
+	KUNIT_EXPECT_EQ(test, 0, rc);
+	KUNIT_EXPECT_TRUE(test, le32_to_cpu(daccess) & FILE_READ_DATA);
+
+	/* An explicit request does not count it */
+	KUNIT_EXPECT_EQ(test, -EACCES,
+			test_explicit_read(test, &test_nfs_mode_sid));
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

