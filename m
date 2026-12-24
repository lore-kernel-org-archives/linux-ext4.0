Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111569;
	b=qoefqM2KnWvc+VoJEG5II6u8b3SN2kknpYvYfnCP2liGoO+ru8/tzchHliCFJMAWD7AR
	 gZ7Nl6onMAGODuHgEAkpV2UjQZipK/7rGganxF3KMeDbSURDkjPl3nv2rA7Rg4xhFV6+U
	 8b6I47YAXQVIjN6eZzCGxPsuRY3RJYZmBok24x00f5dcyxXQxjaAUFMnKA+xHoL0DHyEJ
	 8Qi2w52V2OSCW1qIEGtFM2Avr2C0wWxUzLZv1w1y7f0maTuyDNT15GW3+TMHvpXi1FX+M
	 uubflIqLExwzlX+E1bb0SWUa5vLMyV4lqMlHoJNN69crpzkPa4GlKvkZMVYgsKTg0AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111569;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=R8KeTleoTdY15zvtPml8cmsDClEZkO8po6Ec7fU8M2Y=;
	b=RWF2SigaNEhq42XY6S3K2/sR4Jeh434CrLb0KiZQHzFcw19jWRJABy3lTYjYAuFih8U0
	 /d5B0Oebv5PemduDzRdZyQWRupbbucfQzeLVZwbLLnJUbOXlbHbwBdH6kPw7fyn0enZB6
	 cdTUn+H+WvKZ41jYBaTOk66Z9nVYq0pN0cd9RTxGRCN5vUGwRiE/+7dWP6LoYhb2xVRic
	 Iuy4kvklzY2Z9SO9Dm4wmPdzE0bxm+yu1hpgEjhTCUJRZBFoEhyap0Vz3o01yIyEGpOBj
	 vtHMd6GF+qX1bDXUYkJhrefBNulFJXpgIrDPDtVWShPHXPosSsrpiWaHviFChRK9o3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cpU+j3Kx;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97A9606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 11:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A97A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cpU+j3Kx
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO9UIDx2059121;
	Thu, 24 Dec 2026 11:26:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=R8KeTl
	eoTdY15zvtPml8cmsDClEZkO8po6Ec7fU8M2Y=; b=cpU+j3Kxlo9AF9vo23rSJx
	wCQ0JMV93dgNIiui2BLcGV3tR0frMWK/9CV6MxXJtC/K4u3t6zuWdBcXaYTEHm/Q
	l4ck9/97NKGHwqauc6XMeDDqWqs4yEZj5iHxU4mbBtovnTEfPg7jTDFHubqOe5yj
	Vx2UipFe+gw8OGswQzecBwFkXspBqorJrKizDKCVSTLm2gGKnX0L8ZapIZzeBCM+
	2WNCqUqKkbvbR3xyX+HvQjYOjJrmhA8J75v+E/YY6taynfVs+nhxuM+BTsVw6eI2
	iRAGCsP5QX7ElG3lWt7vlhSEHJaT+WjUSpWaX+iSvoEE3FqvYZK7yLQ0foo3lkng
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uf33e5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 11:26:04 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO94S9c520246;
	Thu, 24 Dec 2026 11:26:04 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rh7uq5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 11:26:04 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BOBQ2DG52035878
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 11:26:02 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F37F820043;
	Thu, 24 Dec 2026 11:26:01 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9523520040;
	Thu, 24 Dec 2026 11:26:00 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.214.113])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 24 Dec 2026 11:26:00 +0000 (GMT)
Date: Thu, 24 Dec 2026 16:55:57 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH v3 10/14] ext4: add tracking for unwritten
 to-be-converted ranges in iomap buffered path
Message-ID: <ay0BRSwxYfVEugbu@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-10-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280198@kernel.org>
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
In-Reply-To: <sashiko-outbox-280198@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfX54oFmLxW96YX
 AJrpQi8FzknNQlnKgHV+ahQ1RnckphP7UGxv2k+B7iZ2vBaMfJfwqs1XI309v2kyZF0EWM70++F
 MkpqM4vLGFvvp4OlsSOYYLAsCyPiWxeYuEFy34PZ2xklOJS44Zu+GYmlGUJBx3nrbwlOZlkzojF
 EfpKys7TvkJY5D65jS1ad4y50HUgG5XF+fPGWr84dMnygLj2Ve7aCelRvvmmUjw2+/5g6eujQ1Y
 uxq/KtBNft+ROCZfLu+ar1x0d+NLPpI3rcSfPMc6WdDEqr6ZzfcRi/yi6sYvCR/8EBY8BDjktPB
 sQ3aBSPThnymO8QqSuqDcyXr8kZhPS/OTd7T/G/wRsWzpjB4eFzju//3gfxzL/b0hgAWwokSq56
 LEcQTEgVp0BwY5mHmKgGQZojXAwzax21KcZhvcQm/+TOVGtIlHqz6pQj60DMUqihWERlPwShOwy
 nFfZRj63HmUG9H1aGZA==
X-Proofpoint-ORIG-GUID: vWyFyNBKPdRxtqtgzDxIIw9TSVjWUCXq
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2d014c cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=HqD_HDhqlHWl3I_MWFYA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MyBTYWx0ZWRfX+761wJ/jm913
 JLN5eECQPnfzbe3mdC1bvFp67QqeHT9R7wRweSwao9uT3ZWcrsfXT81aGEqAUuntzs2fKZ0yIt/
 nrfwVFt/2HOuBPNMmkTcW/RT6AkBRB4=
X-Proofpoint-GUID: vWyFyNBKPdRxtqtgzDxIIw9TSVjWUCXq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240043

On Sun, Dec 20, 2026 at 09:10:49AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] ext4: ext4_iomap_clear_convert_pending() clears active DIO
>   CONVERT_PENDING
> - [High] ext4: ext4_iomap_clear_convert_pending() triggers GFP_KERNEL
>   NOFAIL reclaim
> - [Medium] ext4: per-ioend lock and ES tree churn in
>   ext4_iomap_writeback_submit()
> --
> 
> commit 3c7c22849e5ca391fd338afd9bb7c1b143f8f84f
> Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> 
> ext4: add tracking for unwritten to-be-converted ranges in iomap buffered path
> 
> This commit marks unwritten ranges in the extent status tree as convert
> pending before submitting buffered iomap writeback ioends, and removes those
> extent status entries on completion errors.
> 
> > diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> > index 7650c02cba67f..1f668aeda4d6e 100644
> > --- a/fs/ext4/inode.c
> > +++ b/fs/ext4/inode.c
> > @@ -4498,6 +4498,38 @@ static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
> >  	return ret;
> >  }
> >  
> > +/*
> > + * Mark the unwritten blocks covered by @ioend as convert pending in the extent
> > + * status tree.
> > + */
> > +static int ext4_iomap_mark_convert_pending(struct inode *inode,
> > +					   struct iomap_ioend *ioend)
> > +{
> > +	u8 blkbits = inode->i_blkbits;
> > +	ext4_lblk_t lblk = ioend->io_offset >> blkbits;
> > +	unsigned int len = EXT4_MAX_BLOCKS(ioend->io_size, ioend->io_offset,
> > +					   blkbits);
> > +	struct ext4_map_blocks map;
> > +	int ret;
> > +
> > +	while (len) {
> > +		map.m_lblk = lblk;
> > +		map.m_len = len;
> > +		ret = ext4_map_blocks(NULL, inode, &map,
> > +				      EXT4_GET_BLOCKS_CONVERT_PENDING |
> > +				      EXT4_GET_BLOCKS_IO_SUBMIT |
> > +				      EXT4_EX_NOCACHE);
> > +		if (ret < 0)
> > +			return ret;
> > +		/* Blocks under writeback cannot be a hole. */
> > +		if (WARN_ON_ONCE(!ret))
> > +			return -EFSCORRUPTED;
> > +		lblk += ret;
> > +		len -= ret;
> > +	}
> > +	return 0;
> > +}
> > +
> >  static int ext4_iomap_writeback_submit(struct iomap_writepage_ctx *wpc,
> >  				       int error)
> >  {
> > @@ -4507,6 +4539,15 @@ static int ext4_iomap_writeback_submit(struct iomap_writepage_ctx *wpc,
> >  	unsigned int blocksize = i_blocksize(inode);
> >  	loff_t pstart, plen;
> >  
> > +	/*
> > +	 * The unwritten blocks are about to be written. Mark them convert
> > +	 * pending before the I/O is submitted so that endio doesn't zeroout the
> > +	 * range.
> > +	 */
> > +	if (!error && (ioend->io_flags & IOMAP_IOEND_UNWRITTEN) &&
> > +	    ioend->io_size)
> > +		error = ext4_iomap_mark_convert_pending(inode, ioend);
> 
> [Severity: Medium]
> Will calling ext4_iomap_mark_convert_pending() on every unwritten ioend
> submission add lock contention and extent status tree churn to buffered
> writeback?
> 
> Previously, ext4_iomap_map_writeback_range() cached the extent in wpc->iomap
> and subsequent ioends submitted without extent lookups or locking.  Now
> every newly allocated or fallocated ioend runs ext4_map_blocks() while
> iomap_add_to_ioend() holds folio_lock on the next dirty folio.
> 
> Each call takes down_read(&ei->i_data_sem), contending with concurrent
> ext4_iomap_finish_ioend() completions that take down_write(&ei->i_data_sem)
> and bump i_es_seq, causing retries.  It also takes write_lock(&ei->i_es_lock)
> to split the cached unwritten entry into unreclaimable convert-pending nodes.
> 
> On single-extent files, replacing the sole shrinkable extent drops
> i_es_shk_nr to zero and takes the global sbi->s_es_lock synchronously during
> submission.  On bigalloc+delalloc mounts, __ext4_es_insert_extent() also
> runs __revise_pending() under i_es_lock on every ioend unnecessarily.
> 
> [ ... ]

Right, this is a duplicate of previous reports. I'll benchmark this and
see the impact

> 
> > diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
> > index 1d1cd1362c464..01fcab79cefc3 100644
> > --- a/fs/ext4/page-io.c
> > +++ b/fs/ext4/page-io.c
> > @@ -671,6 +671,31 @@ static int ext4_iomap_wb_update_disksize(handle_t *handle, struct inode *inode,
> >  	return ret;
> >  }
> >  
> > +/*
> > + * The unwritten range of a failed ioend is marked convert pending before the
> > + * I/O is submitted but will not be converted and must be cleaned up. For
> > + * simplicity, we just drop every extent status entry in the range rather than
> > + * hand picking only the convert pending ones. This is safe because no delalloc
> > + * extent can exist here since the range is under folio writeback.
> > + *
> > + * As this is a pure extent status cache change, i_data_sem shared should be
> > + * enough.
> > + */
> > +static void ext4_iomap_clear_convert_pending(struct iomap_ioend *ioend)
> > +{
> > +	struct inode *inode = ioend->io_inode;
> > +	u8 blkbits = inode->i_blkbits;
> > +
> > +	if (!ioend->io_size)
> > +		return;
> > +
> > +	down_read(&EXT4_I(inode)->i_data_sem);
> > +	ext4_es_remove_extent(inode, ioend->io_offset >> blkbits,
> > +			      EXT4_MAX_BLOCKS(ioend->io_size,
> > +					      ioend->io_offset, blkbits));
> > +	up_read(&EXT4_I(inode)->i_data_sem);
> > +}
> 
> [Severity: High]
> Can ext4_iomap_clear_convert_pending() strip an active direct I/O write's
> EXTENT_STATUS_CONVERT_PENDING entry and let endio zeroout corrupt its data?
> 
> Mmap write faults in ext4_page_mkwrite() only hold
> filemap_invalidate_lock_shared() without i_rwsem or inode_dio_wait(), so
> buffered writeback can overlap an in-flight aligned async direct I/O write
> on the same unwritten extent:
> 
> CPU0 (direct I/O)                 CPU1 (mmap + writeback)
> ext4_dio_write_iter()
>   ext4_iomap_begin()
>     ext4_map_blocks(...PENDING)
>   submit async bio
>                                   ext4_page_mkwrite()
>                                     dirty folio on same blocks
>                                   ext4_iomap_writepages() fails
>                                   ext4_iomap_finish_ioend()
>                                     ext4_iomap_clear_convert_pending()
>                                       ext4_es_remove_extent()
>                                         <-- clears direct I/O entry
> adjacent endio converts extent
>   ext4_ext_convert_to_initialized()
>     ext4_issue_zeroout()          <-- zeroes active direct I/O blocks
> 
> Writeback failure does not require a storage error; ENOSPC on a later
> delalloc folio passes an error into ext4_iomap_writeback_submit(), skipping
> ext4_iomap_mark_convert_pending() while still running
> ext4_iomap_clear_convert_pending() on completion.

Duplicate.

> 
> > @@ -736,6 +761,8 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
> >  			 inode->i_ino, ret);
> >  	}
> >  out:
> > +	if (ret && (ioend->io_flags & IOMAP_IOEND_UNWRITTEN))
> > +		ext4_iomap_clear_convert_pending(ioend);
> >  	iomap_finish_ioends(ioend, ret);
> >  }
> 
> [Severity: High]
> Can ext4_iomap_clear_convert_pending() trigger GFP_KERNEL | __GFP_NOFAIL
> reclaim while holding i_data_sem and PG_writeback on rsv_conversion_wq?
> 
> At out:, no journal handle or memalloc_nofs_save() scope is active and
> PG_writeback is still set.  When a failed ioend splits a wider merged
> EXTENT_STATUS_CONVERT_PENDING extent, ext4_es_remove_extent() falls back on
> GFP_ATOMIC failure to __es_alloc_extent(true) (GFP_KERNEL | __GFP_NOFAIL):
> 
> CPU0 (rsv_conversion_wq)          CPU1 (direct reclaim)
> ----                              ----
> down_read(&ei->i_data_sem)
>                                   fs_reclaim_acquire()
> fs_reclaim_acquire()
>                                   down_write(&ei->i_data_sem)
> 
>  *** DEADLOCK ***
> 
> CPU0: ext4_iomap_finish_ioend() -> ext4_iomap_clear_convert_pending() ->
>       ext4_es_remove_extent() -> __es_alloc_extent(true)
> CPU1: prune_icache_sb() -> evict() -> ext4_evict_inode() -> ext4_truncate()
> 
> Because rsv_conversion_wq is a single-active WQ_MEM_RECLAIM workqueue,
> reentering __GFP_FS/__GFP_IO reclaim here can hang all writeback completions
> on the filesystem.  Running the cleanup under memalloc_nofs_save() after
> iomap_finish_ioends() (using the local inode, pos, and size) would avoid it.

Duplicate. I'll add a nofs context here.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=10
