Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796863091;
	b=ou/xnRYoscPPlQhooMoqfvBrcTHcYPXEqePOk2dGOrc7umrMujN6efdxP2SYCVPVULfK
	 vrahDI8wN/MejVOQNNhLCJ/eOJRRV4It4qKnhw+macVgujEkuQqiGatzWo2xnKhXNxINI
	 GGLSu9iOJhJLIWJ7RF6Dd7J5FSW/ikwJ7g/HnYc/r7EG45nBNXG/fCb+/E3Mc1cz4LdnF
	 ooQsaAXLp8ZZp4audrDCujjuz+mSBpYjKVb29oLe6nM4zvcEaAsiXhvsouaipkBcLPETA
	 L+EXf8W8VnUlZjffuej9uCtGXvSXzoDBI+i21LldtNn57OWOX2PltcdFBjqOvpUc1Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796863091;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=mVdDDQk3SMhJ9SC7bYoEiPD9DxDAQLBOemFOA2O2H90=;
	b=bvRtcj+XIUmNBsJK1uKtZQ7HTu78xmAsQwmCdVNuCAK7x5brk/Zh2zLuwi/k82BcJlja
	 LNBIm6u62AaSjjJ0MnABaVEPlFeDEAD4CAmwK6G53w+nd/bILTX5iM/Xk7uNU+7KT7gq8
	 Bpg+KH2pF9pp4BgpqN6T7f5/3GzZCOtCCyPoAF3Cz4y93TwVGPp8Qcf3NvNy+WpAUbUkV
	 C8WOm/TYK6ZAnTJuDbYism5/xhfaJJt7ntFLfCOGGvbQpW76W22+Sgc88BM5GSWKXmOJg
	 ux9uIud1KvtNM3M/7GdIVnENoq36+Q/Yb9fjOGOkAt4rLe/X4PPFU8fBcnaU+NVpbcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=qspArwgc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.30
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazolkn19011030.outbound.protection.outlook.com [52.103.14.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4D4606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 00:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB4D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=qspArwgc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=irW5gvr/9g+nLKf+DYLHxK/YVfH3dXKF3EWYnoSkyLm/FxNIq3z4vG7iRtrqTTf1YtzXcDVkZMJCHuo8YoX7NIDB03oYOHAielZvluAEratNxoR4EOGrE3dj37lZcfDn8UTNm/RA7SxrBTg9Mk7c14MzqwLaKmFEq8TcKrVY7HHr+Vpm42n5+MdrVtuHSM+lb2GJyqpd+R4luSUt8smGd/Z5riCrvoEHgZvEaj9LLQyAoF2sJTNdoSj6VET9m2soM9LRiF/VtGpB+jAhtJjsr+BOPwFaF7ocksQ6LgapdpjQEhrhecW8dEwjq0hGJ3XpbMoKM0FFQKdn2IGtsk2BBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=mVdDDQk3SMhJ9SC7bYoEiPD9DxDAQLBOemFOA2O2H90=;
 b=fl5/iCeTrf87L+IGS+epZBf1m6gqIExX2/1PoyqhL77C+ze6oNZujSemebIqceDpDEumy95lwTJTJBbHclMItRjXZUywZewpSQj/BktRyeNkwEwzP7H9Q2Vy0DUsbg5cSxJEn0SnudRx+vtE5NAaQvq+Lpl27bqUPKhZq5yZUcEODGEunt3fmvqYwUwpeO05UBD/klYwe0md8ueEmpnsWNlK+kJOtxhTE6+IiU5d31oDmOR4fYjTVIgt2WtyUVMzpqHr2NZ+FeGzWg7G+P/nkmn20O0QeBAgi6hTAaYfK/+6E9n0d6S7o6NoDWYnNryTbTKHZCpei5D81/eMxHfn3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mVdDDQk3SMhJ9SC7bYoEiPD9DxDAQLBOemFOA2O2H90=;
 b=qspArwgcuS3CqXNdKKo+D3KmZHaBtx2mKYgsKQAXkiwK9FVdo1u2vgegoqUWS5QQGuyuTnexFfhJ/RRQznQskTQR7umrPJFffgI7m32kfs1AqOnJkzQNWvnFuu/ERgjMwOpMoE/rUbnDQmAzCQFHD/ANRyj2r4CkIi3LwMzWmBXOJTxSsuI3SdZJe+U6tou89M6xDrQgrXFTKKt7n5f+zDGQAvdS0fO8bZisRp0ds9Eqlk2QId009d2s07iYYRLahAQynMMWbV7bp52N54PqzI/2dX1ImPY/z+SxwsDf0J/iBO6wUjHjh/etVRo5WpXvEnuoINO2oQZJSpcDJWMdxQ==
Received: from DM6PR05MB7198.namprd05.prod.outlook.com (2603:10b6:5:20d::15)
 by DS4PR05MB671775.namprd05.prod.outlook.com (2603:10b6:8:50c::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 00:38:09 +0000
Received: from DM6PR05MB7198.namprd05.prod.outlook.com
 ([fe80::9621:cdc8:e068:4bf2]) by DM6PR05MB7198.namprd05.prod.outlook.com
 ([fe80::9621:cdc8:e068:4bf2%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 00:38:09 +0000
From: "DigitalMedic ." <msuguy71@hotmail.com>
To: "linux-cifs@vger.kernel.org" <linux-cifs@vger.kernel.org>
CC: "sfrench@samba.org" <sfrench@samba.org>
Subject: cifs: hard mount: SIGKILL on a CHANGE_NOTIFY waiter starts a busy
 loop in __SMB2_close() when the server is gone
Thread-Topic: cifs: hard mount: SIGKILL on a CHANGE_NOTIFY waiter starts a
 busy loop in __SMB2_close() when the server is gone
Thread-Index: AQHdiD6DQwThiyVUvEC8z4mtOA7acw==
Date: Thu, 10 Dec 2026 00:38:08 +0000
Message-ID:
 <DM6PR05MB71984F93B148C1C491EC89AFC9542@DM6PR05MB7198.namprd05.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR05MB7198:EE_|DS4PR05MB671775:EE_
x-ms-office365-filtering-correlation-id: e5dd482e-ab79-45ee-f4fa-08df5655dd04
x-ms-exchange-slblob-mailprops:
 F3kBGFPBgzYMDyXLQkgUaCYjF6hsLC12fLkAeSihbMe34GMZdn6pCPR2vO1zQoYEGl0Pvknu7ITRh908a+oZ8GDvtHtLbZ0VuvaYTUWGgyucWEc3KWO0gGK9iWk2xxTO3KdHt59dmp/sg5TPWTQQ1y5nKUHIbxbarNsO69OpupW3oXtEC5YHhsW+o2ib1Rfua+Y1W0bIIpYCejzzJv645cGtqERMAVCXfmJDSj1aew4B7RMypmbf/Pqxsw5yAymYBQVxldZKSVpJRDXrswPlA2+ZArU6oUmez+cIP//oQxmgXZUFwx4r5kJzbyRxW+PrFgkoi2YWRQk3W9KwBf406j4GL1bE1rsGTDO22IiSx0Td7xrRPU2G05t7fldzunoL/X09t/TlvHhHeGtZH+2cPYIzGVZ1l73ic9SX94L3Sl7lSCyWZQclqNLhPZQu7A6PIiLdAPEd8lFUXzw7Yjg5YzUmxVOgkLIj9kDNH+jUa9wfQ845kaQr0nah0D9xTnyDpywKckQLPjbQtQ3Ebt0G9/sxPLHF08Y2RVO3+rFzNDDqLoDaXpjJLINr6g26/77iM9kKrB/BMzl/8+hvgSaAVcjfez3+/wirxUQsbMnWUsELotPyXy3r9JmZB95vT7dRTpMsmklurcNOjXETekni9sFz7s0YQsEqOaKIlnZAsqBHnl3hXZht0k8FZGzr5Ezbw0XHBWA15R27lGkN1RBTsgdLSarGhm6RsBETWEoVDZa4YdsMuVX+/E3BqziyGJg1oCfH1d76EsRrNQlSnBuvliy2bvdFF5c7
x-microsoft-antispam:
 BCL:0;ARA:14566002|24021099003|55001999006|25010399006|51005399006|8062599012|8060799015|37011999003|19110799012|31061999003|41001999006|15030799006|15080799012|40105399003|440099028|3412199025|26104999009|102099032;
x-microsoft-antispam-message-info:
 =?utf-8?B?WS9xNU43NjFrN3hTM0pZV2tXOWZuek1OaGVLZTlmK1dZVVZwdjNneHRQOHA1?=
 =?utf-8?B?MzM5U085RXhQcUhWUTlRZXFabiswZUEyeG1yWjFGaXJaR2NjSjFUOXJIMFlp?=
 =?utf-8?B?ZEJuRjA0QTVPYm5VTTd4RTYxb0FPQlFEQ3VweVB2dWFUaFg5aFZvNEZiUlpM?=
 =?utf-8?B?Qld3Q2QvU0ZuTWVKR1VaRG9hc2pUeDZWZlZUQklzc1ZXS3Y2NG5tZTk3Y0Vr?=
 =?utf-8?B?ZGFjMzJZMmpxZllpeHFLK2NUNGh2L3YxN1psaXBKbXpWa3k0WHpqWnVlWkl2?=
 =?utf-8?B?L3AwWkVHdW5CQ2FGNXJnTmZnTFdJVFVzN0FxUG92ejFpTlVab2ozUFhKbTNk?=
 =?utf-8?B?a3A1VW5pRU5oQWR3WHFzQjVsZEFMYUhtNTFGRWNVaVc5Mjc5MHF4QVpUajJC?=
 =?utf-8?B?WFJEK1pEK0MyWlB4V3ZiUVpWbGhuYW96aDVXSU14VXE3aytReG9IaHVoUUNT?=
 =?utf-8?B?MW1rbmdrTFpPNEQ3TkZneWl3dUpvRnN3SlM2UjVaQjduZHBZejBXS2FMNytm?=
 =?utf-8?B?Qng2dXJyNnI3bmMxTk5hekl2SDhLMGdLcEhzL3hodVAyR09HaGVjWTVrOWhO?=
 =?utf-8?B?aGh1bW9ZRG96bXd4ZG1wTHRYbjVMT2J2WkRTOEVyaEpXOGFqRWZNSWFoYkdx?=
 =?utf-8?B?VzcwRXZ3ZUVaekRzd21qcmFEZmxHQ3BIM2tWamszZUpGVE9qeVZxVkZMSkJL?=
 =?utf-8?B?ODViM1pEUHZVVlZhM0JSTE5IeEIrM3ZkdmRDTk15R3V3TCtsS3l0WHV6Q04y?=
 =?utf-8?B?SmNnT0kvTkN0Q1Q4MTdwci96U2JETnJXeGt3cnUwVXg1YVZFekJiRWdKeUNi?=
 =?utf-8?B?RXhXRzAwUXhtR2NMUGI1dlRNZmdEUUpHMFhQN1ZpYU5MY09MclNZYVUvemJC?=
 =?utf-8?B?cXRmT21pa2diSjVDNkhmeElvaTJ3elA5RFhIcjBlVGRNaFlFVFM4OTJncUto?=
 =?utf-8?B?RHhOaWdXWEtaNHAwbW9VWFVaendXd3pzZUxUTVBBaFI2Nml6RVZNQ3NucllB?=
 =?utf-8?B?ajZnZnZleEl1SHIvZ2xUYUNHczA1Y09SRVFZbHJvVi9mWWFSdGVpMGVidDRU?=
 =?utf-8?B?MFNCUEs0SlcxNGJhRU1yRUdTWXAvU1Z6VHM3UFBTVXlhSzJmOGVtMG5Kd1k4?=
 =?utf-8?B?cUJnNUNySlB5REVpRWNmY2E0WUhYbXhraW5MSlRnNzRjWmxFZHFZdFZGeERz?=
 =?utf-8?B?Q2tkNGZwRVhyNHVxN3JObzNvdGlYWDBYR0FBNDNyVENwS2FrVGVtUlBkNzU3?=
 =?utf-8?B?QlE5dGt6MGlqc1VjNjNTODY5cGwya0NtNUxBbk1KLzdMMEtiL013elZaMlVQ?=
 =?utf-8?B?YVZxTTlPcnNMYXBnemlXNXl6ekE0ZGlrelFtTXNiV2RuYkI3VVhVNzY3V3o2?=
 =?utf-8?B?NmxlZzB4TXdHQk05dmp1OFBlZFZhdzhKZmgyOXNRWW1GamRqQ0grbXNYUVY0?=
 =?utf-8?Q?3L3SBNKF?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RTlDU0pBN09mMDJKTHNjZnFJWi8xTVlkaEh5VjdrNkNtcDM2MWU2YmFTaE0w?=
 =?utf-8?B?Q21CVEpZR0RPeGRQSW4veHFlUjI4WWhJeWYwdERlb2RSWHhWdFpHNXFCckVF?=
 =?utf-8?B?ZXhIU2FHTDRmVzVaVENST05RU2xnMzBvMTN1cEw1RWxQUTVaYmUxb2kxWHFv?=
 =?utf-8?B?YjFwODNGRmQwOU5vZDQxTENVaTBTWmd3ZGhCWlZoU3h2cW5TbGVSU0lxR00x?=
 =?utf-8?B?Tmhic3diRGJKeCtUeCtHa3F5RVZqZ3hwdmM2aUk2bFUwK1J5d0lhM2VmWWJu?=
 =?utf-8?B?QTRmTW01WFVpNW1tRzdMQklMU2pmcmFBQlpyUDdKTkdtYzNFTVhXcDhPT2Jz?=
 =?utf-8?B?VmxteEd1N3NrbHVwNWs4REFwNEc3L0lRSitSSUhGNmJxWDhKbm5hK0s3TFpX?=
 =?utf-8?B?WjFSL0dkek9QRmlhMzczOFV5WU9mQWQyTlFzWXNEY2lLb1kvQ2NWbHJDMmZa?=
 =?utf-8?B?Nm1Fb2NvcSsyR3MxQVpZNnIwcXhSVDVkY2tibVlwVklxL05jMFZRNjRzRnhs?=
 =?utf-8?B?MFFxdlRhVElnam8wckliaUx4WWhsN2dMQWtrS3l0RGJLcFZmakEwbnBSWDRx?=
 =?utf-8?B?SkY0ZEZtOXEyNERPY3F1Ym5pdVJRYmI1QVl1UnQwbTVMODB5aWhCR1RtemV5?=
 =?utf-8?B?SmRFaW1TYXBLZkZrUldiaW5uVGlLU3IzT3NvdDF4WnYyOVdZbG40ODJsWGx3?=
 =?utf-8?B?bzZQWmZNZi9XT1RxTjhLTnUzSnJNczl2Yk4xM2RGMkRNbmorOXEvT3M4a0tT?=
 =?utf-8?B?UlcwMThNbklBNWZiOTA4VU1rVnYra21qZW5EWnp1MTh2SFg3UkV0T21pU0tQ?=
 =?utf-8?B?M21WbVNwWDl5NXdhWm1Pd3R4MCtsR0V2MFA2YS9iVW5ZSFZsNjNpQVBETjhF?=
 =?utf-8?B?eG1KMjNoSlljSWhQcy9iSWkzaDkxZ3hoQzFKZFd1WVZKaWlqOENrOFNIUjBl?=
 =?utf-8?B?MExtWW9WMG1tQnFYWkRZcDFaSU1GZzNRWGdaL0RCN3hvcGR4UjBtQUNGMVI4?=
 =?utf-8?B?dFdwQnNBaCsyazdsT1RwK0txclo5WWhwT0ZUSElOdml0cFhGaTRXZkdHc2x6?=
 =?utf-8?B?Sk5EQk9jQ3BsVmc5V3ovWDRhUVk5QzFhdTlNR3l2NlJ5eGJadUlCTDFSNWNU?=
 =?utf-8?B?dGV6YW1pekNYSCszaks4bEU1eVFlMW1rdnhNTmxYUWtJQnhIQWRUeW1HbG11?=
 =?utf-8?B?MFJnZ0tLaXBRcGd6ZWtzc0VRQ0hJc3VVbk5meEpSZktRT0VQRGJIL3JuTy8z?=
 =?utf-8?B?cFpVV2gxcVMzQXZ3NStRb1NFM0VLbHBUcTN4cFdNZEVvNEhBL1RRZjlCbXJl?=
 =?utf-8?B?cVI0d3dVcWh2dDNLbVpTbzVpS2tzY0xvVlNIQ1FtNnh3YzR0SkhqRkJRN3Nq?=
 =?utf-8?B?QjZYbEpLN1h6Rng3RGFxNmFmVkpjaG9oSHZaSGNvbkd3NU5NZjdMNnhYSzg0?=
 =?utf-8?B?blFUYTlwL0xaK3hRZHYrNTNoY2c3QjdIWWU0NlFUK1VaN1lZMUtQVG43aDZw?=
 =?utf-8?B?Y3NhdVRCUExNVTRJQ241WktEc0RoUG5FaEJOV3RZQTVOeDdkZDdRM3dtLytH?=
 =?utf-8?B?Wm83Rjd4aWhMVllpSnNrZnU4aWRzWitnMkh0ZUt2aHV0amtoa0xJcW15YTh1?=
 =?utf-8?B?Tll4b0hsMEdrLzBaY3FUajQ2ek4ydm5FbzdQMENTQ1RMMTB5Ym96M1JRNFpR?=
 =?utf-8?B?TTYrV0FGSEVEWXRCQ0hBOHhuODA5eUd1OTc1bjAwQW1EUUZlNzhJVUdrdDJ2?=
 =?utf-8?B?MUR0WmYwSGFkOW5ZM3RDdUh3ZFQzZUxOaXpTakpCWnFOUmpMbXZ4a2JwVXVK?=
 =?utf-8?Q?e8jDeLq54M5Jk7KURau7BmVEh7rHYJpkpmKOA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9343-9-msonline-outlook-c6799.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR05MB7198.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: e5dd482e-ab79-45ee-f4fa-08df5655dd04
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 00:38:08.9475
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR05MB671775

SGVsbG8sCgpJIHdhbnQgdG8gc3RhdGUgdXAgZnJvbnQgdGhhdCBBSSBoZWxwZWQgbWUgd2l0aCB0
aGlzIHBvdGVudGlhbCBidWcuIEkgYW0gYSBuZXcgcHJvZ3JhbW1lciBzbyBJIGRvIG5vdCBoYXZl
IGEgbG90IG9mIGV4cGVyaWVuY2UgeWV0LgoKT24gYSAiaGFyZCIgU01CIDMuMS4xIG1vdW50LCBr
aWxsaW5nIGEgcHJvY2VzcyB0aGF0IHdhaXRzIGluIENJRlNfSU9DX05PVElGWSB3aGlsZSB0aGUg
c2VydmVyIGlzIHBvd2VyZWQgb2ZmIGRvZXMgbm90IGtpbGwgaXQuIEl0IGdvZXMgaW50byBhIGxv
b3AgaW4gdGhlIGtlcm5lbCwgdXNpbmcgYSBmdWxsIENQVSwgd2l0aCBTSUdLSUxMIHBlbmRpbmcs
IGFuZCBvbmx5IGV4aXRzIHdoZW4gdGhlIHNlcnZlciBpcyBiYWNrLgoKS2VybmVsOiA3LjMuNCtk
ZWIxMy1hbWQ2NCAoRGViaWFuIDcuMy40LTF+YnBvMTMrMSksIG5vdCB0YWludGVkCk1vdW50IG9w
dGlvbnM6CuKAguKAguKAguKAglJ3LG5vc3VpZCxub2Rldixub2V4ZWMsdmVycz0zLjEuMSxjYWNo
ZT1zdHJpY3QsaGFyZCxub3VuaXgsc2VydmVyaW5vLG1hcHBvc2l4LG5vaGFuZGxlY2FjaGUsZWNo
b19pbnRlcnZhbD0xMCxub3NoYXJlc29jayxhY3RpbWVvPTEsY2xvc2V0aW1lbz0xClNlcnZlcjog
U2FtYmEgKE9wZW5NZWRpYVZhdWx0KQoKVG8gcmVwcm9kdWNlIChwcm9ncmFtIGF0IHRoZSBlbmQp
OgoKICAgICAgICBtb3VudCBhIHNoYXJlIHdpdGggLW8gaGFyZAogICAgICAgIC4vbm90aWZ5IC9t
bnQvcG9pbnQKICAgICAgICBwb3dlciBvZmYgdGhlIHNlcnZlciBhbmQgd2FpdCAoSSB3YWl0ZWQg
MyBtaW51dGVzKQogICAgICAgIGtpbGwgLTkgdGhlIHByb2dyYW0KClJlc3VsdHMsIHdpdGggYSBz
ZWNvbmQgY29weSBydW5uaW5nIG9uIGEgInNvZnQiIG1vdW50IG9mIHRoZSBzYW1lIHNlcnZlcjoK
4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC
4oCC4oCC4oCC4oCC4oCCIGhhcmQgbW91bnQg4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC
4oCC4oCC4oCC4oCC4oCCIOKAgnNvZnQgbW91bnQKc2VydmVyIG9uIOKAguKAguKAguKAguKAguKA
guKAguKAguKAguKAguKAguKAguKAguKAguKAguKAgiBzdGF0ZSBELCAwIHMgQ1BVIOKAguKAguKA
guKAguKAguKAguKAguKAguKAguKAguKAguKAguKAgiBzdGF0ZSBELCAwIHMgQ1BVCjEsIDIsIDMg
bWluIGFmdGVyIHBvd2VyIG9mZiDigILigILigIJzdGF0ZSBTLCAwIHMgQ1BVIOKAguKAguKAguKA
guKAguKAguKAguKAgiAgIOKAguKAguKAgiDigIJoYWQgZXhpdGVkOiBpb2N0bCByZXR1cm5lZAri
gILigILigILigILigILigILigILigILigILigILigILigILigILigILigILigILigILigILigILi
gILigILigILigILigILigILigILigILigILigILigILigILigILigILigILigILigILigILigILi
gILigILigILigILigILigILigILigIIgIOKAguKAguKAguKAgiBFQUdBSU4KMTUgcyBhZnRlciBr
aWxsIC05IOKAguKAguKAguKAguKAguKAguKAguKAguKAguKAguKAguKAgnN0YXRlIFIsIDE1LjAg
cyBDUFUs4oCC4oCC4oCCICAgICAgIOKAguKAguKAguKAgiAgLQrigILigILigILigILigILigILi
gILigILigILigILigILigILigILigILigILigILigILigILigILigILigILigILigILigIIgIFNo
ZFBuZCAwMDAwMDAwMDAwMDAwMTAwCjYwIHMgYWZ0ZXIga2lsbCAtOSBz4oCC4oCC4oCC4oCC4oCC
4oCC4oCC4oCC4oCC4oCC4oCCdGF0ZSBSLCA2MC4wIHMgQ1BV4oCC4oCC4oCC4oCC4oCC4oCC4oCC
4oCC4oCC4oCC4oCC4oCCIC0Kc2VydmVyIHBvd2VyZWQgb24gYWdhaW4g4oCC4oCC4oCC4oCCZXhp
dGVk4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCC4oCCICAgICAgICAgICAgICAgICAg
ICAgIC0KCldoZW4gdGhlIHNlcnZlciByZXR1cm5lZCB0aGUga2VybmVsIGxvZ2dlZDoK4oCC4oCC
4oCC4oCCQ0lGUzogVkZTOiBcU0VSVkVSIGhhcyBub3QgcmVzcG9uZGVkIGluIDMwIHNlY29uZHMu
IFJlY29ubmVjdGluZy4uLgrigILigILigILigIJDSUZTOiBWRlM6IFxTRVJWRVJcU0hBUkUgQ2xv
c2UgaW50ZXJydXB0ZWQgY2xvc2UK4oCC4oCC4oCC4oCCQ0lGUzogVkZTOiBcU0VSVkVSXFNIQVJF
IENsb3NlIGNhbmNlbGxlZCBtaWQgZmFpbGVkIHJjOi05CgpJIGZpcnN0IGhpdCB0aGlzIGJ5IGFj
Y2lkZW50IHdpdGggYW5vdGhlciBwcm9ncmFtIG1ha2luZyB0aGUgc2FtZSBpb2N0bCAoQ0lGU19J
T0NfTk9USUZZX0lORk8pLiBUaGVyZSBpdCByYW4gZm9yIG92ZXIgMTIgbWludXRlcyBvZiBzeXN0
ZW0gdGltZSwgYW5kICJ1bW91bnQgLWYiIHJldHVybmVkICJ0YXJnZXQgaXMgYnVzeSIgYW5kIGRp
ZCBub3QgZW5kIGl0LgoKQmFja3RyYWNlcyBvZiB0aGUgc3Bpbm5pbmcgdGFzayAoc3lzcnEtbCwg
b25lIHNlY29uZCBhcGFydCk6CjxUQVNLPgpjaWZzX3BpY2tfY2hhbm5lbCsweDM2LzB4MTUwIFtj
aWZzXQpfX1NNQjJfY2xvc2UrMHhlNS8weDVkMCBbY2lmc10KPyBzbWIzX25vdGlmeSsweDFlOS8w
eDM3MCBbY2lmc10Kc21iM19ub3RpZnkrMHgxZTkvMHgzNzAgW2NpZnNdCmNpZnNfaW9jdGwrMHgx
MjkyLzB4MTdiMCBbY2lmc10KX194NjRfc3lzX2lvY3RsKzB4OTYvMHhlMAo8L1RBU0s+Cgo8VEFT
Sz4Kc21iMl9yZWNvbm5lY3QrMHg0MC8weGIyMCBbY2lmc10Kc21iMl9wbGFpbl9yZXFfaW5pdCsw
eDMwLzB4YzAgW2NpZnNdCl9fU01CMl9jbG9zZSsweDFhNi8weDVkMCBbY2lmc10KPyBzbWIzX25v
dGlmeSsweDFlOS8weDM3MCBbY2lmc10Kc21iM19ub3RpZnkrMHgxZTkvMHgzNzAgW2NpZnNdCmNp
ZnNfaW9jdGwrMHgxMjkyLzB4MTdiMCBbY2lmc10KX194NjRfc3lzX2lvY3RsKzB4OTYvMHhlMAo8
L1RBU0s+CgpXaGF0IEkgdGhpbmsgaGFwcGVucyAoZnJvbSB0aGUgc291cmNlIGFuZCB0aGUgZGlz
YXNzZW1ibHkgb2YgdGhlIHNoaXBwZWQgbW9kdWxlKTogdGhlIHNpZ25hbCBlbmRzIHRoZSB3YWl0
IGZvciB0aGUgbm90aWZ5LCBhbmQgc21iM19ub3RpZnkoKSBnb2VzIG9uIHRvIGNsb3NlIHRoZSBk
aXJlY3RvcnkgaGFuZGxlLiBJbiBfX1NNQjJfY2xvc2UoKSwgc21iMl9wbGFpbl9yZXFfaW5pdCgp
IGZhaWxzIGF0IG9uY2UgYmVjYXVzZSBzbWIyX3JlY29ubmVjdCgpIHJldHVybnMgLUVBR0FJTiBm
b3IgU01CMl9DTE9TRSB3aGlsZSB0aGUgY29ubmVjdGlvbiBuZWVkcyByZWNvbm5lY3RpbmcuIC1F
QUdBSU4gaXMgcmVwbGF5YWJsZSwgYW5kIHNtYjJfc2hvdWxkX3JlcGxheSgpIGFsd2F5cyByZXR1
cm5zIHRydWUgd2hlbiB0Y29uLT5yZXRyeSBpcyBzZXQuIFRoZSBiYWNrLW9mZiBtc2xlZXAoKSBj
b21lcyBhZnRlciBzbWIyX3BsYWluX3JlcV9pbml0KCkgaGFzIHN1Y2NlZWRlZCwgc28gb24gdGhp
cyBwYXRoIHRoZXJlIGlzIG5vIHNsZWVwIGF0IGFsbCwgYW5kIG5vdGhpbmcgaW4gdGhlIGxvb3AK
Y2hlY2tzIGZvciBhIGZhdGFsIHNpZ25hbC4KCldvdWxkbid0IGEgaGFyZCBtb3VudCBrZWVwIHRy
eWluZywgYnV0IHNsZWVwIHdoaWxlIGl0IGRvZXMsIGFuZCBnaXZlIHVwIHdoZW4gdGhlIHRhc2sg
aXMgYmVpbmcga2lsbGVkLgoKI2luY2x1ZGUgPGZjbnRsLmg+CiNpbmNsdWRlIDxzdGRpby5oPgoj
aW5jbHVkZSA8c3RkaW50Lmg+CiNpbmNsdWRlIDxzeXMvaW9jdGwuaD4KCnN0cnVjdCBzbWIzX25v
dGlmeSB7IHVpbnQzMl90IGNvbXBsZXRpb25fZmlsdGVyOyB1aW50OF90IHdhdGNoX3RyZWU7IH0g
X19hdHRyaWJ1dGVfXygocGFja2VkKSk7CiNkZWZpbmUgQ0lGU19JT0NfTk9USUZZIF9JT1coMHhD
RiwgOSwgc3RydWN0IHNtYjNfbm90aWZ5KQoKaW50IG1haW4oaW50IGFyZ2MsIGNoYXIgYXJndikK
ewogICAgICBzdHJ1Y3Qgc21iM19ub3RpZnkgbiA9IHsgMHgxNywgMSB9OyAvKiBuYW1lcywgYXR0
cmlidXRlcywgbGFzdCB3cml0ZTsgd2hvbGUgdHJlZSAvCiAgICAgIGludCBmZCA9IG9wZW4oYXJn
YyA+IDEgPyBhcmd2WzFdIDogIi4iLCBPX1JET05MWSB8IE9fRElSRUNUT1JZKTsKICAgICAgaWYg
KGZkIDwgMCkgeyBwZXJyb3IoIm9wZW4iKTsgcmV0dXJuIDE7IH0KICAgICAgd2hpbGUgKGlvY3Rs
KGZkLCBDSUZTX0lPQ19OT1RJRlksICZuKSA9PSAwKQogICAgICBwdXRzKCJjaGFuZ2VkIik7CiAg
ICAgIHBlcnJvcigiaW9jdGwiKTsKICAgICAgcmV0dXJuIDE7Cn0KClRoYW5rcywKClJpY2sKCgo=
