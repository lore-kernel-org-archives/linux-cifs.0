Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798641326;
	b=hqdWxOCpq2lpApxdv5PJ2ZXbbPErFDfFLnor9pt9cFzfH8PYAEbCIDsNlI8KOH2Hdva5
	 HE44MXt/LtCGtDkIuxU651EqQQmjpwjU1SHh0Wl0VpngGgPfSI5Ok4hD4IFcKQsS1QrA1
	 JifkCNAo+cc4qyJiPWR3+LMAYUqmHoYcANskckwggO+xX4aTPGDGmaDrSGaH4uPSApCNs
	 6Z7gZcR9dmNumgKQvnNplZU2h0riUVMBeYyJ3dlg7ilHEEXAYgEVwIEe5IOogoROfc+RL
	 cU37AqplBTmRi/1eW1r3QzsR1eDcE/FlKF1lq3QkCq+xjVvnNuxazCJid85nmnvS3KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=TXp627ajymadKamhJC7XjD2bSbfgo2QI0QvgP2DShxE=;
	b=vdSVNHnYsDPerlZr8a4UTCK0ZUdJIgpp+hSJNlq9ytbbTYSYfrHwpRzEV+0IyyI7A5Hr
	 kKZPdL+a7477dyFGf/ii+oU1DFkQaiPQhlNdnwQ7L+RpmlBInhbHc85Sg7FrJg4Mns0H7
	 H0pYTbNHeWLEvUSEmOax4RzXZFXfVwpnVK0qoL+jhZKdREW0V0m1NVOBGmtsp92OG5zHf
	 IijQgbGUUiRYarS0J5PpBiwnrRUQlv6/6hIE7DCvI514DcOaL9vzna0koPVqJnXQ8eI2s
	 9fHi0D+LUyLCfbKQTNHSn0hwEXTfBxDh90B/5hG4GhwDmjxIdptWW2obSCN57cZ/Hug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mjc2v89X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C68F606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 14:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C68F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mjc2v89X
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1e1a25c75d3so488246c88.1
        for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 06:35:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798641325; cv=none;
        d=google.com; s=arc-20260327;
        b=ABs85wGPqg6bwlBUY01Y62BXwFQGz0cQu9u9o/ef12llbfBN4fnOgzrr65/wrHctDA
         NPak3SCZdvzAwbQRM50dcAbScN0ZF6ArM6V1O9FGRYsOmQrOO6+ZlPuKEp0EfLsvlm5v
         oSyFMOD5226j4uAkPkBiNlI2p34oybVbDka30z68lazP3yjI+BQ/5DpeoKqpHor2ERQ5
         qAHLPHivFSeGvvNyRO/xqfQ7d5NnUyE1+9ZlXAauynHIxxdCExJf94J5TEG4J/xgWK6t
         3j+Lh3WvZt7eAb+QBD9mMXu26YDXNjIbh76ukc18he8PV36SIzVuzYTazTdOWccHQbDg
         vKWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TXp627ajymadKamhJC7XjD2bSbfgo2QI0QvgP2DShxE=;
        fh=OWZJkLTdHSn3RuFDj6N4oGYQW7RRVksTXLC60FUvGzo=;
        b=mzwyZEM7PZ4T9pQSP5jCtiivVoYVv6omYO7QWKgI86/e8BLUGmtjYOFYipgtJUjQRf
         6HeSfVGaPQQwOH9MfMB++m9biMJTmUdAPqI3tqNKDFC3cA3YNOAdg7tos7m5mFVKFtAl
         HwYz/zKg09FX2w41Esne8H32+hLVn7UAffoSi+/0PYXku+UNhVhBu89GEd85beoPJzOK
         7WjDKXjHHnHXDkpxQY8iN8K9l/YBR1KIZaAJ7Lwo0IIlSab8Bn05h5OPSOu/Mg20qyYV
         18QlvmVMY8oKNCR8a1jjnZey6ctgTRVGXJCb6idDs3UpiPu8JfJs1iDna7y9F736HKDS
         9n/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798641325; x=1799246125; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TXp627ajymadKamhJC7XjD2bSbfgo2QI0QvgP2DShxE=;
        b=mjc2v89X9FjrdYkqOJoZbXlKtfELxPVS0NMcPmvT/9Ldy0ghZmwMBBldcJQM6nGk1L
         WLvHDw0jodw08MwoEA4gl2VryMu7c66F2cbZG/V74XCBcjDemy3DpOF7Y8qMFbDazMH+
         xQTrPoHV9PJSF0kC1v2xEHVXM67RhWZ7+JaV05qvoOvav5KfsLQoWBs6GAD/kXmDWXL5
         YjZxn0dpm/6zuqkU7eeIY210vT6uO9v5CkUUpDrPRnhNIa8EfsecM5wFlOKYZEB56aHw
         uMriSOJWL6efCLBIusAUJdc7wU42MwDI1CwVa3bubpu2EIqmOV/vNNDt5ruNCpz3JII7
         9/3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641325; x=1799246125;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TXp627ajymadKamhJC7XjD2bSbfgo2QI0QvgP2DShxE=;
        b=qNf6I/imfwV2iTTHixRQgzzXUAQIcfkXM8DzUCuWmPSCrE2FzroFmKU58p5Mf64DCf
         sGcYFa2LT4CV+APPKg1oFBAyxkmOUm/jt5/l9uuyj2kE7izRCvBrjYpq5T0GnWbsFSip
         x0OxgOB+ycAfjsnJ/UGQOhxAeInNKpUJF3kmogzCp6BNFeph9Ol63ZCQroAeCtDCLbS7
         7kARtUxHotVJpeHueCSqBlZSshKZN5gLANHQhI64NCM62qoAzbBkzLBe15UODrEoboo5
         lZa+1jRcAKo+C9YtOGTvWqqXY9Kmf/MNgdQyURcrEXspMBm4AepfIoDAlP7F+DAQAxvP
         w/gw==
X-Gm-Message-State: AB4q+uGYmVrj3F4vOIpqVKN8vBOuLQ3SHbM9DFJpDC1whZjGtuq/QYjW
	18/2elVMd2EKiJR7iRyNMOxC9J7T16OfzyBxB8Nv11/Z2o6h31Wu5Q24kiCUKdxeYWa6ptntYHO
	+fuN0JxkO//Am6gwPQgQd6SOnpTVOboTYLU4N/2c=
X-Gm-Gg: AZFdTZf9QpxeboH6Upw73bJdgeXolTMe/3c6X2WBu8xoTvEpZR5h5SxjWITJ+7lUEiJ
	ghc143xWXotODiL5b+N1vKCpzgnkqQ4o6KkJ69/MbBTqzRfueBzVMHUUd7Y7tI5UAFEq52Hr8Ag
	o4zY9zIVrchkzOfMX3aNlXYbwkyge3nsBDVk60hskTTJeAw6Pr29ko+1orl+cD2IcsrldL0Ds35
	AvtMHv+5+yUeJcwGMGeXJ98nzzy/E5JTJGBAAqKXcITxn5oBZ5RgIAXtLqRJbsti5re5/l06o+9
	lQjWu17dmyZrYpruO3MIFliwPBQFlfZBk0aKSzsrKQKOg98IoWM/ihDwKkH70TsCXbwS/EZQ8dR
	9r7GTb5lD/n/n+J3thCz/EhVbmcFKE3Nr8w83+pGE7o+aNBsuBZbrbf0WLq8=
X-Received: by 2002:a05:701a:cb94:20b0:1b6:21d7:4140 with SMTP id
 a92af1059eb24-1c9b893cfadmr24599329c88.28.1798641324895; Wed, 30 Dec 2026
 06:35:24 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Obedy Carcamo <obedy89@gmail.com>
Date: Wed, 30 Dec 2026 08:35:11 -0600
X-Gm-Features: Aa3M54qtlat5XiNLNNX8HLMnZeoQ93ZQdVXfdLxNVCpS9seG2fCcnCkX1f_uQ9Q
Message-ID: <CAFZ5jz9BODWCD6PHT2T=-FUjfZ+9fCZ5DRQeWi1_nnE6uHiKgQ@mail.gmail.com>
Subject: [POSSIBLE BUG][PATCH RFC] smb: client: validate reparse point buffer
 length against actual response size
To: linux-cifs@vger.kernel.org
Cc: pc@manguebit.org
Content-Type: multipart/mixed; boundary="000000000000404e290663dad171"

--000000000000404e290663dad171
Content-Type: text/plain; charset="UTF-8"

Hello,

I'd like to report what I believe is an out-of-bounds read in the
SMB2/3 client, in fs/smb/client/reparse.c, when parsing a server's
response to a reparse point query (FSCTL_GET_REPARSE_POINT).

=== Important note on how this report was produced ===

This analysis was done with the assistance of an AI model (Claude, by
Anthropic), not by a human kernel engineer reviewing this as part of
their regular work. I'm stating this explicitly because:

- The reasoning about the kernel code and the data-flow analysis were
done by the model.
- The bug reproduction WAS done concretely: the real functions from
reparse.c (smb2_get_reparse_point_buffer, parse_reparse_nfs) were
copied unmodified into a userspace harness, with a memory page marked
PROT_NONE immediately after the simulated response buffer. The program
crashes (SIGSEGV) exactly at the read described below, which gives
reasonable confidence that the bug's logic is real and not a
misreading of the code.
- The patch DOES compile cleanly (make fs/smb/client/reparse.o,
including with W=1 for extra warnings), with no new warnings compared
to the unpatched file.
- It was NOT tested against a real booted kernel, nor against a real
SMB server or a real mount. There is no confirmation via fuzzing
(syzkaller), a production environment, or a second human reviewer yet.

In short: I have reasonable confidence that the underlying logic issue
is real (the code does trust server-controlled fields without
validating them against the actual response size, and I reproduced
that), but I don't have full certainty that the proposed patch is the
ideal fix, or that I'm not missing some SMB2 protocol nuance or
another code path that would invalidate the analysis. I'd appreciate
it being reviewed with the usual skepticism before considering
applying anything.

=== The problem ===

When the client queries a reparse point,
smb2_get_reparse_point_buffer() takes OutputOffset and OutputCount
directly from the server's response (struct smb2_ioctl_rsp) without
validating them against rsp_iov->iov_len (the bytes actually
received):

    struct reparse_data_buffer *smb2_get_reparse_point_buffer(const
struct kvec *rsp_iov, u32 *plen)
    {
        struct smb2_ioctl_rsp *io = rsp_iov->iov_base;
        *plen = le32_to_cpu(io->OutputCount);
        return (struct reparse_data_buffer *)((u8 *)io +
le32_to_cpu(io->OutputOffset));
    }

smb2_check_message() explicitly skips the generic length-mismatch
check for SMB2_IOCTL ('OutputOffset and OutputLength are optional, so
might be 0'), so there's no other validation anywhere along the path.

In addition, parse_reparse_nfs() and parse_reparse_wsl_symlink() use
ReparseDataLength (another server-controlled field, inside the buffer
itself) to decide how many bytes to read from DataBuffer/Target,
without ever comparing it against the length actually received.

This means a malicious or compromised server can advertise, for
example, OutputCount=65535 and ReparseDataLength=2000 while only
having sent 128 real bytes, and the client will read those ~2000 bytes
of a symlink that never actually arrived.

I note that the commit that fixed this for the old SMB1 path (from
December 14, which clamps the buffer in cifs_get_reparse_point_buffer
in smb1ops.c) describes this exact class of problem in its own commit
message, but the fix never touched the SMB2/3 path, which is the one
used by default today.

=== Impact ===

- Out-of-bounds read triggerable by a malicious SMB2/3 server, during
an operation as common as stat/lstat/listing a directory that contains
a reparse point.
- Depending on what's in adjacent memory: leak of kernel memory to
userspace (the extra bytes end up in the symlink target string,
readable via readlink()), or an oops/panic if the read lands on an
unmapped page.
- No special privileges required on the client side; the threat model
is the usual one for CIFS/SMB: mounting or connecting to a server that
isn't fully trusted (public network, compromised NAS, MITM without SMB
signing enabled).
- Not remote code execution.

=== Reproduction (userspace) ===

Simulated real response buffer: 128 bytes (exactly sizeof(struct
smb2_ioctl_rsp) + the reparse_nfs_data_buffer header), followed by a
PROT_NONE page.

Output:

    sizeof(smb2_ioctl_rsp) = 112
    Real response received over the network: 128 bytes
    smb2_get_reparse_point_buffer() returns plen = 65535 (not checked
against iov_len)
    parse_reparse_nfs: about to read 1992 bytes from buf->DataBuffer
(offset +16)
    Segmentation fault

=== Proposed patch (RFC, not tested on a real kernel) ===

Full diff attached. Summary of changes in fs/smb/client/reparse.c:

1. smb2_get_reparse_point_buffer(): clamps OutputOffset/OutputCount
against rsp_iov->iov_len, using the same size_add() pattern already
used in smb2ops.c for a similar case, and the same approach
cifs_get_reparse_point_buffer() in smb1ops.c has used since December
14.

2. parse_reparse_point(): adds a check that the fixed 8-byte header
(ReparseTag+ReparseDataLength+Reserved) actually fits within plen
before reading it. This protects both the SMB1 and SMB2 paths in a
single place.

3. parse_reparse_nfs() and parse_reparse_wsl_symlink(): now receive
plen and validate ReparseDataLength against it before reading
DataBuffer/Target.

A new entry (smb_eio_trace_reparse_too_short) is also added to trace.h
for the new error case.

Compiled with: make defconfig && make olddefconfig (with
CONFIG_CIFS=m) && make fs/smb/client/reparse.o, and repeated with W=1.
No new warnings or errors compared to the unpatched file.

=== What's still missing ===

- Human review of the patch logic (especially whether offsetof/sizeof
on the packed structs behave exactly the same in the kernel as in my
userspace reproduction).
- Testing against a real kernel, via syzkaller or a modified SMB2
server that sends the malicious response described above.
- Confirmation of whether this warrants a Cc: stable@vger.kernel.org
and a Fixes: tag (I wasn't able to reliably identify the original
commit that introduced smb2_get_reparse_point_buffer without
additional tooling).

If this has already been reported or fixed in some tree I didn't
check, I apologize for the noise.

Thanks for your time,
Obedy Carcamo

--000000000000404e290663dad171
Content-Type: application/octet-stream; 
	name="0001-smb-client-validate-reparse-point-buffer-length-aga.patch"
Content-Disposition: attachment; 
	filename="0001-smb-client-validate-reparse-point-buffer-length-aga.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mya8lb3p0>
X-Attachment-Id: f_mya8lb3p0

ZGlmZiAtLWdpdCBhL2ZzL3NtYi9jbGllbnQvcmVwYXJzZS5jIGIvZnMvc21iL2NsaWVudC9yZXBh
cnNlLmMKaW5kZXggM2EyNzc3MzE4Ni4uZjJlNDA1YmI1ZCAxMDA2NDQKLS0tIGEvZnMvc21iL2Ns
aWVudC9yZXBhcnNlLmMKKysrIGIvZnMvc21iL2NsaWVudC9yZXBhcnNlLmMKQEAgLTc0OCw3ICs3
NDgsNyBAQCBpbnQgbWtub2RfcmVwYXJzZSh1bnNpZ25lZCBpbnQgeGlkLCBzdHJ1Y3QgaW5vZGUg
Kmlub2RlLAogfQogCiAvKiBTZWUgTVMtRlNDQyAyLjEuMi42IGZvciB0aGUgJ05GUycgc3R5bGUg
cmVwYXJzZSB0YWdzICovCi1zdGF0aWMgaW50IHBhcnNlX3JlcGFyc2VfbmZzKHN0cnVjdCByZXBh
cnNlX25mc19kYXRhX2J1ZmZlciAqYnVmLAorc3RhdGljIGludCBwYXJzZV9yZXBhcnNlX25mcyhz
dHJ1Y3QgcmVwYXJzZV9uZnNfZGF0YV9idWZmZXIgKmJ1ZiwgdTMyIHBsZW4sCiAJCQkgICAgICAg
c3RydWN0IGNpZnNfc2JfaW5mbyAqY2lmc19zYiwKIAkJCSAgICAgICBzdHJ1Y3QgY2lmc19vcGVu
X2luZm9fZGF0YSAqZGF0YSkKIHsKQEAgLTc2Miw2ICs3NjIsMTkgQEAgc3RhdGljIGludCBwYXJz
ZV9yZXBhcnNlX25mcyhzdHJ1Y3QgcmVwYXJzZV9uZnNfZGF0YV9idWZmZXIgKmJ1ZiwKIAkJCQls
ZW4sIHNpemVvZihidWYtPklub2RlVHlwZSkpOwogCX0KIAorCS8qCisJICogUmVwYXJzZURhdGFM
ZW5ndGggaXMgc2VydmVyLWNvbnRyb2xsZWQgYW5kIG9ubHkgYm91bmRzIHRoZSBkYXRhCisJICog
Kmluc2lkZSogdGhlIHJlcGFyc2UgYnVmZmVyOyBpdCBzYXlzIG5vdGhpbmcgYWJvdXQgaG93IG1h
bnkgYnl0ZXMKKwkgKiB3ZXJlIGFjdHVhbGx5IHJlY2VpdmVkLiAgTWFrZSBzdXJlIERhdGFCdWZm
ZXIgKHNpemVkIGJ5IGxlbiwgYmVsb3cpCisJICogZG9lcyBub3QgcmVhY2ggcGFzdCB3aGF0IHBs
ZW4gc2F5cyB3YXMgcmVhbGx5IGRlbGl2ZXJlZCwgb3IgYQorCSAqIG1hbGljaW91cy9jb21wcm9t
aXNlZCBzZXJ2ZXIgY2FuIG1ha2UgdXMgcmVhZCBwYXN0IHRoZSByZXNwb25zZS4KKwkgKi8KKwlp
ZiAocGxlbiA8IHNpemVvZihzdHJ1Y3QgcmVwYXJzZV9kYXRhX2J1ZmZlcikgfHwKKwkgICAgbGVu
ID4gcGxlbiAtIHNpemVvZihzdHJ1Y3QgcmVwYXJzZV9kYXRhX2J1ZmZlcikpIHsKKwkJY2lmc19k
YmcoVkZTLCAic3J2IHJldHVybmVkIG5mcyBidWZmZXIgbGFyZ2VyIHRoYW4gdGhlIHJlc3BvbnNl
XG4iKTsKKwkJcmV0dXJuIHNtYl9FSU8yKHNtYl9laW9fdHJhY2VfcmVwYXJzZV9uZnNfdG9vX3No
b3J0LCBsZW4sIHBsZW4pOworCX0KKwogCWxlbiAtPSBzaXplb2YoYnVmLT5Jbm9kZVR5cGUpOwog
CiAJc3dpdGNoICgodHlwZSA9IGxlNjRfdG9fY3B1KGJ1Zi0+SW5vZGVUeXBlKSkpIHsKQEAgLTEw
MzgsNiArMTA1MSw3IEBAIHN0YXRpYyBpbnQgcGFyc2VfcmVwYXJzZV9uYXRpdmVfc3ltbGluayhz
dHJ1Y3QgcmVwYXJzZV9zeW1saW5rX2RhdGFfYnVmZmVyICpzeW0sCiB9CiAKIHN0YXRpYyBpbnQg
cGFyc2VfcmVwYXJzZV93c2xfc3ltbGluayhzdHJ1Y3QgcmVwYXJzZV93c2xfc3ltbGlua19kYXRh
X2J1ZmZlciAqYnVmLAorCQkJCSAgICAgdTMyIHBsZW4sCiAJCQkJICAgICBzdHJ1Y3QgY2lmc19z
Yl9pbmZvICpjaWZzX3NiLAogCQkJCSAgICAgc3RydWN0IGNpZnNfb3Blbl9pbmZvX2RhdGEgKmRh
dGEpCiB7CkBAIC0xMDUzLDYgKzEwNjcsMTcgQEAgc3RhdGljIGludCBwYXJzZV9yZXBhcnNlX3dz
bF9zeW1saW5rKHN0cnVjdCByZXBhcnNlX3dzbF9zeW1saW5rX2RhdGFfYnVmZmVyICpidWYKIAkJ
CQlsZW4sIGRhdGFfb2Zmc2V0KTsKIAl9CiAKKwkvKgorCSAqIEFzIGluIHBhcnNlX3JlcGFyc2Vf
bmZzKCk6IFJlcGFyc2VEYXRhTGVuZ3RoIG9ubHkgYm91bmRzIGRhdGEKKwkgKiBpbnNpZGUgdGhl
IGJ1ZmZlciBhbmQgaXMgZnVsbHkgc2VydmVyLWNvbnRyb2xsZWQuICBEb24ndCBsZXQgaXQKKwkg
KiBzZW5kIFRhcmdldC9zdHJubGVuKCkgcGFzdCB3aGF0IHdhcyBhY3R1YWxseSByZWNlaXZlZC4K
KwkgKi8KKwlpZiAocGxlbiA8IHNpemVvZihzdHJ1Y3QgcmVwYXJzZV9kYXRhX2J1ZmZlcikgfHwK
KwkgICAgbGVuID4gcGxlbiAtIHNpemVvZihzdHJ1Y3QgcmVwYXJzZV9kYXRhX2J1ZmZlcikpIHsK
KwkJY2lmc19kYmcoVkZTLCAic3J2IHJldHVybmVkIHdzbCBzeW1saW5rIGJ1ZmZlciBsYXJnZXIg
dGhhbiB0aGUgcmVzcG9uc2VcbiIpOworCQlyZXR1cm4gc21iX0VJTzIoc21iX2Vpb190cmFjZV9y
ZXBhcnNlX3dzbF9zeW1idWYsIGxlbiwgcGxlbik7CisJfQorCiAJLyogTVMtRlNDQyAyLjEuMi43
IGRlZmluZXMgbGF5b3V0IG9mIHRoZSBUYXJnZXQgZmllbGQgb25seSBmb3IgVmVyc2lvbiAyLiAq
LwogCXUzMiB2ZXJzaW9uID0gbGUzMl90b19jcHUoYnVmLT5WZXJzaW9uKTsKIApAQCAtMTEwMSwx
MyArMTEyNiwyOCBAQCBpbnQgcGFyc2VfcmVwYXJzZV9wb2ludChzdHJ1Y3QgcmVwYXJzZV9kYXRh
X2J1ZmZlciAqYnVmLAogCQkJY29uc3QgY2hhciAqZnVsbF9wYXRoLAogCQkJc3RydWN0IGNpZnNf
b3Blbl9pbmZvX2RhdGEgKmRhdGEpCiB7CisJLyoKKwkgKiBnZXRfcmVwYXJzZV9wb2ludF9idWZm
ZXIoKSBkZXJpdmVzIEBidWYncyBsb2NhdGlvbiBhbmQgQHBsZW4gZnJvbQorCSAqIHNlcnZlci1j
b250cm9sbGVkIG9mZnNldC9sZW5ndGggZmllbGRzIChTTUIxIEJ5dGVDb3VudC9EYXRhT2Zmc2V0
LAorCSAqIFNNQjIgT3V0cHV0Q291bnQvT3V0cHV0T2Zmc2V0KS4gIEEgbWFsaWNpb3VzIG9yIGNv
bXByb21pc2VkIHNlcnZlcgorCSAqIGNhbiBtYWtlIHRob3NlIGZpZWxkcyBjbGFpbSBtb3JlIHRo
YW4gaXQgYWN0dWFsbHkgc2VudCwgaW4gd2hpY2gKKwkgKiBjYXNlIEBidWYgbWF5IG5vdCBldmVu
IGhhdmUgdGhlIGZpeGVkIDgtYnl0ZSBoZWFkZXIgYmVsb3cuICBDYXRjaAorCSAqIHRoYXQgaGVy
ZSwgb25jZSwgZm9yIGV2ZXJ5IHRhZyBhbmQgZXZlcnkgcHJvdG9jb2wgdmVyc2lvbiwgaW5zdGVh
ZAorCSAqIG9mIHJlbHlpbmcgb24gZWFjaCBnZXRfcmVwYXJzZV9wb2ludF9idWZmZXIoKSBpbXBs
ZW1lbnRhdGlvbiBhbmQKKwkgKiBlYWNoIHRhZy1zcGVjaWZpYyBwYXJzZXIgdG8gcmVtZW1iZXIg
dG8gY2hlY2sgaXQgaW5kaXZpZHVhbGx5LgorCSAqLworCWlmIChwbGVuIDwgc2l6ZW9mKCpidWYp
KSB7CisJCWNpZnNfZGJnKFZGUywgInNydiByZXR1cm5lZCB0b28tc2hvcnQgcmVwYXJzZSBidWZm
ZXI6ICV1XG4iLCBwbGVuKTsKKwkJcmV0dXJuIHNtYl9FSU8xKHNtYl9laW9fdHJhY2VfcmVwYXJz
ZV90b29fc2hvcnQsIHBsZW4pOworCX0KKwogCWRhdGEtPnJlcGFyc2UuYnVmID0gYnVmOwogCiAJ
LyogU2VlIE1TLUZTQ0MgMi4xLjIgKi8KIAlzd2l0Y2ggKGxlMzJfdG9fY3B1KGJ1Zi0+UmVwYXJz
ZVRhZykpIHsKIAljYXNlIElPX1JFUEFSU0VfVEFHX05GUzoKIAkJcmV0dXJuIHBhcnNlX3JlcGFy
c2VfbmZzKChzdHJ1Y3QgcmVwYXJzZV9uZnNfZGF0YV9idWZmZXIgKilidWYsCi0JCQkJCSAgIGNp
ZnNfc2IsIGRhdGEpOworCQkJCQkgICBwbGVuLCBjaWZzX3NiLCBkYXRhKTsKIAljYXNlIElPX1JF
UEFSU0VfVEFHX1NZTUxJTks6CiAJCXJldHVybiBwYXJzZV9yZXBhcnNlX25hdGl2ZV9zeW1saW5r
KAogCQkJKHN0cnVjdCByZXBhcnNlX3N5bWxpbmtfZGF0YV9idWZmZXIgKilidWYsCkBAIC0xMTE1
LDcgKzExNTUsNyBAQCBpbnQgcGFyc2VfcmVwYXJzZV9wb2ludChzdHJ1Y3QgcmVwYXJzZV9kYXRh
X2J1ZmZlciAqYnVmLAogCWNhc2UgSU9fUkVQQVJTRV9UQUdfTFhfU1lNTElOSzoKIAkJcmV0dXJu
IHBhcnNlX3JlcGFyc2Vfd3NsX3N5bWxpbmsoCiAJCQkoc3RydWN0IHJlcGFyc2Vfd3NsX3N5bWxp
bmtfZGF0YV9idWZmZXIgKilidWYsCi0JCQljaWZzX3NiLCBkYXRhKTsKKwkJCXBsZW4sIGNpZnNf
c2IsIGRhdGEpOwogCWNhc2UgSU9fUkVQQVJTRV9UQUdfQUZfVU5JWDoKIAljYXNlIElPX1JFUEFS
U0VfVEFHX0xYX0ZJRk86CiAJY2FzZSBJT19SRVBBUlNFX1RBR19MWF9DSFI6CkBAIC0xMTM5LDkg
KzExNzksMjcgQEAgc3RydWN0IHJlcGFyc2VfZGF0YV9idWZmZXIgKnNtYjJfZ2V0X3JlcGFyc2Vf
cG9pbnRfYnVmZmVyKGNvbnN0IHN0cnVjdCBrdmVjICpyc3AKIAkJCQkJCQkgIHUzMiAqcGxlbikK
IHsKIAlzdHJ1Y3Qgc21iMl9pb2N0bF9yc3AgKmlvID0gcnNwX2lvdi0+aW92X2Jhc2U7Ci0JKnBs
ZW4gPSBsZTMyX3RvX2NwdShpby0+T3V0cHV0Q291bnQpOwotCXJldHVybiAoc3RydWN0IHJlcGFy
c2VfZGF0YV9idWZmZXIgKikoKHU4ICopaW8gKwotCQkJCQkgICAgICBsZTMyX3RvX2NwdShpby0+
T3V0cHV0T2Zmc2V0KSk7CisJdTMyIG9mZnMgPSBsZTMyX3RvX2NwdShpby0+T3V0cHV0T2Zmc2V0
KTsKKwl1MzIgbGVuID0gbGUzMl90b19jcHUoaW8tPk91dHB1dENvdW50KTsKKworCS8qCisJICog
T3V0cHV0T2Zmc2V0IGFuZCBPdXRwdXRDb3VudCBjb21lIHN0cmFpZ2h0IGZyb20gdGhlIHNlcnZl
ciBhbmQgYXJlCisJICogbm90IHZhbGlkYXRlZCBhbnl3aGVyZSBlbHNlOiBzZWUgdGhlICJPdXRw
dXRPZmZzZXQgYW5kIE91dHB1dExlbmd0aAorCSAqIGFyZSBvcHRpb25hbCIgY29tbWVudCBpbiBz
bWIyX2NoZWNrX21lc3NhZ2UoKSwgd2hpY2ggZGVsaWJlcmF0ZWx5CisJICogc2tpcHMgdGhlIGdl
bmVyaWMgZGF0YS1hcmVhLWxlbmd0aCBjaGVjayBmb3IgU01CMl9JT0NUTCByZXNwb25zZXMuCisJ
ICogQSBtYWxpY2lvdXMgb3IgY29tcHJvbWlzZWQgc2VydmVyIGNhbiBzZXQgdGhlbSB0byBkZXNj
cmliZSBkYXRhIGl0CisJICogbmV2ZXIgYWN0dWFsbHkgc2VudCwgYW5kIHBhcnNlX3JlcGFyc2Vf
cG9pbnQoKSAoYW5kIHRoZSBwZXItdGFnCisJICogcGFyc2VycyBpdCBjYWxscykgd291bGQgdGhl
biByZWFkIHBhc3QgdGhlIGVuZCBvZiByc3BfaW92LiBDbGFtcAorCSAqIGhlcmUsIGV4YWN0bHkg
YXMgY2lmc19nZXRfcmVwYXJzZV9wb2ludF9idWZmZXIoKSBkb2VzIGZvciBTTUIxLgorCSAqLwor
CWlmIChvZmZzID4gcnNwX2lvdi0+aW92X2xlbikgeworCQkqcGxlbiA9IDA7CisJfSBlbHNlIGlm
IChzaXplX2FkZChvZmZzLCBsZW4pID4gcnNwX2lvdi0+aW92X2xlbikgeworCQkqcGxlbiA9IHJz
cF9pb3YtPmlvdl9sZW4gLSBvZmZzOworCX0gZWxzZSB7CisJCSpwbGVuID0gbGVuOworCX0KKwly
ZXR1cm4gKHN0cnVjdCByZXBhcnNlX2RhdGFfYnVmZmVyICopKCh1OCAqKWlvICsgb2Zmcyk7CiB9
CiAKIHN0YXRpYyBib29sIHdzbF90b19mYXR0cihzdHJ1Y3QgY2lmc19vcGVuX2luZm9fZGF0YSAq
ZGF0YSwKZGlmZiAtLWdpdCBhL2ZzL3NtYi9jbGllbnQvdHJhY2UuaCBiL2ZzL3NtYi9jbGllbnQv
dHJhY2UuaAppbmRleCAxODc2MGE4MTk0Li5iYTk5YTFmZmQ2IDEwMDY0NAotLS0gYS9mcy9zbWIv
Y2xpZW50L3RyYWNlLmgKKysrIGIvZnMvc21iL2NsaWVudC90cmFjZS5oCkBAIC0xMDAsNiArMTAw
LDcgQEAKIAlFTShzbWJfZWlvX3RyYWNlX3JlcGFyc2VfbmZzX3Rvb19zaG9ydCwJCSJyZXBhcnNl
X25mc190b29fc2hvcnQiKSBcCiAJRU0oc21iX2Vpb190cmFjZV9yZXBhcnNlX292ZXJsb25nLAkJ
InJlcGFyc2Vfb3ZlcmxvbmciKSBcCiAJRU0oc21iX2Vpb190cmFjZV9yZXBhcnNlX3JkbGVuLAkJ
CSJyZXBhcnNlX3JkbGVuIikgXAorCUVNKHNtYl9laW9fdHJhY2VfcmVwYXJzZV90b29fc2hvcnQs
CQkicmVwYXJzZV90b29fc2hvcnQiKSBcCiAJRU0oc21iX2Vpb190cmFjZV9yZXBhcnNlX3dzbF9u
dWwsCQkicmVwYXJzZV93c2xfbnVsIikgXAogCUVNKHNtYl9laW9fdHJhY2VfcmVwYXJzZV93c2xf
c3ltYnVmLAkJInJlcGFyc2Vfd3NsX3N5bWJ1ZiIpIFwKIAlFTShzbWJfZWlvX3RyYWNlX3JlcGFy
c2Vfd3NsX3ZlciwJCSJyZXBhcnNlX3dzbF92ZXIiKSBcCg==
--000000000000404e290663dad171--
