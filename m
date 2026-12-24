Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100768;
	b=WF3C8eW+Oo4vDnvSIm0W/kq6xvffCV/LRr7tS6eDh9ChIrsWY1YWySTskGYSDn33cYl5
	 VACXG72pVwwUM4e77bPnHktFKTXd9JpL1TS0/2sqCJwMLFu3uDX6P2TzLmXsTKs0OXT+I
	 3JMaUa8t3qkMgbXmhN1PkB2QVymyTRQsBk7Fg16MxHbO+qVnF8qGmRWb+ygXSwrUyjGwt
	 HkLhGX6DGbzmTdRV/4RvBAnTw02Yj33e9Koqu4E+6lCXDYGUCqukLOphf6mi6vUAGJCfh
	 0SzBQOoSnrrPy7Ry7DcD99Ht+2mIIOR7uzYIOLQY91I+Xh8CB0RNdynzkSnxcOiTYfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=de6y3E65iCLUEqIG4icFG7M8HFTgbpmo2nA1OHFsNs8=;
	b=0wqljq2UMqrXPQvGAAAwh/+YmP/4yrCSwhxvtHwkRUd4QfCUGomNxUpDlnAdDLSEXTD6
	 XpVBeToBYZZOIoskW/p8qr18SNZSl3/L5O2OXnUAaaGSv0highgbmTyim/eMsLCdr+Nap
	 NDdRKXKdY60LBW6910DS1qARXISbQrgpwePfGjST5eOaLK2bmwZRSd0fC1QL9pimgL8jT
	 jZweEi5P5Tw6Gs1Unl9yL5Gk8KBzfIC+zFqcxk5lM65PcUSQ5UljmpqFxzv0KHHd+Hhoz
	 NziEhgsNzmjs/IzemAfvylVtjHGCu/3MJW/lSVqnO9VXmdlTX40+EurhNAf95/3TxMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ko9rZ9wW;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D9D606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 08:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87D9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ko9rZ9wW
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5UQq41504393;
	Thu, 24 Dec 2026 08:26:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=de6y3E65iCLUEqIG4icFG7M8HFTgbp
	mo2nA1OHFsNs8=; b=Ko9rZ9wWRz22wSCJTidRVFsZplETVv4MLLhP6vP3Ov5qOv
	0TLF9Upijpfh8cAP8vWh/NRtHy2gVjXNOnxr1BH/rxJweIDWPHzvByVnwppT4pER
	+FLA3pd668/lMZkA/MqmAcdief6VzwYYwh2kDIM9puMtXhPbHLXfJmsQDcIAzDV+
	wVEi5o4+CB6X6Y218u1Y3vbpJYXs1jgg1JShi48NxiL4tNl5fEEpOVnHsXFR1NqW
	9fv5FeaYto2q6gZdy/n3N5anciq06kL1TwaEo3s94v1g6k5txKm3wBwGpR9C+hXm
	fMyJ2CoCeWXq0uobh4CkCyt0GeWDUw3IpbuRRzyw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uf2m05-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 08:26:03 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5YoBH3366601;
	Thu, 24 Dec 2026 08:26:02 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqw5g6132-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 08:26:02 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BO8Q0FJ32375456
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 08:26:01 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DD04220043;
	Thu, 24 Dec 2026 08:26:00 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 37C1C20040;
	Thu, 24 Dec 2026 08:25:49 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.214.113])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 24 Dec 2026 08:25:48 +0000 (GMT)
Date: Thu, 24 Dec 2026 13:55:45 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Zhang Yi <yizhang089@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH v3 02/14] ext4: only drop es cache if extent changed
 during split
Message-ID: <ayzVRMkzfuCxju9E@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-2-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280187@kernel.org>
 <ayjTXU2lf9Qt-lyw@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
 <2d4f5f5e-9b70-4b71-9a3b-ad8bef470062@gmail.com>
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
In-Reply-To: <2d4f5f5e-9b70-4b71-9a3b-ad8bef470062@gmail.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMSBTYWx0ZWRfXzvzv6O0mRI5y
 bfzUUTJWd5xSTR4+07MziPhc83TfxJs20Nl6Xsus6xAjuo7nGS5MhYDgkNYqvtnRK7mBk/2VJm4
 0Z1rjGqVNA0LAG+2hRq0nqnTyee5xXtlElX3yVBy2whLLB3oXDVsWtpPY20+zxhI0QcH5MJJ/uC
 3wntmLaOP2OFBDkvR7x+zTOyEhWd0T0kG4RcyxgmJf5ARqF2uORQCmnZS8ZO7byoo9cV3+tqvRB
 YFy326ET3eDWRyGnLfFwrjsB23zPIfRlZwgNnsQt0yWwN0EvWEGfX9DAXtmlichEmvKsBLIxIvu
 5JaG9TKh4qMd7tLRTEpbqI8x8k86YIK3d35S4VjMRhvds8ePi0QbrTdy25qyqDAbqFVWpbsjzgD
 cghM2WhoBNt0n91CYDgGxjZDVpcoQwy3Fe3b/neCf5dcHuHdEb4inrJ4QD0eQo+Qny4d1Piu8hV
 6CpJCV6N3jU7OoL7bAg==
X-Proofpoint-ORIG-GUID: UHvuwvyFWW3BXZwHMIlbGIGsJEk-49Jd
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2cd71b cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=u6ZwcNtd5Id1iG0ANN4A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMSBTYWx0ZWRfX3LjESlh6PNYE
 aYQ+dn0Ej8FYw/vaZi5A3lBtHmFg0Zh6mMrH4PWm13CT7f6eOnEw4DD++6gX9x4DzKZ15xts83W
 2dYWOvEohZoeg7mQXfd8isSez9xUpvA=
X-Proofpoint-GUID: AF4CIE2dbRTZLugBm6PWDEPNTpUaKDWo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240031

On Wed, Dec 23, 2026 at 10:04:57PM +0800, Zhang Yi wrote:
> On 12/21/2026 3:21 PM, Ojaswin Mujoo wrote:
> > On Sun, Dec 20, 2026 at 08:58:10AM +0000, sashiko-bot@kernel.org wrote:
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue to consider:
> > > - [Medium] ext4: ex_changed cleared after partial insert ENOMEM in
> > >    ext4_split_extent_at()
> > > --
> > > 
> > > commit 31606c5e83c1a98596d986bf610529c651c7ec30
> > > Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> > > 
> > > ext4: only drop es cache if extent changed during split
> > > 
> > > This commit adds an ex_changed flag to ext4_split_extent_at() so that
> > > ext4_es_remove_extent() is only called on error if the extent tree was
> > > modified and not restored back to its original length.
> > > 
> > > > diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> > > > index a8d0a0aa1d11a..7fb48bbece43f 100644
> > > > --- a/fs/ext4/extents.c
> > > > +++ b/fs/ext4/extents.c
> > > 
> > > [ ... ]
> > > 
> > > > @@ -3319,13 +3322,15 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
> > > >   fix_extent_len:
> > > >   	ex->ee_len = orig_ex.ee_len;
> > > >   	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
> > > > +	if (!err)
> > > > +		ex_changed = false;
> > > >   out:
> > > >   	if (err || insert_err) {
> > > >   		ext4_free_ext_path(path);
> > > >   		path = err ? ERR_PTR(err) : ERR_PTR(insert_err);
> > > >   	}
> > > >   out_path:
> > > > -	if (IS_ERR(path))
> > > > +	if (IS_ERR(path) && ex_changed)
> > > >   		/* Remove all remaining potentially stale extents. */
> > > >   		ext4_es_remove_extent(inode, ee_block, ee_len);
> > > >   	ext4_ext_show_leaf(inode, path);
> > > 
> > > [Severity: Medium]
> > > Can clearing ex_changed here skip ext4_es_remove_extent() even though
> > > ext4_ext_insert_extent() already mutated the extent tree?
> > > 
> > > ext4_ext_insert_extent() increments eh->eh_entries and writes newex into
> > > the leaf before calling ext4_ext_correct_indexes() and ext4_ext_dirty().
> > > Neither error path rolls back that insertion.
> > > 
> > > On a root node (p_bh == NULL), ext4_ext_dirty() can fail with -ENOMEM
> > > via ext4_mark_inode_dirty() -> __ext4_get_inode_loc() ->
> > > ext4_sb_getblk().  Because ext4_split_extent_at() treats -ENOMEM as a
> > > transient error, it jumps to fix_extent_len and restores ex->ee_len.
> > > 
> > > Under errors=continue, if that rollback ext4_ext_dirty() succeeds,
> > > ex_changed is cleared and ext4_es_remove_extent() is skipped.  That
> > > leaves the extent status cache populated and out of sync with the
> > > overlapping extents now in the tree.
> > 
> > Okay so this is a valid issue but the root cause seems to be an existing
> > bug.
> > 
> > Apparently, ext4_ext_insert_extent() can return errors like ENOMEM after
> > adding the extent to the leaf. This causes us to reach fix_extent_len:
> > and then corrupt the extent tree because we restore the split extent
> > while the other half has also been inserted. This patch only makes it so
> > that we don't punch the es cache for this, but the underlying tree
> > corruption is preexisting.
> > 
> > I think a cleaner approach might be that if ext4_ext_insert_extent()
> > fails after inserting the extent, we shall remove the extent from
> > the leaf.
> > 
> > Regardless, since this is a pre existing issue, I think we can fix it
> > separately.
> > 
> 
> Hi ojaswin,
> 
> I think the path reported by Sashiko does not actually result in an
> ENOMEM return, since the lowest-level __getblk() call adds __GFP_NOFAIL.

Oh right, thanks for pointing it out.
> 
> However, given that other paths calling ext4_ext_getblk() do not add
> __GFP_NOFAIL, this issue may still be worth attention. Perhaps a
> separate fix later could pass EXT4_EX_NOFAIL to the
> ext4_ext_insert_extent() call and ensure it propagates to all the bh
> allocations inside, which seems relatively straightforward.

The issue pointed here occurs when ext4_ext_insert_extents() 1) fails
with ENOMEM/ENOSPC/EDQUOT after it has put the extent in the leaf. 2)
This can cause the ext4_split_extent_at() reach fix_extent_len: and thus
expanding the existing extent to now overlap the inserted ex.

As you pointed out, ENOMEM can't happen after 1), i think an
EDQUOT is also not returned back. ENOSPC can come from ext4_ext_dirty() 
if we have underaccounted the credits, which is a bug, but even if it is
returned and errors=contiune is set the later ext4_ext_get_access() call
in ext4_split_extent_at() will return EROFS on handle and that would
skip fix_extent_len:.

So yes, I think this issue probably can't happen in practice.

That being said, your suggestion of making calls in
ext4_ext_insert_extent use NOFAIL still makes sense to me especially
when used for writeback or endio paths. I think that's something we can
improve regardless.

Thanks,
ojaswin

> 
> Thanks,
> Yi.
