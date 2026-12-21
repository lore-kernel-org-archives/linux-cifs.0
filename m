Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883573;
	b=5KKTwxL1RYUmRbpHt4jdWn+HBPji7rQAwqdbsUtYPmu8bHpN3WZ1uBY8EPo40ZpdFd6p
	 NmD8hiMkeUk4t3mxPXG2kNCYLRKWWIokD354m6MZL1fxTPteHegh0bUoFkZFZ933ko3nr
	 G38biWuINuc+t+c1XaESI7D7BHL2EnCGZnICPD7e8ItY96p8sDypEZAHg3YIEQoGGnGED
	 k3sqb+6Zi1X5UTR3uMTAseDf6C2WDX9X1HzIZ/XwUVCmUkfokAEVX6o7oJN+8S1rBwMRQ
	 z3LcG7ftiDrlcIOK80U/7fOptUHjDR7jLgh6lIUJWVQL7plNj/O4lDDP5KBXqhD1U6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PYRLx7DStxBviEKnkbdeAmEL2/zfDG0YwBHMcGKp5Q0=;
	b=Uw+g6W6jvJFqM1pVlQvpWJP5O7VZJi2KXODI0FZx8q7/FDSwDxgyQqO99Q6s91QqYRTA
	 nccWMvla9+7Us0gu3T3smJ2VLVeJzL+7eQAv1UFWebFqF+AEjDN5GuFW6M26dz6dh0q1O
	 zk0v+KzjvhqlAhTAJQUlSNH+9bXVtuGghXl7OIfp64VsDow8VbPJLdAVYIwqqYftSy+Yr
	 QqFy+Ai/feNu4mmcWA4k/WfL1l+u53Y1mL4i4gGSdcI9/4sQZFVMjmHlV+JZRGGY0NsD4
	 ObV5ue2M9i4roCRWwmX9JSapAgNNqIhA8tds5dXVpuookEJzFrXo84DnBHZQDheKbiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyUR5ufy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35048606A33A;
	Mon, 21 Dec 2026 20:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dyUR5ufy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B51401F000D9;
	Mon, 21 Dec 2026 20:06:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883573;
	bh=PYRLx7DStxBviEKnkbdeAmEL2/zfDG0YwBHMcGKp5Q0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dyUR5ufy7vSpCgiI4lRjmIyWDwEL+pB9hodXTmuQWfMISRHBw42ZLhBp211VJp4DC
	 AJ5yyBDrEexVdybmIhV5ZTiylMbS2Oh6ZYt1Y4WEogKNR6Rn/KQpXJe9SrkouvD6JJ
	 K6ggOzTsQYSVEx1x7wfv9eIcJqSpM3Uz0mcXYj/72Po/zfD8w8aVOONj4jeRiVABrz
	 eUlcYo+xKU9Or87+iSINp85k6khBKaSM3A2IikoWItc9T+L1ijgZyJx5LaRe3Wp0yV
	 GtdjYQmFThBafYtG9AAbNyt9anLmax8be1ok1BxhSMX1mjMWTCcV41MloaKcRYIOAw
	 163MLEkwQkYLA==
Message-ID: <sashiko-outbox-283174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 00/15] KEYS: Drop key_type_dead
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: linux-cifs@vger.kernel.org, linux-s390@vger.kernel.org, linux-security-module@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261220200308.2963925-1-jarkko@kernel.org>
References: <20261220200308.2963925-1-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:06:12 +0000

Sashiko has finished reviewing this 15-patch series:

- Patches 1-3, 9-13, and 15: no issues found.
- Patch 4 ("KEYS: key_garbage_collector(): process in chunks"): 2
  potential issues (1 Medium, 1 Low)
- Patch 5 ("KEYS: Add key_gc_flush() for draining RCU callbacks"): 6
  potential issues (5 Medium, 1 Low)
- Patch 6 ("dns_resolver: Move the key type into a separate module"): 1
  potential issue (1 Medium)
- Patch 7 ("NFSv4: Clear idmap keyring cache when the last clien..."): 4
  potential issues (2 Medium, 2 Low)
- Patch 8 ("smb: client: Clear idmap/SPNEGO caches when the last..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 14 ("KEYS: Pin the backing kernel module for a key type"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 4-8 and
14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220200308.2963=
925-1-jarkko@kernel.org
