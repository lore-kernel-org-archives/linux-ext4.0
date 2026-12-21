Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854011;
	b=sHjWuUg+ZV15ZDi/527FLzwVpyBbeUxbNR07nwGiGX9gllH8JSd6xJnJqaDrQn2meYpv
	 5YvHaZzDHEedyIgT6Ndgfr/hzaaLK49MiTqwExtYaMe1wiZb5toiFhjirlWEDY9BYnf/t
	 1e5HGN/uaTEWeiKM8z9wHNvLMtLOXxJ+Wh03S0u/DvWJcU4YTJJeUoV1JJ+wq2VCnTjnH
	 S+JPbq3ux4c0FMSqOdyGU/W+/qmeVe7QJ5QwDigSntPWsZ4bqEDjVwz8S1krboHAj8X0W
	 QH4cfBRteIotrVEq9tnf4Zs5k0efA9D1wJkigsuO5fk/Bg8AVUKHI6zpx9n4YbWYFlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v5QIlj6p9BvMUtynvBPxabNHFC2W0FhT9yhYc3NZbxw=;
	b=HuYUHKca2YPIA9ITLoRyOYpYzZ3Xpk2GS02AQRgrvrxtdJu21udKxteMK1FuxRZ71CNG
	 cgs781MeRjd/JBuBI84zgfczHGaPC3ZFFlcv8jvSkiZlvfGT0SaCeM8Whr2tPUSyKkFbN
	 6vASDSKa70bput4qxDcMAgqreZa0krcfu1VQPDoIw6F8wIQJOgFQU3HnNxE85zjROpwFF
	 62l2EKRLiOAe7+gUay7KuvDZ5Wy7SBv8e31MfJ5hKdGcppVSfCCryTeltz8dWzEOxEED1
	 bD8gAK0JZKSpTcYLOr8rs5K+5IQmQ+rahgA467uLjpBwBF3l/qjRGPBk9Fx7yAtwbzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=H7UmUvaX;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC71C606A332
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 11:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC71C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=H7UmUvaX
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUMOI174251;
	Mon, 21 Dec 2026 11:53:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=v5QIlj
	6p9BvMUtynvBPxabNHFC2W0FhT9yhYc3NZbxw=; b=H7UmUvaX6XttahhTbHCjZO
	3WMP8c/y36JEvblmhVTjdvZUQmZdBnKVXVmxnCWvFZ9BYvBB8RKhDxyVrONTOsfu
	/0dnTCk30DyE+slZ4kixe7le4q5gaVlxQr0JKSHuo3in4QdMkyXG5YCe6PyrZf1j
	9cmmixmFrnW1gUKwLVfP4s7pv/Mrpt86k/DTcAA1Vtxxat8A5ojs6m5ib9oazJmw
	Bv9xXEspRXz8DgFl6PxQjZacZ28f0E8F0Fl/3U0+LBeLboZEadTVrltT/U947cT7
	xs5W+PczrqxvvzRZyU02tShv2w7Ob9VvlCHRL4KBoKW2HgNLiGaRbFnDS3mW+Z3w
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfnkg2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 11:53:28 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBYGko2602257;
	Mon, 21 Dec 2026 11:53:28 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvcmth-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 11:53:28 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLBrQqe29360538
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 11:53:26 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EF8E320043;
	Mon, 21 Dec 2026 11:53:15 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9934820040;
	Mon, 21 Dec 2026 11:53:14 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.39.19.187])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 21 Dec 2026 11:53:14 +0000 (GMT)
Date: Mon, 21 Dec 2026 17:23:11 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH v3 08/14] ext4: add tracking for unwritten
 to-be-converted ranges in dio write path
Message-ID: <aykTJ6biXsgxzTjt@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-8-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280194@kernel.org>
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
In-Reply-To: <sashiko-outbox-280194@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: Jr3Cg0erPC6pNd0aJgHE6x2E_-6_kwdM
X-Proofpoint-GUID: Jr3Cg0erPC6pNd0aJgHE6x2E_-6_kwdM
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b291338 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=XjGKYhnNT_MdVAex3LIA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfXzmEX/HU6tTNu
 Au4L5MJIIsgU/2pN+KHJ6wGV50qdHPwIfX8dfihRLbz6GovHXBU9sIUuLxAZshvVJ9rLlV9STTT
 2lhmddpMTV9stWJaKn8on22ei/MrnJw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX87qRXkwgKKth
 tPVRlaRw2ylNHH5knUhRGbxpN1/ZB7FnWF0UI1e2wLgdiF4ee59H+AUI6CA8PE+p9cBUmtkg+se
 IHcPDY5tf/n36PmpH/VBpG0TU/ByKW5286cxYcJt1n8ZpT4Q1TaGricseQjuMXhYx7whyzh/ZZs
 9jmCXo5sOrFFbKvAs1FVnI1g7RZe+/3OrYlqBZvm3Z0JmgASibTuVOIIsK4BOpB2PDs96nQH0Xm
 S0vbYxcfWk+LKjJ5OcsVKCp0YnTT1XuNo9qx9DF4hueScevBGcLUYYZ87Y695Pkfb98hlK+hGKa
 SIVsMzpJj8fvBnUgi2g1pvBaRgvrYWuQ5D91rBfqvJf+pwHjKNGLnX3XQp9UVxvpfXbYdLuN9Ry
 r4iJa9hleGDDl3CEOCTPjhVS5pUp5iril+qCcfABjT5iSPS56e4RvsKtbMylf+BQURPuyM5XZSc
 MTtHNRyYjkVVeSiPAiw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210029

On Sun, Dec 20, 2026 at 09:05:00AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [High] ext4: unprivileged CONVERT_PENDING slab pinning on failing DIO
>   writes
> - [High] ext4: unmerged CONVERT_PENDING ES entries break multi-block
>   atomic DIO writes
> - [High] ext4: i_data_sem to GFP_KERNEL fs_reclaim lock inversion in
>   ext4_iomap_begin()
> - [Medium] ext4: premature CONVERT_PENDING marking on partial
>   IOMAP_ATOMIC writes
> - [Medium] ext4: post-marking fscrypt_limit_io_blocks() leaves stale
>   CONVERT_PENDING
> - [Medium] ext4: IOMAP_NOWAIT DIO writes block in ext4_iomap_begin() on
>   unwritten extents
> - [Medium] ext4: lock contention and ES fragmentation on unwritten DIO
>   overwrites
> --
> 
> commit 4a14c3fd55300a3b8c66b19a98dde3953b12bd69
> Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> 
> ext4: add tracking for unwritten to-be-converted ranges in dio write path
> 
> This commit passes EXT4_GET_BLOCKS_CONVERT_PENDING from ext4_iomap_alloc()
> and ext4_iomap_begin() on direct I/O writes so that unwritten extents about
> to be converted are tracked in the extent status tree.
> 
> > diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> > index 52ac425b2cffe..ac4ee98fb6e4b 100644
> > --- a/fs/ext4/inode.c
> > +++ b/fs/ext4/inode.c
> > @@ -3990,7 +3990,8 @@ static int ext4_iomap_alloc(struct inode *inode, struct ext4_map_blocks *map,
> >  	else if (EXT4_LBLK_TO_B(inode, map->m_lblk) >= i_size_read(inode))
> >  		m_flags = EXT4_GET_BLOCKS_CREATE;
> >  	else if (ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
> > -		m_flags = EXT4_GET_BLOCKS_CREATE_UNWRIT_EXT;
> > +		m_flags = EXT4_GET_BLOCKS_CREATE_UNWRIT_EXT |
> > +			  EXT4_GET_BLOCKS_CONVERT_PENDING;
> >  
> >  	if (flags & IOMAP_ATOMIC)
> >  		ret = ext4_map_blocks_atomic_write(handle, inode, map, m_flags,
> 
> [Severity: Medium]
> Can passing EXT4_GET_BLOCKS_CONVERT_PENDING on IOMAP_ATOMIC writes pin
> unreclaimable EXTENT_STATUS_CONVERT_PENDING entries on partial prefixes
> when no deferred end_io conversion will happen?
> 
> In ext4_map_blocks_atomic_write(), ext4_map_blocks() marks a partial
> unwritten prefix as CONVERT_PENDING before checking ret == m_len and
> falling back to ext4_map_blocks_atomic_write_slow(), which converts
> synchronously with EXT4_GET_BLOCKS_CREATE_ZERO.  If the slow path or
> ext4_force_commit() fails, that prefix stays pinned as CONVERT_PENDING.
> 
> The same happens in ext4_iomap_begin() before checking ret == orig_mlen:
> on a mixed mapping starting with an unwritten extent, an RWF_ATOMIC |
> RWF_NOWAIT write marks the leading prefix CONVERT_PENDING and then
> immediately returns -EAGAIN from ext4_iomap_alloc() without submitting I/O.

Yes this can happen but it falls under the same "cant drop convert
pending under dio" issue that is a known trade-off.

> 
> > @@ -4060,7 +4061,10 @@ int ext4_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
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
> 
> [Severity: High]
> Does marking CONVERT_PENDING before DIO validation allow an unprivileged
> user to pin unbounded, non-reclaimable struct extent_status slab memory
> without doing any disk I/O?
> 
> The commit message assumes stale CONVERT_PENDING entries only occur on rare
> I/O errors, but __iomap_dio_rw() calls ext4_iomap_begin() (and
> ext4_iomap_alloc()) before iomap_dio_bio_iter() checks DIO alignment or
> bio_iov_iter_get_pages() pins user pages.  A block-aligned O_DIRECT write
> with a PROT_NONE buffer (or a misaligned write, since ext4_should_use_dio()
> permits dio_align == 1) marks the range CONVERT_PENDING and then fails with
> -EFAULT or -EINVAL without submitting a BIO or running end_io.
> 
> Issuing failing 1-block writes on alternating blocks of a preallocated
> unwritten extent prevents merging in ext4_es_can_be_merged(), splitting it
> into separate EXTENT_STATUS_CONVERT_PENDING nodes.  Because
> ext4_es_must_keep() keeps them unreclaimable and ext4_es_cachep omits
> SLAB_ACCOUNT, an unprivileged process can pin gigabytes of uncharged slab
> memory at CPU speed and bypass container memory.max limits.

Yes this seems like a real issue which can allow a user process to craft
IO such that again stems from the fact that we can't reliably clean up
CONVERT_PENDING entries on dio error.

So I'm thinking a bit about my discussion with Zhang about having a
stable state to reclaim convert pending extents left behind by dio but
I'm not very sure how that can be achieved and even with that, an
attacker can just make it so that stable state is never achieved.

Hmm.. one thing we can do is keep a counter on the leaked es cache entries via
dio and if it goes beyond a large number, we can take extra measures to
enforce a steady state all IO is drained and nothing new can start.
After which we can clear all convert pending entries. This can be done
in es_do_reclaim_extents and still seems simpler than a full fledged ref
counting approach to clear stale es cache entries.

I'm open for suggestions on this.


> 
> [Severity: High]
> Could calling ext4_map_blocks() with handle == NULL and
> EXT4_GET_BLOCKS_CONVERT_PENDING trigger an ABBA deadlock between
> i_data_sem and fs_reclaim?
> 
> Because ext4_iomap_begin() has no active journal handle and does not enter
> a NOFS scope, ext4_map_blocks() acquires down_read(&EXT4_I(inode)->i_data_sem)
> and calls ext4_es_mark_convert_pending() -> __ext4_es_insert_extent().  If
> the initial GFP_ATOMIC allocation fails under memory pressure, the retry
> path calls __es_alloc_extent(true) and __alloc_pending(true) with
> GFP_KERNEL | __GFP_NOFAIL, entering direct fs_reclaim while holding
> i_data_sem and inverting ext4's transaction-start -> i_data_sem lock order:
> 
> CPU0                              CPU1
> ----                              ----
> down_read(&inode1->i_data_sem)
>                                   ext4_journal_start() (txn T)
> fs_reclaim -> ext4_journal_start()
>   (waits for txn T)
>                                   down_write(&inode1->i_data_sem)
> 
>  *** DEADLOCK ***

Yes this deadlock might be real, althought it seems to be a pre-existing
issue that can occur anytime we want to allocate a must_keep extent
(like delalloc or convert pending) under i_data_sem and not withing a
journal handle (which gives NOFS scope).

For example, a quick go trhough of code tells the following can also
deadlock in buffered iomap delalloc es allocation:

  CPU0 (iomap buffered write)               CPU1 (dio/truncate/writeback)
  ----------------------------               ----------------------------
  down_write(i_data_sem)
                                             ext4_journal_start()
                                             down_write(i_data_sem)  // waits for CPU0

  ext4_es_insert_delayed_extent()
    // retry path after first allocation fails
    __es_alloc_extent(true) // GFP_NOFAIL
      <fs_reclaim>
        super_cache_scan()
          ext4_evict_inode(inode2)
            ext4_journal_start()
                // Journal full, wait for commit
                // which is blocked by CPU1

                               *** DEADLOCK ***

I can fix it using something like

modified   fs/ext4/extents_status.c
@@ -511,7 +511,7 @@ static inline struct pending_reservation *__alloc_pending(bool nofail)
 	if (!nofail)
 		return kmem_cache_alloc(ext4_pending_cachep, GFP_ATOMIC);

-	return kmem_cache_zalloc(ext4_pending_cachep, GFP_KERNEL | __GFP_NOFAIL);
+	return kmem_cache_zalloc(ext4_pending_cachep, GFP_NOFS | __GFP_NOFAIL);
 }

 static inline void __free_pending(struct pending_reservation *pr)
@@ -540,7 +540,7 @@ static inline struct extent_status *__es_alloc_extent(bool nofail)
 	if (!nofail)
 		return kmem_cache_alloc(ext4_es_cachep, GFP_ATOMIC);

-	return kmem_cache_zalloc(ext4_es_cachep, GFP_KERNEL | __GFP_NOFAIL);
+	return kmem_cache_zalloc(ext4_es_cachep, GFP_NOFS | __GFP_NOFAIL);
 }

 static void ext4_es_init_extent(struct inode *inode, struct extent_status *es,

 Let me know if this looks okay?


> 
> CPU0: ext4_iomap_begin() -> ext4_map_blocks() ->
>       ext4_es_mark_convert_pending() -> __es_alloc_extent(true) ->
>       super_cache_scan() -> iput_final() -> ext4_evict_inode()
> CPU1: ext4_dio_write_end_io() -> ext4_convert_unwritten_extents()
> 
> Using GFP_NOFS | __GFP_NOFAIL in __es_alloc_extent(true) and
> __alloc_pending(true) (or wrapping with memalloc_nofs_save()) would avoid
> this lock inversion.
> 
> [Severity: High]
> Will unmerged EXTENT_STATUS_CONVERT_PENDING entries split a contiguous
> unwritten extent in the extent status tree and cause multi-block
> IOMAP_ATOMIC writes to zero over an in-flight CONVERT_PENDING range?
> 
> ext4_es_can_be_merged() refuses to merge adjacent
> EXTENT_STATUS_CONVERT_PENDING and EXTENT_STATUS_UNWRITTEN entries, so a
> concurrent sub-cluster DIO write (or a stale CONVERT_PENDING entry) splits
> a contiguous bigalloc unwritten extent in i_es_tree.  When a multi-block
> IOMAP_ATOMIC write queries that extent, ext4_es_lookup_extent() stops at
> the boundary and returns ret < orig_mlen, causing RWF_ATOMIC | RWF_NOWAIT
> to fail with a spurious -EAGAIN.
> 
> For blocking multi-block IOMAP_ATOMIC writes,
> ext4_map_blocks_atomic_write() treats the truncated ES lookup as a mixed
> mapping and falls back to ext4_map_blocks_atomic_write_slow().  That path
> calls ext4_map_blocks() with EXT4_GET_BLOCKS_CREATE_ZERO ->
> ext4_issue_zeroout() and ext4_force_commit(), synchronously zeroing the
> CONVERT_PENDING blocks on disk and clobbering an overlapping in-flight DIO
> write.

Yes this also seems like a legit issue and can break the atomicity of
the write. I think in case ext4_map_blocks() tries to zero a convert
pending range, we should either return something like -EAGAIN or have a
way to just wait for a bit till the convert_pending becomes written but
that might not be ideal cause we leak convert_pending in dio.

I'll think a bit more about this to see if we can come up with something
elegant.

> 
> [Severity: Medium]
> Is CONVERT_PENDING left pinned on unmapped blocks when
> fscrypt_limit_io_blocks() shrinks map.m_len afterward?
> 
> On an inline-encrypted file with FSCRYPT_POLICY_FLAG_IV_INO_LBLK_32
> crossing a 32-bit DUN wraparound, fscrypt_limit_io_blocks() truncates
> map.m_len after ext4_map_blocks() or ext4_iomap_alloc() has already marked
> the full unclipped unwritten range as CONVERT_PENDING.  For IOMAP_ATOMIC,
> ext4_iomap_begin() then hits WARN_ON_ONCE(1) and returns -EINVAL without
> submitting I/O, leaving the whole extent pinned; for non-atomic DIO, the
> truncated tail blocks stay pinned if the shortened BIO fails.
> 
> Clamping map.m_len with fscrypt_limit_io_blocks() before calling
> ext4_map_blocks() or ext4_iomap_alloc() would avoid marking blocks outside
> the returned mapping.

This is the same tradeoff where we don't cleanup convert pending blocks
on dio failure.

> 
> [Severity: Medium]
> Does ignoring IOMAP_NOWAIT here break the non-blocking contract for
> RWF_NOWAIT and io_uring writes to cached unwritten extents?
> 
> Previously, an ES-cached unwritten extent on the overwrite fast path
> completed under read_lock(&i_es_lock) without sleeping, while
> ext4_iomap_alloc() enforced IOMAP_NOWAIT by returning -EAGAIN.  Now
> ext4_map_blocks() unconditionally blocks on
> down_read(&EXT4_I(inode)->i_data_sem) and calls
> ext4_es_mark_convert_pending(), whose retry path allocates with
> GFP_KERNEL | __GFP_NOFAIL, stalling non-blocking submission threads on lock
> waits or direct memory reclaim.

IOMAP_NOWAIT handling in this path is anyways not very correct. Even
previously, we could sleep on down_read(i_data_sem) if no extent was
found in the es cache. 

When we get around to fixing the NOWAIT path with trylocks, this can be
taken care of as well.

> 
> [Severity: Medium]
> Does unconditionally marking CONVERT_PENDING on every ES-cached unwritten
> overwrite regress multi-threaded DIO scalability on preallocated files?
> 
> Previously, concurrent DIO writes to a preallocated unwritten file under
> inode_lock_shared() resolved ES hits under read_lock(&i_es_lock) alone.
> Now every submission (even when the range is already
> EXTENT_STATUS_CONVERT_PENDING, since ext4_map_blocks() maps both states to
> EXT4_MAP_UNWRITTEN) takes down_read(&i_data_sem) against concurrent end_io
> down_write(), retries on unrelated i_es_seq bumps, takes exclusive
> write_lock(&i_es_lock) to split the ES tree, and bounces the global
> sbi->s_es_lock when i_es_shk_nr transitions between 1 and 0.

Yes there is an extra down read here. I've not yet done a serious
performance test of these changes but I'll spend some time on that and
see if this is actually affecting us too much here. 

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=8
