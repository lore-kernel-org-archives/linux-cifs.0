Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829936;
	b=ZbnHbmvR8+ybbs29oVIiNiPx1Mu+FevikbHyYMMPfAY5p5FQVwa4g7L0DKwdvbkTx5WW
	 ugBNCAfvBmhmjkpS67/a15smjoa/cxO4U3kaG1XdA+/gFDlBfryae8QVNqhO9otPv7Ncq
	 z6jjGnfFHtGPYR8HvylWw5cV6zZQZyh8Vv68BmNewbra+ik1/DDTd+NDqBcbu3mGqfi0f
	 hsctDPZ5+6anhOo0xB930jh2wfGg53bDC9o4hozMgmYx1tyY7gmGl4kEEEpIxjYNTZZpT
	 8P8w0aKg36beAArHIdfoFrOLL2mMRTqX1F+82sZ48iynDHpjI7sOEqKA7c6GXNIcY4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829936;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=QR4dxxWOJ+wEt4IcAMMjfcV4nTv77HWLG2CMCbmfs3w=;
	b=bhk4aB43hon/AoyaSezod1d4dHEnqa1ZoYSq7BboRgI0pZ85bKG3v6ssRL3X4txXBNow
	 1Y5tbmccOgVHl93JIYcHFDTiPMpIWjOWM8xlWOEa/nIgi5di1JF6GjKYSAaqMp0E1XfPv
	 V7qPNtF0PGreUrw4o19d/6FxLo+CyjnC7slXq3AdA5lCgBnj1374F2N9OQ6akrL3W2Fax
	 63iiergr8NGxnrW3EXqLF/BdKdQPXsAroDJ8zcuUza2GtLoyoDjlexECvu4zjM2269UvB
	 R59+aJMP7I1bvMifjqAqCm6oOYT9lwRyLxM8tIc2F+NBCkJmCKp+IcGwosp6q+oeZTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C84606A31A
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 05:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S3;
	Mon, 21 Dec 2026 13:12:09 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Namjae Jeon <linkinjeon@kernel.org>, Paulo Alcantara <pc@manguebit.org>
Cc: linux-cifs@vger.kernel.org, samba-technical@lists.samba.org
Subject:
 [PATCH] smb: client: use clear_and_wake_up_bit() for TCON_LINK_PENDING
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992656.3852368.12546161113008787167@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S3
X-Coremail-Antispam: 1UD129KBjvdXoWrurWrJFW5GF4fCF1xCFW7Arb_yoWkWFb_GF
	yfZrZ5AryxWa4rKwsrXr1Syws7Ary3Gr4xGr47Aw48JayDZrs7Z397Xw13Ka1DWa15Gr45
	Jr1IkFyDAF10yjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbg8YjsxI4VWkCwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r18M28IrcIa0xkI8VCY1x0267AKxVWUCVW8JwA2ocxC64kIII0Yj41l84x0c7CE
	w4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6x
	kF7I0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0E
	x4A2jsIE14v26F4j6r4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4
	AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
	rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtw
	CIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26ryj6F1UMIIF0xvE2Ix0cI8IcVCY1x02
	67AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26F
	4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7I
	U83Ef5UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `clear_bit(TCON_LINK_PENDING, ...)` + `wake_up_bit(...)` in
`cifs_get_tlink()` (`fs/smb/client/connect.c:4546-4547`) with
`clear_and_wake_up_bit(TCON_LINK_PENDING, &tlink->tl_flags)`, matching
`fs/smb/client/misc.c`.

`clear_bit()` provides no release ordering for `tlink->tl_tcon` and
`wake_up_bit()` performs a lockless `waitqueue_active()` check with no
implicit full barrier, so weak-memory architectures (AArch64/RISC-V)
can suffer a lost wakeup or stale `tlink->tl_tcon` read.

Rebased against `torvalds/linux` master (lines 4546-4547). Full kernel
build and SMB runtime tests were not run.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -4543,8 +4543,7 @@
 				drop_mnt_ref(tcon);
 		}
 	}
-	clear_bit(TCON_LINK_PENDING, &tlink->tl_flags);
-	wake_up_bit(&tlink->tl_flags, TCON_LINK_PENDING);
+	clear_and_wake_up_bit(TCON_LINK_PENDING, &tlink->tl_flags);
 
 	if (IS_ERR(tlink->tl_tcon)) {

