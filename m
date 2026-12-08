Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720910;
	b=O4VuoqGrK2OUt1bcQvJ77yBuxAA9vCuUCCaBq8Q+oD2n3tDdaPd9Y/4EF7KRuaXPZCew
	 Bn3skIZCJCPkjGMuYn84Z9ngajkbiwZd3IL8WSnfKGM5sX3FA3s326Pi4Idt0V42LZj87
	 3toQwb/rM+DEHUsswRZANfP3BtaXeGfsaaNjufuRB5hPvev+IsfcKnAxCJGVh/z46lC7c
	 PU9ete2lVP+bAzZ5FTiqs1Us/SuKv43C+0/nYsub/AMqQpmY6XAwEUDcGRU4LeNsitWRA
	 ds34s8O/lJ23d1YGvPUmxc1eiZ2UTjqgyjiTa0u/KpDteVHqBg+9N3LI2Cp+sPuMGuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720910;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KI1ISb0NOsujNvTnCndlFW6OjqnM3fWKGvEP600g3XY=;
	b=JJ+RBTaTUgaTZ0qI9MtNNeN9QSl3s8UC8L5EPH8IzqGtQG4lrXwcu2U8MRoIDjzg0oKM
	 QZ1z6BBaTn+2odQ3DIs0iMszfFSxCAJsPPfEVDQVRwJGuXvCa9thOn0jA527OLPCYNN1C
	 LTs6Sa5BKKWjXi6HP9EKVUQA3J/cmloQ8HuBtPy+GorHARFN6FA7lSubR9HZzKz4AV+AA
	 t17P0fhXDlb3betl7vclviKE6p0LQ3kVNH3uCZPwb4GlAjzwaMegYGYO26wnb2tHCZ2cX
	 7qmwjF20JrddVZb22Lw0SWt8TvG65bFnLmO4lfm0sJ44imamPwwnPmk9Qfay4eqs2uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="GPu0/Op/";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D70C606A31D;
	Tue,  8 Dec 2026 09:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D70C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GPu0/Op/
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B80LVfp3603695;
	Tue, 8 Dec 2026 09:08:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=KI1ISb0NOsujNvTnCndlFW6OjqnM3f
	WKGvEP600g3XY=; b=GPu0/Op/ltVcwI/TPBjJZ58DWTpRSi4PSIIJ+QX0xV95Ah
	x+zXwlGaICwHWQNjsHH4Ffv5cYCSDml1gCx9jPEywoozUsLl+x9xwPqEHOKm70iR
	LFQMAeMBCue6DvYMRT2REyL2Wi/9UlwW7yNUYMJDp8o3TIdrrMlIZZbRWLE1mUd5
	rrKmH4uQaj5hjXhay8AmCnzJx1GDtFBTlUZO2U0yioGZXKRhtAunOu8viPCZOQMq
	mgNH8ugU7WZhwhl2fYZ1BJxaVGOVeKKKpz7uOYEmSQs5UEiSvBF93ulSoRedRDkh
	pv1BA8BmYIWPowPk5uwNtlRF8vB5zhkUdxHL5Zzg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78u9ph9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:08:14 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88cnNg3029576;
	Tue, 8 Dec 2026 09:08:13 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxsgcj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:08:13 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B898Bbm37683690
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 09:08:11 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A49D320043;
	Tue,  8 Dec 2026 09:08:11 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BB2D220040;
	Tue,  8 Dec 2026 09:08:08 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.214.218])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 09:08:08 +0000 (GMT)
Date: Tue, 8 Dec 2026 14:38:05 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: "Theodore Ts'o" <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
        Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 06/13] ext4: add tracking for unwritten
 to-be-converted ranges in dio write path
Message-ID: <axfI9SSrxrWGPjUn@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com>
 <20261127-ext4-endio-zero-bug-v2-6-4106968e4d15@linux.ibm.com>
 <6bf4e431-c240-4842-ad63-2fcf4689cf8c@huaweicloud.com>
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
In-Reply-To: <6bf4e431-c240-4842-ad63-2fcf4689cf8c@huaweicloud.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXyfXsk7a/MOmP
 gQPabGaigbpAMSzFWsxB/9FnwoNcUO/xK1jytDb7zR6ljxCh4Mmx4wKt29F8IqEhrobWqn8yXqO
 L0IG56m2wODCwXfz+x4pnIWIR4xIrnkzf2nzB+MBJPaUOIpHCk7A430OUd6WaD2dTVfZoj7myhU
 IVbNZPQexGnZI0kuqt5ipQkhEbtP/kVzzs4SF06pOsG+ctaE8IxQxdaEPjJnHd1XGahbTUGjQNW
 fuH2irpFddjKKfn+XuJxXS0NONLXLclgql9En2ylHwWuy/3E3lhwt1OZdYyJodHrFrhd8dPnc8Z
 aBynFV8/OcjH2vx+2gmqQAQNOZD086iSmBwBoO6sX0VFUp3VI+q0sibrnFqFTI9i7GiaAiGwRCh
 aXeOTG8WvwpvZ2fHvzx5gJcOMAQYpKVjPDEwNimD1y/9lPyr04DAIqHTLAosqJU2PcfbDuPkRH9
 cQ/UmwCyJQnPkECEpAg==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b17c8fe cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=8abCpUE7jIta4VInSJ8A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: svmaTDLTv2gweVSNDUi1SnK0W386mdub
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXwNrq5OH0GMDT
 dqWi0DNJFsZQOg05VrWkBlhQABqJ9O51eoLdjDT/HvScsqlSAgUS9aFyOrpiVHF6eYehOqUn4UG
 FKvssVwLmNt9ojenUUezc5fiDcsC5/A=
X-Proofpoint-ORIG-GUID: o9u7gar611dAnxGsgUf4nHzQ_n4z82by
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On Thu, Dec 03, 2026 at 11:37:17AM +0800, Zhang Yi wrote:
> On 11/27/2026 11:10 PM, Ojaswin Mujoo wrote:
> > Make sure dio write paths pass the EXT4_GET_BLOCKS_CONVERT_PENDING flag to
> > track unwritten ranges that are about to be converted. This enables
> > tracking such ranges in extent status. This avoid data corruption by
> > allowing endio extent zeroout code to avoid zeroing over such ranges.
> > 
> > Error note:
> > 
> > Ideally, on an IO error we should clear the CONVERT_PENDING bits since they
> > will not be converted, however, this is not straigh forward in dio. This is
> > because nothing stops parallel overlapping dios to mark the same range as
> > CONVERT_PENDING. If one of those fails, clearing CONVERT_PENDING would be
> > wrong because the other dio is still depending on it.
> > 
> > For simplicitly, we just don't clear it at all on dio errors because:
> > 
> > 1. Clearing unconditionally exposes the range for zeroout corruption that
> > CONVERT_PENDING was designed to solve. Not clearning it is much more
> > forgiving because it just disables zeroout fallback on such ranges.
> > 
> > 2. One sideeffect is that we would end up leaving these stale unreclaimable
> > CONVERT_PENDING es entries but this would be rare and hopefully future IOs
> > would consume the stale CONVERT_PENDING ranges if this happens.
> > 
> > 3. Solving it would require much more intrusive changes to refcount track
> > each CONVERT_PENDING extent status.
> 
> 
> Agreed, this is indeed tricky. Maybe we need to find a steady state to
> clean up these stale pending extents.
> 
> 
> > 
> > Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> > ---
> >  fs/ext4/ext4.h  |  2 ++
> >  fs/ext4/inode.c | 39 +++++++++++++++++++++++++++++++++++++--
> >  2 files changed, 39 insertions(+), 2 deletions(-)
> > 
> > diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
> > index 8cce99d68978..72de06efb4b2 100644
> > --- a/fs/ext4/ext4.h
> > +++ b/fs/ext4/ext4.h
> > @@ -4221,6 +4221,8 @@ extern int ext4_map_blocks(handle_t *handle, struct inode *inode,
> >  			   struct ext4_map_blocks *map, int flags);
> >  extern int ext4_map_query_blocks(handle_t *handle, struct inode *inode,
> >  				  struct ext4_map_blocks *map, int flags);
> > +extern void ext4_clear_convert_pending(struct inode *inode, ext4_lblk_t lblk,
> > +				       ext4_lblk_t len);
> >  extern int ext4_map_create_blocks(handle_t *handle, struct inode *inode,
> >  				  struct ext4_map_blocks *map, int flags);
> >  extern int ext4_ext_calc_credits_for_single_extent(struct inode *inode,
> > diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> > index 3e4c0e1396ab..4aafd0aaea69 100644
> > --- a/fs/ext4/inode.c
> > +++ b/fs/ext4/inode.c
> > @@ -783,6 +783,37 @@ static bool ext4_map_mark_convert_pending(struct inode *inode,
> >  	return ok;
> >  }
> >  
> > +/*
> > + * Drop the convert pending extents in the given range from the extent status
> > + * tree. Convert pending is set when we map an unwritten extent which is
> > + * expected to be converted to written for endio soon. If the IO fails, nobody
> > + * will do that, so just drop the cache.
> > + */
> > +void ext4_clear_convert_pending(struct inode *inode, ext4_lblk_t lblk,
> > +				ext4_lblk_t len)
> > +{
> > +	ext4_lblk_t end = lblk + len - 1;
> > +	struct extent_status es;
> > +
> > +	if (!len)
> > +		return;
> > +
> > +	while (lblk <= end) {
> > +		ext4_lblk_t start, stop;
> > +
> > +		ext4_es_find_extent_range(inode, ext4_es_is_convert_pending,
> > +					  lblk, end, &es);
> > +		if (!es.es_len || es.es_lblk > end)
> > +			break;
> > +		start = max(lblk, es.es_lblk);
> > +		stop = min(end, es.es_lblk + es.es_len - 1);
> > +		ext4_es_remove_extent(inode, start, stop - start + 1);
> > +		if (stop == end)
> > +			break;
> > +		lblk = stop + 1;
> > +	}
> > +}
> > +
> 
> This helper is only used in the error paths in patches 7 and 8, and I'd
> prefer to just remove the extents. Although the extents within this
> writeback range may be concurrently marked as U or W due to concurrent
> fallocate, in theory they should not be in delalloc state, so removing
> them directly should not cause problems. Therefore, I think we may not
> need to be this precise. After all, this is just cleanup on an error
> path, so being a bit coarse should be acceptable, which would make the
> code simpler. What do you think?

Yes that works too and i agree that its simpler. Since we already have
the writeback bit set on the folio range we are about to clear up, we should
ideally not have any delalloc extents.

I'll make the chnage in next revision.

Regards,
ojaswin

> 
> Thanks,
> Yi.
> 
> >  /*
> >   * The ext4_map_blocks() function tries to look up the requested blocks,
> >   * and returns if the blocks are already mapped.
> > @@ -4012,7 +4043,8 @@ static int ext4_iomap_alloc(struct inode *inode, struct ext4_map_blocks *map,
> >  	else if (EXT4_LBLK_TO_B(inode, map->m_lblk) >= i_size_read(inode))
> >  		m_flags = EXT4_GET_BLOCKS_CREATE;
> >  	else if (ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
> > -		m_flags = EXT4_GET_BLOCKS_CREATE_UNWRIT_EXT;
> > +		m_flags = EXT4_GET_BLOCKS_CREATE_UNWRIT_EXT |
> > +			  EXT4_GET_BLOCKS_CONVERT_PENDING;
> >  
> >  	if (flags & IOMAP_ATOMIC)
> >  		ret = ext4_map_blocks_atomic_write(handle, inode, map, m_flags,
> > @@ -4082,7 +4114,10 @@ int ext4_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
> >  		 * especially in multi-threaded overwrite requests.
> >  		 */
> >  		if (offset + length <= i_size_read(inode)) {
> > -			ret = ext4_map_blocks(NULL, inode, &map, 0);
> > +			ret = ext4_map_blocks(NULL, inode, &map,
> > +					      (flags & IOMAP_DAX) ?
> > +					      0 :
> > +					      EXT4_GET_BLOCKS_CONVERT_PENDING);
> >  			/*
> >  			 * For DAX we convert extents to initialized ones before
> >  			 * copying the data, otherwise we do it after I/O so
> > 
> 
