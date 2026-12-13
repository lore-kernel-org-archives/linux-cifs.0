Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202899;
	b=pVg8XHv7hbGwq7j1PBLLr4c/2vCWEjt5K/3st36RCgPDqpGNBBECwQ/U5PrhWaWpAQqZ
	 zj4F/RP9jvvAy2nZfww4Nq3TN1PEhsWPUbluHwVBFbWnEA3yBmYqzEP09qq4adidLUXGM
	 Mn5SdO/Mizk5D9s21hijfXL49INMi9aLnWO8I2oEO6RM743wn51ZufQcMUFpHW6Xpcl5d
	 /bpLq1Er1lrgDnaiU0FRjpH/AlQ/YI+QhGEQih+OL1N+K2gVpm5vE1DKIfm+/DfD/98Qy
	 njk07S+HsN2GvqCcge2d5yx1N/qpfhd5ubg2epCVt35gfwn5eA/WtfU79CYNSqn3tLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202899;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VmU/x/e7ONFEfhYx6ULHR+/CUDG2MRKWKhonH6rP6VU=;
	b=sEo0M+jw8agdh+u53af+VDgKfP7L43exfrqVzg1/ttezAdBUzOgxXCrBEIaz/whgPDMu
	 T+wf9mIgbsu5aXjbWTvBB4B2EnySfjkKC36olXJ6Eo3JW9YS3990DPExg+A0R/Vrx+/yp
	 kTpFvWnmFJjNZiXv9qwQNOG3yy4XU5blwQkWB/tQq7KJmXl5kgwBgdzYfAlHTnzgXfc7y
	 NYM+iyLpzKo+jWeQZx+0qiXlVb3+X+ogASYStL41A2w3Ulsl//07E/22OS/BJZR6Ewf/L
	 5IDTjPe8xfVv4FPkJ3HidGRW28zibU8GgjzgfmgogAMcN68GvAW8KVZhAtQDJPMp6WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHECKbJx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D506D606A329;
	Sun, 13 Dec 2026 23:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHECKbJx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61DFC1F01562;
	Sun, 13 Dec 2026 23:01:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202899;
	bh=VmU/x/e7ONFEfhYx6ULHR+/CUDG2MRKWKhonH6rP6VU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZHECKbJx5bAFHNn7oRJH1uMmKM5PArpwo+/faWkvVR/B2U9UXMFqlOg6FtN+teeN2
	 i8Xa1LuG0zkCkjl086R36DajP2HW2y6noQ+TQqPK2CMM3wyYKc+R3gnjtfF1h9fLvd
	 WN0RQCEXPELm6JX5ZckcnlL1KWCS5wx/B8LBEnhllRx3FN4ui5Ra9OimUNnvBGqbjD
	 olCZfoaDsI1SNiHfGwAKWtfvwK24nC3gm27/dd77cEAE69ok7nQcAf6Rnpfk/fzuHf
	 K8uP7c4sh6EOpo5bw212wBmn/fehzZJM21gc71tBk2dgRMFUeRCPnSO5m7+eMiyk5B
	 JKyxIj3uNufZA==
Message-ID: <sashiko-outbox-267409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 00/14] KEYS: Drop key_type_dead
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: linux-cifs@vger.kernel.org, linux-s390@vger.kernel.org, linux-security-module@vger.kernel.org, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261212225653.4053928-1-jarkko@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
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
Date: Sun, 13 Dec 2026 23:01:39 +0000

Sashiko has finished reviewing this 14-patch series:

- Patches 1, 8, and 9: no issues found.
- Patch 2 ("KEYS: key_garbage_collector(): process in chunks"): 2
  potential issues (2 Medium)
- Patch 3 ("KEYS: Add key_gc_flush() for draining RCU callbacks"): 5
  potential issues (1 High, 3 Medium, 1 Low)
- Patch 4 ("dns_resolver: Move the key type into a separate module"): 2
  potential issues (1 Medium, 1 Low)
- Patch 5 ("NFSv4: Clear idmap keyring cache when the last clien..."): 4
  potential issues (4 Medium)
- Patch 6 ("smb: client: Clear idmap/SPNEGO caches when the last..."): 3
  potential issues (3 Medium)
- Patch 7 ("s390/cert_store: Start tracking subsystem keys"): 3
  potential issues (1 High, 1 Medium, 1 Low)
- Patch 10 ("nvme-keyring: Move the PSK key type into a separate..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 11 ("platform/cznic: turris-signing-key: Flush key GC on..."): 1
  potential issue (1 Medium)
- Patch 12 ("KEYS: trusted: Unregister key type on module exit in..."):
  1 potential issue (1 Medium)
- Patch 13 ("KEYS: Pin the backing kernel module for a key type"): 2
  potential issues (2 Low)
- Patch 14 ("KEYS: Remove key_type_dead"): 2 potential issues (1 High, 1
  Low)

Detailed reviews have been sent as separate replies to patches 2-7 and
10-14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212225653.4053=
928-1-jarkko@kernel.org
