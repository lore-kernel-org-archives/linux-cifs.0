Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267398;
	b=dMl+yLEpg0FBp+3k95TP8iG2DQENd5r8DdywaxKq3GYkrtkeU47x/JpM5S94gd03xhBQ
	 rar1WPsAkXBuxK+l1nXr/ru23ebbXLkp0VVTRqqNzdHY7tkNOfRoImPQD+DcSzhDip/LP
	 sxjJUBKE+uPytGWim5WpLFcw6AYEwl/dgW10K6VDrfy9ejLCqgvYbGDoOST3/TFRYPvyC
	 wMi5SB3LNgOYGB/ZkmTR6ZFFcBpGc+5oOrZ/MNsUpRyEdzKllJ5wzS0jXAOdFPIcQbKrA
	 BbdMIce6+7KHfURwfsOPI1S/VYMJN9J5rlm5PgG0OZrnLMx6hs1Od/oj6KQa/+qnNDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267398;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=6/n7K9OIfHS1GspXcFlxbWbigTWiRF0TwS71vDGR5B8=;
	b=c7ZtEZCPv5yqxLq9iYbkYQzZB168/nm9RGPRVSyyG21guYoarkfqRf2KNRP9zFUW3d0X
	 6vPnAv/MVg/9dGowi2myB0+mhi1JDhehR2TFZtThMbxvqfCAYQRKk0m6fr/zgU6oG3KSO
	 SbIFZ13ASMc0j3lTustbQqWGm3PgY6ZlfYNNsA5dv5oGQjDPNGN64MLYuNj0yrmbynPcz
	 BmudYZme9T1PuuWXgFEbW62NE/eulWSQEMme6vYPfrDEsIR/0SHTez+DfpHOqfhuAIJd8
	 QZ2vGvNQrI4bbyacAq/yNHDNO7pnt4otlW/aajI2n+BiaFeACGcBpMhOFpFF28FgQOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2920606A322;
	Thu,  3 Dec 2026 03:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2920606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADn9ZZv3RBrx0lFAg--.29955S2;
	Thu, 03 Dec 2026 11:09:35 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Henrique Carvalho <henrique.carvalho@suse.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Steve French <sfrench@samba.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC] smb: client: define async channel update serialization
Date: Thu,  3 Dec 2026 11:09:33 +0800
Message-ID: <20261203030933.45425-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <DK597PFVFKJJ.2OYNPDJX1P98C@suse.com>
References: <20260722041043.90682-1-pengpeng@iscas.ac.cn> <DK597PFVFKJJ.2OYNPDJX1P98C@suse.com>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:rQCowADn9ZZv3RBrx0lFAg--.29955S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYm7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87
	Iv6xkF7I0E14v26F4UJVW0owAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Jr0_Gr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIF
	xwACI402YVCY1x02628vn2kIc2xKxwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kKe7
	AKxVWUtVW8ZwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I
	3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIx
	AIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAI
	cVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUZa9-UUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Henrique,

> Do you have any opinion?

Delaying the mount work makes sense as a scheduling change, but it
doesn't by itself decide who owns SCALE_CHANNELS. In smb2_reconnect(),
the path that finds the flag already set jumps to skip_add_channels,
where it clears the flag just like the path that set it.

I'd fix that ownership issue separately and leave the shared-worker
rework out for now. Does your current version already handle the
non-owner exit? If so, I'd rather review that change than duplicate it.

Thanks,
Pengpeng

