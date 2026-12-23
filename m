Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008592;
	b=VLT19AB7G18iMcpcPiumxM8hywg+GUdnQIQc3TGo8RncihrZ9zkF7eKWU5deproNpvph
	 dVH16Egg06ru4rF4PlVeHziZYfbXN4/VoBL2PmsqIiyxPAySJsQceieR+vCVVNvIBb88O
	 pHoI7JVBOmm079AhQa9PQr2UU93z+vzUCpSoswnQ8QnkgSmbG7Gip1hNIrw5rsJtBx8qk
	 uYwVdSQ4aaoIyRLi8zhAlPrVNFPg1O0kmUZ0GITYd3F8WpqQ1IeI6GT6fq7PR3a1N+yQl
	 tJgQgEReMilop0mYaKMatBIjlos5kJZqIk1iPmH/RNxWLIDyLdhJBmlWujDtbVStJPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wJkrDQCJeRqy0637qMcYu4A7SkZ7OwFQpxPB/L/KBdA=;
	b=jVH6WwpVBcjpg6h6bu4cqwuiMFFqJHmqem7Q6E2MFcQawPD0ew0tnLMdHkEp++6flXvp
	 zkxDgKR4Aomm0MzXAp/jgVniuudEyVGrnwHe2YH0VIwXR56lT0xIkXssQT7y3cvK616nm
	 S8FzZNZ+JckH6mbmMgm0dKHtIHx8JG503l76KHjkxIvhBr8UGWHlvVzAqdAfIkImXBbtx
	 a3vNmHBBtDz75GmgTzqNnYHlB9gXMda3p+NYayY/g+amxINwpwZl3iMhvNq1HZGK7T27L
	 +YqLhjR/3R6+B9aWAjnz4biegXmvFv+lbn+7VZfF4i79mxa1oXD1DRUjQ843cIDuoKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=itlU52p2;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63027606A31A;
	Wed, 23 Dec 2026 06:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63027606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=itlU52p2
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41Go02433450;
	Wed, 23 Dec 2026 06:49:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=wJkrDQCJeRqy0637qMcYu4A7SkZ7Ow
	FQpxPB/L/KBdA=; b=itlU52p2CbnFkevEDQOnTX8dPVywAE/KfvcB68JczzwBC1
	WFwfEwe3hjRLLZyBo7Gx87gfH9e5BdXrktqMPyRacjy/Wbr3Xw0kOSdetl55Egbz
	E0bPiHbeqzu6sVMkvp/WcYTGeBYkXdNeHNdf6kAsfyf/PL7uKEKBFxsAgiP/bUkm
	pQfjDQH8+MgLrxecPCnWOyV0Z2BCCyYK5VxvF1UqnYTynPU+r+DXi5I5DHT9RBGl
	og46GuA8po56JYNQwOs31XKpG83obNmG/5wvGhAoJ7wFo3cToPZwaYPnlP55PasJ
	MnJhC5PqTvN50FRuHKn4wsI5cOD+zUiwN6/TcTwQ==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uex4ha-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 06:49:15 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN44RgG1745331;
	Wed, 23 Dec 2026 06:49:14 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqw5g22s8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 06:49:14 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BN6nChf37880218
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 06:49:12 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8BF1120043;
	Wed, 23 Dec 2026 06:49:12 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D22B920040;
	Wed, 23 Dec 2026 06:49:08 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.211.112])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Wed, 23 Dec 2026 06:49:08 +0000 (GMT)
Date: Wed, 23 Dec 2026 12:19:05 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org,
        linux-kernel@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca,
        libaokun@linux.alibaba.com, jack@suse.cz, ritesh.list@gmail.com,
        yi.zhang@huawei.com, yizhang089@gmail.com, chengzhihao1@huawei.com,
        yangerkun@huawei.com, yukuai@fnnas.com
Subject: Re: [PATCH] ext4: clear DISKSIZE_GROW_PENDING on memory failure
 folio punch
Message-ID: <aytu4b5y_Fj8YBxy@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261208032531.923720-1-yi.zhang@huaweicloud.com>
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
In-Reply-To: <20261208032531.923720-1-yi.zhang@huaweicloud.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMyBTYWx0ZWRfXzMVAKTh6V195
 y1jknMJJyTai/P5uFIt1t93xQC7R2VHRn4MJ1oGTo0UEWgC+dbPVsiUGYKnJMAT7zr2sYh5gz5X
 JxuY2GZoaULgisWSyeYPveWfD9+WOetZO2yCZ2C6V17BoqrZVo63vaf3UtklNg5vRAU6SSNEJME
 vcikcO/m6kkRRsBQAk0KS5uhtQH7j9/ip19ZZQ6E27zGAYn5U2F3GtfyIXrSGy6sKvn1/G7M7VY
 32a/NlTw7WnPHD4c3qdRrBA7IgH5rkWFIgLnT7aM1kAaz7Ul/o6v1VsuoIGoOrPL2DoYrKs8jI5
 /7xijG+giXQc4pnZVPa3JWmxbN8BQiNw8iUt+9Jfd9rQHuj9kDI0nvSbfVAgdX0As/j4E4kXd/n
 FUD9UjoMSeJsP5oqcrEP93sApsbzQ5eo2kVW3rxLt0KnQR5XNSN3pfOhqxSXfmWSChhBL1nrXeN
 uVHPudmodHryorRlWuQ==
X-Proofpoint-ORIG-GUID: UGjPFjdhgxf_FVzGFk3wQO5cqgYvR3j6
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2b6eeb cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=1XWaLZrsAAAA:8 a=i0EeH86SAAAA:8 a=hSkVLCK3AAAA:8 a=VnNF1IyMAAAA:8
 a=yVfymDkMxNsrHoeQBuYA:9 a=CjuIK1q_8ugA:10 a=cQPPKAXgyycSBL8etih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMyBTYWx0ZWRfX9EKSVA26QhoD
 J6iGr0rra4CL4l/M64KgCKX9DmRXNcdcJ+aq2hZAgtWXcMQeUMmsDkjMSMGwEID88Z+M/yz7cNh
 6J2u7OPDhtJfiVSY5mEGwGFsGOz7E1c=
X-Proofpoint-GUID: 5HEfq1cFXREh0zu4D_7W8MgoEaHVi0lz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1011 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230023

On Tue, Dec 08, 2026 at 11:25:31AM +0800, Zhang Yi wrote:
> From: Zhang Yi <yi.zhang@huawei.com>
> 
> ext4_iomap_mark_disksize_pending() sets EXT4_STATE_DISKSIZE_GROW_PENDING
> for the zeroed EOF block which straddles i_disksize. The state is
> normally cleared when an ioend covering that block completes, or when
> the block is discarded through ext4_iomap_discard_folio(), truncate or
> unlink.
> 
> A dirty folio containing the pending block can also be removed from the
> page cache without writeback by the memory failure handling
> (generic_error_remove_folio() -> truncate_inode_folio()), which does not
> go through any of these paths. The bit then stays set forever, since no
> ioend will ever cover the pending block and later writeback of data
> beyond it waits for the bit indefinitely, hanging umount in
> ext4_sync_fs().
> 
> Implement ->error_remove_folio for the iomap address space operations
> and clear the state when the removed folio covers the pending range.
> Clear it before the folio is removed, while it is still attached to the
> mapping and locked, so a concurrent
> ext4_iomap_mark_disksize_pending() cannot re-arm the state for this
> folio.
> 
> Note that the trade-off is that once we clear the pending state,
> i_disksize may move forward without the zeroed data being written back.
> This could expose stale data on disk. However, this is consistent with
> the old buffer_head data=ordered path. Since this is a hardware-level
> error, only best-effort handling is attempted. If necessary, it can
> later be handled the same way as DATA_ERR_ABORT, because the mapping
> has already been marked with -EIO.
> 
> Reported-by: syzbot+dff60cf055441c35f817@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/linux-ext4/6b15c535.5bcce40b.3b9993.0091.GAE@google.com/
> Fixes: 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on truncate or error")
> Signed-off-by: Zhang Yi <yi.zhang@huawei.com>

Interesting, I didn't know we had a path like this! Feel free to add:

Reviewed-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>

Regards,
ojaswin

> ---
>  fs/ext4/inode.c | 37 ++++++++++++++++++++++++++++++++-----
>  1 file changed, 32 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..c477ffa6a16cb 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -4445,11 +4445,26 @@ static int ext4_iomap_map_writeback_range(struct iomap_writepage_ctx *wpc,
>  	return 0;
>  }
>  
> +/*
> + * Clear the disksize-grow-pending state if the discarded part of @folio,
> + * i.e. [@pos, folio_next_pos(folio)), covers the zeroed EOF block which
> + * straddles i_disksize.  The pending block is going away without being
> + * written back, so no ioend can cover it anymore.
> + */
> +static void ext4_iomap_clear_disksize_pending_folio(struct inode *inode,
> +		struct folio *folio, loff_t pos)
> +{
> +	loff_t pstart, plen;
> +
> +	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
> +	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
> +		ext4_iomap_clear_disksize_pending(inode);
> +}
> +
>  static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
>  {
>  	struct inode *inode = folio->mapping->host;
>  	loff_t length = folio_pos(folio) + folio_size(folio) - pos;
> -	loff_t pstart, plen;
>  
>  	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
>  
> @@ -4457,9 +4472,21 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
>  	 * Clear the disksize-grow-pending state if the zeroed EOF block
>  	 * fails to write back and is discarded.
>  	 */
> -	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
> -	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
> -		ext4_iomap_clear_disksize_pending(inode);
> +	ext4_iomap_clear_disksize_pending_folio(inode, folio, pos);
> +}
> +
> +static int ext4_iomap_error_remove_folio(struct address_space *mapping,
> +					 struct folio *folio)
> +{
> +	/*
> +	 * The zeroed EOF block that straddles i_disksize can also be
> +	 * removed from the page cache without writeback.  Clear the
> +	 * pending i_disksize state here, in case no ioend covering the
> +	 * pending range is ever submitted.
> +	 */
> +	ext4_iomap_clear_disksize_pending_folio(mapping->host, folio,
> +						folio_pos(folio));
> +	return generic_error_remove_folio(mapping, folio);
>  }
>  
>  static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
> @@ -4699,7 +4726,7 @@ static const struct address_space_operations ext4_iomap_aops = {
>  	.release_folio		= iomap_release_folio,
>  	.migrate_folio		= filemap_migrate_folio,
>  	.is_partially_uptodate  = iomap_is_partially_uptodate,
> -	.error_remove_folio	= generic_error_remove_folio,
> +	.error_remove_folio	= ext4_iomap_error_remove_folio,
>  	.swap_activate		= ext4_iomap_swap_activate,
>  };
>  
> -- 
> 2.52.0
> 
