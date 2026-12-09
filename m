Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825300;
	b=1K7vU61c1RowK12jUCzNA0+ABAH7qDXw3phqF+al6MP/T0icogkTVjwl7f9bbDcUR0UJ
	 yxymc/hz7x1Vu3aWueh7RmuFfRLyuHI7DrigXXEDaK4vMN72zm9x7dP1dM+zA9QDUPh5c
	 j6yX3j9WVmL/FyiY30Y/SP9M7tdymK/U7hTezFaZELRrW6d0oILF6ecRTf+aSCSFDFwCV
	 XVEAkSA/s6fcKpedMHtAbv+wQZCBMKYtndJITPuLuTZpxui1lKt5/dSm+e6Zpx1ymFrRB
	 yiMgmmFxLgfks+mC0AciNna66GUesDSgWpxw8WYFjs9xktW0rhUdUMr7/9OSRm0FIaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825300;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Sak33KsFPkBVDj4vxC2YA4FH2C6VWERnjJnB93Kgv1w=;
	b=yVNYq20vO+PKkI6lnuo4O8N2T/a76GJSUvQz0Gfmm/5nJHTNw3iUUi/qn3DuyTVBPrwA
	 XvdrS4F2gtMP0b3m1xdcDSF+kgOhuniDm6M4f0IVhxVFwa1foAXhD786ncDtkSysyV4UL
	 u4JMYImRYyrOHxxPJiR1lzMYXajjDUPMXwoJn2/btorMu53kLqqyZGsKX4gk0X/FNOM/f
	 xwVqeUR1SI1zYrK0z/GgJBKzttHjAyIJKXLLDI0CeFLzTDvY/2zEOV8obn4plB10Z5qjM
	 qolUF7CkFzNsdgpgFeoNKczofbO2/WmDS9NhLiF9rueVXrSoIGfFr/9rZonTFEhSSNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=ASoAk4yu;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC4F606A31D;
	Wed,  9 Dec 2026 14:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC4F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=ASoAk4yu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=Sak33KsFPkBVDj4vxC2YA4FH2C6VWERnjJnB93Kgv1w=; b=ASoAk4yu8BITbmx16RtiwSdRd2
	LeZASqntvyNXqJkqj9KlZ3cn1OCuBx9xtuPPzy/qyCpdl4akypJ63+kE7E2Or085bLc+XiwMKyCv+
	3hu51y+JI5nVGTN2Y02xT0Zj94l0rvOXppGlCVz+2lfceaRXGBFvJXo5HiRh4oE1YikQSwv/VxU6y
	d/q/9TZ28efOqSTEEVTRRmYyEjY3IM8FYGrDNlYgVq9A8oDZEbtrSUDrYfd0vMtNHiocRGUs2b/jF
	/RmXGbsdEZuEdAH9TWR52afy2sL21ErNCEST7Bcz2jbBL5o8T7bW8+OSUBVMCKhFpJJ+Aow7e+gJx
	CYDb2SowEuCAcktNpbmB4uZt+cDO+cHasD/7GzogmlzZwUP67mXFAhcux8CRRTdr3zL03dxgwxiM2
	wLfakTRKZ82C4a1b3M/uHF/cXwD4BB1N2vLq4ZKfvwjghQmEUNp2wo7r1rYPb0YmfxM8iqt0MaS+N
	Qu52MJpw1Wsfb0vQErUE49YL;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbILA-00000001bbp-0TTg;
	Wed, 09 Dec 2026 14:08:16 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] MAINTAINERS: add the trees of the SMBDIRECT entry
Date: Wed,  9 Dec 2026 15:07:36 +0100
Message-ID: <20261209140737.3261698-1-metze@samba.org>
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

The SMBDIRECT entry has no T: line, so neither contributors nor tools
that pick a base tree from MAINTAINERS know which tree the patches for
fs/smb/smbdirect/, fs/smb/client/smbdirect.* and the smbdirect headers
go through. E.g. Sashiko only tries cifs-next and linux-next for a
series that touches the smbdirect code next to the client.

The smbdirect patches go through ksmbd-for-next, client side changes
sometimes through cifs-next, so list both trees, ksmbd-for-next first.

Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
Paulo, could you take this with your fixes for 7.4-rc7? It only
changes MAINTAINERS, and Sashiko reads it from mainline, so the
smbdirect series would get reviewed against ksmbd-for-next earlier.

This patch was developed with the help of Claude (Anthropic), which
was used for code analysis, writing parts of the code and the commit
message. I reviewed the change and take full responsibility for it.
---
 MAINTAINERS | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..12628e75fb89 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25919,6 +25919,8 @@ R:	Tom Talpey <tom@talpey.com>
 L:	linux-cifs@vger.kernel.org
 L:	samba-technical@lists.samba.org (moderated for non-subscribers)
 S:	Maintained
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb.git ksmbd-for-next
+T:	git https://git.manguebit.org/linux.git cifs-next
 F:	fs/smb/client/smbdirect.*
 F:	fs/smb/smbdirect/
 F:	fs/smb/server/transport_rdma.*
-- 
2.43.0

