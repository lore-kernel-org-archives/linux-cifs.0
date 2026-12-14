Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245017;
	b=Rf4bHlHrcWLj6YjETAutZXOBhQssxSrOBZKkTX91vJowagX3DZ/ya9qWHiK2mmpY90E+
	 dHOx7n7sCPYKvSXCVfOtDfeXid73s3yngbJc2cR4zJOw80jlGshirz3fX8eoAhieKaJye
	 foZTPbjepleiHq7JOpLk4zaodapN5vLS2DOrtYBCMokp4r+cBdYHwhJMHEgyn/Y7j0Ctc
	 Qr/up6/sXOalhu8UUB1uEDTPVqHKS9+sJZa7V+zkbWaug2il53uEPrx/HYRfYt9eu/SPo
	 UXpN1LggcU2SAW5NfbplF2kZk01lLrtOzbpEfLCu5No8dnaJuDZCJMSEXo4BwjZoL9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245017;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=VJY2l6NYT2JX40CWMM7texT3efoI5wwzWwNN6gh0IWc=;
	b=jNLlH+xzziDKQv40thOtdaBg+z5ZaHlNlV4+dmqEH0ErXnWyag6P+KdzISySRnt5jnJh
	 sgQINgy4Io5k0LIyk1OzDGSWExXwqOdINO91LIepifJM+KeWwp4BJOk9QbU5/nRkl4/3b
	 Lc5DdOvf/ooTg7bsP7xoG99D6jgBlEA/V4hSJjXDLgePnDz9D3GiRhoECOzEzoGGjIkI0
	 wTBjWxv0IGW0n4MVoyoBt4n3KdPMVLSvS37jiq6v/R4x0WHC0PDvRZZbWVQ03hAX6EG4Y
	 D3lOuxlZBFJLiTwaliDhMJU+NBiWjBAi76bOvf1gtevIsGvZzQcxNyt7Ipd8hXzWlNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=YtksP4WN;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F87606A327;
	Mon, 14 Dec 2026 10:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F87606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=YtksP4WN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797244988;
	bh=VJY2l6NYT2JX40CWMM7texT3efoI5wwzWwNN6gh0IWc=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=YtksP4WNui0DGZZ5ktau9/mTiiXSng8f22HMjMsp48VmR+nasshOQXfEkL5XYRxMZ
	 92fsUvFSL0wQTONHC2Ppn8g6toph4i+OEVRNuk/nPu+/wglBVYQ5eyWpzdhNU5IbJt
	 BTGVJ/rohzW5+PmwzWbHiE9EzeP/fxzRJn9osEJs=
X-QQ-mid: zesmtpsz4t1797244972t414928ca
X-QQ-Originating-IP: 5uY+N1/iwSDQj8Taz1Fm1PdPnLU/kN02CBQdkVNxCwg=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 14 Dec 2026 18:42:50 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 695548280431574898
EX-QQ-RecipientCnt: 6
From: Wentao Guan <guanwentao@uniontech.com>
To: sashal@kernel.org
Cc: stable@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	linkinjeon@kernel.org,
	chenxiaosong@chenxiaosong.com,
	Wentao Guan <guanwentao@uniontech.com>
Subject: [PATCH 6.6.y && 6.12.y && 6.18.y 2/2] ksmbd: fix durable reconnect context parsing
Date: Mon, 14 Dec 2026 18:42:13 +0800
Message-ID: <8A83D49DCE687E58+20261214104213.2074899-2-guanwentao@uniontech.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214104213.2074899-1-guanwentao@uniontech.com>
References: <20261214104213.2074899-1-guanwentao@uniontech.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MIEbEOayU4LoldZEm67S187Tu4DeFdHn8cle6QKuaOPNz0qeEvcuEAVo
	QEoMkq2NcAymRguL2RCAQdlxKq70IuL+MZK+5KZA/09Jc4w1uzg7TYx9nzDuGJ4l0Ud8oit
	6dwZXCZxsR4A2d9ekDo2EkRvznGoxhSTZ/1cwwNZb5G3WtR9ilWSyQwP6tFjBgu4YR28eMP
	GfNxCxWUaFxaSIWF0qz8tzPvYs5789TpmjX7d6TWwZNTqopxxFze3qyHtX6EqYTeDN4YVYZ
	zNzJzSbSsqL/BXjDaCSaL49I3lmEzY4Ul10yfDvHtFjS9sz9Zj2NOqnIMUysKHFO8XeAvis
	chH2k5RBIlMQU4LvzipZAfirEXXl2q3Hshb0DXFralNKqcYq8BqJ3T+KKrNjqDG9ZPfHPb4
	dKdxoEc7fT+ha2GI3GorCyt86TWKtSZCcqDihSUIkggN6YSNkPiejnaHTW7Vu/RUWCJHhc8
	xvSQt85Ik8gChkRcFCuJq419tnYU76ITKgrNSvmCAIwKTaprhONtGAS5wzacfxfd1q3ek0h
	Ox8BtUTcM3YgTJ54v7mBIpGwoMtYpDOEaP+vx5340Y2s9YqkEk5mflB4zH0IBKFeqy7Hvnu
	iBWZgEFU8m5Pmg+OyEliLZCBNvTxcl3CQc7/0BCcCAK7MePuJQMAkYoXgOUtNU2gl01+6Ug
	Px9q+Imx/vhS8+O+kPX+FTl2VFRoddO78p4w1D6pJAqbs8e0IWfXiIysfQRqqgs4nJh59ov
	Yd50VYbL0+gSFXoG5TbIP8tB0oENuNakHw9l/D005B9B1VvE8NihRdMjQhq92iVtRs8uFIc
	ZvkUriz3DPiBinoNOCLAAzSopVw54g/7QUQcb2XBX4g8BwRJ1nEQO5Zp84zzCfxAj2rJGVe
	/atZIhliskTXBSL/AcC/poDeoUUvLgwYOQ/47tMm2YHUwlH4FtZnXQZboiDmkzKeAwvG1aB
	3BoLm4eOpwXXetDODfxqEeJsOl0WP6uVdqnbI7DBkc8ycxE3iPbjbVhF6P/zMEnxn+oo6UG
	PdxtykgoGsGqbWqjNl00tBMq+qrrA+bb/iP2FgkfsYIfQQFaepkjUGJEmRKWL7P7KcPLJOh
	w==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

From: Namjae Jeon <linkinjeon@kernel.org>

SMB2 create context DataLength describes only the create context data
payload. It does not include the create context header, name field, or
any local padding that exists in ksmbd's helper structures.

ksmbd validated durable reconnect contexts by comparing
DataOffset + DataLength against sizeof the whole helper structure. This
rejects a valid durable v2 reconnect context because the wire DH2C data
is 36 bytes while struct create_durable_handle_reconnect_v2 contains an
extra four byte pad.

Validate the durable context payload length against the corresponding
payload member instead. Also keep the reconnect context authoritative
when a later durable request context is present, matching the existing
durable v1 reconnect behavior.

This fixes smbtorture smb2.durable-v2-open.durable-v2-setinfo, where
the durable v2 reconnect after SET_INFO was rejected with
STATUS_INVALID_PARAMETER.

Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Steve French <stfrench@microsoft.com>
(cherry picked from commit 73cd6295d01d8d49abaa03472878ef133e43d26a)
Fixes: 542027e123fc ("ksmbd: add bounds check for durable handle context")
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
---
 fs/smb/server/smb2pdu.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 871e1589dc55e..f7f7c653d9d4d 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2820,9 +2820,8 @@ static int parse_durable_handle_context(struct ksmbd_work *work,
 				goto out;
 			}
 
-			if (le16_to_cpu(context->DataOffset) +
-				le32_to_cpu(context->DataLength) <
-			    sizeof(struct create_durable_handle_reconnect_v2)) {
+			if (le32_to_cpu(context->DataLength) <
+			    sizeof(recon_v2->dcontext)) {
 				err = -EINVAL;
 				goto out;
 			}
@@ -2860,9 +2859,8 @@ static int parse_durable_handle_context(struct ksmbd_work *work,
 				goto out;
 			}
 
-			if (le16_to_cpu(context->DataOffset) +
-				le32_to_cpu(context->DataLength) <
-			    sizeof(create_durable_reconn_t)) {
+			if (le32_to_cpu(context->DataLength) <
+			    sizeof(recon->Data)) {
 				err = -EINVAL;
 				goto out;
 			}
@@ -2892,9 +2890,8 @@ static int parse_durable_handle_context(struct ksmbd_work *work,
 				goto out;
 			}
 
-			if (le16_to_cpu(context->DataOffset) +
-				le32_to_cpu(context->DataLength) <
-			    sizeof(struct create_durable_req_v2)) {
+			if (le32_to_cpu(context->DataLength) <
+			    sizeof(durable_v2_blob->dcontext)) {
 				err = -EINVAL;
 				goto out;
 			}
-- 
2.47.3

