Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796465765;
	b=tYESezP5Zt/bribYqauROoRaTsLK45B7BRhX53Xclg1aRbc1cT5g9lUWofvmqfKksCxZ
	 QzQnZTLEb2VmcYYgw0p6VCmWnjIUncM5lb2jbqJC7VqFiuAGxCVEOfz3Yybww2G430a6k
	 WW42XALNN04589OXDnWON31MOCvUzzuS1bIjpyKTjcZDD9lC9olICxg7tezKfU1B2hFyw
	 7KnGEeJpcSqEdIVNZJHIU3Aa/5QWlgBq1l05nSlaNgnXzlIzWgEv54mHy2wm6wSuTb8TH
	 +DMZBQbof6LYRVVKpUwPxtz4EXWp7Mq86x9FWwhAnRLqrnxe7bjob/c72t/NnUBs5vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cUaDFJ3QFgWke1GCRa8nvb6njB5qrn5HisYlRQUQ3DE=;
	b=mYTVGV9rpqm6KgYhPGTHwhKPjxrrT6icB9mpU2B82FhV0aLXIBezHdYbzyl6phDHLV63
	 veg70iqyjCjjf+D97tvbIWdVTSrroc+xrRWlSv45RnKy1pH+IcnK9mcAeESkzjJibCPnp
	 nJUIRXibD8VaR1viLRrABbcpJcbT/7E6m2yxJvrfsMjWyMM69Det5TKwhGZ1ujmdz1pif
	 nF1+Q21H9WpPXi6B4sG7UDk/7LyuDcLDN/smWA7lStfUS8x0PApUhbWTEDLi3yqa43+0M
	 wBZrR51r64BkI0JTxz780sXxZCIDjoH1em7iNjXZFaQzCigFHYZFcfjkLitk2N8cM/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=c8A8jTnp;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99620606A681
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 10:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99620606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=c8A8jTnp
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b59dfe466bso2461073c88.1
        for <linux-cifs@vger.kernel.org>; Sat, 05 Dec 2026 02:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796465762; x=1797070562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cUaDFJ3QFgWke1GCRa8nvb6njB5qrn5HisYlRQUQ3DE=;
        b=c8A8jTnpWGaF0eyHleSDY8WOpHBPsEBAP+83oMalIRY2EYXq43y1HoOGLKkcn8peE1
         91bgRdqY4H+mXqkvQNKjC0Ls0vdmV87rH+JpGGDrq60IGnmLCwyH9oTOoqHP/JQ4MQR9
         cnRTQdcqUE8HUZAnnA92ZI6kkx1YjF4s/8w5w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796465762; x=1797070562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cUaDFJ3QFgWke1GCRa8nvb6njB5qrn5HisYlRQUQ3DE=;
        b=mTVCFHECStO6HIw8t2gR0hKicRtI1Uvisi2MYPA3LVSPMXY6dKjvxhzaOEl0xflWJY
         UKBbg3+qeZ9bsP3dw68QlnT+S5sXyeJPr86RJCCNxFVeBzmuVc4q8DBzemaP3RTSjDxD
         Os93Od0sCbzdxfBpNvdCJGu8t/WRxvisBWrdwsXiAIkizC0NztLButgsDOW488iHMT3F
         fuK2FMHgpYZTY3+f/7ez6LY+1yS3qMqlJno3QHTqOHHtWUkziUS0HyPozYR7JKAY67mx
         HxIClqAr4n0dgGwAnHKFOqpPZ0UJTrGiuuUjYYTIaJi8dJhZXWzIK9Lt80tpmoaWruE0
         SWyg==
X-Forwarded-Encrypted: i=1; AL+hErHr2t2ZW57wH7sNi5ZLr5Nexb32Gq9wG7AaSDPJrC4LL0Tyd+4eb0W37exc1giExUMHPk2Z18PiG5nf@vger.kernel.org
X-Gm-Message-State: APuU4Z+p6BF/dBMFzdRiBRM+kVw2PTW7ZpMPTkJI3S/rLjCS+8W1sm6Y
	fLa073CqkJtyIXyYsVmc8bRcwFPRPO4uhOr/Q4lbEFTXEAAC7JNoXzDFBR5icJ85RRo=
X-Gm-Gg: AZFdTZeSFLf/6vehuL50AvxiRMxEB6vgEzhvvT+CYAcBf7XAXqN2H0oHcA41A+2GuUe
	aEs09i9Hz/WiezZfZsXmv5XHaLmPOGJZUIC9XxaGlF3JjxK1U4wYSOo0pRfcKlTietZKz2bPP+9
	u+YFw9ircdL9Wsh0Dr+qKhgtl7mJ/0TY/QXXcDt1R16j8/JlTnS9klpzUHv8g8fsyQfyePd6ZMl
	L0apU/DMccL10pUQ0fKqloiir7zUBEoIn4KMkY69o5+P2rG0llgATbWrWslRb8HbERo9So06SVb
	cC1aAZYNo6FtDYJiozrh4mBdDTkFrKUFJJa3G0l399QumW/LkiutgKdoHzviWZjMnXDnPI157FR
	f7o4/xeMoEB5SQBxyy5RO7oD8XIh64UPyPkIcOo9VzL/zdFdr1NFaAbvcP611bGgVjSosSig8FP
	cfAjFk6OLFQcaN/Wcaz/UHD5WJ4CtGy3zMom0nQAiUVflanyfXSSXfThWK6mIAyRHXUN/U4AKuX
	5TTMYSIfSqkVLuTx/hfMftaxQCpgg4cj+DOcdfHEu+0DAorP6xNT5ps2H14RdpdZcT+zRsQcmP+
	yjLDbQgSR84+E/jvCl96cJhVFoX1QOPlesw3suqtaQ3toiLS3RUGdebhslHfNuROMdbLmt7cbS3
	ZOXYDnEu6mJwpwltX2z7unp7ffEdgVGNqqx0EbI5z+IA7NAfjPwhYg81fzW2YOT+uAu+mTLphHw
	MQqNjuAGjujA==
X-Received: by 2002:a05:701a:ccca:20b0:1b2:373c:997 with SMTP id a92af1059eb24-1b5d7104e9cmr4128658c88.25.1796465761519;
        Sat, 05 Dec 2026 02:16:01 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm16807162c88.8.2026.12.05.02.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:16:01 -0800 (PST)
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
Subject: [PATCH] smb: client: check the cifs.spnego key lengths against its payload
Date: Sat,  5 Dec 2026 15:45:55 +0530
Message-Id: <20261205101555.227652-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cifs-spnego-key-lengths.20261205@iiitd.ac.in>
References: <cifs-spnego-key-lengths.20261205@iiitd.ac.in>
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

The payload of a cifs.spnego key is a struct cifs_spnego_msg followed by
the session key and the security blob, whose lengths are in the header:
sesskey_len and secblob_len.  cifs_spnego_key_instantiate() stores the
payload as the request-key helper sent it, and nothing keeps its length,
so the session setup code has nothing to check the two against.
SMB2_auth_kerberos() copies sesskey_len bytes from msg->data into the
session key and sends secblob_len bytes from msg->data + sesskey_len to
the server as the security buffer; sess_auth_kerberos() does the same
for SMB1.  A header that claims more than the payload holds makes both
read past the end of it:

  BUG: KASAN: slab-out-of-bounds in SMB2_auth_kerberos+0x3a8/0x5b0
  Read of size 4096 at addr ffff888040f862b0 by task poc/9451
   __asan_memcpy+0x24/0x60 mm/kasan/shadow.c:105
   SMB2_auth_kerberos+0x3a8/0x5b0 fs/smb/client/smb2pdu.c:1809
   SMB2_sess_setup+0x1b4/0x470 fs/smb/client/smb2pdu.c:2087
   cifs_setup_session+0x49d/0xaf0 fs/smb/client/connect.c:4240
   cifs_get_smb_ses+0xf4a/0x14e0 fs/smb/client/connect.c:2535
   cifs_mount_get_session+0xc0/0x2e0 fs/smb/client/connect.c:3660
  Allocated by task 9458:
   kmemdup_noprof+0x2b/0x60 mm/util.c:138
   cifs_spnego_key_instantiate+0x3a/0x80 fs/smb/client/cifs_spnego.c:28
   key_instantiate_and_link+0x314/0x330 security/keys/key.c:544
   keyctl_instantiate_key_common+0x240/0x350 security/keys/keyctl.c:1228
  The buggy address is located 0 bytes to the right of
   allocated 16-byte region [ffff888040f862a0, ffff888040f862b0)

Check the lengths once, where the payload comes in, so that its readers
can rely on them: the header has to be there and the session key and
the blob have to fit in what follows it.  Only an overrun is refused; a
payload with bytes to spare after the blob is accepted as before.

Only the helper that the kernel runs for the key, holding the key's
authorisation, can instantiate it, and the type's vet_description
refuses cifs.spnego keys created from userspace, so this hardens the
client against a buggy or compromised helper.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: f1d662a7d5e5 ("[CIFS] Add upcall files for cifs to use spnego/kerberos")
Closes: https://lore.kernel.org/r/cifs-spnego-key-lengths.20261205@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/smb/client is the
same as mainline's, with KASAN; this patch was the only change between
the two builds.  The reproducer installs itself as /sbin/request-key,
instantiates the cifs.spnego key with a chosen payload, and mounts a
minimal SMB server on loopback with sec=krb5, as SMB 3.1.1 and as
vers=1.0:

  before   16-byte header claiming sesskey_len 4096: the report above
           with SMB 3.1.1, and in sess_auth_kerberos() with vers=1.0,
           4 of 4 boots each; a payload with the session key but
           secblob_len 64 and no blob, and one a byte of blob short:
           KASAN in _copy_from_iter() as the blob is sent
  after    KEYCTL_INSTANTIATE fails with EINVAL for all three, no
           SESSION_SETUP goes out and the mount fails with ENOKEY; no
           report in 12 boots (the first payload 3 times per dialect)
  both     consistent payloads, exact and with 4 bytes to spare, are
           accepted; the server receives the blob they carry

The patch applies to cifs-next (9b62aa64ed00) and mainline
(c3500c5ef648).

 fs/smb/client/cifs_spnego.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/cifs_spnego.c b/fs/smb/client/cifs_spnego.c
index 44c407275680..69c3e3eecea4 100644
--- a/fs/smb/client/cifs_spnego.c
+++ b/fs/smb/client/cifs_spnego.c
@@ -25,8 +25,22 @@ static const struct cred *spnego_cred;
 static int
 cifs_spnego_key_instantiate(struct key *key, struct key_preparsed_payload *prep)
 {
-	char *payload = kmemdup(prep->data, prep->datalen, GFP_KERNEL);
+	const struct cifs_spnego_msg *msg = prep->data;
+	size_t len;
+	char *payload;
 
+	/*
+	 * Session setup reads sesskey_len and then secblob_len bytes from
+	 * msg->data without knowing the payload's length, so check here that
+	 * the upcall sent that much.
+	 */
+	if (prep->datalen < sizeof(*msg))
+		return -EINVAL;
+	len = prep->datalen - sizeof(*msg);
+	if (msg->sesskey_len > len || msg->secblob_len > len - msg->sesskey_len)
+		return -EINVAL;
+
+	payload = kmemdup(prep->data, prep->datalen, GFP_KERNEL);
 	if (!payload)
 		return -ENOMEM;
 
-- 
2.34.1

