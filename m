Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116651;
	b=hvheZL7JxGqAcdQKLZrV5PCMVzRAJncV3ZSwQtoOQ95zjfBPIla1jLdBM9BteYwfhQDk
	 8ZmqWIdSQREibUsPU47IXaQBW2R6oMeq2g0BSakRlFsvXfBXNtLHTYVxEnzJeGxGAkZn0
	 7NNIa9ti/cvw+PoU8uLWwWZMunivKdJPy7uzOpY8lET7+pMxjmcCBS4th7cWfX05XLCyO
	 ZThaCahapIYOpcoMDj92twWKLnDXdM1kRHHL5aHTpm8MT1EJeSEjNNYgnwi1fEXcggs3K
	 kYDBPKn3amhky6+exjl8YqHjDy8uonIP1GNpIHAminVX3dKQj2iWss3ycg1QmpStyTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116651;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CvFRVff74wSJkd/IoGSqETVErFQ/+NXs+tSMExey8lA=;
	b=SaOU7X2cv2VRr1/oDQCNfxJb8qfpW7SoDCeSKZSLRlEq/aKlF6kf0zTlvLKR32a/ienJ
	 05GAlU0yK54wca8Hu69i1Qox7YD9nqR3dRXYEjT4FYAeof1PqoE4iQ/TUZBD/Mist8z4g
	 UiOCqh4kH/b/QHdFkuZvAdlYiLZyGMdabjgebKs+FzQel+WoFsC+mE/jRE0Ws8Klt2V46
	 wQ56Wlxyw2umZW9BIZcZKKIrGgEDRxQvOBIYH/mivy57bBikXCnJvhEs+ZsqDfuOgQjlm
	 xKIfbWvYRZiHXZOzbydjgT4CJNZeiu5TPSUW6AwFXI1waiK0lxGvc28WRnVMWE0qrBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=msr+88TO;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA78606A322
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 12:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA78606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=msr+88TO
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO9UHO5394112;
	Thu, 24 Dec 2026 12:50:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=CvFRVf
	f74wSJkd/IoGSqETVErFQ/+NXs+tSMExey8lA=; b=msr+88TOZ3Rb1URpbzheYG
	b/aLZi1Pud6nHLsGKFU//RK8HPiYOb486xVD7CUFQ0DUoKH3xkL9cCKtV2JkMg9w
	ebaRu86sp5dYjo2WWUDwYE/gk3JwJ1O3zK3WB6d69Iag4nj+APAHqOH+mMd43Cpq
	3F9p3Oz6VgHBZJ35oxMbCxHeJtibAo5lqHsa7G175U1QCL/DW/1Oxk54bt8DtNx/
	9pDEQSA+b9chB9y6s9S0tOJBdacy39tBJnjrlHFYxEJFgpzTy/z8Mo4ge2aGL70v
	4dso3Q7zUvi6mnnyCeW+BrVfnt9lKXUqQANWDPt6GlrmxzMBhqj529L/YP6Mf+ag
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpmeftg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 12:50:48 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO94Hrd909130;
	Thu, 24 Dec 2026 12:50:47 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19qggn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 12:50:47 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BOCoinP51511678
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 12:50:45 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C6E9920043;
	Thu, 24 Dec 2026 12:50:44 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5B08F20040;
	Thu, 24 Dec 2026 12:50:43 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.214.113])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 24 Dec 2026 12:50:43 +0000 (GMT)
Date: Thu, 24 Dec 2026 18:20:40 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH v3 12/14] ext4: add tracepoints for extent split and
 convert
Message-ID: <ay0VIA0i7aA9UUEv@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-12-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280196@kernel.org>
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
In-Reply-To: <sashiko-outbox-280196@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0OSBTYWx0ZWRfX2JjdB31b35O/
 zd0g0JvqWB0fUBpcTQZvFj1cTLyZmPMQqfoI7rhDKvBdtsq2UW6bso+BuYvODDwK3el1pkejVQn
 n6uIIIhdoreYXnoXwng4bi1LvLA/DmWWYYO+L9RaVxcQ3o8+x08zaYf3wqE0b6N8WQU4i1DqMWN
 4WBnr4ewOr3aIPL8IHxNJm83mvp0ZIa7O0j3HNzq810I30cauU9mMliVvquNwQ65LtJKZBmKtES
 T6FH7PItnZAhpJqlIlSARyhZIQLoshL8iq3uCqa3vICfDoFWRb3rRtwgYoSmaw9WLjBW/Sd2G9D
 ekHQ+vZb1/inZRh7Vc0G3d1RHPP5ZhMkRhrM2w4lPABMv3my6t06Gu/Zx3Teh08CNk7lka/7mqN
 K7N/8hN5pXUBXc8yOxumC/MkUQjeT22/rPq6MpRwUuUmO6DweATX9xRcOMkJacAOf95K8bmpYP1
 hK+f1C3zg4jxedbFm+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0OSBTYWx0ZWRfX9jpsn9VOXRRF
 VzdPlQUREQvBK2pZMUAvFEEf8EN92NoN2enTWriZyZw3FEWbqHcWFq14JynRQx1xswsW5hwMQ5I
 KlqAAZsKzW9EFbhZE+WENntOKREjAq8=
X-Proofpoint-GUID: mFzDw2kie2SGAXg0b4DlaXIZ_7_dLCQJ
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b2d1528 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=hOKW5EHSfcSQ6xiiuS4A:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: mFzDw2kie2SGAXg0b4DlaXIZ_7_dLCQJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240049

On Sun, Dec 20, 2026 at 09:05:48AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] ext4: ext4_es_cache_extent_conflict records raw sentinel pblk
>   values
> - [Low] ext4: inaccurate trace_ext4_extent_split() emission in
>   ext4_split_extent()
> --
> 
> commit a18509590f3ab80c6b67389148a0a644095ca36f
> Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> 
> ext4: add tracepoints for extent split and convert
> 
> This commit adds tracepoints to track extent splitting, conversion,
> zeroout fallback, and extent status cache conflicts.
> 
> > diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> > index d0c5f5463bcf9..b7bdbc9385b52 100644
> > --- a/fs/ext4/extents.c
> > +++ b/fs/ext4/extents.c
> 
> [ ... ]
> 
> > @@ -3538,6 +3549,9 @@ static struct ext4_ext_path *ext4_split_extent(handle_t *handle,
> >  			goto try_zeroout;
> >  	}
> >  
> > +	trace_ext4_extent_split(inode, map, ee_block, ee_len, flags,
> > +				unwritten);
> > +
> >  	goto success;
> >  
> >  try_zeroout:
> 
> [Severity: Low]
> Can trace_ext4_extent_split() fire when no split actually happened, and be
> skipped when a partial split did?
> 
> Callers of ext4_split_convert_extents() pass an unclamped map->m_len when
> converting across multiple extents.  When map->m_lblk == ee_block and
> map->m_len > ee_len, the fast path misses and ext4_split_extent_at() exits
> early on split == ee_block, yet trace_ext4_extent_split() still fires.
> 
> Conversely, when map lies strictly inside the extent and the first
> ext4_split_extent_at() succeeds while the second fails, jumping to
> try_zeroout skips trace_ext4_extent_split() even though the extent was
> already split on disk.

I'll fix this to only fire if we actually split.

> 
> [ ... ]
> 
> > diff --git a/include/trace/events/ext4.h b/include/trace/events/ext4.h
> > index fb18fdcb30034..20f1bf7b5ae28 100644
> > --- a/include/trace/events/ext4.h
> > +++ b/include/trace/events/ext4.h
> > @@ -2273,6 +2273,50 @@ DEFINE_EVENT(ext4__es_extent, ext4_es_cache_extent,
> >  	TP_ARGS(inode, es)
> >  );
> >  
> > +TRACE_EVENT(ext4_es_cache_extent_conflict,
> > +	TP_PROTO(struct inode *inode, ext4_lblk_t lblk, ext4_lblk_t len,
> > +		 ext4_fsblk_t pblk, unsigned int status,
> > +		 struct extent_status *conflict_es),
> 
> [ ... ]
> 
> > +	TP_fast_assign(
> > +		__entry->dev		= inode->i_sb->s_dev;
> > +		__entry->ino		= inode->i_ino;
> > +		__entry->lblk		= lblk;
> > +		__entry->len		= len;
> > +		__entry->pblk		= pblk;
> > +		__entry->status		= status;
> > +		__entry->conflict_lblk	= conflict_es->es_lblk;
> > +		__entry->conflict_len	= conflict_es->es_len;
> > +		__entry->conflict_pblk	= ext4_es_pblock(conflict_es);
> > +		__entry->conflict_status = ext4_es_status(conflict_es);
> > +	),
> 
> [Severity: Low]
> Should ext4_es_cache_extent_conflict use ext4_es_show_pblock() instead of
> recording raw pblk and ext4_es_pblock(conflict_es)?
> 
> Callers such as ext4_cache_extents() pass ~0 as pblk for holes, and cached
> hole or delayed entries in conflict_es have ext4_es_pblock() equal to
> ~ES_MASK, emitting raw sentinel values instead of 0.  All other ext4_es_*
> tracepoints normalize unmapped extents with ext4_es_show_pblock().

Sure, I'll fix this

> 
> Since ext4_es_cache_extent() already populates newes with
> ext4_es_store_pblock_status(), passing &newes and &chkes and using
> ext4_es_show_pblock() on both would keep the trace output consistent.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=12
