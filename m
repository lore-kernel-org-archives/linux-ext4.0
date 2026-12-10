Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914628;
	b=kM6WmKvvwIMoDSaWGhooSIJr74GOoA6l6ZGkdSqesyHMWX+fQyHY3gzNwBCs1z4FiG9B
	 luDOZ8vgFLlHAeiCdkL2c3pH299jOJRBsqlyQ1OMstc66uVFBZHMNHvulSYPppphAwD+d
	 SwyfHf0Hw3iBWS2N4d5NiXYKtr80tjIzae7L1i8Wa/z4Lb9fzcPoOWxovGEyWEFp7McEq
	 se89sh9SCq+A5ogiRC65m+SJbUUTQ4wuE2lqB1tKGHd13FlOmZ3yct8gl0hNylCzT1/yI
	 f16TYvDH/pCU4dKMwPzOhvRkUgq0EyzP3MiTxI6GCuNWvZtFK5NzwflKmIgwgzcWo6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=V8SJJPFYJiqMci+sOefWmEDqa30fwbm+TNBOkNAijoU=;
	b=t5SCUPqKC9GQh1xGlv3pvk/Z13DaCqp4RccuLbZO0QUONPnqWL5X2dn9dHsqwc4DNzZP
	 AnxEDGBKDd2WW/+SdScV7NUXKOcCilYJYpG/aS/mRA19Svd5QO7syZlKdRfpK8w0PVkOV
	 rfNgl68ZAXLQmSamAHVzBVn1+dVST+5DKx08XLbxben/estabRY8ir+aJMBgJfINY4sl6
	 z7zxJLA64l852bCGgJbFXpirC3lAbg2GA8bX3g/zgoXErnhFFlnfCyfMHNpaq056VaNWs
	 PeQqBf/rBrIsPmZBbsL5zVgebkteVAmzs2262c2LKit6DoPW8ccM4pegGfemMK68e7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=eoAb7aRi;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E5A606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 14:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=eoAb7aRi
Received: from macsyma.thunk.org (pool-173-48-123-120.bstnma.fios.verizon.net [173.48.123.120])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BAEuxbI020362
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 09:57:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1796914620; bh=V8SJJPFYJiqMci+sOefWmEDqa30fwbm+TNBOkNAijoU=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type;
	b=eoAb7aRih8A0eeYcuIaJ2T1e2xJl+bVADukljKE47d/UdLMBwuqb8Xj3hVQdMCeSV
	 koJKUEak5wmsqyzv7fx+jHKwziKgpK9HmY+wwNLpGd0HBuSOz0N7YPQMmyLF4yVgkB
	 4zVLDqYx9OQqXotbqnqJW4wiAQXQXzdCHoOGUv2+Q8ZLrSzh7yx9xx8IDDjQp44F0F
	 lh9x8Mxh44Ek8JOFHHwh3GnlqbKBqm1PyNJCjDUzggidPuLint4afiLPYHXKei0/+y
	 heE1VLwpROkOBggZJd1RWI5KbeL789+W2HXbV598ABsxwyKDvhyPFDLKP5WBknVXpQ
	 aZmjz+5SXuTUg==
Received: by macsyma.thunk.org (Postfix, from userid 15806)
	id 244352BEF73C; Thu, 10 Dec 2026 09:56:59 -0500 (EST)
Date: Thu, 10 Dec 2026 09:56:59 -0500
From: "Theodore Tso" <tytso@mit.edu>
To: linux-ext4@vger.kernel.org
Subject: RESEND: Implementation plan for a dedicated block cache for ext4
Message-ID: <axq8kK3EtMiOcS8o@mit.edu>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="34axyb2lo2wjrwzl"
Content-Disposition: inline


--34axyb2lo2wjrwzl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

I sent this out right before Thanksgiving in the US.  I suspect that
between the upcoming and the flood of AI slop security vulnerability
and syzbot fixes, this got lost in the noise.

I would really appreciate on the question of whether supporting legacy
tune2fs which write directly to the superblock is worth adding to the
plan in section 7.

Thanks,

					- Ted
					



--34axyb2lo2wjrwzl
Content-Type: message/rfc822
Content-Disposition: inline

Return-path: <tytso@mit.edu>
Envelope-to: mit@thunk.org
Delivery-date: Fri, 20 Nov 2026 15:21:18 +0000
Received: from exchange-forwarding-east-1.mit.edu ([18.9.21.7])
	by imap.thunk.org with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <tytso@mit.edu>)
	id 1xUQQO-000000089jv-3Lo1
	for mit@thunk.org;
	Fri, 20 Nov 2026 15:21:18 +0000
Authentication-Results: exchange-forwarding-east-1.mit.edu; arc=none smtp.remote-ip=40.93.1.105
DMARC-Filter: OpenDMARC Filter v1.4.2 exchange-forwarding-east-1.mit.edu 755DA100956C
Authentication-Results: exchange-forwarding-east-1.mit.edu; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: exchange-forwarding-east-1.mit.edu; spf=pass smtp.mailfrom=mit.edu
ARC-Seal: i=1; d=mit.edu; s=arc; a=rsa-sha256; cv=none; t=1795188077;
	b=pyDeFN1tlqlr6x145hDd/Iqti/VLyoyUsCGfqZTNAbKdivcx5baUS/3GDbCdQylrvoNk
	 6tiFwJImceO0RJkjoz2EcLeMYa8pCwxX0c29i/s7VkEiqOCTtuWZRd22yiL2hHPOGYTgm
	 b64ky7StAs+XfEo/a4zpO4HHVP2jRn+iyAFHCaQcDwFnt+2CCTsG58RiIWiY2zSjTOAds
	 6AM5ckgtMCl5erTuakWeINOHZ6nFiOtA48j6Bp2VbUoY8TP8VqIVRH6YqYow8nzCmG5MK
	 QmfukoXG793nXUFwpVbmFKALePwjEaeZw0OgLAqbNCPRlhdxBeWTR9IWA1ztWw03t4w==
ARC-Message-Signature: i=1; d=mit.edu; s=arc; a=rsa-sha256; c=relaxed/relaxed;
	t=1795188077;
	h=DKIM-Signature:DKIM-Signature:Date:From:To:Subject:Message-ID:
	 MIME-Version;
	bh=3h+ClZ2tT+UpcGVTNUCNAoAlK43AS0JSLWnhS6ZNLE8=;
	b=pcxMxSijGQHZuSeAmv/EGpxjBsU+dLmwJeC9sRPhjlvmUoN9zXSl0BaSLZskQbtTlKy1
	 RcchjkI0IiXcoAP6K/Cq9oiRO+jKYEpx3OQAvQa9NhpLbUu5XM/XzDa0WDZpMHDL5NrNB
	 JYHf3j01nUP9a0Jq3Q8JezAKOYvioGv2aHsGjrU6PmP1mWKfYpzK3L3oJfOsXIZ5N6fAT
	 w72jty6DV62gym1gY9WYqCDWQL2yrixhm9cbnretsx09faxHb8XTpwKgyKTi5NSmVSxj5
	 eUTPtVnXMVacnAdpiRxi3Fl/BPRWsXWPKp6Zvkt2NNhb0hPxCv6Je/fIPHMN+CiKpyA==
ARC-Authentication-Results: i=1; exchange-forwarding-east-1.mit.edu; arc=none smtp.remote-ip=40.93.1.105
Received: from BYAPR08CU003.outbound.protection.outlook.com (mail-byapr08cu00301.outbound.protection.outlook.com [40.93.1.105])
	by exchange-forwarding-east-1.mit.edu (Postfix) with ESMTPS id 755DA100956C
	for <tytso@mit.edu>; Fri, 20 Nov 2026 10:21:17 -0500 (EST)
DKIM-Filter: OpenDKIM Filter v2.11.0 exchange-forwarding-east-1.mit.edu 755DA100956C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1795188077; bh=3h+ClZ2tT+UpcGVTNUCNAoAlK43AS0JSLWnhS6ZNLE8=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type:From;
	b=blBkdqMd5OKybf4aHKN7OVJxhSZI7Uc+DaENv+qW2w4fjoMPhB26fR9hKAnuhMyt6
	 spACqieSomnaWj+JAg5qr/ivMMIPd/+vM1l94RJkD1Oowq7oNrMEbGll7mL4woU+qK
	 rLQtrKb0N9YRG1g1v88eXcpsfmwDyzSfDb8m/aMacPtCfjxHDdfgVrQiOlmPOZ72Dj
	 7EVRQQTFVBpR4LPH+E9SiX7Ey1dTvAiTxQfn+R63I2Y/B+oUX79/Q6CrBS6RULQeNF
	 c8keq5R7UMaJwYYdJ1HXF2f+O2WtOWvOIq9N7PQ5EVxg7hfrTBqbfWQltFhLr6Moqg
	 VbnhMENLZl0dw==
Received: from BN9PR03CA0305.namprd03.prod.outlook.com (2603:10b6:408:112::10)
 by SABPR01MB994779.prod.exchangelabs.com (2603:10b6:806:4f0::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.2; Fri, 20 Nov
 2026 15:21:14 +0000
Received: from BL6PEPF0006C3DF.namprd02.prod.outlook.com
 (2603:10b6:408:112:cafe::53) by BN9PR03CA0305.outlook.office365.com
 (2603:10b6:408:112::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.12 via Frontend Transport; Fri,
 20 Nov 2026 15:21:14 +0000
Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP is 18.9.28.11)
 smtp.mailfrom=mit.edu; dkim=pass (signature was verified)
 header.d=mit.edu;dmarc=pass action=none header.from=mit.edu;compauth=pass
 reason=100
Received-SPF: Pass (protection.outlook.com: domain of mit.edu designates
 18.9.28.11 as permitted sender) receiver=protection.outlook.com;
 client-ip=18.9.28.11; helo=outgoing.mit.edu; pr=C
Received: from outgoing.mit.edu (18.9.28.11) by
 BL6PEPF0006C3DF.mail.protection.outlook.com (10.167.249.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.5 via Frontend Transport; Fri, 20 Nov 2026 15:21:13 +0000
Received: from macsyma.thunk.org (c-73-9-28-129.hsd1.il.comcast.net [73.9.28.129])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6AKFLBvk022687
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 20 Nov 2026 10:21:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1795188073; bh=3h+ClZ2tT+UpcGVTNUCNAoAlK43AS0JSLWnhS6ZNLE8=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type;
	b=XWu3fLwX4JIk1BcYF9eUjyZA67yBKv2DdTOJitvuzoBYAnvaVERH8cb2PdD+8pUsg
	 ggwlMAHzMwuYExvQrFq68RloNHK5EZ8ZTIwAxTjN7iokeQJRtaI/zc/q7wI7toMykz
	 kKuZ6RTMOlzI9ZStLrgn4ZDGAes9HrGO/LmeMQWkOliTN7imYKuu3orVXG5b3yNxBQ
	 eMw5/rh0vcguslaz57r1zooEywMdKp9U0ZAWqAUvA7MPpS7sp0dpb2sAu3P8pnZ5Ts
	 bcLjE5Lf2ph4MTahr9E6dyOwZdQ5kuXuTGYYiIKqtNrTD89lkaDK+WPzGOxQE0XnzN
	 nnbg0kwjONq8w==
Received: by macsyma.thunk.org (Postfix, from userid 15806)
	id 39014288DCDD; Fri, 20 Nov 2026 10:21:11 -0500 (EST)
Date: Fri, 20 Nov 2026 10:21:11 -0500
X-Forwarded-For: "Theodore Tso" <tytso@mit.edu>
From: "Theodore Tso" <tytso@mit.edu>
X-Original-To: Ext4 Developers List <linux-ext4@vger.kernel.org>
To: Ext4 Developers List <linux-ext4@vger.kernel.org>
Message-ID: <awBYFgSWjU5pDFDy@mit.edu>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-EOPAttributedMessage: 0
X-EOPTenantAttributedMessage: 64afd9ba-0ecf-4acf-bc36-935f6235ba8b:0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DF:EE_|SABPR01MB994779:EE_
X-MS-Office365-Filtering-Correlation-Id: 0870c352-fc5d-4ec1-dffb-08df4719ea2b
X-MS-Exchange-AtpMessageProperties: SA|SL
X-MIT-ForwardedCount: 2
X-Microsoft-Antispam: BCL:0;ARA:13230040|260918224100599003|260918215300599003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|11063799006|5023799004|5063699009|10067099003|261009223027099003|18002099003|55112099003|57112099003|19002099009;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?HQinJ5hTVOp4O/fL8z9zOXsFXZDfT8smf5j8/WITMtTOQtapveK2vmbwiDqW?=
 =?us-ascii?Q?b70GhLihggwHDyLtFQHfAX+xlxQ5H4H+y95dp7zqRhrVf+t24ZsEMUVKuRXL?=
 =?us-ascii?Q?mLm0eDk0Iv6OfYwu4FQeLFS7hQIveQKajKwptJ+DQX1+JBntBP7e0WjATHn9?=
 =?us-ascii?Q?AVabBsV3H/2cVuWq7zJvaZ6xo6xZ4hcmuLsLtv1paw1PZgnAOFUVU0Yk2pFa?=
 =?us-ascii?Q?B6YvzP2GntoU4Kx9vqAzn9pr4+F8ZdxyqZj8mIsxjcV9ZVWV4nsM4ruapP3d?=
 =?us-ascii?Q?NTENDyuRkMFwGEs3pvVewVr32zbO7Yhtv8VeH4iZnNVA0cw1gBoXPmH0P/Bq?=
 =?us-ascii?Q?w29vtdBib76J7V6htQJT9lIHRK0zrU76VgxlV7vfsBZaPsE5SS4c00zdBHOR?=
 =?us-ascii?Q?2G/0RAMlYt0BEKfHRw22J3CSyqzEqmN3xYXHRfcnv0I6+HFrhegz9zKQUSj8?=
 =?us-ascii?Q?sHjEbWa2cZeYuhIHn5gTe/SmMuo8bGDQE2tBJlHjR1umSv8jiVRdSTrwzSvJ?=
 =?us-ascii?Q?OflRofmODbNxM0VoudLH1AGHgtlX4/ZNrpLXZigCJAcfpgGsmdBYDvHNlYrR?=
 =?us-ascii?Q?olORKMeyPZACi1RLWBqe2Q6EpDF7ji8lU3PHz13A6tdQvU6OAp4YWWEGNQ+e?=
 =?us-ascii?Q?Ij5NHtsF9AkwXAb8UBQ4ZTEyBdxNMnIKrNEUC/MKMOUPEUibYhB5MqI/fbkn?=
 =?us-ascii?Q?ht1zfaluPjP9UUYOf8HVQyCOHd6kh2cHzZyDf2TAEg4ays9WnCztl7Mjmq2S?=
 =?us-ascii?Q?MZEG+iow4/4Pp4TMSZXs4XSOYB201oBdPwdw6y3e/V9bN/rFxa65m6JT21LB?=
 =?us-ascii?Q?UzuCdT30rL/T0Kzf0WLHCf6XyOlPzvR6Ian5xr3QhwgcDQu+dzdk5QdYCbyQ?=
 =?us-ascii?Q?JJibLJJv6QTLyuGBTnKCJ1Ib5J4z5QztN5791jHhunm4bfcoWbOJGT3kDSZo?=
 =?us-ascii?Q?vAhl5PkViMeB/huWAj+03lMOAbr7j5I31lNWPYVZJBhpzf1kHdo4ZWTAfPBa?=
 =?us-ascii?Q?w8QM7OzqOx5RLs20TW+K8jfn/MklPlMbLtIzUfJKz8HSAXSC1nUQSCFnjC2X?=
 =?us-ascii?Q?D/YnWkswn+cE2JaWUJG7WSxZIyOqlrGtbjotRCi4lMz/bIgLl1LQg0foI1pz?=
 =?us-ascii?Q?x9oFbcXTmfFuspQYfBsPSHNMmtBzhEWLcmJxPa1WMEoUclkdNWcFF8yzuukH?=
 =?us-ascii?Q?93j0J9ixhxctP91oKtQqUy1dhqr7zp+fVxyQ3+p8VZmlIQJzpnsEgQumL9Cp?=
 =?us-ascii?Q?iD1ZM9ZiHJ+0/j89LszY+9XFPEb2lydfi4I9nh2XEuiK9euJ70LPcpLVnQeY?=
 =?us-ascii?Q?78gScYCIYAWM1nnbbF5IQ+8pyWQoE+U+0cHJ0Je8bYgav36O3as+8ThQiadv?=
 =?us-ascii?Q?8PROTAPnPCl+Zz9LR5W94on91ldA9/Hz/k9Fiz4MapiCJ4mS9jP3Edon8z7p?=
 =?us-ascii?Q?z2fDgkEhesc=3D?=
X-Forefront-Antispam-Report: CIP:18.9.28.11;CTRY:US;LANG:en;SCL:-1;SRV:;IPV:CAL;SFV:SKN;H:outgoing.mit.edu;PTR:outgoing-auth-1.mit.edu;CAT:NONE;SFS:(13230040)(260918224100599003)(260918215300599003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(11063799006)(5023799004)(5063699009)(10067099003)(261009223027099003)(18002099003)(55112099003)(57112099003)(19002099009);DIR:INB;
X-Exchange-RoutingPolicyChecked: UsrCO5kE73Qe6t4sfbmcFIKx4ra+ivrQDBAiS29Z3OeSvq3C5FUiRhpJS7YV8cUVCzAMdiJmxBRoIppfpkWrwJFLZpK5+qeg2adigDTENtm2PJeYLEOZCW5QXOuS23s9lGWETQVnnxNjnspg9M+NjZLA0ltuP1/CL9TRZYdurMNP3GfSslw7WA+9nTQkMiZ4YmvN5TsBMJRz4dBzLsvBPdtuWxyZgj6vLmlrqzZ8ArkwjDjZ9/vT9SQacvAQ+s1XBGogInrQr25WdyApExadPb1JXagHwEflCzlREZIK4aroN/NjrAZc/2AosCX9nQnhUktr7t1mSiBidnSQrRhgfA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: XJ8kh4ElqOM4jfzy41RoqQ0o188JCwFdO53tY00/DCDGZLyEhCQs+XegcHpWwKEHYsuq/42LcZmOFPWutPdDawHM2Twfq2w51NdSxQDPby+rlRA9tVS/usgoU+L+R3MOdJpczl9AFwB2Zrb8XJ9dZNkJsCYfP0RQj2taAvKkzY35KYlBZAP/fp8qijbu+4LvwL4TwzfJO1QDcAhxSyIr/xKNGPkARFPZOL9XiMogJLbd5ZOIEQ78WtvYrPY900x/k3upf1UAq43eu0ZsEd8/mPna4j/cfW3Q6+5SO8IpPnUlJ/4Q+WWIEA8CaDtL77xGgpk+ikTVAEQtwyOvzvf+ko4LIGc95vRM2tGIljtMgBnYh75GhjhfRvFTU6pFb/MMedlWWfLblgdiB3qKmp6KDf/OdRKah2eWBQ7B3rEKeqva3XNcCtIyOhAd8J6dT+VouoEz8aDb+H/XlPXYY2TWjXeBFvghZTqZbH/bmvCMPnX7dhXZK6Xi5P2HbrlyN/beuRjFqzlbUrqau8HA78pLKdU18bv2VnZhNao4GUxw0reFXdWQovW2eyJDQbRGh/A+LPwAkHOL6u7KWlpBBBRO6bZbd8XVLySLV0Nq7NDe3A2pTboNsN+nkKYAK2S5XEI1v02mxJ6a5mbYvC0TPld3uA==
X-OriginatorOrg: mit.edu
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Nov 2026 15:21:13.6735
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0870c352-fc5d-4ec1-dffb-08df4719ea2b
X-MS-Exchange-CrossTenant-Id: 64afd9ba-0ecf-4acf-bc36-935f6235ba8b
X-MS-Exchange-CrossTenant-AuthSource: BL6PEPF0006C3DF.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: Internet
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SABPR01MB994779
X-SA-Exim-Connect-IP: 18.9.21.7
X-SA-Exim-Mail-From: tytso@mit.edu
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-25) on imap.thunk.org
X-Spam-Level: 
X-Spam-Status: No, score=-2.8 required=5.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,RCVD_IN_DNSWL_LOW,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
Subject: Implementation plan for a dedicated block cache for ext4
X-SA-Exim-Version: 4.2.1 (built Sun, 23 Feb 2025 07:57:16 +0000)
X-SA-Exim-Scanned: Yes (on imap.thunk.org)

As I had discussed on the ext4 conference call, I've been toying with
the idea of creating a dedicated block cache for ext4.  With the help
of AI --- I won't say AI Overlords; I'm conficed the AI Intern, or
perhaps AI PFY is more appropriate :-) --- I've come up with a
high-level design and implementation doc:

   https://github.com/tytso/ext4-artifacts/blob/main/jbuf/implementation-plan.md

I'd appreciate comments.  I'd suggest reading sections 1 (Goals), 3
(Architectural Decisions and Hazards), and 7 (Block-Device Superblock
Coherency) first.

Nothing here is locked down.  One of the things that I am still unsure
about is how nasty including support for data=journal mode is going to
be, and whether we will want to drop support before proceeding.

I expect we'll be doing several rounds of design reviews before I ask
the AI to create the patch series.  For people who prefer to look at
code first, feel free to wait until later.  But I do think this is one
place where debating things at the detail level of the implementation
plan is more efficient than having reading throguh 37 iterations of a
20 patch series.  :-)

						- Ted

--34axyb2lo2wjrwzl--
