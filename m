Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096517;
	b=EaHIQcT6aWQ0FbbqEAM6X1NxQS/JvVNbrO5DWrtqQsXG1v6kJTV5A/2JmQ0Ol1qazszf
	 G77wKqXI71vjRvzBJbkFlfofyRO488Z5CnNjimdd8A5i1gh+n9rfXL6yVuVyZbdB+VVv5
	 bnwZoG21ZQy4Y1hHpLisQyyVjSgVHJg0SeG/hV3NCmzkpKT/+n8oYvSBD/HCnxTxfd19E
	 YOubJEJ0q8EdppBUIQlEyvKUgYJNhK6nphVBt2BkzYxzKi36V9nzSZuducuCo0ry8CwGu
	 T/q/Om/nhfTkrVAjJM5gtCENi9ph4ZHirPRPO8WWvk3NQhM9QCpYTMVSAkNC/Ol+nrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096517;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=yTTaf0pYExecj1w1KRVO6A1RpUgiyNVfjxjTehs342I=;
	b=bsIkhDIrp21SDVbUe092Uxdi0D5VlxRHjn1LEHfqsLP+wcJaiEc84boYB1TKsL9ghwlx
	 CXVyGKRQXIGeCCdVbTxLVCJIei07CTc/1zE738+rI1AgYKAVBgPUsrc+jDE8xwfe9MTn6
	 uDmRnzl2buOWG/DcwvOy3H6Hex3LWno4e3NbsOzZ0IUgjzrBR/1t/fo3ja6YJTiNvEM3C
	 F/xe86Ul7elzHys+hypl+VxIukbu5+b0WHjMwF8wJf2OvuOAC6FRX02UezgNw3gLBXcng
	 1xspFkPvlOmeN3vIL7shwcYY1Ye7rjiyx4nMHuieGzbbvLCokOrMkNiyrPmYDs/MBCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=XWEA4urA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=INT97M38;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2194F606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 17:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2194F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=XWEA4urA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=INT97M38
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 6907A7A0185
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 12:28:36 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Sat, 12 Dec 2026 12:28:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797096516; x=
	1797182916; bh=yTTaf0pYExecj1w1KRVO6A1RpUgiyNVfjxjTehs342I=; b=X
	WEA4urALdjCo/Ubd+CiYDdlykHgP6DA5Jd6lAzUXX3RnMbHD7E/vIthjU7HDxAkx
	+Mm8q/Tg0PlAaWuNJCOozC8KtKCrBz9dkGBHXkOwuBHbnRMW31o4wRzO9VZVOa1W
	R4ZENbRP4HtpRU1r2wglTZnjPcABp/rt9Z/mV4cwdDT5dRSQP+LQBX2AdGYhXpmd
	g/imZ/P1aTG0nDMFlYwQ+t/Q+KEThBtZ+YGb4mddULwNNGs5G7QqSImD66tYgTE8
	zYJe7PC8+lj/se3yUVUnj/Zrf6mU4QswXKWwjJDr5nuW4MFnNyIU6g6LKIRinIkC
	/11xidX31/HLTGJDRwVLQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797096516; x=1797182916; bh=y
	TTaf0pYExecj1w1KRVO6A1RpUgiyNVfjxjTehs342I=; b=INT97M38FwXam0E8m
	gvBv5vVAE//yGJKwWNooODobcYjmM18To2JdUzWuyA1adrI1RXLossKNIt9glCPe
	bPsEMu2XP20YwdATwfiqWvtnd1pcwb516yBt15ZJTJvPY7LlIUun04SyEJr66b/L
	+mS521+qtPuiEvLZDjY1utrwIYBsn+X0kyaiNAuVLxTn4i9jVR1dcPXF2wOqnFCh
	GEt1enhaN2yh89EjZZbRxK5uPKG5+IC5LjIGK6IkQ/i7pljwFC/lBxmO69a3Pj+L
	mnB7rJxggEwPIz3vgJ8ryOdfYC+za32GT0wIwXu5LnLrI7E1iepm6zzMMvKc7TIR
	1uNww==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797096516; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:jKTAfQ/m5B+bZwVWhcroaMSHRLEUNAvh893iEF0A62N8uMs
	s+HKGjV7fEb+yk0gUartUmtjwUi8UZWziTDUPxkZ2dKiSCYHTM+E803XBqINPEYL
	Hmek430OSi1fX55raek/9ZcgJwF5WR+9FTtoPrqdbG1DrOkWdF9ZHo94PVWzQ3dR
	XrmH5aS6pbRQ8Oq/GOMQIh2oBaAETL5LYejyL8Th/pfuifw8YRUT+woB46U7kwL7
	rtjHblWJpShWZpuqegYxvcE+OKsB8SYg4jglG/fngZnZPJIJO8U5ZQshE3kG3Rb9
	cunL4dJf6zoFStR/PennW8Bkup30orT9epy4/yg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:nk5rfG0CCWr4Jn+gP4H+NZ2yr0Dk7mn3DIl0OsyyE6o=:o8F0t4fEA+keIYi3+C74NNKaQDD9HwGI1QxEVwz7bH8=;
X-ME-Sender: <xms:QoQdawWtiTUxtvxE1qju6nzPwFkXkF2fZMS1KSHGJjV7AlTb7LGmDQ>
    <xme:QoQdaxIQecs4HMDfbsMz98VzuLZJnizcZHDsXiRKGbEHDgeQGYJbA888lkiz3Zcs7
    Tb_XX9e1Kc6ixeX3mdVW1m7qZiWLihQWDxzp5Rk08xfyfhreAfc57heTw>
X-ME-Received: <xmr:QoQda408OkegGBeNChh5xWZgRMmczQ8PPwk2FCsRXLemRXKbQ3rXfH1vJKEQh7xv>
X-ME-Proxy-Cause: dmFkZTFRI2Qr0sa6xdNmekVM6yzHegkJ0PfhJxtggiwyOgsHV1bXBueWvtOtyP7LBS0LkX
    ZsDk94JdDY4kOgz1N2F9hb18QnsRwparpu9IQmuCdtwudwzi2CiG5HveTM5QiAbNu8/e2z
    8acCroj42o8vP41GkPHGJmy3BUvDLNgKThXZY1pv48ZUfWr10SRZJEI/KUnx/5bbvVule1
    +5xOhrrH1v4ApPm4fOte6JQyuLic1Iqyn+0nBKM5bryK4NJtO4030zQyHZFSM6BWrVtLYq
    +d0JTCKssYO9SaBcv4UHfHBD7EqB5pta4ig6ge7k09EH2FhaG9Dqg0AKE2jmDWoeIHItGj
    hTBEg2rOT/17/ZGgCr13un6SwA7bHYirgxjyNJIrXCyH6rAnYfWYus1PTRJvpDnHJVY/OX
    9JswazxawR8m+burYNNXDohZaFXUjcOQh2zb2s8GqZVyJYLUdduy+4HAE2yj9f8m6e2l00
    J8f2gnsKcSe//d0yWc6jKa1fTs3NiPAcZxwL3NyKpdkRAOui42j9EZri5ow2tkf0TtqGnu
    kPJOraacpmcEuu/7ymtBSopOSlhGfi+N/IQt5TYaZ+I0A1S89gdG0SO+3VRGAAvMlby1nK
    emqdM6eS7LydKQtB1vMt0RbAERDe3MHjuLHHlJPBvykafxgiDmRrxtU/tM7g
X-ME-Proxy: <xmx:QoQda2J3o-56vr8JqaPERZoTrfRBKr0g22fHldefUwnNcYftgtMe_A>
    <xmx:QoQda7i4Ud9Yel9OuyoB-oHbHMZLR8IwcNwNCVKDh47GT1Ud-rmtxg>
    <xmx:QoQda-BtYzQWIgYSAiB2I9V4dG9qC7wpKdPDuMWjIxdsLPTyvj8CoQ>
    <xmx:QoQda15xTcH79U5NQuDIgzpqVqITQtJPl64vK9L7akqnlmoqebQz7w>
    <xmx:RIQda4BWn-6DACpEqHal0-88guIPCldPJVHfZzSnuXBQ_gaBYkooUipv>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 12 Dec 2026 12:28:33 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	atteh.mailbox@gmail.com,
	chenxiaosong@chenxiaosong.com,
	chenxiaosong@kylinos.cn,
	icb@fastmail.org,
	mike.michalo@gmail.com,
	wangzhaolong633@gmail.com
Subject: Re: [PATCH v2] ksmbd: support SMB2 quotas through mountd
Date: Sat, 12 Dec 2026 11:28:24 -0600
Message-ID: <20261212172824.4010135-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212132811.6004-1-linkinjeon@kernel.org>
References: <20261212132811.6004-1-linkinjeon@kernel.org>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 12, 2026 at 10:28:11PM +0900, Namjae Jeon wrote:
> +		quota_req = ksmbd_ipc_quota_alloc(work, &path);
> +		if (IS_ERR(quota_req)) {
> +			rc = PTR_ERR(quota_req);
> +		} else {
> +			quota_req->command = KSMBD_QUOTA_GET_STATE;
> +			rc = ksmbd_ipc_quota_request(work, quota_req, &quota_resp,
> +						     jiffies + KSMBD_QUOTA_PROBE_TIMEOUT);
> +			kfree(quota_req);
> +		}
> +		if (rc) {
> +			path_put(&path);
> +			return rc;
> +		}

When the file system on the volume has no quota support, the daemon
answers GET_STATE with ENOSYS, and the client gets
STATUS_NOT_SUPPORTED for FileFsControlInformation. MS-FSCC lists
STATUS_VOLUME_NOT_UPGRADED for a volume whose file system does not
support quotas. Should that case return STATUS_VOLUME_NOT_UPGRADED?

The daemon also refuses GET_STATE on a guest tree, so a guest now gets
STATUS_ACCESS_DENIED for this query. MS-FSCC asks for permission only
when quota information is set. Should a guest still be able to read
the volume quota state?

> +	if (smb2_quota_sid_len(buf, len) != len || !sid->num_subauth)
> +		return -EINVAL;

A SID without subauthorities, such as S-1-5, passes
smb2_quota_check_list() but fails here. In a SID list query, this
error fails the whole request with STATUS_INVALID_PARAMETER. MS-SMB2
says a SID without a quota entry gets a FILE_QUOTA_INFORMATION with
its time, usage, threshold, and limit set to zero. Could you try a
query whose SID list holds S-1-5? I think it fails instead of
returning an empty entry.

> +		if (!next)
> +			return len - pos - base - sid_len < align ? 0 : -EINVAL;

This accepts up to three bytes after the last entry of a SID list.
MS-FSA says a query must fail with STATUS_INVALID_PARAMETER when
SidListLength is not a multiple of 4. Could you try a query whose
SidListLength is one byte longer than its single entry? I think it
succeeds.

> +	if (list_len) {
> +		if (list_len > in_len - sizeof(*query) ||
> +		    smb2_quota_check_list(query->SidBuffer, list_len, false)) {

MS-SMB2 says a quota query must fail with STATUS_INVALID_PARAMETER
when InputBufferLength is not equal to the size of the
SMB2_QUERY_QUOTA_INFO it carries. These checks only require the input
buffer to be large enough, so bytes after the SID list or the StartSid
are accepted. A query with no SID list and no StartSid also passes
with any InputBufferLength of 16 or more. Should InputBufferLength
match the structure exactly?

> +	if (!fp) {
> +		rc = -ENOENT;
> +		rsp->hdr.Status = STATUS_FILE_CLOSED;
> +		goto out_status;
> +	}

The input buffer and OutputBufferLength checks run before this
lookup. MS-SMB2 locates the open first and fails with
STATUS_FILE_CLOSED when there is none, and only then checks the input
buffer. Here a query on a closed handle with OutputBufferLength 0 gets
STATUS_BUFFER_TOO_SMALL. Could the lookup move ahead of those checks?

> +	/* Validate the whole list before applying any of its entries. */
> +	while (true) {
> +		const struct smb2_file_quota_info *item =
> +			(const void *)(buf + pos);
> +		s64 soft = (s64)le64_to_cpu(item->QuotaThreshold);
> +		s64 hard = (s64)le64_to_cpu(item->QuotaLimit);
> +
> +		rc = smb2_quota_sid_to_uid(item->Sid,
> +					le32_to_cpu(item->SidLength), &uid);
> +		if (rc)
> +			return rc == -ENOENT ? -EOPNOTSUPP : rc;
> +		/* Deleting a quota entry is not supported by these backends. */
> +		if (soft < -1 || hard < -1)
> +			return -EOPNOTSUPP;

A SID whose last subauthority is 4294967295, such as
S-1-22-1-4294967295, passes smb2_quota_sid_to_uid() as uid
4294967295. The daemon then refuses that uid as invalid. The entries
before it in the list are already applied by then. Could you send a
SET_INFO with a valid entry followed by one for S-1-22-1-4294967295?
I think the first limit changes even though the client gets an error.
A query that names this SID in its SID list also fails as a whole,
while other unknown SIDs get an empty entry. The StartSid path
already rejects this uid.

Only a QuotaLimit of -2 asks for a deletion. MS-FSCC allows -1 or a
value of 0 or more for QuotaThreshold, and -2, -1, or a value of 0 or
more for QuotaLimit. A QuotaThreshold of -2 or a QuotaLimit of -3 is
therefore an invalid request, but it gets STATUS_NOT_SUPPORTED here.
Should those values get STATUS_INVALID_PARAMETER instead?

