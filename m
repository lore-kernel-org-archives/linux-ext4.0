Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716637;
	b=meguwznbV0UM+RcdLlAqb1TzMTL3pqlGl6FdyqDZpcil3MiosU71udEYc/F5yHRmNB6C
	 7woE/+y6J2Go9MxObGjidn4irOSoAb7TQdz9/tfo1GDL/75tOmAp2Ri1/sslcg/DQKMJt
	 V7Lu6t1XZsQud+QvfNrcDjlwplqA+OQbCwE4j6TbzaXRevKKedunopTB8zTV1oeAweZQM
	 s1FlB6OjXa5xvBt1ZwZta4yEFyMS/DoCOhcpRsh5i6CYBH54pqu9yEs5c8FycC5LBHCsB
	 iKww3KijSUWY53+WNPsorOarR38AW+tIe8u7kFRQjM8Vy0TWFC5SyeFJTy4kGk6MXUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YVVZMPsFkRSpCtzuOFQTp2qhf1eSDQ3W9H6JHW2ZseQ=;
	b=Ck/MMB2NbPu6mFegx8zcE0n4ubST5rkRMrALDyI7qIwoSGeUl1F87FUr4/gHuU+LkGHM
	 x4TGeBc2o9Vrzllgk0t8qRRsH4lOVw6NUuCGL4Sl/j4u7jV3NcuZoWhRcIIhdZi9qLahG
	 42vE5GX2fcMLjcZ/hPHdFY3+6OeyMVf2fyGZSccgHDlyU0ESstne5Z9IGRSVQqXHY4ohc
	 vPgg5eDTEZjpFYBHQ99tF8xRwqi8XpOLJ8q29pia+W9D7u/hRmsL9fQLBBBGqy9b8kFSW
	 Gi0Z61iETvPGFZQm2YPCvKkn2MmSAbAJ/pA3PhC4RwPY5MzkrKZbQfNP+wyuw7D1GCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=i0nnEL5Q;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F46606A33F;
	Tue,  8 Dec 2026 07:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F46606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=i0nnEL5Q
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B805vRr3556809;
	Tue, 8 Dec 2026 07:57:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=YVVZMPsFkRSpCtzuOFQTp2qhf1eSDQ
	3W9H6JHW2ZseQ=; b=i0nnEL5QIM1C5ER7I5HbJqmn7XH2JVQNPAJFm6kKNwzmpF
	dQMegYt5cuv+XNIzKcUdmW0F+O8qBkC2/avp/KqCbCxzxBfVFWXNkDvC6z/vo2wV
	uP4duHUMzAkte6qhjmPK3crtLgpISbx0YxmukCthJB7RF3NiGpAQkcloPuVT0ckv
	dWskXOUe+rrcLtoFC4XTt/zgCnZYwHZT6vcf88CXdqgsJx3SR3wGmP8CS1PYIeZo
	HRQhFtqZ7Q/T40y8Ic/CoD7JCvip02IadYiso23Ndlp1Iwew4ipfL9neshsKmuNd
	kBojQqI4K3ggCbhnM452385rq3Jm07TQqhR9UB1A==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71q9ss1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:57:00 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8320SX2272460;
	Tue, 8 Dec 2026 07:57:00 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavsm3x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:57:00 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B87uw4t51315088
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 07:56:58 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E86D52004B;
	Tue,  8 Dec 2026 07:56:57 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3B85F20043;
	Tue,  8 Dec 2026 07:56:55 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.214.218])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 07:56:54 +0000 (GMT)
Date: Tue, 8 Dec 2026 13:26:52 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: "Theodore Ts'o" <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
        Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 05/13] ext4: add support to track convert pending
 ranges in ext4_map_blocks()
Message-ID: <axe4RN8zVHrPnuYs@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com>
 <20261127-ext4-endio-zero-bug-v2-5-4106968e4d15@linux.ibm.com>
 <3e5119b7-38d0-4ed7-a3d6-64fd8fccc468@huaweicloud.com>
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
In-Reply-To: <3e5119b7-38d0-4ed7-a3d6-64fd8fccc468@huaweicloud.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: Q21u_78eOyg1bc_q6Ss3ogqFHh04VftM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX+cDAPTnBLbNl
 4v2o/KgRgldgfM5GFeKXq2kfPFKYq0MPwZUDs1s8Ue/26NO269dWbxWlR0ZnXkrQiTytjddzEVj
 J7YCLKi+uvcw0ro5ogXCVqY2odJY8BuWKEKmzManTtd8UQFPloyLBudiRcACq+muWU1M+iN/L+a
 o09RUM60oE8SpWHdB5G6elUuEbdB14jwq64xCJ7S34tr1T6mUH0BRv4J6wi4AQE61ATXrnF23Zj
 ozfMYtlQpoWZXz2+m0bGfCX6EplEqUB3GfpDXr2F/sIXe/bCvkAX1Tys2uy53I6OmYjcq5JInr0
 D8+SUSuJyf6YNw59Wg0g2RR1y0/z6VLSuM1TYH5L7nHvoUc7qQGk4cl5L3oZNAZ8N7EVUX1S+4b
 2vA6CKNHZ43QvMW1DipiZO5FHyznoNMec5EexbUkFmLOWyvm9NTgPVgJ5fkmmjVC3yE8Kf1HO6d
 1lMrFSTSPwtIJWfspuw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX8i5GyoyllWw6
 hZkAUhoOC3peiBEki7BOr26xOn92vM36LVCbuaDeIA6YcWF3aa3UtlSlkUinFh/TfdseHpKPaXx
 5nXKfNxkw8JmjqkEeUQwD5fpM1Ct/wk=
X-Proofpoint-GUID: 3kyQQAKaRUxyKvaNFmNBgnNAju9pKaIX
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b17b84c cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=bVL4W4IwKlRGFS4B0tUA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080026

On Wed, Dec 02, 2026 at 07:03:03PM +0800, Zhang Yi wrote:
> On 11/27/2026 11:10 PM, Ojaswin Mujoo wrote:
> > Introduce a new get block flag to indicate that the caller is about to
> > issue IO over unwritten ranges and hence wants them to be marked as
> > convert pending. This allows upcoming changes to query such ranges before
> > trying to zero them out in endio.
> > 
> > We need to be careful to always add the CONVERT_PENDING extent status entry
> > under i_data_sem because the upcoming changes will use that sem to
> > serialize with the endio zeroout path.
> > 
> > Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> > ---
> >  fs/ext4/ext4.h              |  9 ++++++++-
> >  fs/ext4/inode.c             | 23 +++++++++++++++++++++--
> >  include/trace/events/ext4.h |  1 +
> >  3 files changed, 30 insertions(+), 3 deletions(-)
> > 
> > diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
> > index 646c017dda1c..8cce99d68978 100644
> > --- a/fs/ext4/ext4.h
> > +++ b/fs/ext4/ext4.h
> > @@ -748,6 +748,12 @@ struct ext4_new_flex_group_data {
> >   */
> >  #define EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF	0x1000
> >  
> > +/*
> > + * This range will get converted from unwritten to written soon due to endio
> > + * conversion.
> > + */
> > +#define EXT4_GET_BLOCKS_CONVERT_PENDING	0x2000
> > +
> >  /*
> >   * The bit position of these flags must not overlap with any of the
> >   * EXT4_GET_BLOCKS_*.  They are used by ext4_find_extent(),
> > @@ -766,7 +772,8 @@ struct ext4_new_flex_group_data {
> >   */
> >  #define EXT4_EX_QUERY_FILTER	(EXT4_EX_NOCACHE | EXT4_EX_FORCE_CACHE |\
> >  				 EXT4_EX_NOFAIL |\
> > -				 EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF)
> > +				 EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF |\
> > +				 EXT4_GET_BLOCKS_CONVERT_PENDING)
> >  
> >  /*
> >   * Flags used by ext4_free_blocks
> > diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> > index f7fc5fb7e819..3e4c0e1396ab 100644
> > --- a/fs/ext4/inode.c
> > +++ b/fs/ext4/inode.c
> > @@ -750,6 +750,9 @@ int ext4_map_create_blocks(handle_t *handle, struct inode *inode,
> >  
> >  	status = map->m_flags & EXT4_MAP_UNWRITTEN ?
> >  			EXTENT_STATUS_UNWRITTEN : EXTENT_STATUS_WRITTEN;
> > +	if (status == EXTENT_STATUS_UNWRITTEN &&
> > +	    flags & EXT4_GET_BLOCKS_CONVERT_PENDING)
> > +		status = EXTENT_STATUS_CONVERT_PENDING;
> >  	ext4_es_insert_extent(inode, map->m_lblk, map->m_len, map->m_pblk,
> >  			      status, flags & EXT4_GET_BLOCKS_DELALLOC_RESERVE);
> >  	map->m_seq = READ_ONCE(EXT4_I(inode)->i_es_seq);
> > @@ -911,8 +914,17 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
> >  	}
> >  
> >  	/* If it is only a block(s) look up */
> > -	if ((flags & EXT4_GET_BLOCKS_CREATE) == 0)
> > +	if ((flags & EXT4_GET_BLOCKS_CREATE) == 0) {
> > +		if (map->m_flags & EXT4_MAP_UNWRITTEN &&
> > +		    flags & EXT4_GET_BLOCKS_CONVERT_PENDING &&
> > +		    !ext4_map_mark_convert_pending(inode, map)) {
> > +			map->m_flags = 0;
> > +			map->m_len = orig_mlen;
> > +			goto create_retry;
> > +		}
> > +
> >  		return retval;
> > +	}
> >  
> >  	/*
> >  	 * Returns if the blocks have already allocated
> > @@ -934,8 +946,15 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
> >  		    !(flags & EXT4_GET_BLOCKS_CONVERT)) {
> >  			/* Contains EXT4_GET_BLOCKS_CREATE - mark mapped. */
> >  			ret = check_block_validity(inode, map);
> > -			if (!ret)
> > +			if (!ret) {
> > +				if (flags & EXT4_GET_BLOCKS_CONVERT_PENDING &&
> > +				    !ext4_map_mark_convert_pending(inode, map)) {
> > +					map->m_flags = 0;
> > +					map->m_len = orig_mlen;
> > +					goto create_retry;
> > +				}
> >  				map->m_flags |= EXT4_MAP_MAPPED;
> > +			}
> >  			goto out;
> >  		}
> >  	} else if (retval == 0) {
> 
> Hi Ojaswin,
> 
> Regarding the change in ext4_map_blocks(), maybe we can clean it up a
> bit further. The current logic feels a little convoluted. For example,
> something like the following, it would also let us drop the
> ext4_map_mark_convert_pending() helper added in patch 4. What do you
> think?

Hey Zhang,

Sure this consolidates the marking of convert pending to a single site.
If you don't mind, I can pick this patch up with your co-developed-by in
the next revision. Will that be okay?


Regards,
ojaswin

> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 041b7d872604..5d0ba049dabe 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -796,7 +796,6 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
> 
>  	KUNIT_STATIC_STUB_REDIRECT(ext4_map_blocks, handle, inode, map, flags);
> 
> -	map->m_flags = 0;
>  	ext_debug(inode, "flag 0x%x, max_blocks %u, logical block %lu\n",
>  		  flags, map->m_len, (unsigned long) map->m_lblk);
> 
> @@ -821,7 +820,9 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
>  	else
>  		ext4_check_map_extents_env(inode);
> 
> -create_retry:
> +retry:
> +	map->m_flags = 0;
> +	map->m_len = orig_mlen;
>  	/* Lookup extent status tree firstly */
>  	if (ext4_es_lookup_extent(inode, map->m_lblk, NULL, &es, &map->m_seq)) {
>  		if (ext4_es_is_written(&es) || ext4_es_is_unwritten(&es)) {
> @@ -882,36 +883,53 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
>  			goto out;
>  	}
> 
> -	/* If it is only a block(s) look up */
> -	if ((flags & EXT4_GET_BLOCKS_CREATE) == 0)
> +	/* It is only a block(s) look up */
> +	if (!(flags & (EXT4_GET_BLOCKS_CREATE |
> +		       EXT4_GET_BLOCKS_CONVERT_PENDING)))
>  		return retval;
> 
> -	/*
> -	 * Returns if the blocks have already allocated
> -	 *
> -	 * Note that if blocks have been preallocated
> -	 * ext4_ext_map_blocks() returns with buffer head unmapped
> -	 */
> +	/* Got a written or unwritten extent. */
>  	if (retval > 0) {
> -		/*
> -		 * If we need to convert written extent to unwritten or
> -		 * convert unwritten extent to written, continue and do
> -		 * the actual work in ext4_ext_map_blocks().
> -		 */
> -		if (map->m_flags & EXT4_MAP_MAPPED &&
> -		    !(flags & EXT4_GET_BLOCKS_CONVERT_UNWRITTEN))
> -			goto out;
> -		if (map->m_flags & EXT4_MAP_UNWRITTEN &&
> -		    (flags & EXT4_GET_BLOCKS_UNWRIT_EXT) &&
> +		if (map->m_flags & EXT4_MAP_MAPPED) {
> +			/* Return if we don't convert blocks to unwritten. */
> +			if (!(flags & EXT4_GET_BLOCKS_CONVERT_UNWRITTEN))
> +				goto out;
> +			goto create;
> +		}
> +
> +		/* The caller accepts the unwritten mapping as-is. */
> +		if ((flags & (EXT4_GET_BLOCKS_UNWRIT_EXT |
> +			      EXT4_GET_BLOCKS_CONVERT_PENDING)) &&
>  		    !(flags & (EXT4_GET_BLOCKS_CONVERT |
>  			       EXT4_GET_BLOCKS_SPLIT_NOMERGE))) {
> -			/* Contains EXT4_GET_BLOCKS_CREATE - mark mapped. */
>  			ret = check_block_validity(inode, map);
> -			if (!ret)
> +			if (ret)
> +				goto out;
> +
> +			/*
> +			 * If the tree changed since the lookup, the mapping
> +			 * is stale and must be looked up again.
> +			 */
> +			if (flags & EXT4_GET_BLOCKS_CONVERT_PENDING) {
> +				down_read(&EXT4_I(inode)->i_data_sem);
> +				if (map->m_seq !=
> +				    READ_ONCE(EXT4_I(inode)->i_es_seq)) {
> +					up_read(&EXT4_I(inode)->i_data_sem);
> +					goto retry;
> +				}
> +				ext4_es_mark_convert_pending(inode, map->m_lblk,
> +						map->m_len, map->m_pblk);
> +				up_read(&EXT4_I(inode)->i_data_sem);
> +			}
> +
> +			if (flags & EXT4_GET_BLOCKS_CREATE)
>  				map->m_flags |= EXT4_MAP_MAPPED;
>  			goto out;
>  		}
> +	/* Got a hole or delalloc extent. */
>  	} else if (retval == 0) {
> +		if (!(flags & EXT4_GET_BLOCKS_CREATE))
> +			goto out;
>  		/*
>  		 * Do not allocate blocks for holes in the context of
>  		 * data submission path.
> @@ -920,6 +938,7 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
>  			goto out;
>  	}
> 
> +create:
>  	if (!handle) {
>  		handle = ext4_journal_start(inode, EXT4_HT_MAP_BLOCKS,
>  				ext4_chunk_trans_blocks(inode, orig_mlen));
> @@ -949,9 +968,7 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
>  	 */
>  	if (map->m_seq != READ_ONCE(EXT4_I(inode)->i_es_seq)) {
>  		up_write(&EXT4_I(inode)->i_data_sem);
> -		map->m_flags = 0;
> -		map->m_len = orig_mlen;
> -		goto create_retry;
> +		goto retry;
>  	}
>  	retval = ext4_map_create_blocks(handle, inode, map, flags);
>  	up_write((&EXT4_I(inode)->i_data_sem));
> 
> 
> 
> 
