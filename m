Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894224;
	b=wZTacWrLVipF5Gw4rW0lxSbE9XCqHmFb5wSvKy4PeD5kZ44I93xISisYk/lykeC8pUdn
	 VDzYzOt5x0ZURCUxc07VPhT2HfG4u7GYfvZC2AarYhnM0GzUc9zHPn67/CP7yZ0Y/cD1d
	 8aJwfCuQCu8kEqEARPi2sKpZ9kSNQQUuwIzP19vyQ/Lc39KFMzqrsj2RdVpj8hYPFpvd/
	 tur1aRsWfap49HHW95zVvcIzff7QpM7b3OaOoH8m0ueyJTZkqH6J0CIkLNWX5iFGwD7wx
	 FgyqOgnFJpY1UjT1WQRu73JyVn3Q20w5GvPa04wvEk/N/mehuCBBQBsYgqImppseK4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894224;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=6h2XVly/t+youWY6YmS8hU1OUECratCnmwz0FNBCcTw=;
	b=eeFRYBbb5WIljacYkAT3XTV2jUVoZDAsNR2X8Qb1Huv7VWLiGbxDc4DfhKz4JEK+pq9I
	 BrUdrYiR6Upxc1EqXCxxAV94rB+IdzDpar8klUqxJEwstpefRoULf7qhedo2EWkLJTlFv
	 jt2oIh9+7q/MRZ7IsrsBIb9Gu1/q4uRYwq28WTTKdExZjOEYIZdJVCtfq3WOUwoAtt4iI
	 bbtWTpbhwUX2JamXPF52syJP66YVoiCBPCozPbJNQE3UmsAxTuLEH19UNaTe7REXT1orD
	 rbGhf3ArlIH1YuItEYcv1N6L+zxSBcEk85DcXubjZTpYYabTjsXnmIUkfa0kKWTO8bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=K13WGzZl;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=YLxbpicJ;
	arc=none smtp.remote-ip=23.251.234.5
Received: from e234-5.smtp-out.ap-northeast-1.amazonses.com (e234-5.smtp-out.ap-northeast-1.amazonses.com [23.251.234.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1872B606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 09:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1872B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=K13WGzZl;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=YLxbpicJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796894223;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=6h2XVly/t+youWY6YmS8hU1OUECratCnmwz0FNBCcTw=;
	b=K13WGzZloSQoq56compvaVSs1z9LydTKedP+X345t4ixUHwvvzg9jcp3CZJtJU4L
	FM8gpyl+ta4PVL/re8ZNYSrwGo4/6Elhs6Z9YVR47Gp+raWSm0g/XY/9oDqL9axfRah
	yfB6rOSX0rAaTkAQECeS1sTGEfQTdP9qRN1ha+IueJtR7D7iPOeJlOwdwlnqsZfXekX
	dTVxZwqHrIYgFCQSffsq7flsJ/sG8eGTSQsmgw9UGagCAfMHZnwduYzSxpVvNHzinne
	8ctzDF5GYki3qEIhAE+8n7dSuR8KQSsFioXiopUXcX0luFvS1+jMLnfeFH2/2smqDGP
	cPKB292HJQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796894223;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6h2XVly/t+youWY6YmS8hU1OUECratCnmwz0FNBCcTw=;
	b=YLxbpicJstHxqNT0jdH6tW2kJ6CSXELgpPz59qL9SkKNdhEXH1Ik27Tc/VZcF3lK
	T3Wg7/iF0/TZct8O7V1dEgV6NNmoOMUY/v6nPchzFq2oF8AHG6rFkSodip5KUOqIDpW
	oDaap/u5N5CUmZtIBo/c4Uos1iZbf01P82wcDHcw=
From: Customer Care <care@chinamailservice.com>
To: linux-cifs@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8B?=
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f3dea02-568fcc3c-ccd7-4dcd-8e50-6e931be1ca4e-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:17:02 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.5

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8C=E2=80=8C
