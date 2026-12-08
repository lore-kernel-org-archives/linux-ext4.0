Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716240;
	b=KJy624jCwQpITg2KWvyIwc8mTGTEGOFmj/kfQD9kccD/n41OLQ8vWMuY7aYUnQ1eklr3
	 D2oOsiBSBI3Os/Xd3+7KP+x903x4V9n6SE6zdp0FHeuT8L70wN7IXHzFuB+MmMJnmTOwm
	 Rc36MtA063yatPo3nVoCl0mnNSuTWkJJszCY/qrCz7xBEGKDKEuaEJcsLzeB31qpWrZ3z
	 3e6sWLpUuEL/286krrTGIsGAxXKlYvBim0i9ylPaOhohPIVElNguuNgzHg3gDw6PJ0Fzh
	 Xh3baJoVrizDRqTAFvUMSkOo4AFbEASR4rUfMtVeLdIVknHqIAH5hh2t9A9K9QhiE/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ByP4cei9Eb+V+2mw8RgPsFCjexpxt1AoXs+D/6erf+o=;
	b=K20q7pnI+2KHoy2aP2SCH9ZzJtBYNfTNyt/iYN3ZU3wvyiJgty2loMyPGG47vDNwS0p8
	 ZG6UwZvWQ9iO2q8YAEgCOIIpvh5Ysn0LXL2H9+rc9K7bk6WFfhO3u6WGPpC4Eqdf6qMEn
	 yg+LRW89UNjs2+USlLUSTzO18Im9sxVNqgB37x90vV69v14flJ5vgv8u9EE5+gtzKHc86
	 N03Qi/Unv7MryuwDh9RRU674yPv9jAnhRJO9CXX2lGcoOBRuGE579I/+bMrTPqWl7pagt
	 hzRy8JwLUimOvj1/UH3WdvQufauepIB2naYTQIeGywhJ9repNJitAFKqlOv050/W3gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Oq7YHkXt;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E54606A32F;
	Tue,  8 Dec 2026 07:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E54606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Oq7YHkXt
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JUsu61749634;
	Tue, 8 Dec 2026 07:50:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=ByP4cei9Eb+V+2mw8RgPsFCjexpxt1
	AoXs+D/6erf+o=; b=Oq7YHkXtCkxeQo5mVD7i5r2OpS09JPyxCfPR2BtCxV7o1m
	RapjTTNbtZpxwLUX3nP99lcs51G0kUtYTwRO4otvKIeK1TaTFjKZr+sTzJfLqqG6
	QalIe2DqTTN2Ru/cLvCqXZUekiM5j0RnDsldeZG+KTFsbvqoj46qUhz3fv9/oekw
	1JGEqAoDzki4ddV4CL+yiAuObvo7i9a5aYVbAdlnfkmB7P7gn7zeXhraFcxn2DSV
	3I+dNrfx4kCsO3ZXUmiXOBG8ApYmNCQINXVA20iH7NXT9Eq46wOByxe6OErkYDtk
	5lVtGHr8LJWBlEsaERuec/ug3JVnLhhGcVQW8Okg==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcuy7j7gd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:50:22 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B833jGp1872893;
	Tue, 8 Dec 2026 07:50:21 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5h1ajy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:50:21 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B87oJGh52494830
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 07:50:19 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8C94E20043;
	Tue,  8 Dec 2026 07:50:19 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 338C620040;
	Tue,  8 Dec 2026 07:50:17 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.214.218])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 07:50:16 +0000 (GMT)
Date: Tue, 8 Dec 2026 13:20:14 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: "Theodore Ts'o" <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
        Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 03/13] ext4: preserve convert pending extents when
 adding unwrit extents to es cache
Message-ID: <axe2tkHcVQXRhA3v@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com>
 <20261127-ext4-endio-zero-bug-v2-3-4106968e4d15@linux.ibm.com>
 <7f08a6ab-8909-48a7-b2e2-b7455d23f49f@huaweicloud.com>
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
In-Reply-To: <7f08a6ab-8909-48a7-b2e2-b7455d23f49f@huaweicloud.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfXwtHN4bDa8XLi
 IzsT4TEPNMVCAh4A+1q0MhHwrtKFQ53O17U+RMd7JAJTGGDiEkA27LXTkfGQyf61xgNgg5svhjX
 IDJPLdqB/vbmiEw2qoFmirUwvvYVaci+Ew2ML5FLHvZ7Yf3AGIbDZlYHSzN1xbs1HFWsKlsZwXx
 /5+S7+s3kBSkogKKzTuk02rDFtRJGSmk8UPcuhUJssfPd/+3pKdJIDgXqjCXHxjlIPy1NlYB8Zq
 No/y+lVp5w1uXfQQMpAnCZhkx9QBlkD/8ZJBdCmXxDO+zViP47O4UpmfaS6Bc11afVT6W5hjL1D
 Q+KwtPWbwjUfSD3uvI+3ATljATSEBcoAb04v2bH7t8rY7pnxe67Fx0N3sAZcUxwPP5ZHW68Fhuv
 eZr8ysjhhGPzAezCKseCNfUu/xoAaoERI/jurAVUA3jPs84JqaHdsb4Vv6MqL6aDJwC2Tr7fz1h
 TOMaQNzWHPxe2hJKp/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNiBTYWx0ZWRfX+xq7dUaVjwY5
 InaCXZTt7XzhzmQkXAL99/pH05LmXCtVSBHSo7WaQou0BdFeYHdl80IO+G0AfQr4Aq1h2Ls19ZJ
 T+WUVb3SRxboMPzclYvHSJHzbFnNqi0=
X-Proofpoint-GUID: qB9tDNMHKD7vamqUheGiE-ajQ_R6VJR1
X-Proofpoint-ORIG-GUID: 2mbirfeIyCHq7cBhGKNI4z9KYW2MG5xs
X-Authority-Analysis: v=2.4 cv=ELSTQFZC c=1 sm=1 tr=0 ts=6b17b6be cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=J4epVJ_KzD9PeYRzMeoA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080026

On Tue, Dec 01, 2026 at 08:54:46PM +0800, Zhang Yi wrote:
> Hi Ojaswin,
> 
> Thank you for this series!
> 
> On 11/27/2026 11:10 PM, Ojaswin Mujoo wrote:
> > ext4_es_insert_extent() interfaces overwrites the old range with the new
> > extent type. This can cause a CONVERT_PENDING extent type to be lost when
> > it is overwritten with unwritten extent.
> > 
> > This is undesirable because paths like falloc will call
> > ext4_es_insert_extent() which removes all extents in the range and then
> > adds the new unwritten es extent.
> 
> 
> I don't understand here. I can't imagine how this happens. A normal
> fallocate() can only insert an unwritten extent entry when it reaches
> ext4_map_create_blocks(), but since I already added an early-return
> path for unwritten extents in ext4_map_blocks() in 7f373083b45757, the
> scenario you described should not reach ext4_map_create_blocks()
> anymore. Am I missing something?

Yes you are right, I just removed it and tested and I think we should
not be hitting this anymore since falloc will always see CONV_PENDING
extent as a normal unwrit extent and just return it back. This patch
probably got carried over when I rebased on new changes. I will remove
it.

Thanks, 
Yi

> 
> Thanks,
> Yi.
> 
> > To ensure this doesn't end up removing
> > pending CONV_PENDING extents, we add logic in __es_remove_extent() to check
> > if we are crossing any CONV_PENDING extent, in which case we don't cache
> > the new unwrit extent.
> > 
> > Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> > ---
> >  fs/ext4/extents_status.c | 67 ++++++++++++++++++++++++++++++++++++++++--------
> >  1 file changed, 57 insertions(+), 10 deletions(-)
> > 
> > diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
> > index 28528f19be1d..75dd065106e4 100644
> > --- a/fs/ext4/extents_status.c
> > +++ b/fs/ext4/extents_status.c
> > @@ -181,7 +181,8 @@ static int __es_insert_extent(struct inode *inode, struct extent_status *newes,
> >  static int __es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
> >  			      ext4_lblk_t end, unsigned int status,
> >  			      int *reserved, struct extent_status *res,
> > -			      struct extent_status *prealloc);
> > +			      struct extent_status *prealloc,
> > +			      bool *preserve_conv_pending);
> >  static int es_reclaim_extents(struct ext4_inode_info *ei, int *nr_to_scan);
> >  static int __es_shrink(struct ext4_sb_info *sbi, int nr_to_scan,
> >  		       int *nr_scanned);
> > @@ -924,6 +925,7 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
> >  	struct extent_status *es2 = NULL;
> >  	struct pending_reservation *pr = NULL;
> >  	bool revise_pending = false;
> > +	bool preserve_conv_pending;
> >  
> >  	if (EXT4_SB(inode->i_sb)->s_mount_state & EXT4_FC_REPLAY)
> >  		return;
> > @@ -946,7 +948,8 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
> >  	revise_pending = sbi->s_cluster_ratio > 1 &&
> >  			 test_opt(inode->i_sb, DELALLOC) &&
> >  			 (status & (EXTENT_STATUS_WRITTEN |
> > -				    EXTENT_STATUS_UNWRITTEN));
> > +				    EXTENT_STATUS_UNWRITTEN |
> > +				    EXTENT_STATUS_CONVERT_PENDING));
> >  retry:
> >  	if (err1 && !es1)
> >  		es1 = __es_alloc_extent(true);
> > @@ -956,7 +959,10 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
> >  		pr = __alloc_pending(true);
> >  	write_lock(&EXT4_I(inode)->i_es_lock);
> >  
> > -	err1 = __es_remove_extent(inode, lblk, end, 0, &resv_used, NULL, es1);
> > +	preserve_conv_pending  = status & EXTENT_STATUS_UNWRITTEN;
> > +
> > +	err1 = __es_remove_extent(inode, lblk, end, 0, &resv_used, NULL, es1,
> > +				  &preserve_conv_pending);
> >  	if (err1 != 0)
> >  		goto error;
> >  	/* Free preallocated extent if it didn't get used. */
> > @@ -966,6 +972,15 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
> >  		es1 = NULL;
> >  	}
> >  
> > +	/*
> > +	 * For now, to keep things simple we don't insert an unwritten extent if
> > +	 * there are conver pending extents already in the range. Hopefully they
> > +	 * will be cached once we finish the endio conversoin, however this can
> > +	 * be implemented later if performance issues are noticed.
> > +	 */
> > +	if (preserve_conv_pending)
> > +		goto skip_insert;
> > +
> >  	err2 = __es_insert_extent(inode, &newes, es2);
> >  	if (err2 == -ENOMEM && !ext4_es_must_keep(&newes))
> >  		err2 = 0;
> > @@ -978,6 +993,7 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
> >  		es2 = NULL;
> >  	}
> >  
> > +skip_insert:
> >  	if (revise_pending) {
> >  		err3 = __revise_pending(inode, lblk, len, &pr);
> >  		if (err3 < 0)
> > @@ -1063,7 +1079,7 @@ void ext4_es_cache_extent(struct inode *inode, ext4_lblk_t lblk,
> >  		}
> >  		/* Check and remove all extents in range. */
> >  		err = __es_remove_extent(inode, lblk, end, status, NULL,
> > -					 &chkes, NULL);
> > +					 &chkes, NULL, NULL);
> >  		if (err) {
> >  			if (err == -EINVAL)
> >  				conflict = true;
> > @@ -1502,7 +1518,8 @@ static unsigned int get_rsvd(struct inode *inode, ext4_lblk_t end,
> >  static int __es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
> >  			      ext4_lblk_t end, unsigned int status,
> >  			      int *reserved, struct extent_status *res,
> > -			      struct extent_status *prealloc)
> > +			      struct extent_status *prealloc,
> > +			      bool *preserve_conv_pending)
> >  {
> >  	struct ext4_es_tree *tree = &EXT4_I(inode)->i_es_tree;
> >  	struct rb_node *node;
> > @@ -1513,6 +1530,16 @@ static int __es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
> >  	int err;
> >  	bool count_reserved = true;
> >  	struct rsvd_count rc;
> > +	bool has_conv_pending = false;
> > +	bool preserve_es = preserve_conv_pending && *preserve_conv_pending;
> > +
> > +
> > +	/*
> > +	 * Reset it, we will set it again based on if the range had a convert
> > +	 * pending entry
> > +	 */
> > +	if (preserve_es)
> > +		*preserve_conv_pending = false;
> >  
> >  	if (reserved == NULL || !test_opt(inode->i_sb, DELALLOC))
> >  		count_reserved = false;
> > @@ -1540,6 +1567,12 @@ static int __es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
> >  
> >  	len1 = lblk > es->es_lblk ? lblk - es->es_lblk : 0;
> >  	len2 = ext4_es_end(es) > end ? ext4_es_end(es) - end : 0;
> > +
> > +	if (ext4_es_is_convert_pending(es) && preserve_es) {
> > +		has_conv_pending = true;
> > +		goto next;
> > +	}
> > +
> >  	if (len1 > 0)
> >  		es->es_len = len1;
> >  	if (len2 > 0) {
> > @@ -1583,6 +1616,7 @@ static int __es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
> >  		if (count_reserved)
> >  			count_rsvd(inode, lblk, orig_es.es_len - len1,
> >  				   &orig_es, &rc);
> > +next:
> >  		node = rb_next(&es->rb_node);
> >  		if (node)
> >  			es = rb_entry(node, struct extent_status, rb_node);
> > @@ -1597,8 +1631,14 @@ static int __es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
> >  		if (count_reserved)
> >  			count_rsvd(inode, es->es_lblk, es->es_len, es, &rc);
> >  		node = rb_next(&es->rb_node);
> > -		rb_erase(&es->rb_node, &tree->root);
> > -		ext4_es_free_extent(inode, es);
> > +
> > +		if (ext4_es_is_convert_pending(es) && preserve_es) {
> > +			has_conv_pending = true;
> > +		} else {
> > +			rb_erase(&es->rb_node, &tree->root);
> > +			ext4_es_free_extent(inode, es);
> > +		}
> > +
> >  		if (!node) {
> >  			es = NULL;
> >  			break;
> > @@ -1613,19 +1653,26 @@ static int __es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
> >  		if (err)
> >  			return err;
> >  
> > +		if (ext4_es_is_convert_pending(es) && preserve_es) {
> > +			has_conv_pending = true;
> > +			goto out;
> > +		}
> > +
> >  		len1 = ext4_es_end(es) - end;
> >  		if (count_reserved)
> >  			count_rsvd(inode, es->es_lblk, orig_len - len1,
> >  				   es, &rc);
> >  		es->es_lblk = end + 1;
> >  		es->es_len = len1;
> > -		if (ext4_es_is_written(es) || ext4_es_is_unwritten(es)) {
> > +		if (ext4_es_is_mapped(es)) {
> >  			block = es->es_pblk + orig_len - len1;
> >  			ext4_es_store_pblock(es, block);
> >  		}
> >  	}
> >  
> >  out:
> > +	if (preserve_conv_pending && has_conv_pending)
> > +		*preserve_conv_pending = true;
> >  	if (count_reserved)
> >  		*reserved = get_rsvd(inode, end, es, &rc);
> >  	return 0;
> > @@ -1670,7 +1717,7 @@ void ext4_es_remove_extent(struct inode *inode, ext4_lblk_t lblk,
> >  	 * is reclaimed.
> >  	 */
> >  	write_lock(&EXT4_I(inode)->i_es_lock);
> > -	err = __es_remove_extent(inode, lblk, end, 0, &reserved, NULL, es);
> > +	err = __es_remove_extent(inode, lblk, end, 0, &reserved, NULL, es, NULL);
> >  	if (err)
> >  		goto error;
> >  	/* Free preallocated extent if it didn't get used. */
> > @@ -2288,7 +2335,7 @@ void ext4_es_insert_delayed_extent(struct inode *inode, ext4_lblk_t lblk,
> >  	}
> >  	write_lock(&EXT4_I(inode)->i_es_lock);
> >  
> > -	err1 = __es_remove_extent(inode, lblk, end, 0, NULL, NULL, es1);
> > +	err1 = __es_remove_extent(inode, lblk, end, 0, NULL, NULL, es1, NULL);
> >  	if (err1 != 0)
> >  		goto error;
> >  	/* Free preallocated extent if it didn't get used. */
> > 
> 
