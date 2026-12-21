Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843750;
	b=V6O4vyGjtpZKJs7WVOK9dNZhadHJhkSvxZiikzy+kMOJPvtJGSffOKaTYk/XZpjRY9Dh
	 KU9AWwbSKOYrUj/ouR/2C65kHSGP8p5CvDwdEp/fM5fyR9jhNagI6byJp67HUyCnyrWTr
	 XKo6ekN5YC9Hf0RJClDbwEVcYQaAJq6aKxSwn5o9jWRLD65giTd1kDNFA3pn4KTkSjdVg
	 BG1Rxu6sh4YVM3IZnv0rzeQWCVi45wiCpr9byAK4owSySXmL8huT9w61L3Z1joSr9LD4N
	 Yd28HoObUKKHlRiaKN9bZtvDPPNP9OKYVLcbmksHKBLv5EOepnNnhDF5k8nslk3sG/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h7TGX4hXo8b2IXqmjQ6Q1qTR/rgas5jhFmK3nvZqIRk=;
	b=k4o824KsGgOzSMl2Jh3Cp8oL1xKgqp3/YuRH3KWXsmycoOVMBEua2BrFTCbhI5hVp28Z
	 ngPGm5C8d2P4xc1T/aBB+gKoSThYzEeNu/0+uXBU+8QaZeou+XHjLe7GHbejbkGqGqIW3
	 vP53egP7V5awQtsIhpQDDjfNhzG6mT34Fve5fa/uwFIusornEznJwWkaq6sVPdT0s3rtl
	 8JYkvUjFiU0YR98NNUTLsjrPuVh4+tEftTp2dtc6F7b/asHzgmgN8sdfUgRzUEzktN/Is
	 +GXhxGKU41z7csGEjcXvXt22RB2yXtlVEVSI9yy97qvmJlmqIFXcH+YTiISOdmk94Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qdyhCECY;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE652606A31A
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 09:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE652606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=qdyhCECY
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL80SIB924834;
	Mon, 21 Dec 2026 09:02:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=h7TGX4
	hXo8b2IXqmjQ6Q1qTR/rgas5jhFmK3nvZqIRk=; b=qdyhCECYA9s+B2eNeKW7VU
	KjP7EJo/35u2Gb58A6t8IW8tlfh3GHN9mZa+NgwAc6R2M7imgKtSrmcfmfT4E5Y8
	9O/7u2WkeXUWtjo2TyCST3CrM6XqjL3H6MfOPcbBIMiCAenXLi6vXbvm3tvb7vf4
	h7W0UPdn0unb2XHyRxUU7PAbAEd4K81bW2H9S3okQCkIPUR/hjHDSChaDBs2s9ir
	73Nluw47lXe9EDwcjxooB/7kx5Mq9CYcz2VzxkiNv/Siq4jASjgoObTpE9oHCkZs
	ELLo0ai1eyzNftqeyx8yDRBX52BgTztZM/ZlpNDxiT5jmUAhEBxPQBcTqrXQDGDg
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkusqthy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 09:02:17 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7oXem1985828;
	Mon, 21 Dec 2026 09:02:16 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffux4p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 09:02:16 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL92Fxg29163908
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 09:02:15 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0E34A2004B;
	Mon, 21 Dec 2026 09:02:15 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A70A720040;
	Mon, 21 Dec 2026 09:02:13 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.39.19.187])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 21 Dec 2026 09:02:13 +0000 (GMT)
Date: Mon, 21 Dec 2026 14:32:10 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH v3 07/14] ext4: add support to track convert pending
 ranges in ext4_map_blocks()
Message-ID: <ayjrEj_Q61IrUkrj@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-7-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280193@kernel.org>
 <ayjpBjd-u30SIRmR@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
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
In-Reply-To: <ayjpBjd-u30SIRmR@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX+Y01zfP3EJQB
 nkaySp412dWRSFfvTm8k6nEs7FwOxwJxNeDl5Su0T9PthuouhSOQHyztEkZc44f0plFy2x/L2T2
 o1leArR2aFTk1K6MR5GSKFKH9VX/fAWKKZSKlp/i1gf2gWp9HZTcmlAAu+xnJD9KZMRdu5Wuea7
 zNQcMEt31gs1lGn00nuZ/T17hQDgILeonWHDr4SxcylebSr/RBf5L2kWWoc3wgiCdQZQ7PtEYJB
 kE2YUrs/WG8FhnTMZrRcJBkyBxoXFg72WkxD5bqFsgpz3m+HIdnp0CMrE8jLpmR0vZkUMwbK8Xc
 NavPPoMsW5eJG0P91Yf7COm+/g5+GJ3Xb7gzXwZo7tKYlRUNd1RoA3sDSllqImtorroWQ5j0+a2
 ufULsVdgnZUVFgNlGbToSJtupu08ThlngmvVlJ4ReFY/ZAIjcJTBe/S2xKH84ZAJzx8QL5+rfDF
 YSsd61pNeGGTARZN6GQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX0mKT9rB6nz/B
 xSe2zIANpgsBGZ1UdpYqAUl4RWtoqLXTdImhU6ObIa1FDMy+zO3SEPGro2viHbAJU0+dzrFvTAl
 A7DWESvxY+ZEO1rI4kWTPKpsvf5pP9g=
X-Authority-Analysis: v=2.4 cv=U6oHnuru c=1 sm=1 tr=0 ts=6b28eb19 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=ibAtLXz2frBvSFup6YAA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: xFX0zhHpRMjxC78cMM41jYb3f9J4HnPa
X-Proofpoint-GUID: xFX0zhHpRMjxC78cMM41jYb3f9J4HnPa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024

On Mon, Dec 21, 2026 at 02:23:26PM +0530, Ojaswin Mujoo wrote:
> On Sun, Dec 20, 2026 at 09:04:39AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 6 potential
> > issues to consider:
> > - [Medium] ext4: double lock and ES rewrite on cache miss in
> >   ext4_map_blocks()
> > - [Medium] ext4: redundant ES write lock and split on CONVERT_PENDING
> >   cache hits
> > - [Medium] ext4: retry cascade dropping down_read(i_data_sem) in
> >   ext4_map_blocks()
> > - [Medium] ext4: ext4_map_blocks() clamping on CONVERT_PENDING demotes
> >   atomic DIO writes
> > - [Low] ext4: EXT4_GET_BLOCKS_CONVERT_PENDING unused in
> >   EXT4_EX_QUERY_FILTER
> > - [Low] ext4: CONVERT_PENDING entry left pinned if
> >   check_block_validity() fails
> > --
> > 
> > commit f5b3bd8e334540d2ebba0a400ad68e2f1da63d6a
> > Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> > 
> > ext4: add support to track convert pending ranges in ext4_map_blocks()
> > 
> > This patch adds the EXT4_GET_BLOCKS_CONVERT_PENDING flag and updates
> > ext4_map_blocks() and ext4_map_create_blocks() to record unwritten extents as
> > EXTENT_STATUS_CONVERT_PENDING in the extent status tree under i_data_sem.
> > 
> > > diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
> > > index dc2c181337a16..46a237decceb9 100644
> > > --- a/fs/ext4/ext4.h
> > > +++ b/fs/ext4/ext4.h
> > 
> > [ ... ]
> > 
> > > @@ -767,7 +773,8 @@ struct ext4_new_flex_group_data {
> > >   */
> > >  #define EXT4_EX_QUERY_FILTER	(EXT4_EX_NOCACHE | EXT4_EX_FORCE_CACHE |\
> > >  				 EXT4_EX_NOFAIL |\
> > > -				 EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF)
> > > +				 EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF |\
> > > +				 EXT4_GET_BLOCKS_CONVERT_PENDING)
> > 
> > [Severity: Low]
> > Is EXT4_GET_BLOCKS_CONVERT_PENDING actually used by any callee of
> > ext4_map_query_blocks()?
> > 
> > ext4_map_query_blocks() is the only user of EXT4_EX_QUERY_FILTER, and neither
> > it nor ext4_ext_map_blocks() or ext4_ind_map_blocks() inspects this flag.
> > ext4_map_query_blocks() still caches unwritten extents as
> > EXTENT_STATUS_UNWRITTEN, while ext4_map_blocks() marks them convert-pending
> > separately later.
> 
> Ahh, seems like this is left in FILTER from an older design and might
> not be needed anymore.
> 
> > 
> > > diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> > > index 922ba406fdc5a..52ac425b2cffe 100644
> > > --- a/fs/ext4/inode.c
> > > +++ b/fs/ext4/inode.c
> > > @@ -745,6 +745,9 @@ int ext4_map_create_blocks(handle_t *handle, struct inode *inode,
> > >  
> > >  	status = map->m_flags & EXT4_MAP_UNWRITTEN ?
> > >  			EXTENT_STATUS_UNWRITTEN : EXTENT_STATUS_WRITTEN;
> > > +	if (status == EXTENT_STATUS_UNWRITTEN &&
> > > +	    flags & EXT4_GET_BLOCKS_CONVERT_PENDING)
> > > +		status = EXTENT_STATUS_CONVERT_PENDING;
> > >  	ext4_es_insert_extent(inode, map->m_lblk, map->m_len, map->m_pblk,
> > >  			      status, flags & EXT4_GET_BLOCKS_DELALLOC_RESERVE);
> > >  	map->m_seq = READ_ONCE(EXT4_I(inode)->i_es_seq);
> > 
> > [Severity: Low]
> > Can this leave an unreclaimable EXTENT_STATUS_CONVERT_PENDING entry pinned in
> > the extent status tree if check_block_validity() fails?
> > 
> > After ext4_map_create_blocks() returns, ext4_map_blocks() calls
> > check_block_validity() and returns -EFSCORRUPTED without clearing or
> > downgrading the entry.
> > 
> > On a corrupted filesystem mounted with errors=continue, the caller never
> > submits I/O or runs endio conversion, and ext4_es_must_keep() prevents the
> > shrinker or ext4_clear_inode_es() from reclaiming the entry until the inode is
> > truncated or evicted.
> 
> Hmm, well leaving a convert pending entry here leads to zeroout fallback
> being disbaled and es cache being fragmented untill we do an io on this
> range which shall clear it. This should be least of the worries if we
> want to continue over a corrupted FS :) 
> 
> > 
> > [ ... ]
> > 
> > > @@ -821,7 +823,9 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
> > >  	else
> > >  		ext4_check_map_extents_env(inode);
> > >  
> > > -create_retry:
> > > +retry:
> > > +	map->m_flags = 0;
> > > +	map->m_len = orig_mlen;
> > >  	/* Lookup extent status tree firstly */
> > >  	if (ext4_es_lookup_extent(inode, map->m_lblk, NULL, &es, &map->m_seq)) {
> > >  		if (ext4_es_is_written(&es) || ext4_es_is_unwritten(&es)) {
> > 
> > [Severity: Medium]
> > Does clamping map->m_len to a single extent_status entry here demote atomic
> > direct I/O writes on contiguous unwritten extents to the slow path?
> > 
> > Marking a sub-range with ext4_es_mark_convert_pending() splits a cached
> > unwritten extent in i_es_tree, because ext4_es_can_be_merged() will not merge
> > EXTENT_STATUS_CONVERT_PENDING with an adjacent EXTENT_STATUS_UNWRITTEN entry.
> > ext4_map_blocks() only looks up the single entry at map->m_lblk and clamps
> > retval and map->m_len to its length.
> > 
> > When an IOMAP_ATOMIC write spans both sub-ranges of the same contiguous
> > on-disk unwritten extent, ext4_map_blocks_atomic_write() sees ret < m_len and
> > falls back to ext4_map_blocks_atomic_write_slow() with synchronous zeroout and
> > ext4_force_commit().
> 
> Hmm, this means we are mixing dio atomic writes with buffered writes on
> the same range. Users should ideally not be doing this, but even if they
> do a performance degradation should be fine.

Minor correction that this can happen when doing overlapping atomic
writes with any other write not just buffered. This is still not the
fastest way of using atomic writes so it's okay to have some performance
penalty.
> 
> > 
> > [ ... ]
> > 
> > > @@ -898,10 +903,28 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
> > >  		    !(flags & EXT4_GET_BLOCKS_CONVERT_UNWRITTEN))
> > >  			goto out;
> > >  		if (map->m_flags & EXT4_MAP_UNWRITTEN &&
> > > -		    (flags & EXT4_GET_BLOCKS_UNWRIT_EXT) &&
> > > -		    !(flags & EXT4_GET_BLOCKS_CONVERT)) {
> > > +		    (flags & (EXT4_GET_BLOCKS_UNWRIT_EXT |
> > > +			      EXT4_GET_BLOCKS_CONVERT_PENDING) &&
> > > +		     !(flags & EXT4_GET_BLOCKS_CONVERT))) {
> > > +			/*
> > > +			 * If the extent status tree changed since the lookup,
> > > +			 * the mapping is stale and must be looked up again.
> > > +			 */
> > > +			if (flags & EXT4_GET_BLOCKS_CONVERT_PENDING) {
> > > +				down_read(&EXT4_I(inode)->i_data_sem);
> > > +				if (map->m_seq !=
> > > +				    READ_ONCE(EXT4_I(inode)->i_es_seq)) {
> > > +					up_read(&EXT4_I(inode)->i_data_sem);
> > > +					goto retry;
> > > +				}
> > > +				ext4_es_mark_convert_pending(inode, map->m_lblk,
> > > +						map->m_len, map->m_pblk);
> > > +				up_read(&EXT4_I(inode)->i_data_sem);
> > > +			}
> > > +
> > >  			/* Contains EXT4_GET_BLOCKS_CREATE - mark mapped. */
> > > -			map->m_flags |= EXT4_MAP_MAPPED;
> > > +			if (flags & EXT4_GET_BLOCKS_CREATE)
> > > +				map->m_flags |= EXT4_MAP_MAPPED;
> > >  			goto out;
> > >  		}
> > 
> > [Severity: Medium]
> > On an extent status cache miss, does this double-acquire i_data_sem and
> > i_es_lock and immediately rewrite the entry just cached?
> > 
> > ext4_map_query_blocks() runs under down_read(&i_data_sem) and caches the
> > unwritten extent as EXTENT_STATUS_UNWRITTEN under write_lock(&i_es_lock).
> > ext4_map_blocks() then drops i_data_sem, only to re-acquire it here, re-check
> > map->m_seq across the unlocked gap, and take write_lock(&i_es_lock) again to
> > overwrite the entry with EXTENT_STATUS_CONVERT_PENDING.
> > 
> > This happens on every unwritten-extent cache miss with
> > EXT4_GET_BLOCKS_CONVERT_PENDING, including writeback paths that pass
> > EXT4_EX_NOCACHE.  Recording EXTENT_STATUS_CONVERT_PENDING directly in
> > ext4_map_query_blocks() while i_data_sem is already held would avoid the extra
> > lock round-trip and rewrite.
> 
> Yes but ext4_map_qeury_blocks() is only called on cache miss and since
> unwrit blcoks is already present, chances are high that it'd be cached so
> the performance benfits of the suggestion here would be minimal. Keeping
> it the way it is right now is also a bit cleaner so I think we can
> let it be.
> 
> > 
> > [Severity: Medium]
> > Will this take down_read(&i_data_sem) and exclusive write_lock(&i_es_lock) on
> > every cache hit for an extent that is already EXTENT_STATUS_CONVERT_PENDING?
> > 
> > ext4_es_is_unwritten(&es) returns true for both EXTENT_STATUS_UNWRITTEN and
> > EXTENT_STATUS_CONVERT_PENDING, collapsing both into EXT4_MAP_UNWRITTEN.
> > Concurrent or repeated writes into sub-ranges of an already convert-pending
> > extent therefore still call ext4_es_mark_convert_pending().
> > 
> > That acquires exclusive write_lock(&i_es_lock), invalidates tree->cache_es,
> > and splits and re-merges extent_status nodes in __es_remove_extent() and
> > __es_insert_extent() for a no-op status change.  Tracking whether the lookup
> > already found EXTENT_STATUS_CONVERT_PENDING would let cache hits skip this
> > path.
> 
> Yeahh, i didn't want to add a new EXT4_MAP_CONVERT_PENDING status wiht
> all the handling around it that's why it's kept this way. I think it
> should be okay, if in future we feel it's regressing the performance, we
> can fix it.
> 
> > 
> > [Severity: Medium]
> > Why drop down_read(&i_data_sem) and jump back to an unlocked retry when
> > map->m_seq is stale?
> > 
> > Under concurrent direct I/O writes to a preallocated file, every endio
> > conversion on any offset of the same inode runs
> > ext4_convert_unwritten_extents() -> ext4_map_blocks() under
> > down_write(&i_data_sem) and bumps i_es_seq:
> > 
> > CPU0 (write submit)               CPU1 (endio conversion)
> > ext4_es_lookup_extent()
> >   map->m_seq = S
> >                                   ext4_convert_unwritten_extents()
> >                                     down_write(&i_data_sem)
> > down_read(&i_data_sem) [blocks]
> >                                     ext4_es_insert_extent() /* i_es_seq++ */
> >                                     up_write(&i_data_sem)
> >   map->m_seq != i_es_seq
> >   up_read(&i_data_sem)
> >   goto retry;                     <-- re-queues behind next writer
> > 
> > Every submitting thread that blocks behind an endio writer is guaranteed to
> > wake up with a stale map->m_seq, release i_data_sem, and loop back to an
> > unlocked lookup.  Re-looking up or re-querying the extent while i_data_sem is
> > already held for reading would avoid this retry cascade.
> 
> I guess this describes the starvation issue which is known. This is
> something we also have in the iomap paths but I don't think we've seen
> the starvation in real life workloads yet. It can be ignored for now
> imo.
> 
> 
> Regards,
> ojaswin
> > 
> > -- 
> > Sashiko AI review · https://sashiko.dev/#/patchset/20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=7
