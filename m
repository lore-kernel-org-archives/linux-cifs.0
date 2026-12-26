Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.150.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798324087;
	b=krhZ4UTb5n03T5sOmXLvucPznRz6ksaicESdd2td7UzMsPNIMF90LJjVmaaVGiok8Sj8
	 xoIXyNgL2RUpXaXFKvA4TgZZKa21JlqE3dHe0l05cqWkbELOaNRrLtgEFDQRjAG6OS2ki
	 tzXeO4f85wXziCqPCCiHn9NYk+tPhxxL+jIUY/yVLd9bbDdXxSk1896AjdhoECLALexjU
	 p36JjXMyftahWj108pDbuPGGnjNgCfjeOk9Z9wR+S1WHvdD9UgOFfmnk2aT/29s7Ha/r7
	 URGEzXp0Tce+kitz9rVl1NIUvO4WpHe6V7Obj4zWtKGK2mf1lpEcuUqblBeVKhYRlyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798324087;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Orig-IP:
	 X-Proofpoint-Spam-Details;
	bh=oTtUkv9BGM+8OY5IRHRM9B/QEtGNrXS5JRzxn2O4Krs=;
	b=1+46bNrCIR82+89ePmp46H0FC3WW/s1adJo4V5uOzw46XAi84vFHjGFVR8lyeo0EZbDx
	 pQLt90LJ+Y+0EP0arBRPafiLufa80V3JvyFWGU/3VqDQI4UwPUnZAv1Zqy2PbebIERRC7
	 9/qwK+6WD6aKBSssZaiYxOLSpwC8TGVdCEwsMpdjHa7dHdnYlhr0wYdLSIbcHDndBDEGD
	 Uw0LIWs61KDveDasRhMi+nWGl5Hakjv+v7pL5oOd+kptnd6Aw7pAJEJk0SS+N83APHURE
	 Zc/teOIi5q0t6UlvoBxUQVLwDsq1NnZjlIQ8nNZP8XToNLJyZbGLgHXaBTxroNySUSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyu.edu;
	spf=pass smtp.mailfrom=nyu.edu;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=TU863PCK;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=k9wfcpMi;
	arc=none smtp.remote-ip=148.163.150.240
Received: from mx0b-00256a01.pphosted.com (mx0a-00256a01.pphosted.com [148.163.150.240])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A19ED606A31F
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 22:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A19ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=TU863PCK;
	dkim=pass (2048-bit key) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=k9wfcpMi
Received: from pps.filterd (m0355794.ppops.net [127.0.0.1])
	by mx0b-00256a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQJ8mnA1660757
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 17:28:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nyu.edu; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=20180315; bh=oTtUkv9BGM+8OY5IRHRM9B/QEtGNrXS5JRzx
	n2O4Krs=; b=TU863PCKETLmUtUtjY+f3gsUzsfSC7MnrM+gEJveKee0fwtTSqqa
	zGktEvuCzs50pEWsW/0RYYMd0giuNc01IA4XYqQlztFYwKrrF5ac/vogWnM5jGho
	KkwuJokYNzO2g8Ow3Bc+CQr3DGxc2U1GknTltbAHKBXHosR3aELzoFu2PUDLuO+P
	E+xa/Grc7yKeiSa/fj8MTCuG+VThG5Tenun4KkQ8tABCqUEV5kO6wjXmwzLHIiAb
	ja5B1wuzKACdeDWmGrZc7nTcRMsuGq4XMx2KXU/8H50kzDPT1uYZ24lqWmi22SV4
	D1ERWlEd05HepZecv/d9wUeuUc+NupawSQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0b-00256a01.pphosted.com (PPS) with ESMTPS id 4jt7mr6k6m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 17:27:59 -0500 (EST)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-924912a7277so18367136d6.3
        for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 14:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nyu.edu; s=nyu-googleapps1; t=1798324079; x=1798928879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oTtUkv9BGM+8OY5IRHRM9B/QEtGNrXS5JRzxn2O4Krs=;
        b=k9wfcpMi4LIysGEQsrzPRAlZX1tLDRk55+EWYM7b8X9y+slzW7irlFVZoicPgr/C6e
         etlnG4tYC2lyZfej8ISByO57iJ6kMGqu4U/boTbiw0FXGRAwpM6McPPjzqFwXcvmQ5zo
         0/UjIaPk3aph+kvsdpHfJFKxoGRmypX0h1VClLUZFQNqCdpcrLxlQQTp3FECbepWk8og
         7z6ksz5AuU6GkecVp6FBV9W/zWL3Ec/Ey6SaPbmU6OAx/1aOrn7LxqPtF7/r1xSNXyLx
         TzSSilCYYmxsI/9pt2VQ6rAVDRRP2YL1Cb4MTtyH7s15bFxUMiZVUqRgkuu3szUkwXDO
         7Bjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798324079; x=1798928879;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oTtUkv9BGM+8OY5IRHRM9B/QEtGNrXS5JRzxn2O4Krs=;
        b=Up5bzxz74XJOniFyWUiMWnOaVFVc/lzEcSwwQV6+29KsULxRYrT9MczwwgpAXGiNzg
         eNlgtl5VGM6Xdi+Y0vNh0LWOvaaKcSwnzVxgUqp9ulSNYbwbXtsHkR4duQJDS7toDm4X
         +0UFeKsIx58snK+/xLp/chbQTwAhQ3wml4lvjGX6nxjdBJkXz0SYV1DpOKdQb6sG8ImK
         EGL7Fp3fXTuI7n6j80UJ+xwSL60kRz1SIbuLemTE5oJrJha0rQ/suAckrk9hkdKRSOZ7
         UFTlFmBMepxwk4aF8iGvj7WfLH8tN0REc4+XgFVLbRICLH84FI6SiATYd/u98/BGiSZS
         DrZg==
X-Gm-Message-State: AB4q+uG3dhNSxHcIOS85j/WkS2nMIu/G8DsCg4odqSVUApqgn6PE162B
	3SwjsT29GSv4lAZXjllDusouK7QxsHTzdzjEFexfmOf4qTZSMlfL7kwPC4d8VNlHL9f6wjPt3Am
	/SW1Bb6IvtJV3lHgy/HYI0UL+uX+Jbz3oyn8GQ1dAfpJ/+0DlOHwOu/8X/H1Ec/7UuTv9
X-Gm-Gg: AZFdTZchppR93WXMRioTJbyKRRBLJ4MZKZIID3isksvlSFYU4AIKPo+PxkpLnYrMPoL
	aZ7cWAOSltcy3xDMWXOS9FG8UptXAB48JRbPqCCu+EHXQgt3dnEIq1/DL3NFBuQp66zcs7yppjo
	rxScTv6h4kvPFN29f7xTBvYXX2M5zRg2Nzu1umxLYx1r4mC2mVoihiZfky4PTbp1+ZrDZYeQGhz
	4SJJqQTdr6ZfY5MKDdQNeLA/QCbxul53CR+OUlyFw5nqUPQEbpSoxyth8qV856pl5l3xylaxzIm
	rNB5USXIa5Z0brC5QcPEcbLBRZAtMxJFkPXgzayuNS1/HCvCn8bAdzpwImaUptNHEcsDUS3f4v2
	wKCb/4MMtpWHfgTAo2O+zb4UoUNyYnRO9Q9LPIxPkHCIhWzkjHKTOPRP6cl0abOOEAIuTsqehns
	6uXHImnqZCYcKrsrbYWV2R
X-Received: by 2002:a05:6214:1944:b0:926:4f71:9094 with SMTP id 6a1803df08f44-9264f719208mr250997406d6.13.1798324079032;
        Sat, 26 Dec 2026 14:27:59 -0800 (PST)
X-Received: by 2002:a05:6214:1944:b0:926:4f71:9094 with SMTP id 6a1803df08f44-9264f719208mr250997136d6.13.1798324078599;
        Sat, 26 Dec 2026 14:27:58 -0800 (PST)
Received: from jerrythepro.nyu.edu (216-165-95-152.natpool.nyu.edu. [216.165.95.152])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm61726536d6.11.2026.12.26.14.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:27:57 -0800 (PST)
From: Kaho Jiang <kj2864@nyu.edu>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>,
        Ronnie Sahlberg <ronniesahlberg@gmail.com>,
        Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
        Bharath SM <bharathsm@microsoft.com>
Cc: linux-cifs@vger.kernel.org, samba-technical@lists.samba.org,
        linux-kernel@vger.kernel.org, co+4157b6e126521082@bugs.sh,
        Kaho Jiang <kj2864@nyu.edu>, stable@vger.kernel.org
Subject: [PATCH] cifs: fix out-of-bounds read in parse_reparse_native_symlink()
Date: Sat, 26 Dec 2026 17:27:43 -0500
Message-ID: <20261226222743.150682-1-kj2864@nyu.edu>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: 3FLMA0O8Esj2R36RNGE6jaNB-j_Og0EY
X-Proofpoint-ORIG-GUID: 3FLMA0O8Esj2R36RNGE6jaNB-j_Og0EY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA4OSBTYWx0ZWRfX4b/IQIn7PQXg
 MVhmAew5b1Fg2JA0rx7oTzkx2aMD89A4XdsMYmR+W4en+o1PWwhblDbVJsFj5pCFTef7F1QXqJG
 NK+JizuwIxXRdFxyBV5h+aGJ+eI2zjcQH4nkh0P40IdF8kh8LmH5p5UELOIAHNPmTI4Ua7nhQUI
 WgR0kjfJ+LPjCXlfrCnaEIFah79zBB10zLJ/LLkXE6sgOPNDcfk2Ifk8TSYz4p3TjyW67V9T6tQ
 ERL8VMcmJsG+0eynwmgcoOfwiloNYraHzEvfyp8jU7HfM57MK5TDHBTd+FEQ712fZju+mV3MLN7
 0uEZeMN5vyHl0Z6Bfho5Ks9u/D+NIIdQ3rVouFynYmkfMrMmOAEFnrlN2FNvY4PtUxVp/bgUsTF
 vKtlOMHYNnH7d5wew5DlhU59H92hEKISvmytAnKwZ+4hlWGuor4iT6foc1wfNork/SfsXQi7jZf
 /pJtAUHRWNBCfpsF8Yg==
X-Authority-Analysis: v=2.4 cv=KKvPn1Fo c=1 sm=1 tr=0 ts=6b303f70 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=XOSEgz6QVjv06jN3H54KNQ==:17
 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=S0S_EcBMpFAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Se5WoFf3ZZRiLcel0nel:22 a=A3cO9-ABBa8CDv30UOuY:22
 a=VwQbUJbxAAAA:8 a=jpc4UREKgz8hz9QKxKUA:9 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA4OSBTYWx0ZWRfX/0OkucCb/rg7
 qTswBBfPzCoGMYpBUYDDjsfh07wRPDkVs4OO/VKo4aXDLp+EBzPkfevoXX4JEpOmNxpvZwLnK6F
 vLsOho06xKwk5iQZmwbzDIQLrvWmuFo=
X-Orig-IP: 209.85.219.71
X-Proofpoint-Spam-Details: rule=outbound_bp_notspam policy=outbound_bp score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 spamscore=0 clxscore=1011
 impostorscore=0 priorityscore=1501 bulkscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260089

A malicious or compromised SMB2/3 server can reply to
FSCTL_GET_REPARSE_POINT with ReparseTag = IO_REPARSE_TAG_SYMLINK,
ReparseDataLength = 0 and OutputCount = 8. reparse_buf_ptr() only
guarantees sizeof(struct reparse_data_buffer) (= 8) bytes and
rdlen + 8 bytes, so such a reply passes every check while leaving
exactly 8 readable bytes, and parse_reparse_native_symlink() then reads
sym->SubstituteNameOffset and sym->SubstituteNameLength (bytes 8..11)
before checking that the buffer is long enough, reading 4 bytes past the
validated region.

BUG: KASAN: slab-out-of-bounds in parse_reparse_point (fs/smb/client/reparse.c:1024 fs/smb/client/reparse.c:1112)
Call Trace:
 <TASK>
 print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
 __pfx__raw_spin_lock_irqsave (kernel/locking/spinlock.c:304)
 __pfx_smb2_query_path_info (fs/smb/client/smb2inode.c:1249)
 parse_reparse_point (fs/smb/client/reparse.c:1024 fs/smb/client/reparse.c:1112)
 kasan_report (mm/kasan/report.c:595)
 parse_reparse_point (fs/smb/client/reparse.c:1024 fs/smb/client/reparse.c:1112)
 parse_reparse_point (fs/smb/client/reparse.c:1024 fs/smb/client/reparse.c:1112)
 reparse_info_to_fattr (fs/smb/client/inode.c:1243)
 __pfx_reparse_info_to_fattr (fs/smb/client/inode.c:982)
 __pfx_cifs_sb_tlink (fs/smb/client/cifsglob.h:1341)
 is_bpf_text_address (kernel/bpf/core.c:1076)
 cifs_get_fattr (fs/smb/client/inode.c:1333)
 __pfx_cifs_get_fattr (fs/smb/client/inode.c:1208)
 cifs_get_inode_info (fs/smb/client/inode.c:1469)
 cifs_lookup (fs/smb/client/dir.c:870)
 finish_lookup (fs/namei.c:1941)
 lookup_slow (fs/namei.c:1987)
 path_lookupat (fs/namei.c:2332 fs/namei.c:2852 fs/namei.c:2877)
 filename_lookup (fs/namei.c:2906)
 vfs_statx (fs/stat.c:367)
 vfs_fstatat (fs/stat.c:391)
 __do_sys_newfstatat (fs/stat.c:556)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
 entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

Check ReparseDataLength against the fixed symlink fields before reading
them, mirroring the guards the sibling reparse handlers already use, and
report a malformed buffer through the new
smb_eio_trace_reparse_native_symbuf tracepoint.

Fixes: 5de254dca87ab ("cifs: fix crash querying symlinks stored as reparse-points")
Cc: stable@vger.kernel.org
Reported-by: co+4157b6e126521082@bugs.sh
Assisted-by: LLM
Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
---
 fs/smb/client/reparse.c | 8 ++++++++
 fs/smb/client/trace.h   | 1 +
 2 files changed, 9 insertions(+)

diff --git a/fs/smb/client/reparse.c b/fs/smb/client/reparse.c
index 8a1b9e8be5ba..99bd67be0db1 100644
--- a/fs/smb/client/reparse.c
+++ b/fs/smb/client/reparse.c
@@ -1011,6 +1011,14 @@ static int parse_reparse_native_symlink(struct reparse_symlink_data_buffer *sym,
 
 	/* We handle Symbolic Link reparse tag here. See: MS-FSCC 2.1.2.4 */
 
+	len = le16_to_cpu(sym->ReparseDataLength);
+	offs = offsetof(typeof(*sym), PathBuffer) - offsetof(typeof(*sym), SubstituteNameOffset);
+	if (len < offs) {
+		cifs_dbg(VFS, "srv returned malformed symlink buffer\n");
+		return smb_EIO2(smb_eio_trace_reparse_native_symbuf,
+				len, offs);
+	}
+
 	offs = le16_to_cpu(sym->SubstituteNameOffset);
 	len = le16_to_cpu(sym->SubstituteNameLength);
 	if (offs + 20 > plen || offs + len + 20 > plen) {
diff --git a/fs/smb/client/trace.h b/fs/smb/client/trace.h
index b442cccd1530..c78bf6513600 100644
--- a/fs/smb/client/trace.h
+++ b/fs/smb/client/trace.h
@@ -89,6 +89,7 @@
 	EM(smb_eio_trace_reparse_native_len,		"reparse_native_len") \
 	EM(smb_eio_trace_reparse_native_nul,		"reparse_native_nul") \
 	EM(smb_eio_trace_reparse_native_sym_len,	"reparse_native_sym_len") \
+	EM(smb_eio_trace_reparse_native_symbuf,		"reparse_native_symbuf") \
 	EM(smb_eio_trace_reparse_nfs_dev,		"reparse_nfs_dev") \
 	EM(smb_eio_trace_reparse_nfs_nul,		"reparse_nfs_nul") \
 	EM(smb_eio_trace_reparse_nfs_sockfifo,		"reparse_nfs_sockfifo") \
-- 
2.43.0

