Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922396;
	b=Js12dxBnCKwFXX8VFO+tQ95pbcfB4dUealmNdmNTYZwD9Hrom6F4N6NavOPEVis+zJcn
	 /beUQ0Pl8PsIEr4EIaw6zSx08Cf90w66kis1B7Bjo7YGbPDVYM38ryKU0nPj0r5bxfyDC
	 XhAhWeIbzCG/XrxHCLyIMlhUWZea6Yhxix6oxNwPBpfWSLHz5uFzqFo/Hdct3WvKP/MsV
	 +zUavaOuAwD6wLlt016ADv0fU6wb1pTvkvhXERgos/9U1cXXg0r+ardZ29ajgmTsCWmYk
	 ZeR+A8VQNCGcbWo0w0ZzwlxkdVb5I7Jn7gBTHVeuFy+6OyRvjecd2OZulgcIH/AG9GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922396;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ZjBs5yP3I7eYrPBUwnj1M0kBjEb5dcmJ/ceS4qeilvE=;
	b=3aCjxybNXgIJNJubFGMWCRLPAuYqv3UlVDf1UAmVV+KvfvvBjKALPPbYjp3eUaN50ovv
	 c6ZRmg6ko/De4w21JxWZ5QfF0iYrNYDQFi+MhW94/mTfPotVFENGTo0YD3QpfpbVH12Ki
	 TDeV7KMMpGwNWLsUDGCWpjrCohvTC57IkHy9c5DeflHMpjajm4r+GDsDoeMEd4XXgpQpz
	 QWmVNx4CYhePcHkzmuZmOtyzEG0766LFmxY1QySI4EzK6icNnWphN+FXWVlhmj8dNWphm
	 KHZPz7BEcfG0w85BrrDoPNKEaYQ3WDqnihWJeCHHpF61w1vYQvSVSoAqiV4Xejjt7oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Kgs5RtCK;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53EB4606A31A;
	Tue, 22 Dec 2026 06:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53EB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Kgs5RtCK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=ZjBs5yP3I7eYrPBUwnj1M
	0kBjEb5dcmJ/ceS4qeilvE=; b=Kgs5RtCKkLBtpoYhyLwQ+0YW6zRoqHlw55lhV
	AbGq8r5qecO1gWdKFjCpjdJQHE9Phe6IyEb1gwOYsbX41oIh6cJKvHwJnOZoO3/y
	UGL/2lbO9534roMpwm/8eNfVmJ2CYS0UCAgIwI4gm65CkXxMx/xrNqymjiZ3u3Vq
	4YDtg8=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgAnGSFZHiprtSPAAA--.1132S2;
	Tue, 22 Dec 2026 14:53:13 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wBHTV0PHiprhIwdAQ--.15699S10;
	Tue, 22 Dec 2026 14:53:11 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>,
 ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ksmbd: avoid cancelling ipc_timer_work synchronously
 under startup_lock
Date: Tue, 22 Dec 2026 14:51:56 +0800
Message-ID: <179792231622.288180.3268838353661700542@whu.edu.cn>
In-Reply-To:
 <CAKYAXd8RwfFto3Us+9QN2CPMrbHZEC0CVKban2QX4AQfhauJcw@mail.gmail.com>
References: <179786425054.243262.1650776070432167337@whu.edu.cn>
 <CAKYAXd8RwfFto3Us+9QN2CPMrbHZEC0CVKban2QX4AQfhauJcw@mail.gmail.com>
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
X-CM-TRANSID:Bg4BCgAnGSFZHiprtSPAAA--.1132S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUO87k0a2IF6F1UM7kC6x804xWl1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2
	x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVW8
	Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	xl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAK
	I48JMxAIw28IcVCjz48v1sIEY20_GF4l4c8EcI0En4kS14v26r126r1DMxAqzxv26xkF7I
	0En4kS14v26r126r1DMxC20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r1Y6r17
	MI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67
	AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26F1j6w1UMIIF0xvE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4
	A2jsIE14v26r4UJVWxJr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVj
	vjDU0xZFpf9x0pRMrW7UUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUJCGspRzUf0wAAs6

Hi Namjae,

Thank you for confirming and for the pointer to commit bacdcd4d4664 in
ksmbd-for-next.  I will drop this patch.

Best regards,
Keqin Zhang

