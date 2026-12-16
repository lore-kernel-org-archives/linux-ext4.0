Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407501;
	b=goE2tn4jJhNwloVfxtbYCC+hr/JCJVL6Oz8ELQHyNh3u82mdmN5LF5ZvSEq7Z0si9YZK
	 3nm1rdeDZGNyIf6ZR28hX9qC8dBrsVtpW11FYFaku+68N12AD3zj0f4mwyXm64v7WZBo9
	 aPIlSFuY6vWQkiI9q6y69YCnnT0p17lhn9JScvYX8pBv8tkZS36hrVLFTCwyDrrf1WbLO
	 +rF8rR9v3HOxkqfWAJudbu7IQnSWGpEsKufM8dd4tBmkPjC+AOIPLktc9V3b09UPGe429
	 XY2fHSH+rXcg0jfXqN6zNeaV6+tkBWZFTl/0ElY5k/e0kKtYMdws4VPqNZS3Krj4jpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407501;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=80I8aIEjHIsnf2Ey5CM8EWAXq8dZrWpikt6bnN9m1uM=;
	b=sK1jzRJN8cd0eOKANpp8TsXBcRE0jALGKpdnxKrjBw2QRGHdDt/mb249M7jHoNh7g7T0
	 1ukusRiguYU6HIOjkgOwglHedGkaNnsvAJKhRd51jeb4PRE0oSNRh3wdQZxdP/d2UnqH4
	 J8fYEIKurUqO9JqblJvJzYKu4OVTooVxIjcEWeS+pUMBGnpfXJF+lP4OJNn7kSHvMhrtT
	 GQ2KED0fZPkiPiCb+ZpAYzltFAhHjkGAz/oVx/ISqkSY5JXEXM/81lmAueOTFiEX3SFrv
	 JKPvLZ6x8rk/fBcMgxzygenINAcAb68fbqS9LVewMmVJ2N6+m/PNTpiaw136BS//J9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YtiT11aJ;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6507F606A31F
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 07:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6507F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YtiT11aJ
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG20qBR2396748;
	Wed, 16 Dec 2026 07:51:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=80I8aIEjHIsnf2Ey5CM8EWAXq8dZrW
	pikt6bnN9m1uM=; b=YtiT11aJHZDpYV/ERUhu26cmxYOlKDdg1QFx5uA3m3QXvE
	6yKUyanXSS99pFFV9Q86Ru674V8oyhs54B0Gy/F6KDvZ5kHrkrVp8VivWGdx3Ojk
	ueBttIM15EE3JUclD1CzarN3HDO+ajeDF9I23A/janbhCgjHKedeDEOSBev0lzBh
	NgAFDayfu3bbIJvoovhcgFWIH01zmN+HifJWmoFDiKJvHI0bMkEOvdlnTBEw5dFV
	arJnwFxmfdmX0yTVDJ8tqfd14f5ITqRcL5PD+pfCTebQILbcJkMmylx7ctC5R4dW
	ExuxLns4Ur9H263DqX8U3UL5ZhUZwhsjXJig5JCQ==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmm2nq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:51:22 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7OTNb3266290;
	Wed, 16 Dec 2026 07:51:22 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4ptcc68-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:51:22 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG7pKUl51904898
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 07:51:20 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 67C0920043;
	Wed, 16 Dec 2026 07:51:20 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B8BE420040;
	Wed, 16 Dec 2026 07:51:17 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.217.150])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Wed, 16 Dec 2026 07:51:17 +0000 (GMT)
Date: Wed, 16 Dec 2026 13:21:14 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Yifei Chu <yifeichu24@gmail.com>
Cc: linux-ext4@vger.kernel.org, "Theodore Ts'o" <tytso@mit.edu>,
        Jan Kara <jack@suse.cz>, Zhang Yi <yi.zhang@huawei.com>,
        Baokun Li <libaokun1@huawei.com>, hongao <hongao@uniontech.com>
Subject: Re: [PATCH v4 1/3] ext4: export ext4_free_ext_path() for the kunit
 tests
Message-ID: <ayJC8vdzQvOiMrq5@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261212162122.916869-1-yifeichu24@gmail.com>
 <20261212162122.916869-2-yifeichu24@gmail.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212162122.916869-2-yifeichu24@gmail.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b2242fb cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=pGLkceISAAAA:8
 a=pKZvnD77j-WyR6hC7eEA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: VXsKoNYDfynDwFnn8btXHJf9Mzio5WlH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOSBTYWx0ZWRfXw64+woh75/m8
 QgoLjiat68NPVAxYuZqJESWYU679q2HgXeNLJt500ykil2gnVROH6zvNUncMVBdmDs+sJJiU+0m
 bgDRLIn5xHUzN4H1StKuoZdYbJzce/k=
X-Proofpoint-GUID: C5h3Qdgzwzeeijo_PRmZf-xC4cs6-TTQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOSBTYWx0ZWRfXxzok5h4z9uSb
 jVjSYYptyk0WoZgD3qm5nzqoC4sTi9gMKj8bYcLUwsbQ4+gZn1Bz5pQfn1C+7qVnZDw/XJU3sSb
 Uk9IdUmXl4Im0Qmse3MskFrYduuvKKf70IKDAc/oENLNh3Rt3XMDgCUzcUtNmPsL+GDhyFRLb3/
 tWjgJtx9v5kbfRtRvYUY1MXu1udKNgNdQWLKA6UMN76HEh2NMSsbs7QJ9/gCbgAuPvmNkZ+VXF9
 Uobd5xqtcBN0AxU7d3dd6V13FXyE9O9LLRij3ZyUTAvouHqRHHCvzbXNIGjImuTvvp5fI4+YeQX
 VmuXGph4hXG/z5izcpwWO0MLgmeGn4LxFZqiRD3j4S9qEylBMir4zYQLJUlYh0ETIXT45Q6G5K+
 7eeZr0jw401ExhWWRxA8WkSg69MUfYaBDlrY3QIpPQwu8qgltTJ+aLnTi2WpKcHHuRrCgK6/dyP
 O5XU7dR+ev3VTkMyTrg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160029

On Sat, Dec 12, 2026 at 04:21:20PM +0000, Yifei Chu wrote:
> The ext4 kunit tests build into a separate module, so anything they call
> has to be exported for them.  ext4_free_ext_path() is the natural way for
> a test to release a path returned by ext4_find_extent(), and it is about
> to be used by the splitting tests, so export it next to the other test
> exports.
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
> ---
>  fs/ext4/extents.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index 125f628..54a51da 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -6303,6 +6303,7 @@ EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_lookup_extent);
>  EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_insert_extent);
>  EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_ext_insert_extent);
>  EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_find_extent);
> +EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_free_ext_path);

This can be squashed to patch 3.

>  EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_issue_zeroout);
>  EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_map_query_blocks);
>  #endif
