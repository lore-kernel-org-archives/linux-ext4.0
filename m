Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116749;
	b=wDarS+39FIVfQKs1R+Qf4n6+ffCB4xV2Oh02juZz2AHd5jTd6HwKeICIg4/QVkPOxX/P
	 pfM2HIPmEpMwJYR2hEVr2PKDoZv6du7di815GLIzC2Z4Wp4FH4a19VqNRWuQTlorpzQzs
	 anb71pMXJfmednUD2E+Q4r5uvCplaf41BHKInXHgX8cNTyKVE8x8WnMjOFLOE2IT4nswz
	 yIIFSMpb9oy9OPe3/BDUloUgHmav2jzEQmY3mBy8AawU/40IqikHAK1qxpC07SdH73igh
	 SXLQ82U7s6MBSchOeuX+Z9xJ2SoNkHJC1aHlK53umU6bofCszDECKYva3U6kkHo9zqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AlzKQRM/ChnV/1DsoZA0Imn+nWODVGxVK9+8Ot6sBhw=;
	b=Iql5pdaPxF1kCSiZ/qHx5JuvqcmFfgcBlLr7dVo0S8SaZP2ZAP1VQOVCQsZO85RhYgHP
	 HssUpE375+joVG8ebtV4m1ekkUg9C3Psd4WHEuGGNvFdFCYlDSPMPJAKRV+Obg6jcVJQS
	 FlEFi/CQ8gp9qFB+ZmYzPR4HYIVRTyPEOyd5ImWR7/nnI6vLyvhqtAIETH14tVJPyHL/K
	 TuJiPHUZxDRwmqvwnSPz8G1P11t63TRhVtPLAj8qqLCaR9bQByomFf9T2zSUXa2mFHMP+
	 BWOebTxkdPe9tAm5BV0WKngEZ04IZ5a7afuNP8eqUkmLzuVR6QpfNUUJNLxEIjHdJcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QY0O7YXZ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2817606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 12:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2817606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QY0O7YXZ
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO9UFrD1995939;
	Thu, 24 Dec 2026 12:52:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=AlzKQR
	M/ChnV/1DsoZA0Imn+nWODVGxVK9+8Ot6sBhw=; b=QY0O7YXZ4c/ffNGY4RxKXL
	z9pqtFfLbv0xnJUor2nMsHDb17G3BuM9QThbOW7f/CzgpLKvam9ykdmaIUfTAwi5
	rrmS3A1WoW9CLyT3QkcQRmcYM+K5IKECs7vnzSRaal4Rk2rSUD+3lT8Z5inT+nps
	5LUHjxuIa5LajhgDqVBkpiGNi8OkZWQyKwBFifx2KdQscddQOoKNh8Au8JvH85YF
	E10+M+OOHAbmKE/yBZE4hthgZV334a7kFPW45McPE0eQZpKH71q73pky2HicEQOS
	6215Ukfuo3k0B7wl3uFWWjv1MDiVEMZt20X9Qf5lxs4cD05svc3zsjaM3cGLiveg
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeeftqa1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 12:52:25 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO94Jm32857830;
	Thu, 24 Dec 2026 12:52:24 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jrctgm0fu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 12:52:24 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BOCqMwV38404432
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 12:52:22 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 56DE420043;
	Thu, 24 Dec 2026 12:52:22 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D768020040;
	Thu, 24 Dec 2026 12:52:10 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.214.113])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 24 Dec 2026 12:52:10 +0000 (GMT)
Date: Thu, 24 Dec 2026 18:22:07 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH v3 13/14] ext4: drop extent status cache when zeroing
 extents
Message-ID: <ay0VdwU97-DkXO9n@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-13-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280211@kernel.org>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-280211@kernel.org>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2d1589 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=FHepTFV1BF32l9tYhbAA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: o3JvND1A_hK2HBVyAxc5m9VlKMEN6W4B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0OSBTYWx0ZWRfX5vKoenp/mZnQ
 gGxwpAgjnH8z2iLDEbl4beHv1BXwL/xEAp4+R6oNjCruqzz28Xz5E2qBzRloVDb4jXqZtibOM5d
 bZiYZwDHPVy6o0C1eSOIoVzwV4oFrkDweIgACODtwXDY7sfpcPo+l4pZqLtFmHFdeoRgMY74iwg
 bOmsHYmEkIWi251erFon2O7ck2T6oe44hsImCqzjemEV3xV7jYH48P4vbRvBItEohuJ2hfx2Q3O
 YjwSpLH2Atxr64bJh5cUBeqtLubuSdCcowcMXxjEBU28uqjdNvg1I3KQyws6idCHDgwnRrM6Y74
 m9dpcB9i3Ng75Ws/lqzkoqXTNTr8UUvceJplrrSCzr79eobYBHnNytzYiZXHRY5/KtiVUa+S8ck
 S1x42qaygWYsuuTxvOPvXgZjnrZRrynU1hkGpaBgoK+eNIrKWiOW34kaogiUiK0OQcUE4sGOz3C
 ZSKdfyLie3L7k2qr2zA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0OSBTYWx0ZWRfX8LiawFKw/fBa
 +4EW2dWgAiqFzdCUjyRuMmetO1MKW7A93iPiGmu154Mfg4Uy1D+VXZlkVqhnUFii668yj3kWfoW
 6EVsPRDDGdNYKEYgrazbeaF/6PNx7Zo=
X-Proofpoint-GUID: o3JvND1A_hK2HBVyAxc5m9VlKMEN6W4B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240049

On Sun, Dec 20, 2026 at 09:16:54AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ext4: ext4_split_extent_zeroout() leaves map range cached as
>   unwritten
> --
> 
> commit fb1403a70ca650889255ae29bad59f163cdac259
> Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> 
> ext4: drop extent status cache when zeroing extents
> 
> This commit removes zeroed subranges from the extent status tree in
> ext4_split_extent_zeroout() after ext4_issue_zeroout() succeeds, so those
> ranges are reloaded from the extent tree instead of remaining cached as
> unwritten.
> 
> > diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> > index b7bdbc9385b52..c53406314275c 100644
> > --- a/fs/ext4/extents.c
> > +++ b/fs/ext4/extents.c
> > @@ -3416,6 +3416,8 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
> >  			if (err)
> >  				/* ZEROOUT failed, just return original error */
> >  				return err;
> > +
> > +			ext4_es_remove_extent(inode, lblk, len);
> >  		}
> >  
> >  		/* zeroout right */
> > @@ -3432,6 +3434,8 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
> >  			if (err)
> >  				/* ZEROOUT failed, just return original error */
> >  				return err;
> > +
> > +			ext4_es_remove_extent(inode, lblk, len);
> >  		}
> 
> [Severity: Medium]
> Does leaving the map range in the extent status tree here cause a cache
> conflict when ext4_ext_mark_initialized() marks the whole extent written?
> 
> Under EXT4_GET_BLOCKS_CONVERT, [map->m_lblk, map->m_len) stays cached as
> unwritten.  On a depth-0 tree, callers without EXT4_EX_NOCACHE (e.g.
> ext4_write_begin()) hit ext4_split_convert_extents() -> ext4_find_extent()
> -> ext4_es_cache_extent(), triggering an ES cache conflict warning.
> 
> If ext4_ext_dirty() or ext4_find_extent() fails afterwards,
> ext4_map_create_blocks() skips ext4_es_insert_extent().  This leaves a
> stale unwritten or unreclaimable EXTENT_STATUS_CONVERT_PENDING entry over
> a written extent, causing later reads to return zeros.
> 
> Dropping the entire [ee_block, ee_len) extent from the extent status tree
> instead of only the zeroed subranges would avoid both issues.

Duplicate, I'll take care of this

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=13
