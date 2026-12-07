Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630828;
	b=nTd7OKZVwN0rxRDjybdTVaIOwd3wmccPCMbtyVS/At5CiKPuRMcslV87Gu7IoThk6kDs
	 nNCZL7do18LverHB+FpFjqLDr4x+QygzWrufHO7NdNrUCQSoTLc6SmQqx0sPfrvwDCm25
	 s272lUAF74X46pL6pcj+kHQ+0fE/CBe3yNipw2qMdU9w/meVD5Z525fEBCmp4zjJQALTP
	 kppdhT5iQQ7Vxv/Vk35qcmerxyMthEGO294c3xchJRUJN47ewU8M7vcy04ODo1ypX/Ud7
	 yQH1+vYsMFdlsxZWVyrFR/kFeNw713sK8dAl7ISkaJQE50jE0ty1VP3Gl5L1gF4F1mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2JTfOcska7/VG06Cup0+OJrQWbtA75PnEt9yTLj27aM=;
	b=Zkz7nfskx946CBrCp3W5QqLLIiEmxG6cC14LnhDmQEi78BI5dqdegfGv04pxbgsM5EVr
	 eLq+Q6Awi9a+vbL5vN8IPGCP8C7SoRNSHbw/r1CabI3G7ovMgLtcnE9ifz+x7z/5NDaiO
	 3h9DIHEfZgKVbNyiBfzRwtlPGucxgg/mNp5cKsGoEyKng4/V8Uge6jy2nEKipwazRUm5D
	 XI17K1SL9/YrcKp3ObCY9H3w2/4dVrV6M38MheH0zbHqpuOu+vQEVL1+ZKww9SefJXRfI
	 QYYhGDeWA5EOizhu4q/sK4xw3kE28dCm8O9NAP4pZND830sFfkf/S/0ZetUecliTYIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KCfT25US;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E04606A31D;
	Mon,  7 Dec 2026 08:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KCfT25US
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B770Dek1624603;
	Mon, 7 Dec 2026 08:06:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=2JTfOcska7/VG06Cup0+OJrQWbtA75
	PnEt9yTLj27aM=; b=KCfT25USo7JsUsQqpbwhevCxplOcQ7DKCtWDqtibxohMqT
	it+GHmJ4w6f78WIF9BLIADu4C7rYAzeAfymwDogAmkkHScxTQ7xo2g7igzaMtBKn
	L66jJkuV+VL7HTb4wcGTcepfUJKZ4ztrkCrF/floFn6G+BxAlY9kZ/JXIuNqVkVq
	l9I2rPCPh+u2TbLWFyrJ3B6SvXEKo2ssMD/W3KCScmgmvmzmn4ynA0e+rMCcGLAK
	HFaX1i5cUVU8SCSpKRzTjl4BlkeDzcxt8dkOOg1lTnTy7i6+DPFs6COmGYwZirTF
	VZAKV8pPa3auesbgK9DqMuHrQpYAYZcodbBgKVbA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca42yu2q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:06:53 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nRiP3226426;
	Mon, 7 Dec 2026 08:06:52 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh46jk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 08:06:52 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B786onj41353710
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 08:06:50 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id ECDBA20040;
	Mon,  7 Dec 2026 08:06:49 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3132E20043;
	Mon,  7 Dec 2026 08:06:47 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.215.42])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 08:06:46 +0000 (GMT)
Date: Mon, 7 Dec 2026 13:36:43 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: "Theodore Ts'o" <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
        Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 02/13] ext4: introduce CONVERT_PENDING extent status
 type
Message-ID: <axZpE7hnQRUsMOlT@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com>
 <20261127-ext4-endio-zero-bug-v2-2-4106968e4d15@linux.ibm.com>
 <2edb1915-214d-4b53-ba90-a62fb511037d@huaweicloud.com>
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
In-Reply-To: <2edb1915-214d-4b53-ba90-a62fb511037d@huaweicloud.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXwIYIB0RgQT1v
 NkCYNMiLxZlYDibBJqo9oa1hWkYQQ2ko+FVK0ACrqlH+mhGo6FUOr6XLzL+jDo34ofuJHBmCU0f
 d+hugxABbge5uZVIKJhFpqf2vgNz3CZSKeGk1VTEbpmfH9vDHwvQKvvZQ+CLjhnBevyxowx2GTC
 5Zzfc42unNLKBTG6OuPCjgHjEF9OyetUqEfD4JdhWFZCH9LKXVhojeB628jBPn4fHDnMYbjwJ2/
 J9qmCaWOJCPtQynyGtPSZ+itsFp+uODC3hxGuNfylj40Qr3dHd4CLbxkt9zAkcNpn3GpXk/Ua33
 dzkdeiu+G6Fii3O/uD3VyDpt0g7oqxr5NhN76maFmrnWT2mlKowcUPSwx6TLrTQyOArsLuwKju4
 ofQu98i0kZTESMU6L85E/m8OkCkEcKjLE1VMwlPur4RZbx9jqRqtkbk4O2Nub781IGTwyVYV6kZ
 9zFeAF0VkCIG3ooGEUQ==
X-Proofpoint-GUID: WmNG-XRI5yprJ0MwU1MOHK2d2IjzPEyF
X-Proofpoint-ORIG-GUID: OhVHagXBsDpWrl0ZnMCB9H9G3OsQhesl
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b16691d cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=qwOyQPzmYZlp6gKPdjYA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX4aNnF7bQeN0h
 2if9Nip3QdwLHo7pLjEHVxMOC+muaC4CfoNWzuHLrDrkuXb7HLSUoSuTeyXMcb+CqYH7g2NX6+r
 Dtu2+3kKFP1c+n/FJS7KzbFDbQRGvGQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021

On Wed, Dec 02, 2026 at 02:53:37PM +0800, Zhang Yi wrote:
> On 11/27/2026 11:10 PM, Ojaswin Mujoo wrote:
> > Add support to track ranges that are in an unwritten state but actaully
> > cover valid data. These are the unwritten ranges which have an in progress
> > disk IO, but are not yet converted to written via endio handling.
> > 
> > Upcoming patches will use this extent type to avoid zerooing out such
> > ranges during endio extent splitting, because they cover valid data.
> > 
> > The lifecycle of an extent undergoing write is now as follows:
> > 
> > 1. Say we start with an extent (0,10,unwrit) which is also cached in es.
> > 
> >     Ondisk:     [0,10,unwrit]
> >     es cache:   [0,10,unwrit]
> > 
> > 2. We perform a write to (0, 5):
> > 
> >     Ondisk:     [0,10,unwrit]
> >     es cache:   [0,5,conv_pending][5,10,unwrit]
> > 
> > 3. IO is finished and endio handler converts (0,5) to written:
> > 
> >     ondisk:     [0,5,writ][5,10,unwrit]
> >     es cache:   [0,5,writ][5,10,unwrit]
> > 
> > An extent of CONVERT_PENDING type will behave similar to an UNWRITTEN
> > extent for most of the purposes like read. Just that we will take special
> > care in es cache to make sure the conv_pending range is not split or merged
> > so that we don't lose the status. Similarly, it also can't be evicted from
> > memory because we don't want to lost the status.
> > 
> > Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> > ---
> >  fs/ext4/extents_status-test.c |  8 ++++----
> >  fs/ext4/extents_status.c      | 18 ++++++++++++++++++
> >  fs/ext4/extents_status.h      | 11 ++++++++++-
> >  include/trace/events/ext4.h   |  4 +++-
> >  4 files changed, 35 insertions(+), 6 deletions(-)
> > 
> > diff --git a/fs/ext4/extents_status-test.c b/fs/ext4/extents_status-test.c
> > index 825d12513e4a..014475bae07c 100644
> > --- a/fs/ext4/extents_status-test.c
> > +++ b/fs/ext4/extents_status-test.c
> > @@ -452,13 +452,13 @@ static void test_es_bitfield_written_and_unwritten_encoding(struct kunit *test)
> >  static void test_es_bitfield_delayed_and_hole_encoding(struct kunit *test)
> >  {
> >  	struct extent_status es = {};
> > -	/* 59-bit physical block field (64 - 5 status bits) all ones */
> > -	const ext4_fsblk_t max_59bit_pblk = 0x07ffffffffffffffULL;
> > +	/* 58-bit physical block field (64 - 6 status bits) all ones */
> > +	const ext4_fsblk_t max_pblk = ~ES_MASK;
> >  
> >  	ext4_es_store_pblock_status(&es, ~0ULL, EXTENT_STATUS_DELAYED);
> >  	KUNIT_EXPECT_TRUE(test, ext4_es_is_delayed(&es));
> >  	KUNIT_EXPECT_FALSE(test, ext4_es_is_mapped(&es));
> > -	KUNIT_EXPECT_EQ(test, ext4_es_pblock(&es), max_59bit_pblk);
> > +	KUNIT_EXPECT_EQ(test, ext4_es_pblock(&es), max_pblk);
> >  	KUNIT_EXPECT_EQ(test, ext4_es_show_pblock(&es), 0ULL);
> >  
> >  	ext4_es_store_pblock_status(&es, 0ULL, EXTENT_STATUS_HOLE);
> > @@ -472,7 +472,7 @@ test_es_bitfield_referenced_and_pblock_update_preserve_state(struct kunit *test)
> >  {
> >  	struct extent_status es = {};
> >  	const ext4_fsblk_t initial_pblk = 0x123456789abcULL;
> > -	const ext4_fsblk_t updated_pblk = 0x07ffffffffffffffULL;
> > +	const ext4_fsblk_t updated_pblk = ~ES_MASK;
> >  
> >  	ext4_es_store_pblock_status(&es, initial_pblk, EXTENT_STATUS_WRITTEN);
> >  
> > diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
> > index b7fb8502f9d4..28528f19be1d 100644
> > --- a/fs/ext4/extents_status.c
> > +++ b/fs/ext4/extents_status.c
> > @@ -529,6 +529,9 @@ static inline bool ext4_es_must_keep(struct extent_status *es)
> >  	if (ext4_es_is_delayed(es))
> >  		return true;
> >  
> > +	if (ext4_es_is_convert_pending(es))
> > +		return true;
> > +
> >  	return false;
> >  }
> >  
> > @@ -594,6 +597,12 @@ static int ext4_es_can_be_merged(struct extent_status *es1,
> >  	if (ext4_es_type(es1) != ext4_es_type(es2))
> >  		return 0;
> >  
> > +	/*
> > +	 * Don't merge block range that's about to get converted to written.
> > +	 */
> > +	if (ext4_es_is_convert_pending(es1))
> > +		return 0;
> 
> Why can't we merge two consecutive pending extents? AFAIK, we should
> only need to ensure they are not merged with normal unwritten extents,
> right?

Hey Zhang,

Yes I think we can technically merge 2 similar conv pending extents
without any issues. I will remove this condition. I think i had
originally kept it so because they are anyways about to be converted so
need not bother merging. But sure, it might be better to just let them
merge.

Also, thanks for the reveiws and sorry for the delay! I was on leave
last week hence rushed a bit to get the series out for early
feedback. Probably why some parts are kinda rough :)

Regards,
ojaswin

> 
> Thanks,
> Yi.
> 
> 
