Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901151;
	b=kisBZtwVvZ/cT3w4jwXz+7H3D3m4xX8RFzuItJBQo/IeSsc2LjbhGmt7IllkqDM3hrTj
	 y4LJ5K7HjW1EsWWJsC7uSm2w5z2acQ20MVgf1E4i/aZIYM9F07sWe+hBk8te8pdkBAkE1
	 RZ+YxhJhYxbKNBoeoVMvteAuUMuKhzAXwpRd++79vf+Ol3AYMn75RT9b/vtXTa55B+b5C
	 +AnMPR4kWgZrqUktVmwL2OxslzfbB9h3okHzc9JM+4B6C7/FlIHVf+JwVUBjgQ8ixg3sm
	 ZPK63gHz/NYmEUs7ebVPyq2Sur/FCOfymCN1fWshDx2fNTrzo1RvM2/YOcsPB0gpxNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901151;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a51uL2hHub+o/vMumyCy1JoF5I3JQTHjQa5ragLfnC4=;
	b=EfXKLbpD54Wpl577iLoqoGdyYg7M0yYQcHxVDak27Lh8Z0rTQ3nBbzkIRPkYqefsvDf7
	 RGDxIFSKZF6+GXBJUXUcvIlryhTuE01+thDfCS6/1tmpZhJSludD8NokO9vut933OlzxY
	 qyMj7CvvUipabWRh5jkcPM8U6hWe/wRVFRfLjBSVG/y8FRkt+KViCafxBbD0bTlmwSD8H
	 oUe2kyVF4FAXZjppTk+Je1lt7b2eTosgHSDFTjBqKY1a/zfbIH3iCe/hmVXHSbiIfZrlV
	 y6HL2Nx4Itk1g91lLBg7YKWFPEuxhxd3aQeOfJwaVzgQS/VCZK60zUWlmo/d2Rod9ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOxY2JC5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8EF606A327
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 11:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOxY2JC5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF98F1F00936;
	Thu, 10 Dec 2026 11:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901150;
	bh=a51uL2hHub+o/vMumyCy1JoF5I3JQTHjQa5ragLfnC4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YOxY2JC5Q7j6RFExf5/28Yglfpd5EVJVUAlI76B6TO8YcgGRZ9PKmPUtr7Xhm4Nfs
	 6jYmATrJOaVF5ImayWEjcly685PoewBufb6bnOn9guz4k5THb97BDwOuC8AynWowD5
	 e4SxhYXHa2cuwu8tkNltISlYNrzTTlxl57VERO1bHeTvUwT4YlPdga6CIZqEkJKkqT
	 74evBzAKZuGuHMRLK8tA8y28SMVhQCRe5vRSCUU9WEa6wHaDpMddTwTXkrXWuarnAi
	 tc5CTPApFe8+8DueVpfHwC4zaY3xMI3afjMPGx/Sx1bhAydWnmzhBjqq3NJ2av4px/
	 WQzlD6SQVt1Dg==
Message-ID: <sashiko-outbox-260887@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/14] smb: client: don't sleep through reconnects and
 umount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <cover.1796897634.git.metze@samba.org>
References: <cover.1796897634.git.metze@samba.org>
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
Date: Thu, 10 Dec 2026 11:12:30 +0000

Sashiko has finished reviewing this 14-patch series:

- Patches 1-8, 10, 11, 13, and 14: no issues found.
- Patch 9 ("smb: smbdirect: don't let the initial rdma_cm handle..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 12 ("smb: client: soft mounts only wait until a reconnect..."):
  3 potential issues (3 Low)

Detailed reviews have been sent as separate replies to patches 9 and 12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796897634.gi=
t.metze@samba.org
