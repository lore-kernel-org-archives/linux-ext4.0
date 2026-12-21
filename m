Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840054;
	b=Soc+niXmXvdrdCProDBsHtFJPNDzXds31CyYhdaanjh0+dvzBXvLnTKBGg7iTgsd8tD1
	 OWLPbrMHpHb8Kw7HW+ucscUJMqtqqSbS001LOQvjiyOrKXzWcXFOsPAg0mlnD16k4wZpG
	 7aU1lYPgiJz1nKWhmm/wUXmp8jFcgH/Yf0a+uPbTnDq2hnfs3NIwDoOqr/YnaCNFVfaaz
	 SAJgUiX3rQoLRympuPvWWvRMWe1ZhXTpIH+4lv3ctkULh4ysxGyIa+BKV7uxE4ATy1rvr
	 trerXgmBd17EA53oPDQBksqtJD1Ocdkeq696BRMrv4BARQ0EsjpOpadUbcLs2AqM3tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840054;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SBvPVyXbiQNJNbs9NMOgqUnLOskg62oLeqpact4Ilxw=;
	b=jPCvk2TVOYPXO6BKhM6jkw1tzpEFUn2CaTQcaV6CZw9Xq0Qty/Mg9XCH38fHEKJ/TGsX
	 Yx9gw8XcH/KBtiGAtPrTmofF9z0XDOPRdxU5mkF8b+y66G+ysmdyW9lLx+Ps1/TxeyO8P
	 FJCMo2+JTgjH30sgPFoolgjR+4eJ4w/6R6+zvOqKIdrUPtVnzSvYYCs6NG/+3VTNr8fUB
	 eSB2JgiUhB7kSLFbkZe7PbYiglLlQpSvleG4C+nQrc7r0yqGk3buRdbSGD0LpRUMixUd/
	 Q37jbb7MPyVI2u1F2iAd4BArJxymnpYC8FA1+vRvabkUZLShIOCQR9W/2cJU++hEHWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iuy6smUL;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D320E606A31A
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 08:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D320E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iuy6smUL
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL80IqJ924456;
	Mon, 21 Dec 2026 08:00:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=SBvPVy
	XbiQNJNbs9NMOgqUnLOskg62oLeqpact4Ilxw=; b=iuy6smULtj9eFIibRTPXX4
	EOXh3fNHkzQcEyvi7b9ww985nVDjGgrxIqkKgUzvZmLvdwynnknhXQJilh3wk7fM
	EytUs+QMe3KoyBUh+H+50JVPHYoARCX2RPCfcoYKdlOZPumF8mm5VdV4oJJW/vHg
	n92RYgMssEaF0NTjw24WuXu2FIvrCIy990lDWf95Bhv+beGgT5K+tRQYMOSi0SxK
	jikG2T4ppYgMrI5WixXY6LxCEUdzYGR0pnPwQ1JgXELc2IspFNFP68xpMjA2N44d
	/TOXYKU3GD6X+ZaeFOszR99s+uTHO2NGdnB3daOP1amm/CDGQbEvkIMXHcOpev0Q
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkusqm7c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 08:00:51 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7oKIt2975403;
	Mon, 21 Dec 2026 08:00:50 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp48pv2sh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 08:00:50 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL80mxX45875704
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 08:00:48 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A989020043;
	Mon, 21 Dec 2026 08:00:48 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 77E1620040;
	Mon, 21 Dec 2026 08:00:47 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.39.19.187])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 21 Dec 2026 08:00:47 +0000 (GMT)
Date: Mon, 21 Dec 2026 13:30:44 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH v3 03/14] ext4: introduce CONVERT_PENDING extent status
 type
Message-ID: <ayjcrAgbuY9OQqZO@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-3-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280189@kernel.org>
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
In-Reply-To: <sashiko-outbox-280189@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX7Gn+1uqlTNwS
 MMWQGe8IUvhgsiFTfOXbL4gmFfCJaxlPKDNh/J0FBEVNHjC443cSzE9jET0qPLDGGctgDsgqxTJ
 2K8hVUnjZuUi00x+mnu/StD/Uq5ByAuQ4Pspp4r0NrUiqowj2q9qldXZnKPSvNGhiKO4pBEr447
 yowp3f6v/Qy7gBJqbQc+WQGJJu++flT8R+v6c9ftgaveF4TjmfRzVg5V0W9wHxiKf9XytPgQ0AV
 2mOd+ggGwcjgF4vw4JnR2SlbMxfdqP86Yc/eMmb9W4UeovjnQssZ+QIZLYRwziGxNzgD4eiC9FE
 sUlxCyZmmWDRyMMga8pLmUZmSy5OeDjHvUuHrQugqQFV784lisYPHc+OO8iYLnq9VaXeqoRmwMt
 r6a/tcQAE4xgO+M5cgLrQrNtEKXoXcCFVtLFtUrMdDjrOh7Ea42q7qdqWgiw8QVssevodQ9AMYE
 0f507o5sy8sMulOTL1g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX9EQX049xVFhQ
 h9qYxQd4aa7CbbXZ20LPU28F8fD2HRMjlWPkcKIXHEal6JwWlIRARI1+wf7O/6PnLoUHlnAo57Y
 PvOlWHvn6lMxS5PKQdhDdJVTQQxX+3I=
X-Authority-Analysis: v=2.4 cv=U6oHnuru c=1 sm=1 tr=0 ts=6b28dcb3 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=Eoft9CNJZOMfurRiK3cA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: FDcujpB7Kdju-qHXUGMQKfQrq0Aua0BC
X-Proofpoint-GUID: FDcujpB7Kdju-qHXUGMQKfQrq0Aua0BC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210022

On Sun, Dec 20, 2026 at 08:58:47AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ext4: ext4_es_cache_extent() evicts unwritten extents on
>   CONVERT_PENDING
> --
> 
> commit 05c41f5fba64f793567e835052afb91965f7ddb7
> Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> 
> ext4: introduce CONVERT_PENDING extent status type
> 
> This commit adds the EXTENT_STATUS_CONVERT_PENDING extent status type to
> track unwritten extents with in-flight I/O awaiting endio conversion,
> keeping them in the extent status tree under memory pressure and allowing
> them to conflict with on-disk unwritten extents during caching.
> 
> > diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
> > index b7fb8502f9d46..ac9ba117c64ca 100644
> > --- a/fs/ext4/extents_status.c
> > +++ b/fs/ext4/extents_status.c
> 
> [ ... ]
> 
> > @@ -1076,6 +1080,15 @@ void ext4_es_cache_extent(struct inode *inode, ext4_lblk_t lblk,
> >  	    ext4_es_type(&chkes) == EXTENT_STATUS_DELAYED)
> >  		return;
> >  
> > +	/*
> > +	 * An ondisk unwritten extent is allowed to conflict with
> > +	 * convert_pending since the latter signifies an ondisk unwritten extent
> > +	 * about to be converted to written due to endio.
> > +	 */
> > +	if (status == EXTENT_STATUS_UNWRITTEN &&
> > +	    ext4_es_type(&chkes) == EXTENT_STATUS_CONVERT_PENDING)
> > +		return;
> > +
> >  	ext4_warning_inode(inode,
> >  			   "ES cache extent failed: add [%d,%d,%llu,0x%x] conflict with existing [%d,%d,%llu,0x%x]\n",
> >  			   lblk, len, pblk, status, chkes.es_lblk, chkes.es_len,
> 
> [Severity: Medium]
> Can this silent return leave preceding unwritten extents evicted from the
> extent status tree?
> 
> Suppose an on-disk unwritten extent [0, 1000) is split in the extent status
> tree into [0, 500) unwritten, [500, 10) EXTENT_STATUS_CONVERT_PENDING, and
> [510, 490) unwritten.  When ext4_cache_extents() caches [0, 1000),
> ext4_es_cache_extent() calls __es_remove_extent().
> 
> Because __es_remove_extent() removes entries incrementally, it erases the
> matching [0, 500) unwritten entry before returning -EINVAL on the
> EXTENT_STATUS_CONVERT_PENDING entry.  ext4_es_cache_extent() then skips
> __es_insert_extent() and returns silently here.
> 
> The [0, 500) range stays uncached until endio clears the pending conversion,
> causing repeated extent status misses and EXT4_FC_SNAP_ERR_ES_MISS fallbacks
> in ext4_fc_snapshot_data_ranges().  Stopping at the first pending entry also
> masks any genuine status conflict after it.

Hmm so I've been thinking a bit about this and yes it's unfortunate to
have the entry dropped when caching but there are a few things that make
it not that big of a problem:

1. The fact that we have this state implies the write/falloc paths would
already have read the leaf extents from disk and cached them in the es
cache. Which means chances of ext4_es_cache_extent() running are pretty
low for this leaf/range and will mostly show up when the es cache is
reclaimed or when the leaf ex bh is reclaimed or becomes unverified.
This means we are probably in memory pressure scenario which is not a very
fast path anyways.

2. CONVERT_PENDING entries are short lived, they shouldn't exist for too
long and we should eventually be able to cache the extent back.

Although we can do some smart caching around here, I think its okay to
let it be for now because of the above 2 reasons. In case we do see this
affecting performance in real world scenarios, we can revisit. Thoughts?

Regards,
ojaswin

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=3
