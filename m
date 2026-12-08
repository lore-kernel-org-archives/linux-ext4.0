Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723897;
	b=lfyZpTBKLQcLCQ2SoVebMfDNrPnE911vdcJfwpv0cPFvIdSg+Ce7VtL22RWz5ZuICzkN
	 U3kui5uam9WoK4JDOjRglT001516qdeX9yG38XNAgSgeLpOu2RbdjtjDO61L/yQeTi3q4
	 fIUfC451glsaw9n4ek7AVg0bu+jUHdDZLX8lp97YGNvy+bT5Wm3wd70iE63WOgqdsW2HG
	 5+zGBzpT0EpMf1XngqZY7eqMMa1NTZirwfiniatWpHWt9o3DV6b8KGgrseGoap1JTNds+
	 7mGK8OSFC0Wqy4fWRz7bq76QEZnJA+tzWnv5VRgtDlD0mmDEjUBib7Wtv4feBWSrgOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XCdLjCepNGBu0bQyaPUWT14Lk8Ff/iWUQTVfXXPY1j0=;
	b=2Cq/J3qO5UDOZ8s73AjK9P8tKI/BZRorflxNoCwvZK0BfqFJlFVdNVDhLBVxaafjcqCW
	 Xqhts2x+lp0HUT3Ert01Zcr3Yb8QR+09/H2zNLv3rvZvJGMxhx3LJYLOW2J00NwwjywuY
	 uhST/SAbv3/NxFUGMmi7KOwieipZacG/RCIa1pVyHMxfCF2ziSphgTTJAlgxglUAYFkf6
	 i7UQZLrcEY2keFrqlwHw0FBMGaBZEXO+waz+zNmLZnwQFnEtrNxXXZ2o+mBw0xlr8K+nZ
	 GQSAiBg9WnRaN5poMLB0Dza+ywzeMsNfLC1ngZoYpOQ9ubde9pd/LOc1h83v1S00x5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jOZNHZkt;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B0AE606A31D;
	Tue,  8 Dec 2026 09:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B0AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=jOZNHZkt
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUqqd1381882;
	Tue, 8 Dec 2026 09:57:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=XCdLjCepNGBu0bQyaPUWT14Lk8Ff/i
	WUQTVfXXPY1j0=; b=jOZNHZktktUHb/rK29hfGD7n+fLRiF+rxkYMooaqlSpvKF
	KFZAFOC2GxvkQ5mM0XOE/CRbd8WoFishkns7QMSGtGpAlvuaTAcO7rY3fo6g3jxa
	N9yj+Ef6FrxKZFEy7WCrufIjK7lgfW52S0Ue5zK2Bpr1l6TmJYpDcRwsNJgJSUcV
	28bx199usFq2CeQxEyntu+K9J9gJQs1aLRM0Jk11dZpnQ3uxkA0y7NHlfPVsfJAi
	k/EJLnlL/U+2I2Qxy0S4Vf+yHTpWAp+ZPHClwGp4ByIRdky2xh6mSTt6SItuLDlU
	/J1eqMDRmbpqcbkZl/T7FWL6OFTuAxIGzW7EWY0A==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qnj5p-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:57:57 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88ZZgd2906815;
	Tue, 8 Dec 2026 09:57:56 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpt20d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:57:56 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89vs9M7799172
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:57:54 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B06EA20043;
	Tue,  8 Dec 2026 09:57:54 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1F6BF20040;
	Tue,  8 Dec 2026 09:57:52 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.214.218])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 09:57:51 +0000 (GMT)
Date: Tue, 8 Dec 2026 15:27:49 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: "Theodore Ts'o" <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
        Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 10/13] ext4: add tracepoints for extent split and
 convert
Message-ID: <axfUneWlKyvBc54V@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com>
 <20261127-ext4-endio-zero-bug-v2-10-4106968e4d15@linux.ibm.com>
 <a9181b5d-dcab-4bc1-a1f1-f1cd9d7146fa@huaweicloud.com>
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
In-Reply-To: <a9181b5d-dcab-4bc1-a1f1-f1cd9d7146fa@huaweicloud.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: bGEWNkABuS3eQWsNWoQbCmZ9gDkI_0lr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX4QSgN4lweJWp
 5cIej5+0aFUDMSjTfzImZ87GoPyXTx/egTXweYEFlxu+RP71kAv4pntEabWUyZqbT44X3X+fL5Y
 qiQLHg/EgQWB9136Ni1/9W/2ACtcPXcY5R3eOjJgpzpz89YUbHz9XQ3Uhctiue79eI3o19+3FpX
 MvkwKANVMCHXNR3O2z1JNuqqdBgSMrPNj2rxZy2yzgRmkIf8Ts45VCjvHw7p7/vw2NRtLbCYSC4
 ANFOZ7kAstdrtYxyck/zTLg3S5UzhA2vtAIO51oTpzaqYd6cZwSo6JZFEMwHNqueoLOHpwQzrPt
 rt0LOhUPt8GSukTKpUWqkTfN5DK6QKS6gzTGv4AIauWJu+c1+o1As8z1Nr8he0wB15RJQAoWSWq
 azmbPXGL3lMpqO9q2louItoNU1MNcruKytX53U6LH8/uQQTsFs7Siqu/7INyYZC+SuADHvtxB7O
 u3ItDeSiyVVJkNta69g==
X-Proofpoint-ORIG-GUID: V94YaS8D9-WzWdhuSFf7wAHoobk-qsdl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX+u4RpDFGKUTT
 A8eseNaEtUFsM/fz5lQPJokh2YonVRCP1/6QIVy1Axh44DO7yb+P4dU10i2yLqgZo2fuAFRB04u
 Pp8Dt7Wtpp/iSWix87zJrZpgG9CB01g=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b17d4a5 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=LHXf7TEXL4xZiHKTrRMA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On Thu, Dec 03, 2026 at 04:02:10PM +0800, Zhang Yi wrote:
> On 11/27/2026 11:10 PM, Ojaswin Mujoo wrote:
> > Add some useful tracepoint to track how the extent split, conversion and
> > zeroout fallback behave. Also add a tracepoint to track conlicts in extent
> > status cache.
> > 
> > Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> > ---
> >  fs/ext4/extents.c           |  29 +++++++
> >  fs/ext4/extents_status.c    |   2 +
> >  include/trace/events/ext4.h | 189 ++++++++++++++++++++++++++++++++++++++++++++
> >  3 files changed, 220 insertions(+)
> > 
> > diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> > index b816e9edb041..0f5d9f3c42a9 100644
> > --- a/fs/ext4/extents.c
> > +++ b/fs/ext4/extents.c
> > @@ -3390,6 +3390,10 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
> >  			pblk = ext4_ext_pblock(ex);
> >  			err = ext4_issue_zeroout(handle, inode, lblk, pblk,
> >  						 len);
> > +			trace_ext4_extent_zeroout(inode, ee_block, ee_len,
> > +						  ext4_ext_pblock(ex),
> > +						  is_unwrit, lblk, pblk, len,
> > +						  err);
> >  			if (err)
> >  				/* ZEROOUT failed, just return original error */
> >  				return err;
> > @@ -3402,6 +3406,10 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
> >  			pblk = ext4_ext_pblock(ex) + (map_end - ee_block);
> >  			err = ext4_issue_zeroout(handle, inode, lblk, pblk,
> >  						 len);
> > +			trace_ext4_extent_zeroout(inode, ee_block, ee_len,
> > +						  ext4_ext_pblock(ex),
> > +						  is_unwrit, lblk, pblk, len,
> > +						  err);
> >  			if (err)
> >  				/* ZEROOUT failed, just return original error */
> >  				return err;
> > @@ -3421,6 +3429,9 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
> >  		len = map->m_len;
> >  		pblk = ext4_ext_pblock(ex) + (map->m_lblk - ee_block);
> >  		err = ext4_issue_zeroout(handle, inode, lblk, pblk, len);
> > +		trace_ext4_extent_zeroout(inode, ee_block, ee_len,
> > +					  ext4_ext_pblock(ex), is_unwrit,
> > +					  lblk, pblk, len, err);
> >  		if (err)
> >  			/* ZEROOUT failed, just return original error */
> >  			return err;
> > @@ -3519,6 +3530,9 @@ static struct ext4_ext_path *ext4_split_extent(handle_t *handle,
> >  			goto try_zeroout;
> >  	}
> >  
> > +	trace_ext4_extent_split(inode, map, ee_block, ee_len, flags,
> > +				unwritten);
> > +
> >  	goto success;
> >  
> >  try_zeroout:
> > @@ -3882,6 +3896,9 @@ static struct ext4_ext_path *ext4_split_convert_extents(handle_t *handle,
> >  	struct ext4_extent *ex;
> >  	struct ext4_extent converted_ex;
> >  	unsigned int ee_len;
> > +	ext4_lblk_t old_ee_block;
> > +	unsigned int old_ee_len;
> > +	bool old_unwrit;
> >  	int split_flag = 0, depth, err = 0;
> >  	bool did_zeroout = false;
> >  
> > @@ -3897,6 +3914,9 @@ static struct ext4_ext_path *ext4_split_convert_extents(handle_t *handle,
> >  	ee_block = le32_to_cpu(ex->ee_block);
> >  	ee_len = ext4_ext_get_actual_len(ex);
> >  
> > +	trace_ext4_split_convert_enter(inode, map, ee_block, ee_len, flags,
> > +				       ext4_ext_is_unwritten(ex));
> > +
> >  	/* No split needed */
> >  	if (ee_block == map->m_lblk && ee_len == map->m_len)
> >  		goto convert;
> > @@ -3933,6 +3953,10 @@ static struct ext4_ext_path *ext4_split_convert_extents(handle_t *handle,
> >  		if (err)
> >  			goto err;
> >  
> > +		old_ee_block = le32_to_cpu(ex->ee_block);
> > +		old_ee_len = ext4_ext_get_actual_len(ex);
> > +		old_unwrit = ext4_ext_is_unwritten(ex);
> > +
> >  		if (flags & EXT4_GET_BLOCKS_CONVERT)
> >  			ext4_ext_mark_initialized(ex);
> >  		else if (flags & EXT4_GET_BLOCKS_CONVERT_UNWRITTEN)
> > @@ -3952,6 +3976,11 @@ static struct ext4_ext_path *ext4_split_convert_extents(handle_t *handle,
> >  		if (err)
> >  			goto err;
> >  		ex = &converted_ex;
> > +
> > +		trace_ext4_extent_convert(inode, map, old_ee_block, old_ee_len,
> > +				old_unwrit, le32_to_cpu(ex->ee_block),
> > +				ext4_ext_get_actual_len(ex),
> > +				ext4_ext_is_unwritten(ex), flags);
> 
> This looks a bit odd here. You defined three temporary variables, but
> old_ee_block and old_ee_len are actually the same as the values obtained
> from the latest ex. I guess you probably wanted to print the extent
> information before the conversion and the extent information after the
> conversion and merge (if it happens), right?

So I mostly want to show the old extent and how it got converted. I
didn't want to include the merged extent's information since that was
confusing me when I was debugging some stuff, but then in some other
cases the merged extent might be more useful. 

I did end up moving this code around a bit hence it is messy, I'll
refactor the variables and the trace text for better clarity.

Thanks,
ojaswin

> 
> Thanks,
> Yi.
> 
> 
> 
