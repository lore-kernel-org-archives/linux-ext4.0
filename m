Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723312;
	b=zhcZ22G+AvDQMeXp+hvbtBwHm0G5skOedNOgD/+XDGxFdPbesUTAEJ31qrKkBSfhY98r
	 41Un3Tm45RjI9FceZdcpePIncXjV615M/RUysDBZpBQ+R46N7wJ5k5DY5A0hsALYBqdVC
	 iy42LK6GUGAPgqNzFXOCLPRAzthVN/XRQuLtr790a31jXG+zv3nMKMExMzqLUxoRC973J
	 uqXe0L+WQtvyetPktH7//SHOHkr82dp+JayFr7Bi0/KUCVe3klwp2KGu+5wdrgLZxIatD
	 8TrxxWXGnz1kES3qAxROGJvzkavfrVzc+LDjtP4+HOH8xQQFX0bp3OgYLGM4XEtDWqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Hm3ELf/M94VpFw3dDdXjpaSoNnKiIBK8npQIbPP5dv4=;
	b=vQNhrHWidqMzF9DiN/LvRZJR/tK992QiAtpkiTeOHezcO0XG9xKGUL6Q4vsYpulkszrb
	 ujAZqjiNycXrj+YkgnbwfJyglOhwQmZvvovjBOMNLBeMFZvMsTzJvMlzQK5aAtPoFhtoV
	 ViHkl7O7Wh8zZQirhuBJKmITbCvOq8Rqi78bZ7k3EIuugvRbOuPZnDj4b9Gz9JoFLpLTo
	 C/r/Ny18vm+J9k29KhVULW0hNl/dRq5KfOciDLxYjiwKGwyXXlXWBnF+rv7NwLATRPX83
	 /FRPmDHL88/rE0t/L6KrxzHqMmWaIz0JQrIme3gCUFMXQhQF6BMhADfSF2hgMgBcaGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bFBbkb9u;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96202606A31D;
	Tue,  8 Dec 2026 09:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96202606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bFBbkb9u
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVYvS1750467;
	Tue, 8 Dec 2026 09:48:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=Hm3ELf/M94VpFw3dDdXjpaSoNnKiIB
	K8npQIbPP5dv4=; b=bFBbkb9ukjD8v/JHxI69TqeIU1CbRvPLqw837gZcg/PIQO
	TWUSWFPDP+nGBSZuiO8QjLd7S+usITgnOmvWJ1+ojPqYALAcQXbK+NJP5f7RhFsr
	/nB/nameCwTM/LwzRyQ/+T+FhUvqedRjI2merkdPrf3m4uvVutSb6WB1Xu07IA2r
	zhWp+/bVwXj1UODWlZN/oEp9//tmhy1KReiTdLi0JUA2G3CAOkttoeBCXNYQQEc9
	uEFI/5RmjnCK8RmQZPRN4rk+l21kutv/yb8ht9/aF0WYt57qwQHr2OP+p2i75YpD
	DCecYOEAd+O6ONhQEiv/2ByZuBGJtrQtebjFgRNg==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7jngj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:48:14 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88PEq32906805;
	Tue, 8 Dec 2026 09:48:13 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpt1d2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:48:13 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B89mBbn53150092
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:48:11 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8591A2004E;
	Tue,  8 Dec 2026 09:48:11 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0D6D620040;
	Tue,  8 Dec 2026 09:48:09 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.214.218])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 09:48:08 +0000 (GMT)
Date: Tue, 8 Dec 2026 15:18:06 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: "Theodore Ts'o" <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
        Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 09/13] ext4: don't zeroout if conv pending ranges are
 present
Message-ID: <axfSVt6mSTWsLPT6@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com>
 <20261127-ext4-endio-zero-bug-v2-9-4106968e4d15@linux.ibm.com>
 <28738cbc-fed9-4637-88aa-64ec9467ef7c@huaweicloud.com>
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
In-Reply-To: <28738cbc-fed9-4637-88aa-64ec9467ef7c@huaweicloud.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX9OGbD1ZiYgkG
 BZAGDsp3cSPSgrDybR2QyOJgzmmcl7z2CB36cZi2dEtuyUg5lhu2QVEzIWfRzG9pvGmuQ8bkYhV
 JzmUnkyrpnic0xurRopTpmivXcP3DX2D2nWhuJ8Mp/t6vwgYyrPhlyuY/ieR5RmRLLPxXnnc3OE
 sKxnNwwuGrHJeVTBJI8Qr4Zwb9r0gUGKyjhdrzGHyfawDE0kwj1RZxSLH9DMY7/SaHE9gvHMU0H
 H6SrVQ3BidRNKeIsLYIU4ocjbdcFebmrNk6ov86QDnDKcySfJ1hwPd532CX1XpixUPxGDoBWd45
 wcGydR1mVfYVKh6dJRc7hHHVNUoITX1A+72lbhq882IJSWmD1jRg+yLT4g7H0gq1hbykbxTt+OG
 iIjmokRzUBvq9phWSSqaaunAEzxwYwwsEHn+/qk83O5RdnazKfFNI8bGwLTL9pkVoEs3n8wu4sZ
 iVxFARrgsMb7KJ9qM6Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX8HEy1rjNxGwY
 8A/l5nU/koO00JHZMpxdE/b7wOzm8DpmwINvJ0K+XW7ITzfTJVfKlJ7lUbS6shH6JoVDKUUi0vL
 NBPfFfV78WMlS2DcYoaWDvOyNtTrZ9Y=
X-Proofpoint-GUID: OI5ejMB09hkU11JRPgtUL3f7Gqr82Bac
X-Proofpoint-ORIG-GUID: rmmLxJYaA9eKvCuHy7n0X6lUTTM9r6qY
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b17d25e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=wTdByeCFJ2zAehGKBDgA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On Mon, Dec 07, 2026 at 02:56:23PM +0800, Zhang Yi wrote:
> On 11/27/2026 11:10 PM, Ojaswin Mujoo wrote:
> > Currently, if ext4 is unable to perform a split due an error in endio, we
> > have a zeroout fallback which zeroes the neighboring ranges if they are
> > unwritten and converts the whole extent to written without splitting.
> > This is helpful to offset any transient endio errors, preventing data loss.
> > 
> > However, there exists a race which was causing us to zeroout valid data.
> > This was as follows:
> > 
> > 1. Make an FS with no reserved to root reserved blocks and fill it
> >    completely.
> > 2. Delete a file so that ext4_sb_info thinks there is free space but
> >    mballoc doesn't have any (until txn is committed).
> > 3. Now when endio kicks in it eventually reaches:
> > 
> > ext4_handle_unwritten_extents
> >   ext4_split_convert_extents
> >     ext4_split_extent
> >       ext4_split_extent_at
> >         ext4_ext_insert_extent
> >           ext4_new_meta_blocks  // extent tree split/grow needs a block
> >             ext4_mb_new_blocks
> >               ext4_claim_free_clusters  // thinks we have free space but
> > 	                                   mballoc has none until txn
> > 					   commit frees it
> >               ext4_mb_regular_allocator
> >                 // return -ENOSPC
> >     // ext4_split_extent fallsback to zeroout
> >     ext4_split_extent_zeroout
> >       // We try to zeroout surrounding unwritten ranges. This code has a
> >       bug where we zero an unwritten extent which could have valid data on
> >       disk whose endio has not yet converted it
> > 
> > The main issue is that zeroout assumes any unwritten extent is valid to
> > zeroout but it could actually be a soon-to-be-converted extent holding
> > valid data. Patches leading up to this patch have added a new extent status
> > cache entry that can indicate such soon to be converted extents.
> > 
> > This patch modfies the zeroout path to query these extents before taking
> > the decision to zeroout or not, hence allowing us to prevent the data
> > corruption.
> 
> Hi Ojaswin,
> 
> This patch looks good, but it seems ext4_ext_convert_to_initialized()
> also needs similar handling, since it may likewise zero the data range
> that is in flight.

Yes, you are right :) I did have that in the back of my mind but forgot
to add it before sending this out.

Regards,
ojaswin

> 
> Thanks,
> Yi.
> 
> > 
> > Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> > ---
> >  fs/ext4/extents.c | 28 ++++++++++++++++++++++++----
> >  1 file changed, 24 insertions(+), 4 deletions(-)
> > 
> > diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> > index 48c36322bbc8..b816e9edb041 100644
> > --- a/fs/ext4/extents.c
> > +++ b/fs/ext4/extents.c
> > @@ -3342,6 +3342,7 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
> >  	uint64_t lblk, pblk, len;
> >  	int is_unwrit;
> >  	int err = 0;
> > +	loff_t map_end, ex_end;
> >  
> >  	depth = ext_depth(inode);
> >  	ex = path[depth].p_ext;
> > @@ -3349,16 +3350,35 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
> >  	ee_len = ext4_ext_get_actual_len(ex);
> >  	is_unwrit = ext4_ext_is_unwritten(ex);
> >  
> > +	map_end = (loff_t) map->m_lblk + map->m_len;
> > +	ex_end = (loff_t) ee_block + ee_len;
> > +
> > +	/*
> > +	 * zeroout is only possible if we don't have range in the extent that is
> > +	 * pending conversion (ie IO is complete and endio conversion is
> > +	 * remaining) This is so that we don't accidentally zeroout a valid data
> > +	 * range we have not yet converted.
> > +	 */
> > +	/* Check left side */
> > +	lblk = ee_block;
> > +	len = map->m_lblk > ee_block ? map->m_lblk - ee_block : 0;
> > +	if (len > 0 && ext4_es_scan_range(inode, &ext4_es_is_convert_pending,
> > +					  lblk, lblk + len - 1))
> > +		return -EINVAL;
> > +
> > +	/* Check right side */
> > +	lblk = map_end;
> > +	len = ex_end > map_end ? ex_end - map_end : 0;
> > +	if (len > 0 && ext4_es_scan_range(inode, &ext4_es_is_convert_pending,
> > +					  lblk, lblk + len - 1))
> > +		return -EINVAL;
> > +
> >  	if (flags & EXT4_GET_BLOCKS_CONVERT) {
> >  		/*
> >  		 * EXT4_GET_BLOCKS_CONVERT: Caller wants the range specified by
> >  		 * map to be initialized. Zeroout everything except the map
> >  		 * range.
> >  		 */
> > -
> > -		loff_t map_end = (loff_t) map->m_lblk + map->m_len;
> > -		loff_t ex_end = (loff_t) ee_block + ee_len;
> > -
> >  		if (!is_unwrit)
> >  			/* Shouldn't happen. Just exit */
> >  			return -EINVAL;
> > 
> 
