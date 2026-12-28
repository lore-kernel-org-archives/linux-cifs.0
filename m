Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798497172;
	b=z8RKmkqdNd4dMcUnFX80Ttab8puhO8N75MacimZaYeRe6VxMtyaxaifPLJdiUGnGiyXq
	 RDyP3ufyCd4oHrW1ZNbsfZ+z3S8Te+qvHpQVV9aIoRHAdC0cCMBeSWMyCHenXz2WFVtnn
	 Awr8few7Z263+PeLnz+BAmf92Z9mMZG1H3fLZ6PGOA7zFAWJKLrm1IZVUfFodLYXfdWSH
	 8+bhqmXaAmWbuDwjlHCtBtqVkWzirddnx1rEJ9l82hdMXb6zWwzxPZg8TEoZqqEGkIzGh
	 gB5jERdPe0zBx1ceYqA0TO4HAFlHl7v9OHGHOX8BLmtFDVqibllQigIfU/CspeqRGYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798497172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4hZDOJMiRQAzAqARpcKuEgUCYe4oqfvGXtZxyAgKEq4=;
	b=JEOhSkNv1IBgKnGZ1Zn3GUF2i4rdwWqIARP23iP5Y1cU4ldM+WkqoIsb2sor6BPlNp2f
	 ehfkfnvxGvoQ7ZCgrrDi444cfo6zdtCYm8roRkcepclO59A3YgOytsWYJ/0oKkRQcra7u
	 2l66UrL/WSN5QQFiO/ltsgjj3NvEq+v31wDImvaMt2oYg55qx+k/qDisKEPwt3upNIMGW
	 G8Eaz1J3V/zIcWnXHJYf+sS3qDwnXkHRBDefgrHhQ92bGZXQc1KmnOpQeKmcvQLbd34T2
	 WZnnRJFf8GrXWyrSVkHoP85KYxCNCYZyUXVBnd7Y1251cuwC3GbFPCyoxziwhPnKE5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="miG1/aI8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4AC606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 22:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B4AC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=miG1/aI8
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-6820c8356e4so4315590d50.0
        for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 14:32:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798497170; cv=none;
        d=google.com; s=arc-20260327;
        b=KG6sbcuQEaraPwcH+0AEkddg39SiXBdib1sP/yxBGjXPTH2JGFsn7IWwIyrlnJdpDf
         nUqs2p8lZZ0oiGRwuE1k1zOXrJ0ektLx0eftOt9CbNGAN31Z6r35l23TlgmTVF7SGZrm
         7h+u2f58y2yPRl+uH3z0Eldgu3c+8L2EpFCWCP9TLj30y45HJoxj+BHarVcXnipyc52o
         PoGfcS5/Z0CfU1rzwVgHAjfGw+OmakEvtkupOjoyz0HXQL8qm1VphF0ruKXz5SrUOQgY
         Afs33OrNfzf0dPd8Nnbfn0zA7j2LEy7RCvIzVjjtG2WGWwlk2gCJvjCZ7b08DgFZq1cY
         t7yA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4hZDOJMiRQAzAqARpcKuEgUCYe4oqfvGXtZxyAgKEq4=;
        fh=pcfFT+D06yx0NtMVD3IyE5pXKykFsJC64WfKgxg3JLs=;
        b=IBT/h1uixotR8bGvnYHubcOrMxU0BpCVNmL1/BCMUMr/mPOfteHNWNTu6dMU5hbnQc
         /56WfUlUr+JrUrZnpnekgMVeNYKmKJCO/kBAcg6BM8xdjfDuLD+ghliI2cmKF93RreC5
         /N622e74YLn/dAI8AZ7nNZpvmn15EKBZQrMF9Z594BGxoI4g0YoEFA+KTpb/KkkIYW6q
         j5X3R0s1NMpXjdG3H19uozPhXzqNHj8NNe6Zm3kjF+Rso0UlppzmQyg3Iy1nF4TTVuCv
         Q3PBqfAiF16Fq9dLTlvcmYzozYhJMNmBF+bjEvabvY30CqSCGFho6soYrDpjmmrrG7oE
         HrLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798497170; x=1799101970; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hZDOJMiRQAzAqARpcKuEgUCYe4oqfvGXtZxyAgKEq4=;
        b=miG1/aI8UL/te/6SdYSVVmJ9C72om+nQw3tNwd/lUhGT0hg0Cj/VZZC2ud1vS/WFjK
         f/Hkmyigq/tvKSHVG7cHXELyg+ksBLteOhhguS4IwNLBr2r39QDi3hkN+qUaeaAE7gIA
         F6lKR2lXbgQOoSs3EPMOxQGcglFP5lPVskAt+j1GDiZF5STF5CZyGRa7fWUd5Lrsy/Qc
         TpZeMbLLpzTQr53aJoNzWukalcnDBO03nTi9naTzqLKIu6XjQIbyww94migo2g3Xx1sx
         MyqQyFqXBoknmPVP61ib/fLfmo8GpBVsW1JRMHVkkjutL1ljdJhyHmo8XHoZvBIrxeH/
         /72g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798497170; x=1799101970;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4hZDOJMiRQAzAqARpcKuEgUCYe4oqfvGXtZxyAgKEq4=;
        b=PZhzjWOg1ygWYVAtC47QEDvb4Z76SN+/kebaMzb0BYdZKVSgevWcLlX34N9R9+GZjl
         eCnHTq8LGunKyfTzzv4YCArffTOOLS2v1aKL/KsFze9KhH6prmCuMqKk/3aTTdm0NWK0
         Qw2be3NM1UeE2qBacSVkuxVuTVCCLRDWWIevglvhZX0i1l1+aGja8myeSboIweAHCJB7
         SI8bfnemfeEt4zXgsOYCQPkWIfKyaLeNYNH/xhL6LmeD/gEdZjicNwN5Sd5f17Qj+o5N
         VubnabngGWucaXCYh3QK8qSPh1U82ELsDqHT2kUgjUUQFpnUaQiVuD2K9s7+BBX8dy+i
         tYbQ==
X-Forwarded-Encrypted: i=1; AL+hErHsnYG3KQk42CgDJrafq7G68fCraO4ur3B9JNVXJ7j/0WxxIZ1IHK5hnxFD1VeQYdBU/5UQuCu5X5vL@vger.kernel.org
X-Gm-Message-State: AB4q+uEhtoK+0ZvZ+o3TPC9VgkxpsY/UuVzUQ0hcKoFAP+L4Qux0UKPb
	am7sabSPil7bAwmWyBzJEekpLSuiMtkAU7jnEhgj3RC8vj0FEEr68+K+t8OmkBRRtBCdHgI5D7R
	FQCO+WpmIQCVd7DsUJ0X/5Q7hs99CAwM=
X-Gm-Gg: AZFdTZeeqDNGgtkU41Kb46BglKvOpE8JDUSRGpyEjGZPmHGwUS4endUC5FXzHagsfTO
	HmjabTYgQIjoJP0j+OYXJKfcECEYzutd+wx6K+lhB9LQ0kLwos6WYpZ5KLELMVz5/9StWygB7Nu
	J1/Le+170SmANtdKDVpgMMyKbAHrTUemoUYBwbLbTpNhiHszI3h0xVPvoickov29F+EsMg4+KIE
	3WwTDgn7GwKYaP6rXcvBsIpux4NAa0Z0RWv8YV0SnDU+FdKH3G01Xvw27AUt8Sco4FFdlfjw7Cq
	lTtazxQH1h8E0IXQ+hkjJMiEEKKSFMbYOGg/T5wJS3viWkTrFcoMCUO2H3CZdT/R43xgsnejRl4
	E5+AJi8NYI4Kb04uM64IARSHbWBwGeVSDkmbRCbLkSkix8hWc2sxjFhWcm3s=
X-Received: by 2002:a05:690e:a47:b0:682:5c6c:5ad3 with SMTP id
 956f58d0204a3-6825c6c642emr1579554d50.45.1798497170608; Mon, 28 Dec 2026
 14:32:50 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228175908.462730-1-lesnichenko.study@gmail.com>
In-Reply-To: <20261228175908.462730-1-lesnichenko.study@gmail.com>
From: Vladislav Lesnichenko <lesnichenko.study@gmail.com>
Date: Mon, 28 Dec 2026 22:32:39 +0000
X-Gm-Features: Aa3M54pkEpMtrugUO2nNebJHKgkOrHns76GG5S8cjC0hCQ_kjWmQfcb5KVwfv8o
Message-ID: <CAGgrqdK3QiSG1DLgCTa7bvRY-jUYeHW0yHn33SWaiUwaEHD18w@mail.gmail.com>
Subject: Re: [PATCH 0/3] smb: client: fix ways around the permission check of chmod()
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N <sprasad@microsoft.com>, 
	Tom Talpey <tom@talpey.com>, Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Please don't apply this version. The user namespace problem that
Sashiko found in patch 1 is real, I could reproduce it.
I'm working on a v2 that fixes it and the other comments, and will
send it when the tests are done.

  Vlad


On Mon, 28 Dec 2026 at 17:59, Vladislav Lesnichenko
<lesnichenko.study@gmail.com> wrote:
>
> On a mount with modefromsid the client stores the mode of a file in its
> DACL, with the setuid and setgid bits, and trusts it when it reads it back.
> Without uid= and without a mapping for the owner, all files belong to the
> user who mounted, normally root. chmod() by an ordinary user is refused
> there, but not every other way to change the mode is:
>
>  - setxattr() of the security descriptor has no permission check (patch 1)
>  - FICLONE doesn't clear the bits, unlike write() and copy_file_range()
>    (patch 2)
>  - the bits are sent to the server when a file is created (patch 3)
>
> So a user who can create files on such a mount can get a setuid file that
> belongs to somebody else, normally root, and run it with those privileges.
> A mount done by root is not nosuid by default. Each patch can be applied
> without the others.
>
> Patch 1 matters for other mounts as well, if the account of the mount may
> change the DACL: with cifsacl or modefromsid a user could get access to
> files of others, and with default options change the DACL on the server.
>
> The setuid part was seen on a79543c10b20 with Windows Server 2025 and with
> ksmbd (acl_xattr set for the share) as the server. With Windows only patch
> 1 matters for it, as FICLONE isn't supported on the shares that I tested.
> The Samba shares that I tested didn't return the mode ACE, so only the
> other effects of patch 1 were seen there.
>
> "ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection" in
> ksmbd-for-next doesn't change this. It keeps the ACCESS_DENIED mode ACEs
> that modefromsid uses.
>
> xfstests on ksmbd with reflink: generic/673 (reflink clears setuid) fails
> with modefromsid without this series and passes with it. Of the tests that
> I selected, mostly for clones, 86 run with modefromsid, 21 with cifsacl, 26
> with default options and 9 with posix. No other result changed in a way
> that repeats.
>
> I will send the reproducers to the maintainers privately.
>
> Vladislav Lesnichenko (3):
>   smb: client: require ownership to set security descriptor xattrs
>   smb: client: clear setuid and setgid on FICLONE
>   smb: client: drop setuid and setgid when creating files
>
>  fs/smb/client/xattr.c  |   15 +++++++++++++++
>  fs/smb/client/cifsfs.c |   17 ++++++++++++++---
>  fs/smb/client/dir.c    |    9 +++++++++
>  3 files changed, 38 insertions(+), 3 deletions(-)
>
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
