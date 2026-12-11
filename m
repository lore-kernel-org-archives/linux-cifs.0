Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951254;
	b=tjEU3t7X520L8WOfKu7WK6onuVIbDGlrJrJLskJhMcIj3L2dHnVqZVGlrROLOhfSISKw
	 +87GPuWSGjii1ce1kzKbhvXNbxZtqHX+Se+GYJf2UUnx09tFKZ/qtmnZLmqWGRBWnU4Co
	 KkW0ukdqir8pWmamCYLtitmnh4V2jmjEY3CkGc+06gTDrRoB36aLrCqcUHglLRCVRc2t6
	 gOB882inq7LmeXEyficRe5Ks7+fLOF9ptgNcCzj47+9suq4fPyQPXi6aa0rqVB2Rvaq1B
	 xGI3Lmh75Pvffe/kGnHaiU5e7aX2v7Ojx+YR3dpMvESems/boZrQpiwZWb6QEJ/OD8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951254;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=/ubQnNDiG/u/6AySCI32XIjuRLEYoltZ+7Q7WD7fCmQ=;
	b=gwFi0XIXvx1XS/j80pxSmIAU2iWfZmfNGDVZLlg1cJrLXrBR5zsav3fT00j8iMTeXefR
	 Z87f+0j2nGtpX4nPWLJ5m2s6bOqDMxE9EhF9Av/bcfrja8dROyLln9mIkGHFMhtAsHc7B
	 IgnkCpNKA35S1X+piREnYD8kh2Y9aXGbyF5IpxVXkrjIkrylNgAN+DhIDBKoieIBhuRVP
	 UtweRVj0JXfjuXDxwxId+TCUbj4tQ6077JrGJtgst3gLocYPK7hJ5HW2t63MabrcsuV/c
	 PFhs/BzRzP8vi+xKV0w2Z+ajkTmgoZBZ2nT3g8l13eGY2BJxiRCUIOS1O7Xs4/W7V+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyapqBMW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2960606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 01:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyapqBMW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9492A1F0092B
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 01:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951253;
	bh=/ubQnNDiG/u/6AySCI32XIjuRLEYoltZ+7Q7WD7fCmQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gyapqBMWp65wq+oIdEEdV8N5Pf8UHULEe1QQtz36F4foh5K1cCDYvPDZjJwDzQqvW
	 hF5Z/TFq1RTQArMR2EwEhSTL5kHN7lwSf5kEREmJ2aN//EDhLOb0vSNkPx+djkn3vw
	 RxYVNakcLGOwrfo8urz7S+yXsakeQmpHGx+Ey0kxKU1xErvC4lmO2N6tFYvgniSTI1
	 tblRg5wLex5cNsVRZ4deR1FXxVxbaEun+loi9PeXn7Hy4JkL8mZZFtzOb50c5AcwFX
	 2zC8bsWtAkAG/RBiF0eL0V4iTLVmDNb/Gd+4JrgdCkdwn3E4AbiMRRaCuSEmsiAe3L
	 nY67E9NrxWvtQ==
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so411951a12.3
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 17:07:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEEqc+cU4V/TzpiODvrvOHUFZ+8w7hmEAn9BeomjXL5i0PnMeSHrcy8mD0qEPbMegP60KoMY5OaNElA@vger.kernel.org
X-Gm-Message-State: APuU4Z/M0pkBURi7sF/lC8dhX9uvTWqUCwVcYsUPZf3wsD9yv7ToGRTk
	BbaZeOSCETExEfRQ3BG/GgUyTb/MCV6l787aoiEouX/M6tFFCN76tuZlGLJrIW6fgs18R+9Cdfz
	HFE4LGZjxQqxgXKyY6eQP/l/scgtCuCI=
X-Received: by 2002:a17:907:80a:b0:c55:455d:18d1 with SMTP id
 a640c23a62f3a-c55d1507540mr59633766b.35.1796951252331; Thu, 10 Dec 2026
 17:07:32 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210184233.287-1-fleyah33x@gmail.com>
In-Reply-To: <20261210184233.287-1-fleyah33x@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 11 Dec 2026 10:07:20 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-ge=G8or0PkQT5pJiL2sRFhHdJTeja7p-m8zJ3NpzC3A@mail.gmail.com>
X-Gm-Features: Aa3M54rZOLBsCIdyhgID0RCSsKEGzVBc2MgShk6Z3mrko4APJnNQv1u_-oV1qgU
Message-ID: <CAKYAXd-ge=G8or0PkQT5pJiL2sRFhHdJTeja7p-m8zJ3NpzC3A@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: do not match Authenticated Users for guests asking
 for MAXIMUM_ALLOWED
To: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -1533,12 +1533,14 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
>         bool is_owner, owner_rights = false;
>         bool maximal = *pdaccess & FILE_MAXIMAL_ACCESS_LE;
>         /*
> -        * MAXIMUM_ALLOWED requests that are not strict match every session
> -        * against Authenticated Users and do not count ACEs for the
> -        * caller's groups. Strict ones match SIDs as explicit requests do.
> +        * MAXIMUM_ALLOWED requests that are not strict do not count ACEs for
> +        * the caller's groups. Strict ones match SIDs as explicit requests do.
> +        * Authenticated Users matches only authenticated sessions, whatever
> +        * the request: a guest or anonymous session must not get its rights
> +        * by asking for MAXIMUM_ALLOWED.
>          */
>         bool open_max = maximal && !strict;
> -       bool authusers = authenticated || open_max;
> +       bool authusers = authenticated;
The existing MAXIMUM_ALLOWED path still skips matching group ACEs
(open_max && member). With this change, guest whose read access comes
from a Unix-group ACE gets -EACCES when the DACL also has an
authenticated users read ACE because the guest no longer matches the
latter and the group ACE is ignored. Could the maximal-access check
include matching group allow and deny ACEs in DACL order? MxAc query
also fails the CREATE for the same reason.

>         vfsuid_t vfsuid;
>
>         ksmbd_debug(SMB, "check permission using windows acl\n");
