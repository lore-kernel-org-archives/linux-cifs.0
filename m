Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094806;
	b=sEwh1di00IhA6YomKZSCDVoPlr2ch9mz67Q/ZJ/uYpGHOFXZ2DEomwb5/jZ+PLoQKdn/
	 X6kaNK05lDfjkVN3kWLvMUWi9cDT2KzvEobXsmArnE/G00hvA1Oue7bAkFl9sXayBXdj5
	 /bNZgGTXcONcj+qw5Rl3JuiNnng0qgRhCcJvd+4J0QiVuZfcsDhcZYpt432NDpjqOvv4W
	 26vnzjFPFIl3NO25X4fYnvzGBnRH/YP+BuA8OYBIxuz6upGROV0UR2Sa5eKA8EzMtRdJw
	 sppjZ6vcEtCKK7/R+kUlsI1ywLFvaigqAae4SoMW3vHJ4k5zm8mEkI9KPkCzkrhT+dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094806;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=u8RfcELMeov5FTYu0Mi1Av89HK16QsUPRw/VgNGmu1g=;
	b=WV6JhgPZeeJ16Fh7BaReoSYQRFsKTJD2b8XKrQtc96ipI2lfabgAv/iV5f3vf+1HIyvL
	 SP956/dfHGSr9VMcTEM+TJqHyqimoghRV9HY+DnrUIAahcYPKicizqKLzv0JiZEv2ljXf
	 DGwOn065Z9IDn4mIR2ZPPTjMbsgq35/dqi8+LTht1tQuY8fL6wHRkxkIYiyrTg2tfnSrx
	 1Fcs7phOkPFXCNiOx49hJzO9q8EaoFQBnVmbXSuKI6AbnN+npuAnTuQs9K9D1cTH4xFSf
	 5f3+Zm2iN26rrmIoDkRKTdq6AqxzPrPfcavlUDo9JiCATb8Ex+BtF+tKe8OuKLPBLew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b="X0f/Z3iG";
	arc=none smtp.remote-ip=91.218.175.63
Received: from mta0.migadu.com (out-63.mta0.migadu.com [91.218.175.63])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EAA606A339
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 03:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2EAA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=X0f/Z3iG
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=i4n5BTgJ+GHICUHY8xX4Pzwx6hlnP83+ZJHRUc83WmE=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796094802; v=1; x=1796699602;
 b=X0f/Z3iGZINO0j2f78bxpV713OQzA1aqgcE/riEW/Rw31CWdWDwlTCk7KI0SoQ5XNdHs3EfI
 kLD4kZARBeBLksUjuJ+Z1aGzjmWbfdi2asIJPufXtAyo9jnmc0fvf7AeCUf6NOCSL5tp2fNW5Cf
 E2ex9wWh0Ljb1gRxYK7i+aLzkwqFXAgamBGo4OElBHm0S3rDI9mzQXJMPWvSLfII4FbWl+e13b7
 2BnxkDI2G3rE7H1NmNa6oeOI74Uaitc5T51HlTQyjeb2fUyUXZAI0qWz3P3UWOjU6Earlg3Uum7
 SrGjXqFJ+YonnGMpHHbjN/bLZVvfTcXF1Ufa3lUyvwDxQ==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 50734dcdbe0ec340;
	Tue, 01 Dec 2026 03:13:22 +0000
X-Mizu-Trace-ID: 50734dcdbe0ec340
X-Migadu-Flow: FLOW_OUT
Message-ID: <8116c0dc-4eac-486d-ad6a-f676d5400187@chenxiaosong.com>
Date: Tue, 1 Dec 2026 11:13:13 +0800
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ksmbd: fail FILE_CREATE of a named stream that exists
To: Ian Bridges <icb@fastmail.org>, linkinjeon@kernel.org
Cc: senozhatsky@chromium.org, tom@talpey.com, linux-cifs@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201022248.2167102-1-icb@fastmail.org>
Content-Language: en-US
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
In-Reply-To: <20261201022248.2167102-1-icb@fastmail.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Sashiko's comment seems valid: 
https://sashiko.dev/#/patchset/20261201022248.2167102-1-icb%40fastmail.org

We can also include the following changes:
```
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3690,7 +3690,7 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, 
unsigned int buf_len,
  static noinline int smb2_set_stream_name_xattr(const struct path *path,
                                                struct ksmbd_file *fp,
                                                char *stream_name, int 
s_type,
-                                              bool *created)
+                                              struct stream *stream, 
bool *created)
  {
         const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
         size_t xattr_stream_size;
@@ -3704,8 +3704,8 @@ static noinline int 
smb2_set_stream_name_xattr(const struct path *path,
         if (rc)
                 return rc;

-       fp->stream.name = xattr_stream_name;
-       fp->stream.size = xattr_stream_size;
+       stream->name = xattr_stream_name;
+       stream->size = xattr_stream_size;

         /* Keep the existing xattr's case for subsequent writes and 
removal. */
         rc = ksmbd_vfs_casexattr_len(idmap,
@@ -5291,13 +5291,20 @@ int smb2_open(struct ksmbd_work *work)
         }

         if (stream_name) {
+               struct stream stream = {};
+
                 rc = smb2_set_stream_name_xattr(&path,
                                                 fp,
                                                 stream_name,
                                                 s_type,
+                                               &stream,
                                                 &stream_created);
-               if (rc)
+               if (rc) {
+                       kfree(stream.name);
                         goto err_out;
+               }
+               /* Only an opened stream may participate in 
delete-on-close. */
+               fp->stream = stream;
                 file_info = FILE_CREATED;
         }
```

On 12/1/26 10:22, Ian Bridges wrote:
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -3712,7 +3712,7 @@ static noinline int smb2_set_stream_name_xattr(const struct path *path,
>   				     xattr_stream_name,
>   				     xattr_stream_size, xattr_stream_name);
>   	if (rc >= 0)
> -		return 0;
> +		return fp->cdoption == FILE_CREATE_LE ? -EEXIST : 0;
>   	if (rc != -ENOENT && rc != -ENODATA)
>   		return rc;
>   

-- 
ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Chinese Homepage: https://chenxiaosong.com
English Homepage: https://chenxiaosong.com/en

