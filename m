Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346454;
	b=0IS8R6liUl2OAMDL2h366v33vhWFGBozbKGRmN2uAaNJIAngheWpsjrpywXwelpppH4N
	 mmYx/ArSmVPoUGrv7bp+cfkpLTIjZKDflvn5Jsdy83wuU8AcNnSNjhe4Az02V02mOdBhl
	 tmVeraTkRu8cY65PBKHCrVO2jX55PM+8JeP8EPs/l1t0JHeATV1/FhPMLaeLCjJIu+jsj
	 KhddpboCJDGTHDurVTBFLRHidtIhEJxhUysdTiMYF+E8z6VlzkHTxnCC7VfFGisenm7w4
	 iyroBTbFogc263Yc3hWZ4JM6LRz6DJP/F7CPSLz2vU64IduV5oXy446TDU9YvmQ7zKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=/B1mlNiRjTyQ3ihVr4KNhwwmuqouDpTw/z0efueLL8A=;
	b=tesrlQtZVtrLbDtAIXF/7GERx1UtsatxP1twFZRwC/zxMw+I7nps5ir9HuvLX7a5T7Oh
	 PSrjtyaQNk/3zqE4WPH1lgPk//PvL1gYgefhndQ3ju3Y6xYYz36rwXdt53hprPpZemzr2
	 6H/w6kKa82mawVZC2JU3E5kQgL6d85E59IfvMSo4GnjuuAe22JHQwh/aRXhUnR83lbG+r
	 SYEvOqnjsMvcbps4eq/HxE2CJ5cphWYBBYMixRRP7obmhG1AJdCiwCVqRm91eSbmNmZmN
	 a9ch6IUG3t0LVPWJE5/k9BA7ldIb65PYkORimTzzIO6biR15pKFp+bItrB5knE347rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bw0lHQxQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF511606A33C
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 14:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF511606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bw0lHQxQ
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94c649bfee7so67823385a.0
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 06:54:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797346452; cv=none;
        d=google.com; s=arc-20260327;
        b=jcTBXKI5M3ekDCppB/yl3Tee1vkEQye3SFTaDsnh3+Hf84/UNgyv7+Kwj7oLENc7Qt
         jyXaaA1CjExucVRVbHIeeFSeopsKBo62zBl/zbfLNKUbH0D6jPE7eFuFMQWii/UqTLDH
         oCvwFg9X3HF6GFoljErj2EVfaRtVR1KEQ1Rr7MBaFi6lCdtboKsXk5d1DuKKnOlkg/JT
         P1FC/ndQiiNZM33g23Lw14ol+/InvSy+AaY94pf68hRz5z0loeW2LmlHHmM2vfgbtIL+
         bTMiXxSTT3PsIm6PvyemYLtYgx1iEmgHJtbL8zJ/OV2H6gsR/rQ2uC9uftYAwtlEhL6W
         g+hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/B1mlNiRjTyQ3ihVr4KNhwwmuqouDpTw/z0efueLL8A=;
        fh=ldsrtLflOUIOleFCXeCRcwXqm8n3MfKND+iFoiyqW14=;
        b=hZGFq1y3z8CM3e2EBJ8PQ3UpVnTcIubAE/PAidIEssiMMcXY8G+oOdpJfqli6xLtsJ
         oLo+tQ2toZ3f43zhAafOvWnJArU+2ndS1UieA360eUitefubH2AMk24+VlpXatDAWCtp
         /JG2XlPOUBIA4FfNNkL9bV1GBBucfL6OVYserEcLKn+Ppu+Rx333G9HER8kRPuXFWAUn
         CVB5y+QlQnCxXayGTiPh1frfRZ939+S4tR0MBgPy/87Ry0roZuz1/qfIQtBgYjLxuQsM
         sRajSiaETmCzJ6c82mw4G2+pVZopgrpyhxuWHeghMv0OKpw/2C5UkLuflLXTwkGCCbfW
         SaNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797346452; x=1797951252; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/B1mlNiRjTyQ3ihVr4KNhwwmuqouDpTw/z0efueLL8A=;
        b=Bw0lHQxQOvyDFEzcMTYPGvNgcFiuSfYtPfXCt/ODFiWxBkSBII15Uhb3daGQvYr+xB
         w0LGYKYZFG2vfKk11bTo9nXsw46fNRoauaQfIVd+HdtdKCIk6RLQJhDiEdmqd5hWPuwk
         +Ct8JWN77uB92hDTbUFftad/Hpq4K2grzaLRr0POBvV77KDdCKUMV3ogNuHr9C8BS01G
         nwrqJqgVVA3io9shL29YvshV9issvxPjARESp92/7/sUic/4Jhx1uWdV/USPvZJ4XJ9p
         npn3ot63Ic84BS265TGwcn2Ujbl5hV3KsCOu5dLj0pKleJQSdlcepSjuA7xrznBHHdLC
         rc5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346452; x=1797951252;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/B1mlNiRjTyQ3ihVr4KNhwwmuqouDpTw/z0efueLL8A=;
        b=IUJHm9fj4a8VlZx5Y+ghnLG/r5UpeN+aKqoHVJMiDxZ4k5ksDZpRT+GD5yBsjhbUlf
         sMf/naE/kkM/4ImpACZ+U5m9WHwmjtE0umzNPg3I7unn6DqKyrv79R8QBKjSN2++iWZf
         IxpNTAFHgPtjrJCQ/2UCkwxhTvIY8PNkLd/XZ0QdWrNcIGI+n6rCIz6EqS+6qlxHHjnw
         ZlWMnxuWF4h91cfM/lIj9edoFd5JtcEw6oEIU+1YGgJDNwtFdGxX2kyXhCRUfkA2/fX0
         0U1eYhJSqIjEvfik2sIOjlQSGAeN4Bjon7nzDLUPb73ZpLh1Yd3xuNfZtFd7FApX6PPo
         pXBQ==
X-Gm-Message-State: AB4q+uEk9kSa3PKVKSjHyMsIRrEQh1Kr/d+VS2vI9WUKEonZEabRMzMe
	73OO5I28a2WUWfAguukEWV57fDRWRtdBKNlzS6X6mJROdxyliSWLYn6e1Wj+Qcw3kVmH1Q8GDzZ
	IdEoYSu6/CTG358BtBCsVqi7EFUYOZHDree96
X-Gm-Gg: AZFdTZc1GHw/gj8snLUqKy87F1kR2Ebds7W5QzpGeVbMAHPw3YP9gxAEnNwDV/KiBUd
	iWkXC11JkS7fM8xGTbAS5IfGycr24xdW/NdWknJ/Wgi/5kV7YKRx5rZcDvSXjYhpMZ3AbnkpjHL
	bYHSDE3IFC/tJKLIQCZA/yWEb0RDw9jhoGFeO+0ZXDk3G1lQ+CbTKJ8Go/gDgkLvvyAjUYpK9Kq
	poraHxjxclyT89M7/3jEGzqQLbxUBQmiYbALwaCfutHz4t9KF9lerJ6z3D150jCBYB5j5urgCnD
	2vbqvwHqoTHbDNpcueJI1g0PFVyojgB5KEz+BAf1mIgAwqfSX8EFi+hqo+duhb8v3Bx/q/olLa7
	YoEbFHdzDt02L7MO7yGgPBq9XklyoOVQwbEKSvF5zny/TBZmohG0NR1OUoHimOCtqf2wcfFq3so
	5RUtNkiU/iF/hNvQZRTGRjNxyh6G9eETnNTY32zVyRDMPt4zzI7NJd8uU=
X-Received: by 2002:a05:620a:199e:b0:949:78dc:f90c with SMTP id
 af79cd13be357-94b0027f8c5mr1903931685a.60.1797346451615; Tue, 15 Dec 2026
 06:54:11 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Guido Torresani <guidotorresani@gmail.com>
Date: Tue, 15 Dec 2026 15:53:45 +0100
X-Gm-Features: Aa3M54rhrxMCECdvT6UOvj4RuQPKFg5jqdWnLPdEt0mPLNuODOctMhmj3lx8p70
Message-ID: <CAMGM_r5qOOpcLemZwNqeeGaHAsSdDeTx+mr7EM69ACifnRaDJQ@mail.gmail.com>
Subject: [BUG] smb: client: lseek(SEEK_END) returns ESTALE on Dropbox files
 shared from Windows (reparse tag 0 treated as symlink)
To: linux-cifs@vger.kernel.org
Cc: pc@manguebit.org, linkinjeon@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

Files inside a Dropbox folder on a Windows PC, shared over SMB and
mounted with cifs, cannot be opened by many applications. lseek(fd, 0,
SEEK_END) fails with ESTALE every time. Files on the same share
outside the Dropbox folder work fine.

Environment
- Client: Fedora, kernels 7.3.8-300.fc45.x86_64 and
7.3.3-200.fc44.x86_64 (same result on both)
- Server: Windows PC running the Dropbox desktop client
- Mount: vers=3.0, cache=strict, soft, actimeo=1

Steps to reproduce
1. On Windows, share a drive that contains a Dropbox folder.
2. Mount it on Linux with mount -t cifs.
3. Run:

   python3 -c 'import os,sys; fd=os.open(sys.argv[1],os.O_RDONLY);
print(os.lseek(fd,0,2))' /mnt/Dropbox/file.pdf

Actual result: OSError: [Errno 116] Stale file handle
Expected result: the file size

What I observed
- open() succeeds, and reading the start of the file with head works.
The failure comes from lseek(SEEK_END).
- All 15 PDF files tested in one Dropbox folder fail. A PDF outside
Dropbox on the same share passed 6 out of 6 attempts.
- It fails with each of these options: serverino, noserverino,
vers=2.1, vers=3.1.1, cache=none, nohandlecache, actimeo=0, nolease,
reparse=wsl.
- smbclient downloads the same file completely.
- Okular (poppler) reports "Document stream is empty" and cannot open the PDF.

Possible cause (from reading the v7.3 source, not confirmed with a trace)
- cifs_llseek() forces a revalidation through
cifs_revalidate_file_attr() and cifs_get_file_info().
- cifs_get_file_info() does not query the reparse tag ("TODO: add
support to query reparse tag"), so data.reparse.tag stays 0.
- If the server reports the reparse point attribute,
cifs_open_info_to_fattr() calls cifs_reparse_point_to_fattr(), where
"case 0: /* SMB1 symlink */" sets S_IFLNK.
- cifs_fattr_to_inode() then sees a different file type from the
existing regular inode and returns -ESTALE.

The same code is still in master as of 15 December 2026. I assume the
Dropbox files carry a cloud files reparse tag
(IO_REPARSE_TAG_CLOUD_*), but I have not checked the tag directly.

The source analysis was done with the help of an AI assistant
(Claude). The test results come from my own machine. I can run further
tests or try a patch if that helps.

Best regards,
Guido
