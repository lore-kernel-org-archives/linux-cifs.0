Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031403;
	b=Bgi+xIaoKGfd2tLslfLkBW6wGav+yOGq1bFWPv9SQkbJESAwY74UEC3PkAcG+JPHKrEj
	 IB0R7dmTw2uJf8NQNY9NvlJmuVBTAhxFxqyApREcInlPSwpjZcspUWDFcZ/B58Omwy1hy
	 kHw1Z8/8rf+p7p6tYryRn/ZES6gBAfMFUVLK8duXC3cLySL4pPB2Ejyq2VJQgpj2kOQrU
	 PGrZHPI7KzlX8nxMMJ5Di2DAVPZ4PaYNtg4fR3Id/wlOdj3RY7sQcPpcd00mZ5K7TTw4G
	 zuydMMGlDulLG5SssAgP20xEpt1eLvmPSjCtsgtEfy6sPSYIwB6LS9yIhYYwC1Ta3BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031403;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=fyEuBW5i4shNRNYlEe+arKw4TsCBFSbZz2bFx04JeeY=;
	b=jbNxILSnYEegJguASir9qz+ZlLhIn9h80jAn/I1nSwiCCo33+fRTpvr7Lz9HuRMRQkiq
	 6hcldsuuSTrbsnasNWrskB7+2tnegxtuNBVfETDIEXGURjuNOrTs+9dxZERoZ8tPtsFOe
	 hRpIuakbCRnCOn0HuQxMn/2kgpkYl9BBybRdOoSiI0tSir21YfhTTLMmu9Nyqe/pPC7LD
	 Nnwe/3LI11YXfa7Ro8+RLig/vMyNDOUibTd5ufhb4TcEzCRgTjD71208Aym0kPx441AzX
	 QPZq3HAWRhW8g41zcqW6oWgwA1zLjTGZkqy1ogmNeN8624FtVDcKgxJVnkEthdqUHKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwTQJARu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E654606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 13:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwTQJARu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 994291F000D9
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 13:10:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031402;
	bh=fyEuBW5i4shNRNYlEe+arKw4TsCBFSbZz2bFx04JeeY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SwTQJARuxxyY9m1PvaiE/XFP/kUZT5G2CAVOAx/zhCPHS2VAYh1i8BfR2cIGYj5U8
	 NHD+QPQUadSuzrhMKf44C4KjR7kmINZSbNG202167FMQwai7KPS/Mq7mZwmzhCNZZX
	 a/asawxBBNYKCuTMijpg36V6jdxyAKc2LBsLGr+qbaDC5HO50cFwPW1jXp09cuy4Jg
	 A/dR+vID3qzIHJKAFuJDrVo80HDBP682xjZ5i2EgR6rJMqHhU/gX634M7RQCRqGh0a
	 iuDMVz8bH3wkJtGkjVtv/sUKASxB1rRqCwaazhbHiWnAK7fR8O3DdSe4r7oRvIg6kE
	 Xrbw2GddYSjaQ==
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so2873923a12.3
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 05:10:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHHBXX4hqFYY1mMba0wRzPuB/BT410mu7p6+hzjor0LN56JXhp2d2Wktp8dUOBCj9nyyvHqdpZHexyV@vger.kernel.org
X-Gm-Message-State: AB4q+uESHsP9jgA7YMu7BrCddSQ5lzDWFIubCpA2EF0AHJ1BFZbbFHDC
	bzVStANj0NE3I5grQH549sZ7YzOC8u63ccs9skkCu3ySaDPyG/F8xE/IEe3WLEQnKBbMXFYK+6k
	Nb2eM7LeSEYwOW/1o5Ik0xJ/sDQUQeok=
X-Received: by 2002:a05:6402:c709:10b0:6ce:6a8c:ff63 with SMTP id
 4fb4d7f45d1cf-6d2fcc60f90mr2514382a12.4.1798031401268; Wed, 23 Dec 2026
 05:10:01 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223083954.990-1-fleyah33x@gmail.com>
In-Reply-To: <20261223083954.990-1-fleyah33x@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 23 Dec 2026 22:09:48 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9dxG3VnOw6vwPmy1vE5GY67P6nbcRmM-PQuQi_Ba75ZQ@mail.gmail.com>
X-Gm-Features: Aa3M54rnlzsbfaDU53c7fWLy0qmJdgegc0MyxgcWiF4L3z-l-0IskdAynKMK9BM
Message-ID: <CAKYAXd9dxG3VnOw6vwPmy1vE5GY67P6nbcRmM-PQuQi_Ba75ZQ@mail.gmail.com>
Subject: Re: [PATCH v9 1/2] ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED
To: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Ian Bridges <icb@fastmail.org>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -3466,6 +3466,131 @@ static int smb2_create_open_flags(bool file_present, __le32 access,
>         return oflags;
>  }
>
> +/*
> + * A DACL can give a MAXIMUM_ALLOWED request read, write, execute or DELETE
> + * rights that the VFS does not, for example through a group ACE. Drop those
> + * from @daccess, except the ones in @asked, so that they do not fail the open.
> + * FILE_READ_ATTRIBUTES and READ_CONTROL are not checked against the VFS. An
> + * overwrite writes whatever its access is, so it needs MAY_WRITE.
> + *
> + * Return:     0 if the VFS allows what is left, so that smb2_open() need not
> + *             check it again, otherwise error
> + */
> +static int smb2_limit_max_access(const struct mnt_idmap *idmap,
> +                                struct dentry *dentry, __le32 asked,
> +                                __le32 coptions, bool overwrite,
> +                                __le32 *daccess)
> +{
> +       struct inode *inode = d_inode(dentry);
> +       bool dir = S_ISDIR(inode->i_mode) || coptions & FILE_DIRECTORY_FILE_LE;
> +       __le32 basic = FILE_READ_ATTRIBUTES_LE | FILE_READ_CONTROL_LE;
> +       __le32 read = FILE_READ_DESIRED_ACCESS_LE;
> +       __le32 data = FILE_READ_DESIRED_ACCESS_LE;
> +       __le32 access = *daccess, extra;
> +       int need = overwrite ? MAY_WRITE : 0;
> +       int may, want, ok = 0, rc;
> +
> +       if (!dir) {
> +               /* Reading a file needs FILE_READ_DATA or FILE_EXECUTE */
> +               read |= FILE_EXECUTE_LE;
> +               data |= FILE_WRITE_DESIRE_ACCESS_LE;
> +       }
> +
> +       if (access & FILE_DELETE_LE) {
> +               struct dentry *parent = dget_parent(dentry);
> +
> +               rc = d_inode(parent) ?
> +                       inode_permission(idmap, d_inode(parent),
> +                                        MAY_EXEC | MAY_WRITE) : -ENOENT;
> +               dput(parent);
> +               if (rc && asked & FILE_DELETE_LE)
> +                       return rc;
> +               if (rc)
> +                       access &= ~FILE_DELETE_LE;
> +       }
> +
> +       if (!(access & ~basic) && !need)
> +               goto out;
> +
> +       /* One check is enough if the VFS allows everything */
> +       extra = access & ~asked;
> +       smb2_create_open_flags(true, access, FILE_OPEN_LE, &want, coptions,
> +                              inode->i_mode);
> +       want |= need;
> +       if (extra & FILE_WRITE_DESIRE_ACCESS_LE)
> +               want |= MAY_WRITE;
> +       if (extra & read)
> +               want |= MAY_READ;
With GENERIC_EXECUTE_FLAGS from Everyone and FILE_WRITE_DATA from a
group ACE, MAXIMUM_ALLOWED open now changes from O_RDONLY to O_WRONLY
since smb2_create_open_flags() doesn't count FILE_EXECUTE as read
access. This causes ksmbd_vfs_read() to fail with -EACCES.

> +       if (dir && extra & FILE_EXECUTE_LE)
> +               want |= MAY_EXEC;
> +       if (!is_power_of_2(want & ~MAY_OPEN) &&
> +           !inode_permission(idmap, inode, want))
> +               goto out;
> +
> +       if (need || extra & FILE_WRITE_DESIRE_ACCESS_LE) {
> +               rc = inode_permission(idmap, inode, MAY_OPEN | MAY_WRITE);
> +               if (rc && need)
> +                       return rc;
> +               if (rc)
> +                       access &= ~FILE_WRITE_DESIRE_ACCESS_LE | asked;
> +               else
> +                       ok |= MAY_WRITE;
> +       }
> +       if (dir && extra & FILE_EXECUTE_LE &&
> +           inode_permission(idmap, inode, MAY_OPEN | MAY_EXEC))
> +               access &= ~FILE_EXECUTE_LE;
> +       /*
> +        * With neither a read right nor, on a file, a write right, any right
> +        * besides FILE_READ_ATTRIBUTES and READ_CONTROL makes the open check
> +        * MAY_READ. If the VFS refuses it, keep only those two and the rights
> +        * requested explicitly.
> +        */
> +       if (extra & read || (access & ~basic && !(access & data))) {
> +               if (inode_permission(idmap, inode, MAY_OPEN | MAY_READ)) {
> +                       access &= ~read | asked;
> +                       if (!(access & data))
> +                               access &= basic | asked;
> +               } else {
> +                       ok |= MAY_READ;
> +               }
> +       }
> +
> +       while (need || access & ~basic) {
> +               smb2_create_open_flags(true, access, FILE_OPEN_LE, &may,
> +                                      coptions, inode->i_mode);
> +               if (!(access & ~basic))
> +                       may = MAY_OPEN;
> +               may |= need;
> +               if (is_power_of_2(may & ~MAY_OPEN) && may & ok)
> +                       break;
> +               rc = inode_permission(idmap, inode, may);
> +               if (!rc)
> +                       break;
> +               /*
> +                * Two POSIX ACL entries can allow read and write separately
> +                * but not together. Keep the one that the request needs, or
> +                * read. What is left must not make the open check MAY_READ
> +                * again, see above.
> +                */
> +               if ((may & (MAY_READ | MAY_WRITE)) != (MAY_READ | MAY_WRITE))
> +                       return rc;
> +               extra = access;
> +               if (!need && !(asked & FILE_WRITE_DESIRE_ACCESS_LE))
> +                       access &= ~FILE_WRITE_DESIRE_ACCESS_LE;
> +               else
> +                       access &= ~read | asked;
> +               if (!(access & data))
> +                       access &= basic | asked;
> +               if (access == extra)
> +                       return rc;
> +       }
> +out:
> +       if (!access)
> +               return -EACCES;
> +       *daccess = access;
> +       return 0;
> +}
> +
>  /**
>   * smb2_tree_disconnect() - handler for smb tree connect request
>   * @work:      smb work containing request buffer
> @@ -5261,12 +5386,35 @@ resolve_path:
>                 if (rc)
>                         goto err_out;
>
> +               /* Limit the result to what the VFS allows or was requested */
> +               if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE &&
> +                   !(daccess & FILE_MAXIMAL_ACCESS_LE)) {
> +                       __le32 asked;
> +
> +                       asked = smb_map_generic_desired_access(req->DesiredAccess);
> +                       rc = smb2_limit_max_access(idmap, path.dentry, asked,
> +                                                  req->CreateOptions,
> +                                                  overwrite, &daccess);
> +                       if (rc)
> +                               goto err_out;
> +                       already_permitted = true;
> +               }
> +
>                 if (maximal_access_ctxt) {
>                         maximal_access = FILE_MAXIMAL_ACCESS_LE;
>                         rc = smb_check_perm_dacl(conn, &path, &maximal_access,
>                                                  0, sess->user->uid,
>                                                  ksmbd_user_authenticated(sess->user),
>                                                  false);
> +                       if (rc == -EACCES || (!rc && !maximal_access)) {
Shouldn't we also apply smb2_limit_max_access() to the MxAc result?
On a file with mode 0444, group ACE granting FILE_WRITE_DATA causes
MxAc to report write access even though the VFS denies it and the bit
has already been cleared from daccess.

> +                               /*
> +                                * The parent or the POSIX ACL may have granted
> +                                * this open's rights, which the query does not
> +                                * count. Report them, do not fail the open.
> +                                */
> +                               maximal_access = daccess;
> +                               rc = 0;
> +                       }
>                         if (rc)
>                                 goto err_out;
