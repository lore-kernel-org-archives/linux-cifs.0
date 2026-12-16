Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451055;
	b=zZu2dvcIHM8i+0ZPcttCW81SyiA1owEKhieGzjqvkYAGFDVXN3n2TXo7YK0aLlMRJx4d
	 omig99fKn1vT0Jud5JPz1NYeIVTuunEGFF7n1gDJPbhQC027T1UpGvifc+GUomEbqRu8D
	 9JawEHNO9ai4W6xJebFiwybGtGKDtL4fPJqVjUBIkMzeTcxyjBT8iA41yfqtpKO10Bg5x
	 kEovffpmw+PTxVRAGqdKc83oG0cBGn4Ik2m6QCnkuK7ENHbIKND8mc9blcICKSocYqHJL
	 AfyQf1WwP8witaZ5XUS8RXSmdpOk+L87iTAvSg4b+IDpp6Ot+RrVlgeKSk0hoE56D/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451055;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=caan5XL5a71zyHyK22OjiszVNWpw4YXVzldQcai5nwU=;
	b=GUGxMG3e4RMRyiqFNbJjwlfUufw7+zxAJLJjzCy7Tsa7FU3ljP4kr9TIsBRpw2icetNK
	 TzH75uEtk7ywY+uDhgmPEQLzxh5Rsg4KwosCRkypBYRc4sNQzJIPWfrgzJycVnS6O/OuM
	 y21LQo0Rn8GVUfDGTHEyUrb0NzEsB1QNb7W7JiND7A0RPJn3C+WnE1gffCjzZIXeUbCLM
	 wuerKW0VsVdRE8rSk/Sup/r4aj8msuoNx+0+LdtRr5q0jYFUvH68PtZ4D5XsKYM1t2IoW
	 EvJS4METgd9cisefNxC+0A6/F1+PKZx2+SwIMIo7SzIRULcSolJdTiho48zOhaEAXZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpM5gJOe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4F3606A31D;
	Wed, 16 Dec 2026 19:57:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kpM5gJOe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008BE1F00936;
	Wed, 16 Dec 2026 19:57:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797451055;
	bh=caan5XL5a71zyHyK22OjiszVNWpw4YXVzldQcai5nwU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kpM5gJOe7kK/YzqFEMOHw5upMQML8XAwqGtofbEm7vX8/OH71poumZU7EaytAco/I
	 P3MZz/LiTDrDaiiitXtomkHmun2JV54RBZgJXVoGi7ScPDlGcr108nkm2jyRth6KV/
	 W2LCO+M7APowa5qD6Qg1sUkPgfHKczntwDf6E0U9fT2yTKVmZwrpF8vir/lK6iyXSj
	 2cY/FYNs5kkLkUkDxlDh6YMU9tpyu5HxCXEmqlgNDrkuWjhWjxt0gXvPLf7NzyK1Eg
	 UGNXYnj1luAUwVaTGghwWL9V3v4Uax8SZHLE5D28fAalEMRkgk5t/Jcmf6mYjYakJ3
	 6Qiq0U9x2ZmCQ==
Message-ID: <sashiko-outbox-273789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] RDMA: revert the forced disconnect event, report
 a DREQ that can't be sent in ib_cm
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>
Cc: linux-rdma@vger.kernel.org, linux-cifs@vger.kernel.org
In-Reply-To: <cover.1797450146.git.metze@samba.org>
References: <cover.1797450146.git.metze@samba.org>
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
Date: Wed, 16 Dec 2026 19:57:34 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797450146.gi=
t.metze@samba.org
