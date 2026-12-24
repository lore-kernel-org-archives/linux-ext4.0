Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115229;
	b=BiCF8ERpaGKG7pOjUimuz2bpQHGKaxLlQ6/EfbXvgoRJmWVmnvw82MXheulH3oKwoBMs
	 lnVo1nFRzTH9dy9AER3RzQg4CGSfM9CVTysx4spVztXY4/dP8R4/Lx/RVzJuq1oDmUL75
	 l8TEe1ecwE/MAthe37fktut3PhTieYfyDZX47J8t9Nd4iHt3uyLgFndQZJ7K40V35tF4t
	 CKky8/uB1n++vlMip2BbnjX8ILIgZyO2vdU3sjUdfQTQNRJBXRKcF7vlx+1330oTzC/Xa
	 TdVO20vfHaX2cP83DgJL9+fkqO2r4g4PezjJpy0PTd/B5lZ0QzPfQBrdSllX9dgpCzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115229;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ub4M4iqFefkIMGFQW7dUHmSf3xFNuFxyPqlWFNmwSOQ=;
	b=rDg3XPoHjkJCW+2vZZccbIPeOm/w37u695C6NV9AkM4CKIW17evl2eWXvguEnqBjVcrV
	 AJWRv4Zmjg1/hf+kdBCi9hHxrRm3xzN1Q2zNG84egMOuZr0deSBj5t5EH124igB7Mnx9q
	 zDkE7YnQupiB23Y6TpYOAP7VAgEBt6gcdFZeCx8Gg5hKtjLzRtkDN3ZxMwpJM5ofInW5H
	 xX7hhu6wAU179Q5VWWzOioxd43oTZmh+735KcVxTx3M6HMiZdgNdzHK6CfI61CQKdUslI
	 Q5nEE48NMdikEMrBBPYQ4XXioz6Ziddp54wg3/n8ZIgZIVGhA3sbU+Lqy65yi6c3tNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lXeus406;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A782606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 12:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A782606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lXeus406
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO9UOJx2059235;
	Thu, 24 Dec 2026 12:27:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Ub4M4i
	qFefkIMGFQW7dUHmSf3xFNuFxyPqlWFNmwSOQ=; b=lXeus4068+QvjwfkbL62nt
	+bzisuIkUC7Z9mGlIoGTHWtPmc3c26ThG1ZA44DdBamqFSxAkiCiIlLEb2zKj0EV
	dQiEs+3nGzZnc2qUm1c3rlXMYjUUiM9LREuILOw7a5tBtCiReRO6y8BcOz3NJBZT
	WLXTyHSW5agFZS2wwZfXgFSv/MazhfEPdjI9XTQoNJI3JkRdAj2pgconCb2ldpXY
	oS1LvhXLvTexf71bahzn8zEsiFuoyBnDHlJTgRf7OfSOvG8x8c9falsRhJPCNBQr
	KkXYXhovGspqYsuuXKmhdsPQabrZ7qKxBwS4pnlE8cGNRHGdkdIeXxIQN/E//2FQ
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uf38s1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 12:27:05 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO94L5k3589838;
	Thu, 24 Dec 2026 12:27:05 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqw5g6m83-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 12:27:04 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BOCR3Ue52035970
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 12:27:03 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1DAA320043;
	Thu, 24 Dec 2026 12:27:03 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A75BD20040;
	Thu, 24 Dec 2026 12:26:51 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.214.113])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 24 Dec 2026 12:26:51 +0000 (GMT)
Date: Thu, 24 Dec 2026 17:56:48 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH v3 11/14] ext4: don't zeroout if conv pending ranges are
 present
Message-ID: <ay0PiImaYPTY0P36@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-11-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280210@kernel.org>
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
In-Reply-To: <sashiko-outbox-280210@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NyBTYWx0ZWRfX2o/AtEDU7cmF
 ADlQDQxS+UDi05yJsRfCtk0R00S+OY5sxAxUeCRk6g5LrOen6N1Jku9FYIQVY8gNlqJ1YZRpTeQ
 IS2Yq2BidMVuOkKgrZS6DBKCgD74cV17LdnKi6Z8nuiHxFilXacP6OMdjA/IfzWEDR65N15mLgd
 +DqFiBU7lr9tZNMRJeWFqo+PWneWApWuZZTdfUfhgWn9jaLW5yaUWK53cJzG8l/K/YscO+JHpOw
 dP5YTOlXsSVHzD087Fw6hBUv9bZmvUFBNdf9L2SWwrKokb5era8/Os0MepoMrQMrzcr5nB8+cjk
 EvJ0TGlawvIrnIyIgMOaYWZItMU8LQyX1CqYLzmUXFdYKq9bXK7wxf0IhQfjnUOqYt45tj3xqHM
 SMl4oNtAyOtSw3B1gh00pRsq/wLXwR6eqHKTdCxxZLGnEvSECBS6WwjLDxtuvhWbWeZrbZoatMn
 EvSohMZMEn4XmlM+0gw==
X-Proofpoint-ORIG-GUID: Jo4jDQ7WZ0m9ckK1egbMGyyBgHOyzOHq
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2d0f99 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=c92rfblmAAAA:8 a=VnNF1IyMAAAA:8 a=ZggvW2_Imi0RuGrl-lAA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NyBTYWx0ZWRfXyKcnJdeZmp5D
 4H/If5XOl5RPpTWnpu0uzNXMnTTpfDEWNJl6u7zrqaAw645M3mmmMwUQxLmm7b1THEPciFBejGR
 y5htgJMK6Ze08yu/3QeTpwi2pVv7T9g=
X-Proofpoint-GUID: Jo4jDQ7WZ0m9ckK1egbMGyyBgHOyzOHq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240047

On Sun, Dec 20, 2026 at 09:16:48AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] ext4: failed buffered writeback clears CONVERT_PENDING racing
>   with DIO
> - [Medium] ext4: ext4_split_extent_at() wipes CONVERT_PENDING before
>   zeroout check
> - [Medium] ext4: ext4_ext_convert_to_initialized() scans ES tree before
>   zeroout checks
> - [Medium] ext4: ext4_split_extent_zeroout() drops ES cache partially
>   and prematurely
> --
> 
> commit 8eadd2b8d88e41bbe86e4b2afcec1ace5f876b5b
> Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> 
> ext4: don't zeroout if conv pending ranges are present
> 
> This commit adds ext4_ext_has_convert_pending() to check whether the
> portions of an extent outside the mapped range contain any
> EXTENT_STATUS_CONVERT_PENDING entries, and skips zeroout in
> ext4_split_extent_zeroout() and ext4_ext_convert_to_initialized() when
> such entries are present.
> 
> > diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> > index 7fb48bbece43f..d0c5f5463bcf9 100644
> > --- a/fs/ext4/extents.c
> > +++ b/fs/ext4/extents.c
> > @@ -3337,6 +3337,37 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
> >  	return path;
> >  }
> >  
> > +/*
> > + * Check whether the part of extent [ee_block, ee_block + ee_len) outside of the
> > + * range in @map has any unwritten range that is pending conversion to written.
> > + * Such ranges hold valid data and so must not be zeroed
> > + */
> > +static bool ext4_ext_has_convert_pending(struct inode *inode,
> > +						 ext4_lblk_t ee_block,
> > +						 unsigned int ee_len,
> > +						 struct ext4_map_blocks *map)
> > +{
> > +	loff_t map_end = (loff_t) map->m_lblk + map->m_len;
> > +	loff_t ex_end = (loff_t) ee_block + ee_len;
> > +	uint64_t lblk, len;
> > +
> > +	/* Check left side */
> > +	lblk = ee_block;
> > +	len = map->m_lblk > ee_block ? map->m_lblk - ee_block : 0;
> > +	if (len > 0 && ext4_es_scan_range(inode, &ext4_es_is_convert_pending,
> > +					  lblk, lblk + len - 1))
> > +		return true;
> > +
> > +	/* Check right side */
> > +	lblk = map_end;
> > +	len = ex_end > map_end ? ex_end - map_end : 0;
> > +	if (len > 0 && ext4_es_scan_range(inode, &ext4_es_is_convert_pending,
> > +					  lblk, lblk + len - 1))
> > +		return true;
> > +
> > +	return false;
> > +}
> > +
> 
> [Severity: High]
> Can failed buffered writeback clear EXTENT_STATUS_CONVERT_PENDING while an
> overlapping direct I/O write is still in flight, allowing a later zeroout
> to overwrite valid direct I/O data?
> 
> ext4_io_end_clear_convert_pending() and ext4_iomap_clear_convert_pending()
> unconditionally call ext4_es_remove_extent() on writeback or endio errors.
> Because ext4_page_mkwrite() takes neither i_rwsem nor inode_dio_wait(),
> mmap() buffered writeback can overlap an aligned non-extending O_DIRECT
> write on the same unwritten extent:
> 
> CPU0 (DIO)              CPU1 (mmap wb)          CPU2 (other write)
> ext4_dio_write_iter()
>   ext4_map_blocks()
>     set CONVERT_PENDING
>   submit BIO
>                         ext4_page_mkwrite()
>                         writeback/endio fails
>                           ext4_es_remove_extent()
>                             <-- wipes entry
>                                                 ext4_split_extent_zeroout()
>                                                   has_convert_pending() false
>                                                   ext4_issue_zeroout()
>                                                     <-- zeroes DIO data
> 
> In addition, both clear helpers only hold down_read(&i_data_sem), so
> ext4_es_remove_extent() can also race directly with ext4_map_blocks()
> checking i_es_seq and marking CONVERT_PENDING under down_read(&i_data_sem),
> erasing the entry before the DIO is even submitted.

Duplicate.

> 
> >  static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
> >  				     struct ext4_ext_path *path,
> >  				     struct ext4_map_blocks *map, int flags)
> > @@ -3354,6 +3385,9 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
> >  	ee_len = ext4_ext_get_actual_len(ex);
> >  	is_unwrit = ext4_ext_is_unwritten(ex);
> >  
> > +	if (ext4_ext_has_convert_pending(inode, ee_block, ee_len, map))
> > +		return -EINVAL;
> > +
> >  	if (flags & EXT4_GET_BLOCKS_CONVERT) {
> >  		/*
> >  		 * EXT4_GET_BLOCKS_CONVERT: Caller wants the range specified by
> 
> [Severity: Medium]
> Can ext4_split_extent_at() wipe EXTENT_STATUS_CONVERT_PENDING before
> ext4_split_extent_zeroout() checks for it?
> 
> When a split fails on a depth-0 inode and jumps to fix_extent_len:,
> ext4_split_extent_at() restores ex->ee_len in memory before calling
> ext4_ext_dirty():
> 
> fs/ext4/extents.c:ext4_split_extent_at() {
> 	...
> fix_extent_len:
> 	ex->ee_len = orig_ex.ee_len;
> 	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
> 	if (!err)
> 		ex_changed = false;
> out:
> 	if (err || insert_err) {
> 		ext4_free_ext_path(path);
> 		path = err ? ERR_PTR(err) : ERR_PTR(insert_err);
> 	}
> out_path:
> 	if (IS_ERR(path) && ex_changed)
> 		/* Remove all remaining potentially stale extents. */
> 		ext4_es_remove_extent(inode, ee_block, ee_len);
> 	...
> }
> 
> If that ext4_ext_dirty() returns -ENOMEM via ext4_reserve_inode_write(),
> ex_changed stays true and ext4_es_remove_extent() removes all status
> entries in [ee_block, ee_block + ee_len), including any CONVERT_PENDING
> entries on neighboring blocks.  ext4_split_extent() then treats -ENOMEM as
> eligible for zeroout fallback, sees the restored orig_ex.ee_len in memory,
> and enters ext4_split_extent_zeroout(), where
> ext4_ext_has_convert_pending() returns false and ext4_issue_zeroout()
> overwrites valid on-disk data pending conversion.

I don't think this is valid because ext4_ext_dirty() uses GFP_NOFAIL in
ext4 so it should never get ENOMEM. Although ext4_get_inode_loc() is a
bit buggy and treats any cause of failure as ENOMEM:

  bh = ext4_sb_getblk(sb, block);
  if (unlikely(!bh))
      return -ENOMEM;

From my reading of code, it doesn't seem like ext4_sb_getblk() should
return NULL unless there is some fatal bug/corruption.

> 
> [Severity: Medium]
> As reported by Zhang Yi on v2 [1], does ext4_split_extent_zeroout() leave
> the extent status cache inconsistent with the on-disk extent?
> 
> ext4_split_extent_zeroout() marks the entire extent [ee_block,
> ee_block + ee_len) initialized on disk without dropping the full range from
> i_es_tree after ext4_ext_dirty() succeeds.  Even with the later commit
> "ext4: drop extent status cache when zeroing extents", only the zeroed
> left and right sub-ranges are dropped before ext4_ext_dirty(), leaving the
> mapped sub-range cached as EXTENT_STATUS_UNWRITTEN.  When a caller without
> EXT4_EX_NOCACHE on a depth-0 inode then calls ext4_find_extent() in
> ext4_split_convert_extents(), ext4_cache_extents() tries to cache the full
> EXTENT_STATUS_WRITTEN extent, collides with the remaining unwritten entry,
> and triggers an ext4_warning_inode() ("ES cache extent failed").
> 
> Dropping the left sub-range right after its ext4_issue_zeroout() also
> evicts it prematurely if the right zeroout or ext4_ext_dirty() fails.
> Calling ext4_es_remove_extent(inode, ee_block, ee_len) once after
> ext4_ext_dirty() succeeds would avoid both issues.

Yes i think this makes sense and keeps it simple.

> 
> > @@ -3756,7 +3790,8 @@ ext4_ext_convert_to_initialized(handle_t *handle, struct inode *inode,
> >  	 * It is safe to convert extent to initialized via explicit
> >  	 * zeroout only if extent is fully inside i_size or new_size.
> >  	 */
> > -	if (ee_block + ee_len <= eof_block)
> > +	if (ee_block + ee_len <= eof_block &&
> > +	    !ext4_ext_has_convert_pending(inode, ee_block, ee_len, map))
> >  		max_zeroout = sbi->s_extent_max_zeroout_kb >>
> >  			(inode->i_sb->s_blocksize_bits - 10);
> >  
> 
> [Severity: Medium]
> Does calling ext4_ext_has_convert_pending() here scan the extent status
> tree unnecessarily on hot write paths that will never zeroout?
> 
> This runs whenever ee_block + ee_len <= eof_block, before checking whether
> s_extent_max_zeroout_kb is non-zero, whether *allocated > split_map.m_len,
> or whether either side is within max_zeroout blocks.  For writes into
> preallocated extents (such as DAX or !dioread_nolock writeback), it does up
> to two i_es_lock read_lock() cycles and linear rb_next() walks spanning up
> to 32,768 blocks while holding down_write(&i_data_sem), even for interior
> writes far from both edges.
> 
> It also scans the entire tail even when only head zeroout is eligible,
> which overwrites tree->cache_es and suppresses safe single-side head
> zeroout if any distant tail block is CONVERT_PENDING.  Computing
> max_zeroout first and scanning only the candidate zero_ex1 and zero_ex2
> ranges would bound the scan to max_zeroout blocks and avoid scanning when
> zeroout cannot run.

Sure I can add this optimization.

> 
> [1] https://lore.kernel.org/r/d0da4381-5c92-4017-87dd-d07670db4b0b@gmail.com
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=11
