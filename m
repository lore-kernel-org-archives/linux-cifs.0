Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401553;
	b=Sq2cHHPUlqAxSMxhwE/BLKA9oXP4c/jBMYKeg9+WHxONOVuQlllwvQTBkKitd8xkf2n3
	 VG1KuMbRcyIp+m4dHfCxS/Z/XZVw1jNf38kQWfcE782RmO8BSA1VePr9/IIE7v49u9WMA
	 y22MhRdIPJ++18R1LmU2RFwB7MiCEA33lg2fwVhZIsEC8v6Gh2RrfbsN31XAIiuWYcV8n
	 dUWgUZiNS91J1awEN2r7qY7Vqjfml31MboBcFSas4nfwkUCJsrp+70AGeilPiwFLbPGjs
	 g/CsHt74U/j5lhauwHjD1QfHL357wff+hyQta//meuVMk8vM5s2FJ3m9kz1hL+Iz82A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iRBi0E+NiT73cYbI0/Lj2vdVzctZI7A/bz5apNMWMyo=;
	b=vCZbz5gNGhn9uWdzTuFKccGWs9dvu/bfLt8vi40lrC68jxPfCMaim2u+LRPoC413DVY5
	 zVnJkQrxqMQ8SKWwbF0a9jfBlsU1iMuAcjinyjcw0H8sOsbEzbMAOrj61iNGbcwr8hSkz
	 KQT7gnyUd5YSnSAZ5tbb460A7lBlwN2PyCndOMoTyR4f4sHB47DLnye+QiZZTtqN3T7dd
	 UanV06l6RIocJ6OsjKPES7o4OgZ3dOyFood1aY74ThAVbWu7Z7fJATyruA68oqiVtpXRc
	 box50IKvubhA4uLYf9tX3aaJKbJNM7/pAmLC/Yq0aWwjWrODebeHlFdLs9nuSsQrmHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAobC5lY;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E288B606A32D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 06:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E288B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAobC5lY
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f2f2edb19so146785085a.0
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 22:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401552; x=1798006352; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iRBi0E+NiT73cYbI0/Lj2vdVzctZI7A/bz5apNMWMyo=;
        b=dAobC5lYAUXIyea/v+tqqY+04UEHYWdsjU+F1V32CRIk7UnB3lV+POiae/HX8RZc/P
         hkwIV5D2DR4mx2J65BG6zxDCQ+Dbl6+f72Bt/R4+6nOGMl0dBIJFM7LKm3okkqJApB2b
         NiccPTOIGk9x+ada7Amr7mmOlsLJaxJx4/8GOwoT82YhqESDzFuo41y/4oRSSAYijSud
         jf1mh0uC8ywBgL2aqvFT6j4j2DA0ExNyjS/zMA2ngRgTziE0Ev/zIuGf/2uZuSbk3v67
         2gdByHzKszW6SDQ4ye91A/lziHON0RLswDg+sMPFR5pyTo1Ru6bosIFZch3GDiLsFHJx
         5h1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401552; x=1798006352;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iRBi0E+NiT73cYbI0/Lj2vdVzctZI7A/bz5apNMWMyo=;
        b=T3oOF74dHMKopAOk/T66luLWSTbXkiNM1DH59oZ9S28ePHpsRzGNyarKGNUmUcQFTF
         MMmtCGW8UV7m0EOBMGB734nBpSdCbaYFUO+sfcqkXwDGNzXyJOcSA1e6AlrwFpvdezmo
         KbKuWLCyI2BtIWFwq06eYfjNiHrbau+xydcCs34tspA+EYDPo9lqXgUxqF4e7MEfBkW1
         FrQNMOLNlw0fdSecGFxu91ZP5ds9tOwofNO0Vo7EiXMwITLFxB7vEACPcYklKWGUxcFw
         l6zVIxo+NBm0WDfTgNSydYuAkwZZb4pVbTU+rHZKSOBN03vzhLLwzql6FOEb7F4Uqlwi
         Q3jw==
X-Forwarded-Encrypted: i=1; AL+hErFvoUkiBE7V0/slKO1dPvNjSAg51vHG7RGD0fzeT0QCVmPrWzPqzEuftcBzvufkdUE9pubYB+omjE5N@vger.kernel.org
X-Gm-Message-State: AB4q+uHWVaBP2mnUjOVqiZe2+r+7boR/Svb0A8Mj34JI0zyr7K1qmcks
	DFHkdTDNncSeYlF+JjkjN+0YTUsQ3Dtc1xh9w0LMZXK2pN7p3ixKR177
X-Gm-Gg: AZFdTZdCSdQxv3JtmR24XfRyeTSPjFEBC5Y14x6OATpNP3/SlQu740tgvfUXMEi+xX0
	AwbJUmhCRlGQFUkOUZr2TnAfD1XCsGdIGhIb5ttABige5tZ3G+xVEMsC+pgDm4c4kTmOPjVdS/S
	BBCE35to4Q+k1Vkh7K5sDrNQgDCWLlZBmdm38Kqw66vVxrzK2K/q3GacbPiEPG40AH1sg6PAh4V
	eqZttoHx+yqeFbxUCLIhFKaZOXBpae8bclCWzHGCtJykrqyHFIMOiL4sxdb5h6rplaXWaYz8PWW
	lzZQUD6zL62ByNubYDM4szPEyg563NV4YRs1leBbmSVLY4JGjr2cst2IESDLECQU3AITnkXEWJS
	2n9Iyz2/5/0aR4/f1EmWpHCUwrTVvFbMhAVGl8queG1dff69jdo6lVF8qSOGCVwgqSXlgaB/VoK
	GVUcEVBKeryLR30fnoFZijWCvZJTRPBa8jrFejbm1bZLGDWWwq/zWYhth/ZGr02b5nO93dgUbdS
	tR9VNZ8H1/MDSewwfCgWCvPOvX9dWE03zYnbV4ObQ0TlkuHJAFUR+AjWd/sMnkw0KTDUKfFGUAH
	iosTXiIUmbgI/0tY5JmZxWJyPEMvUTE9YQRskSB0SbpcRYoFjPvIV2xz
X-Received: by 2002:a05:620a:691a:b0:94d:e5b9:697e with SMTP id af79cd13be357-94de5b96b95mr24214985a.71.1797401551776;
        Tue, 15 Dec 2026 22:12:31 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94d3aa7f91dsm114980285a.2.2026.12.15.22.12.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 22:12:31 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v4 2/3] smb: client: do not treat batch oplock or NOCHANGE as read-only
Date: Wed, 16 Dec 2026 01:10:41 -0500
Message-ID: <20261216061041.27a133b8ebffd91f@gmail.com>
In-Reply-To: <20261216061041.be6eb077c79257af@gmail.com>
References: <20261216061041.be6eb077c79257af@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On SMB2.1+ mounts with forcemandatorylock, smb21_is_read_op() treats
SMB2_OPLOCK_LEVEL_BATCH (0x09) and SMB2_OPLOCK_LEVEL_NOCHANGE (0x99) as
read-only leases, because both have bit 0 set and bit 2 clear.
cifs_new_fileinfo() and cifs_reopen_file() then drop a granted Batch
oplock, or a lease kept across a NOCHANGE reopen, to no oplock, and all
later I/O on the file goes uncached. Return false for NOCHANGE and for
exclusive or batch oplocks, matching smb21_set_oplock_level().

Fixes: 53ef1016fd0e ("CIFS: Store lease state itself rather than a mapped oplock value")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
 fs/smb/client/smb2ops.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 4a5a2f2dd..b0c8dc1f2 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -4609,6 +4609,11 @@ smb2_is_read_op(__u32 oplock)
 static bool
 smb21_is_read_op(__u32 oplock)
 {
+	oplock &= 0xFF;
+	if (oplock == SMB2_OPLOCK_LEVEL_NOCHANGE ||
+	    (oplock & SMB2_OPLOCK_LEVEL_EXCLUSIVE))
+		return false;
+
 	return (oplock & SMB2_LEASE_READ_CACHING_HE) &&
 	       !(oplock & SMB2_LEASE_WRITE_CACHING_HE);
 }
-- 
2.53.0
