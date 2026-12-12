Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083205;
	b=ffXhoD2eqUpLG3tTWjaADbMJSFIvSEZUq6IMOWD49W48kCCHtNFHyqqDNw6txCXOXeMX
	 rQuzz+aGMMiGJnVGEk3XR7Yaiy89khXQ38WC3NI70HX7xxgqt9APirrPZQTQK0VdgUU2v
	 PGH0T4eG7ow3pkA/R7sTzXsrMUg3TYq3OjMlMbGjisspeFiq9rQYCJ45h+wOe0nVn4aD1
	 /74wlI8N3kvgG7HyL1i2oTqGn+m0Q59fmexFZZO6z1R5e7k25JzQ1LPtBmVLoJvTSN1gk
	 Poen+qsnGLYJQxa9XTSVH91fH+jM8C/qThMpmjGtM7FnH+d64YOVCyBYIDWehCPWARQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083205;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mmtVLVWt+MuCO4yBro4NUDTujC5eZMYiF8HTJtH5rDQ=;
	b=zOVS8iwfrNuE3aQMbtFHmMwGN4jT5naO5eShGFrdwr9ipnT9P41NHqoKv7NUknm/K1EQ
	 4f2YR1SpU23Gy+zMIJq3D+5pLJ62JUWSFwRNXYLd4nFiN7K/4MqneSwIfQZKIDCkKVhai
	 GOkXbjTUV+2ITj5RQUHHsB947otw1IBWbwENWm86Kk1mRKf7Whhqy0wzF+TDFJrEV6Aqi
	 4tgaeQspIycvw4nDOCd78T+Y57SFUpgMK3pIxxJaKlOhn9Wv10f7UMDII0OCLkGuG1OEM
	 FQAHj3Q2PEdXMfALRsJuexbbFOQ2NidcQ13esTpn8FoJUtzjtDXZFFuOyUfAAFf+Npg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7WAODyX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BBC606A31D
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 13:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7WAODyX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E02661F00936;
	Sat, 12 Dec 2026 13:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083205;
	bh=mmtVLVWt+MuCO4yBro4NUDTujC5eZMYiF8HTJtH5rDQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=h7WAODyXIcSuYLT5FDoteFcnnHZMTweZiqw5ORC8Ogd96tcqH4QdDMz4JimmDgj2c
	 Nj5XedpCj4+pgu5fA4/wjvImjawp0QoCBd49Pb+Dx7qKrem0x8FijNdbhf/VHtjkvS
	 x8F5SSVZ972+QRgP4Pv5iIXZxAqIAL50aM8+Rxcc9IalvogOQdQvYOReFSlsywFu5o
	 Foo26B4dNQIiGw358DQbqAjL0jXNtgwinzcGotbtQnqH/Ooz0pLb8Ze33dUm1X2JgA
	 2d1/M7m4+LTNx44ZRGQipsOOlwguMzqc2AfeKWI5t9YOEAWPTa7sFWywio3itJHZgy
	 8kp91ixn5XWag==
Message-ID: <sashiko-outbox-265606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: support SMB2 quotas through mountd
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261212132811.6004-1-linkinjeon@kernel.org>
References: <20261212132811.6004-1-linkinjeon@kernel.org>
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
Date: Sat, 12 Dec 2026 13:46:44 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ksmbd: unmapped generic access bits in smb2_open_quota()
- [Medium] ksmbd: vfs_fileattr_get() uses file handle in
  smb2_get_info_filesystem()
- [Medium] ksmbd: set_end_of_file_info() clobbers -EDQUOT to -EBADF
- [Medium] ksmbd: uncached quota IPC probe on every
  FS_ATTRIBUTE_INFORMATION query
- [Medium] ksmbd: unbatched per-entry quota IPC loops in
  smb2_get/set_info_quota()
- [Low] ksmbd: missing init_net check on KSMBD_EVENT_QUOTA_RESPONSE
--

commit 89ddcf81e5282b4f08076f661b7e2863b2b0c5bd
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: support SMB2 quotas through mountd

This patch adds SMB2 user quota query, enumeration, and limit update
support through ksmbd.mountd, along with quota-aware credential handling
and EDQUOT status mapping.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 876b15ac990a9..c3c95459ae38d 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -4686,6 +4688,151 @@ static int smb2_handle_app_instance_id(struct ksm=
bd_work *work,
>  	return ksmbd_close_fd_app_instance_id(work, old_fp, closed);
>  }
> =20
> +static int smb2_open_quota(struct ksmbd_work *work)
> +{

[ ... ]

> +	fp->daccess =3D smb_map_generic_desired_access(req->DesiredAccess);
> +	if (fp->daccess & FILE_MAXIMAL_ACCESS_LE) {
> +		fp->daccess &=3D ~FILE_MAXIMAL_ACCESS_LE;
> +		fp->daccess |=3D FILE_GENERIC_READ_LE;
> +		if (!user_uid(work->sess->user) &&
> +		    uid_eq(filp->f_cred->fsuid, GLOBAL_ROOT_UID) &&
> +		    test_tree_conn_flag(work->tcon, KSMBD_TREE_CONN_FLAG_WRITABLE))
> +			fp->daccess |=3D FILE_GENERIC_WRITE_LE;
> +	}

[Severity: High]
Should FILE_GENERIC_READ_LE and FILE_GENERIC_WRITE_LE be mapped to specific
access bits here?

smb_map_generic_desired_access() already ran before this branch, so ORing
the unmapped generic bits leaves FILE_READ_DATA_LE and FILE_WRITE_DATA_LE
unset.  When a client opens the quota file with FILE_MAXIMAL_ACCESS_LE,
smb2_check_quota_access() rejects every subsequent quota query or update
with -EACCES (STATUS_ACCESS_DENIED).  Running
smb_map_generic_desired_access() after expanding FILE_MAXIMAL_ACCESS_LE (or
ORing GENERIC_READ_FLAGS and GENERIC_WRITE_FLAGS directly) would avoid this.

[ ... ]

> @@ -8423,16 +8579,18 @@ static int smb2_get_info_filesystem(struct ksmbd_=
work *work,
>  	struct ksmbd_conn *conn =3D work->conn;
>  	struct ksmbd_share_config *share =3D work->tcon->share_conf;
>  	struct ksmbd_file *fp;
> -	int fsinfoclass =3D 0;
> +	int fsinfoclass =3D req->FileInfoClass;
> +	bool posix =3D fsinfoclass =3D=3D FS_POSIX_INFORMATION;
>  	struct kstatfs stfs;
>  	struct path path;
>  	int rc =3D 0, len;
>  	unsigned int fixed_len =3D 0;
>  	u64 id, pid;
> =20
> -	if (req->FileInfoClass =3D=3D FS_POSIX_INFORMATION) {
> -		if (conn->dialect !=3D SMB311_PROT_ID ||
> -		    !work->tcon->posix_extensions) {
> +	if (posix || fsinfoclass =3D=3D FS_ATTRIBUTE_INFORMATION ||
> +	    fsinfoclass =3D=3D FS_CONTROL_INFORMATION) {
> +		if (posix && (conn->dialect !=3D SMB311_PROT_ID ||
> +			      !work->tcon->posix_extensions)) {
>  			rsp->hdr.Status =3D STATUS_INVALID_INFO_CLASS;
>  			return -EOPNOTSUPP;
>  		}

[Severity: Medium]
Can switching FS_ATTRIBUTE_INFORMATION to use fp->filp->f_path regress
case-sensitivity reporting on casefolded shares?

vfs_fileattr_get(path.dentry, &fa) now queries the client-supplied handle
instead of the share root directory.  On filesystems where FS_XFLAG_CASEFOLD
is directory-only (such as ext4, where EXT4_REG_FLMASK excludes
EXT4_CASEFOLD_FL from regular files), querying FS_ATTRIBUTE_INFORMATION on a
regular-file handle omits FS_XFLAG_CASEFOLD and causes ksmbd to spuriously
advertise FILE_CASE_SENSITIVE_SEARCH, regressing commit 0164df1d1de7
("ksmbd: Report filesystem case sensitivity via FS_ATTRIBUTE_INFORMATION").

[ ... ]

> @@ -8523,6 +8681,14 @@ static int smb2_get_info_filesystem(struct ksmbd_w=
ork *work,
>  		if (!(fa.fsx_xflags & FS_XFLAG_CASENONPRESERVING))
>  			attrs |=3D FILE_CASE_PRESERVED_NAMES;
> =20
> +		quota_req =3D ksmbd_ipc_quota_alloc(work, &path);
> +		if (!IS_ERR(quota_req)) {
> +			quota_req->command =3D KSMBD_QUOTA_PROBE;
> +			if (!ksmbd_ipc_quota_request(work, quota_req, &quota_resp,
> +						     jiffies + KSMBD_QUOTA_PROBE_TIMEOUT))
> +				attrs |=3D FILE_VOLUME_QUOTAS;
> +			kfree(quota_req);
> +		}
>  		info->Attributes =3D cpu_to_le32(attrs);
>  		info->Attributes |=3D cpu_to_le32(server_conf.share_fake_fscaps);

[Severity: Medium]
Does probing ksmbd.mountd unconditionally on every FS_ATTRIBUTE_INFORMATION
query add unnecessary latency and lock contention to routine volume queries?

Whenever ksmbd.mountd advertises KSMBD_IPC_FEATURE_QUOTA, every
FS_ATTRIBUTE_INFORMATION request (including on shares without quotas and
guest sessions) now performs a duplicate vfs_statfs(), a vfs_getattr(), a
4 KiB d_path() allocation, and an uncached synchronous Netlink round-trip
with up to a 2-second timeout.  Because ksmbd_genl_family does not set
parallel_ops and handle_response() now takes down_write(&ipc_msg_table_lock=
),
each reply also serializes on genl_lock(), ipc_daemon_lock, and
ipc_msg_table_lock.  Caching the probe result per share or filesystem (or
gating it on a per-share flag) would keep FS_ATTRIBUTE_INFORMATION in-kernel
for the common case.

[ ... ]

> +	while (true) {
> +		if (explicit_list) {

[ ... ]

> +			if (!rc) {
> +				ipc_req->command =3D KSMBD_QUOTA_GET;
> +				ipc_req->uid =3D uid;
> +				rc =3D ksmbd_ipc_quota_request(work, ipc_req, &dq, deadline);

[ ... ]

> +		} else {

[ ... ]

> +			ipc_req->command =3D KSMBD_QUOTA_GET_NEXT;
> +			ipc_req->uid =3D next_id;
> +			rc =3D ksmbd_ipc_quota_request(work, ipc_req, &dq, deadline);

[Severity: Medium]
Can a single SMB2_QUERY_INFO or SMB2_SET_INFO quota request amplify into
tens of thousands of synchronous Netlink IPC round-trips?

Under SMB3, max_trans_size allows up to 4-8 MiB responses, and
smb2_quota_check_list() neither caps the entry count nor deduplicates SIDs.
Each loop iteration in smb2_get_info_quota() (and similarly in
smb2_set_info_quota()) invokes ksmbd_ipc_quota_request() for a single UID,
re-allocating an IDA handle and IPC message, copying the full path, and
contending on genl_lock(), ipc_daemon_lock, and exclusive
down_write(&ipc_msg_table_lock) while holding fp->quota_lock in scan mode.
Pipelining concurrent quota queries across credits can saturate ksmbd-io
workers, ksmbd.mountd, and system-wide Generic Netlink locks for up to the
30-second deadline.  Batching multiple UIDs per IPC message (or capping
entries per request) would bound this amplification.

[ ... ]

> @@ -9817,10 +10422,14 @@ int smb2_set_info(struct ksmbd_work *work)
>  		rsp->hdr.Status =3D STATUS_INFO_LENGTH_MISMATCH;
>  	else if (rc =3D=3D -ENOSPC || rc =3D=3D -EFBIG || rc =3D=3D -E2BIG)
>  		rsp->hdr.Status =3D STATUS_DISK_FULL;
> +	else if (rc =3D=3D -EDQUOT)
> +		rsp->hdr.Status =3D STATUS_QUOTA_EXCEEDED;
>  	else if (rc =3D=3D -ENOMEM)
>  		rsp->hdr.Status =3D STATUS_INSUFFICIENT_RESOURCES;

[Severity: Medium]
Does set_end_of_file_info() mask -EDQUOT before it can reach this mapping?

For FILE_END_OF_FILE_INFORMATION on a non-stream file, set_end_of_file_info=
()
rewrites any error other than -EAGAIN from ksmbd_vfs_truncate() to -EBADF:

fs/smb/server/smb2pdu.c:set_end_of_file_info() {
    ...
		rc =3D ksmbd_vfs_truncate(work, fp, newsize);
		if (rc) {
			ksmbd_debug(SMB, "truncate failed!, err %d\n", rc);
			if (rc !=3D -EAGAIN)
				rc =3D -EBADF;
			return rc;
		}
    ...
}

When vfs_truncate() fails with -EDQUOT, smb2_set_info() therefore returns
STATUS_INVALID_HANDLE instead of STATUS_QUOTA_EXCEEDED.

[ ... ]

> diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
> index f2335145edafb..28587caa03f93 100644
> --- a/fs/smb/server/transport_ipc.c
> +++ b/fs/smb/server/transport_ipc.c

[ ... ]

> @@ -479,6 +537,15 @@ static int handle_generic_event(struct sk_buff *skb,=
 struct genl_info *info)
> =20
>  	payload =3D nla_data(info->attrs[info->genlhdr->cmd]);
>  	sz =3D nla_len(info->attrs[info->genlhdr->cmd]);
> +	if (type =3D=3D KSMBD_EVENT_QUOTA_RESPONSE) {
> +		mutex_lock(&ipc_daemon_lock);
> +		if (info->snd_portid !=3D ksmbd_tools_pid)
> +			ret =3D -EPERM;
> +		else
> +			ret =3D handle_response(type, payload, sz);
> +		mutex_unlock(&ipc_daemon_lock);
> +		return ret;
> +	}
>  	return handle_response(type, payload, sz);
>  }

[Severity: Low]
Should this check also verify net_eq(genl_info_net(info), &init_net)?

ksmbd_genl_family sets .netnsok =3D true, while ipc_msg_send() always talks
to ksmbd_tools_pid in &init_net.  Because Netlink portids are scoped per
network namespace, checking info->snd_portid alone allows a socket in a
non-init network namespace bound to the same numeric portid to pass the
sender check (which is reachable by an unprivileged user in a user+net
namespace when CONFIG_SMB_SERVER_CHECK_CAP_NET_ADMIN is disabled).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212132811.6004=
-1-linkinjeon@kernel.org?part=3D1
