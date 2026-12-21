Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837671;
	b=WRmnr2m/6+tpCJZzS5xShAOpVtrK15QAjsyro9TyBocvNmyUCx34szz9ExaQLqKzRHUz
	 Gt9Cd9CyJKY6K0rxTO2brHXAHP+mp96ZSqL3nIgsa/qgyBoKtWsTCIbGa7JAs9ea9Fy7l
	 IqnP8IgjKg0of7OVPQdWKzU/DBYtXFpa+mZttJQ27RQ/R/Yh12PScWYUNgCLfn+D9/Vxy
	 YsmkwSLD+RtN6VqT4rvpfQga+KxmKRoqmeFwFvNxcGwwYWpIlwFSpF+lU4c3c+fOgicxT
	 +v4OgJOdANFbRbvFu/ZKbJATKUBL72L1E7joyJ5DOOp03KRRPgzmTWmCJk0zvxxsblA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oCABWUsTUgZm7pPshq/vI/Iv8gCrG41oNOtd38xoNX4=;
	b=ovCKCvSZ/jnuQNO4vSD2ycLdx4wz83dtUuHUI1q8fgkF8uRePhSJqOQGGYm8FJHwQTfb
	 i+7jVYSuQYCXGkcH5NYzPWr357sqJ/vs3GlVHuEGlAKatduwGCnZzGQQKdTsQwwAJF5Ec
	 /kmLDLkqpE7vTmgfCxm/jUXFp1B2e6Zbpw6iNya4XDJHrqgByest02R5g+w3uklZ5Ou4A
	 pAwJ9W3+Sm/c5GFgFOklEPqf1N8HlkK2b1TyRRc1xK6JOCUWs6UAHdCyzBSW6zJnCj6+G
	 HkhRggsh9N2Oz+14gykWNx2VT8oTyxFKryTaXFT+2su5NsuDn3WSXTiO7oMIavOQBZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Xc2E4S1s;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07C4606A684
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 07:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D07C4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Xc2E4S1s
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL50NII535595;
	Mon, 21 Dec 2026 07:21:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=oCABWU
	sTUgZm7pPshq/vI/Iv8gCrG41oNOtd38xoNX4=; b=Xc2E4S1sx8XvoDO0cSGw+r
	tXDrvde+e/KZEfDn+1FppR+lQz2pkQNN0zoE5FEAsRZBqYpFFiAzmYKnuScQ9wlP
	z72F1oBt169cvytC5MPBcHNc37xYtuGAMFsDUjnI9KQtFTxAFisiULdv41InKShR
	Xsyq/mTOucRtpDv1Z22DC5sZ3R0hLgAD4C1ARCsYwrIcuLd4vYLGy2F9C6RM3DZL
	47miVHnq7cAdPLsGo1VAlFfHZH0sfiBHJV5EloAoGCjT0cs2tPQaPoZmTetOtZey
	8zveJR2WQLezwFJzSMd59h/L6SNu9UoPJ57HH01GyBHoRt8mgEXEiJDTVlIpAU9A
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk7epd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:21:08 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4bAmN4013223;
	Mon, 21 Dec 2026 07:21:07 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rgusb3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:21:07 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL7L5I448431394
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 07:21:05 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4B6DC20043;
	Mon, 21 Dec 2026 07:21:05 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2699620040;
	Mon, 21 Dec 2026 07:21:04 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.39.19.187])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 21 Dec 2026 07:21:03 +0000 (GMT)
Date: Mon, 21 Dec 2026 12:51:01 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH v3 02/14] ext4: only drop es cache if extent changed
 during split
Message-ID: <ayjTXU2lf9Qt-lyw@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-2-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280187@kernel.org>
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
In-Reply-To: <sashiko-outbox-280187@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: LxhY9XI3ZQkpUBeJlhRsPah1GEqrqsIi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX3EL9sTmzO+OU
 rJEdIY9aOTM/QcLW+zO6MIkN7YW818zZWscsvlEvVQvYI4MZMyeYIcPjptkNFplSS/a/6Vlo/6R
 A1uWOpgJk9JaUGY6i15cxuycPizJPYA=
X-Proofpoint-ORIG-GUID: LxhY9XI3ZQkpUBeJlhRsPah1GEqrqsIi
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b28d364 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=JbQ5QfNL5EJ5RG3b1zcA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX40KnGQ53Pd44
 rGi8EPbpAjm675rqMLHBMZshiLEekFT4NyK8NCDzgQYzeksmPTc9+/kAy6tU/vMx3TKE0h39WzT
 hPvriGiHOLK/n1WVlX6waTFg0zO/tjhU+YYnyha6Bbm/GoEM+i6YFPunZI0QqwKE3A5MGEIZPid
 O0bhoomt4dhOEBae7FCWHjOXSlTDSz/XiwlXtFRvv7wdskWpTzVNdS3o5hbw/ONR3J2+N5JtWNx
 3kfHZZJmGkORcmk0MWKZpJZc5JSSV5P3JnGjuHAda5k/RBUswkZ/n+vQSGTUZJabmSE1RQiDxFU
 e0X2Ge/n43zPyMUAvlz5yByhP0dG2WHfWPNx6R3o9zvcqQDv3Q/FVcowSGx+io9YQhDDm9NERYb
 ePUz63LRe28xTE6CM3HnvvpE8+WPMoosJWn7cyw+pfvOo0kFLLnaI0OV2KxtkUAP1Fi0r1kbwJq
 FaJKAvOAeCEMyPhkjCw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019

On Sun, Dec 20, 2026 at 08:58:10AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ext4: ex_changed cleared after partial insert ENOMEM in
>   ext4_split_extent_at()
> --
> 
> commit 31606c5e83c1a98596d986bf610529c651c7ec30
> Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> 
> ext4: only drop es cache if extent changed during split
> 
> This commit adds an ex_changed flag to ext4_split_extent_at() so that
> ext4_es_remove_extent() is only called on error if the extent tree was
> modified and not restored back to its original length.
> 
> > diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> > index a8d0a0aa1d11a..7fb48bbece43f 100644
> > --- a/fs/ext4/extents.c
> > +++ b/fs/ext4/extents.c
> 
> [ ... ]
> 
> > @@ -3319,13 +3322,15 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
> >  fix_extent_len:
> >  	ex->ee_len = orig_ex.ee_len;
> >  	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
> > +	if (!err)
> > +		ex_changed = false;
> >  out:
> >  	if (err || insert_err) {
> >  		ext4_free_ext_path(path);
> >  		path = err ? ERR_PTR(err) : ERR_PTR(insert_err);
> >  	}
> >  out_path:
> > -	if (IS_ERR(path))
> > +	if (IS_ERR(path) && ex_changed)
> >  		/* Remove all remaining potentially stale extents. */
> >  		ext4_es_remove_extent(inode, ee_block, ee_len);
> >  	ext4_ext_show_leaf(inode, path);
> 
> [Severity: Medium]
> Can clearing ex_changed here skip ext4_es_remove_extent() even though
> ext4_ext_insert_extent() already mutated the extent tree?
> 
> ext4_ext_insert_extent() increments eh->eh_entries and writes newex into
> the leaf before calling ext4_ext_correct_indexes() and ext4_ext_dirty().
> Neither error path rolls back that insertion.
> 
> On a root node (p_bh == NULL), ext4_ext_dirty() can fail with -ENOMEM
> via ext4_mark_inode_dirty() -> __ext4_get_inode_loc() ->
> ext4_sb_getblk().  Because ext4_split_extent_at() treats -ENOMEM as a
> transient error, it jumps to fix_extent_len and restores ex->ee_len.
> 
> Under errors=continue, if that rollback ext4_ext_dirty() succeeds,
> ex_changed is cleared and ext4_es_remove_extent() is skipped.  That
> leaves the extent status cache populated and out of sync with the
> overlapping extents now in the tree.

Okay so this is a valid issue but the root cause seems to be an existing
bug.

Apparently, ext4_ext_insert_extent() can return errors like ENOMEM after
adding the extent to the leaf. This causes us to reach fix_extent_len:
and then corrupt the extent tree because we restore the split extent
while the other half has also been inserted. This patch only makes it so
that we don't punch the es cache for this, but the underlying tree
corruption is preexisting.

I think a cleaner approach might be that if ext4_ext_insert_extent()
fails after inserting the extent, we shall remove the extent from
the leaf.

Regardless, since this is a pre existing issue, I think we can fix it
separately.

Regards,
ojaswin

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=2
