Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451459;
	b=bhUt4nFHXrSInAklrGAeBWZeXFW2gu+W7tMJSLFKVBzr79Lt7FM/IEiRJq1pgOvNhy4M
	 Y8Jlkiax8CtlSPzwWMYCR8wzu+MUlS1MzbmbQ3H0NdqtxBPjwFlxFG62UdStH7hXjfpPu
	 BKatlC1Ioe57YYa0Y6o3SWHWznuf4wSxCWaQjlpZFZpX8EmG1S7FBK+BHyVTo3vqaEHJN
	 DI7YpKjifwvfy0POdlreWUjZQ5UT2q8RvPXlZjmI+pQzO63JMVSiv/V34HKcMVmR6sfMb
	 R4kgNCYvAa/5ebRZd514JsmI0VFMDGFaW0WnR40Sjhz51g6BVfCFwdowDqVqUgJ8eKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451459;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=H3WKSEv9o6d1Upp3N60IMobO2y6UUXr8IkFgzUboGtY=;
	b=SEvcoFHjBqJH4ySYcXb+5yc2jzsWoNrHAHHIfe0vl170Em7AokqtQWoUyyzGp7km/7uW
	 CjdiSj0wHbfJKD3lUYzFDEjW8fCe/3jKmSTfAWwGNWd4nyVd3jm1q4/TbQvY0AFNyHblq
	 09Oe6gFD7BNDbY8i13r0ljV9xYVj/51GIE29Qhcjsn5DAOzLLjiVww3IX3Mn/W9fpF+dq
	 vrFy4ByJ1l6s6S/ofQHzEp+m0+f2Ey2U0ZOrYbBk4sdThov+ZHSDJfVCdykjxJN64a8XZ
	 nCsAwkEbXQNOgvo/sBLJfaWNhzDoqmsqjZtQ9/NVAwUhqXIfzEa6sprmI0rnrd+WMoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JK8bs8Kw;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54426606A31F;
	Mon, 28 Dec 2026 09:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54426606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=JK8bs8Kw
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS80QAX352252;
	Mon, 28 Dec 2026 09:50:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=H3WKSEv9o6d1Upp3N60IMobO2y6UUX
	r8IkFgzUboGtY=; b=JK8bs8Kw4dhqjdL2aH4uavj1DNTNNu0QrPYV9iRulJrdoO
	CiBzDEmxGkop+wcr3KBxZ/rFV4oCrJ2wC3Zoa1N0Wtgrd8wj8Idphy4TjWqyeuWe
	7r/EdwEPU1ZgCQ+d8edFPMQnXepHkeXFx+OkOiY/a2HV8QKBh4JN6Wb3a5vLqjjl
	plSlLdXTvTNl9VgBvlpDSLyuxiRtPVgeaiqH6NamMzd86GckpPAdQWr7t/8n2v5N
	ATCTPHD7+Q5Uf6XPJdRCsas+YEPKmbe0rcs9qG0DU6DL67DL8A6suiBpRr05k60s
	DqIWqLLgNORFyx23GWzPeOW2gJLoBE4ngUovcvqA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jt57up2sx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 09:50:18 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7ng7H1087965;
	Mon, 28 Dec 2026 09:50:18 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jttkyksm0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 09:50:17 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BS9oG6j49807822
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 28 Dec 2026 09:50:16 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2CB0C20043;
	Mon, 28 Dec 2026 09:50:16 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 490E920040;
	Mon, 28 Dec 2026 09:50:02 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.39.24.58])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 28 Dec 2026 09:50:01 +0000 (GMT)
Date: Mon, 28 Dec 2026 15:19:59 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: haru@ten.jp, "Theodore Ts'o" <tytso@mit.edu>,
        Andreas Dilger <adilger.kernel@dilger.ca>,
        Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        "Jose Fernandez (Anthropic)" <jose.fernandez@linux.dev>,
        linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org,
        regressions@lists.linux.dev
Subject: Re: [PATCH v3 00/14] ext4: fix endio zeroout corruption by tracking
 to-be-converted unwritten IOs
Message-ID: <azIwxz8_Zse8HAaT@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261225213152.13218-1-haru@ten.jp>
 <b8138e92-fe58-49fa-9fd7-db671e56cadb@huaweicloud.com>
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
In-Reply-To: <b8138e92-fe58-49fa-9fd7-db671e56cadb@huaweicloud.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: wNW3ZrwU75v7pknzz-WL76i0k5J4tiJ2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfX1XZ1VePEMXUo
 bB3jpwAe0YzRTtDy79ODGj/OQlO9H4/aO0X9ozjEc5zrEWOKpriZ67mK7i3YYQyUfNo4v4bB6Ia
 enR8P5YzYYa2V+Y/9kRfG8jB6o2FRZU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfX4AMytnir1UKd
 d1oFoVqh2sMgcUEA3JNw5rR2ti9p5O0dGG0T9sISs8q8AHDLvFQN9NWERKiHlhNi08qglAPrIJM
 DdEP2rqZyBfW9mSwnqMAiU2cyzz6tAAhe6VA1isg+A0WGN3B5rmLSoCafvySxrdLE+m+fN8NULU
 Atkl/SOXFnSr34Sy2ZdSAc20XhA/51AnfRhIWX2tfcd+dFSM/5dvCWPOHzQaqS34yXmHE2NVneJ
 g0WBczXUIs4ORhDGr09CJvfQxsWifYPDgGotwflQhc2xoFJwlRcFAjzOIxeFpqFjRgCR+kRTKRi
 wtB0bJfmM940Rwz2jbj1P/yVcNBs+VVnMWKyNFnWu7Zcnf2EzRLBh8/VMh8fOtxnoDG8LuvWWVf
 RKhoEt4w+ZUd/OGP2Hbei22U8lzF+RqLASpCPSEDQJszCmqipxpYMJmbhWjUglieZzdcgPdAlMo
 MHxszVyRMgT3MXL+zZg==
X-Authority-Analysis: v=2.4 cv=bvTZl0ai c=1 sm=1 tr=0 ts=6b3230db cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=AiHppB-aAAAA:8 a=sWoroopAmg10tIhCxpgA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: nsLRVCRX9jnBWoinFA5QVVU3TD0oc_GM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 impostorscore=0
 spamscore=0 clxscore=1011 malwarescore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280036

On Sat, Dec 26, 2026 at 10:51:07AM +0800, Zhang Yi wrote:
> Hi Haru,
> 
> Thanks for the report and analysis. Before Ojaswin replies, I'd like to
> share my thoughts for your reference.
> 
> On 12/26/2026 5:31 AM, haru@ten.jp wrote:
> > On Sun, Dec 20, 2026 at 01:50:12PM +0530, Ojaswin Mujoo wrote:
> >>   Patch 1: disable zeroout, this can be backported by distros as a quick fix
> > 
> > Hi Ojaswin,
> > 
> > Thanks for working on this.  We build our own 7.3 packages and still hit
> > the bug on 7.3.11.
> > 
> > First the backport.  7.3 is a longterm kernel now, projected EOL October
> > 2028 [1].  On 18 November you were thinking of patch 1 plus Zhang Yi's
> > POC fixes for 7.3.y.  Is that still the plan?  If so, could patch 1 get
> > a stable tag in v4?
> > 
> > If it goes that way, please also include the free count change from
> > his second POC [2].  
> 
> 
> This POC is still pretty rough and can't be merged directly. I'll need
> to split it into patches, clean it up, and run full testing. Also, since
> it has context dependencies with Ojaswin's series, I'll send the formal
> patches once Ojaswin's patch set is mostly ready.
> 
> 
> > It's not in v3, and patch 1 alone wasn't enough for
> > us.  We do get ENOSPC instead of a silent loss, but we also get it
> > when blocks that were just freed would have been enough.  And if the
> > file is opened again after the error was reported once, fsync() returns
> > 0.  dpkg does it that way: sync_file_range(), result ignored, then
> > open() and fsync().  When we wrote files like that on 7.3.10, some were
> > lost and only sync_file_range() ever returned an error.  With the count
> > change on top, and Jose's exception for EXT4_MB_USE_RESERVED, every
> > write went through.

Hi Haru, Zhang

Yes you would need Zhang's poc over the zeroout disable patch to
completely fix the corruption and the frequent enospc during endio.
Although, it feels a bit weird that dpkg skips sync_file_range() errors.

> > 
> > Now the other two data-loss paths.  Line numbers are fs/ext4/ in v7.4,
> > and they match a79543c10b20.
> > 
> > 1) EDQUOT ends up in the same fallback (extents.c:3512), regardless of
> > free space.  A sync direct write converts its extent in the writer's
> > context, so a hard quota limit applies (workers and root are exempt).
> > If the split needs a tree block and the file owner is at the limit,
> > dquot_alloc_block() refuses it (mballoc.c:6284), and the rest of the
> > extent gets zeroed and marked written.  A concurrent direct write still
> > returns success, but the data read back is zeros.
> > 
> > From reading v3, the refused write now fails if there is another
> > conversion pending in the extent, and its range stays marked (patch 8:
> > "we just don't clear it at all on dio errors").  After that, any later
> > write to the rest of the extent that needs a block fails too, even with
> > nothing in flight.  You called these leftover marks a known trade-off on
> > 21 December.  That's fair if it takes an I/O error to get them, but at a
> > quota limit they are not rare.
> > 
> 
> 
> Yeah, this is definitely a regression. Previously ext4_split_extent()
> would still do as much zeroout as it could even on EDQUOT, but now that
> extent splitting happens at I/O completion, we lose that fallback, so
> EDQUOT cases will see more I/O failures than before after this series.
> 
> My idea is to use dquot_alloc_block_nofail() for extent splitting and
> allow a small overrun of the quota hard limit. I noticed that the
> delalloc path uses EXT4_MB_DELALLOC_RESERVED and only reserves quota for
> the data part, so inserting extents in delalloc was already allowed to
> slightly exceed the hard limit. So I think we can do something similar
> for the unwritten extent splitting case we're hitting now. Thoughts ?

I agree Zhang, we already us dquot nofail for extent tree allocations in
delayed allocation, I don't think it should be much of an issue to
generaliz it to all write paths. A quick LLM assisted calculation tells
the space taken by extent tree blocks in the worst fragmentation case
should account for 0.3% of the data it holds, which should be an
acceptable amount of overshoot.

I'll make that change in v4.
> 
> 
> > 2) Once a conversion has failed and fsync() has reported so, rewriting
> > the same cached page doesn't help.  The buffer_head path, still the
> > default, cleared the unwritten bit before the I/O (inode.c:2460) and
> > nothing sets it again.  The buffer is still mapped, so the new write
> > doesn't ask for a mapping (inode.c:1386), writeback thinks the block
> > doesn't need one (inode.c:2315), and it is never converted.  fsync()
> > returns 0, and after the page leaves the cache the data reads as zeros.
> > Today a failed split already reaches this state if the extent ends past
> > i_size, since it isn't zeroed then (extents.c:3885).  With patch 1 it
> > always does.
> > 
> 
> 
> IIUC, this is a separate pre-existing issue, and it can also occur with
> ordinary I/O writeback failures. The reason we call
> clear_buffer_unwritten() on the bh before submitting the I/O instead of
> after the extent conversion is a performance and clarity trade-off.
> ext4_bio_write_folio() doesn't submit unwritten bhs, and having the
> endio worker loop over every bh in a folio to find the ones that need
> the unwritten bit cleared wouldn't be very efficient.
> 
> I think we can look at this separately later. For now, we're already
> planning to revert the traditional buffer_head writeback path to
> splitting extents at I/O submission. With the existing ENOSPC retry
> logic and the EDQUOT optimization above, that should take care of the
> wider impact from ea96cb5c4ae3 ("ext4: don't split extent before
> submitting I/O").

Yes, sounds good to me aswell.

So Haru, I'll work on the feedback and make the changes. I think some of
the design decisions (mainly leaving the covnert pending entries after
dio failure) needs a bit of discussion, so if I feel that'd take some
time I'll see if I can send the fix + disabling zeroout bits separately

Thanks,
ojaswin

> 
> Thanks,
> Yi.
> 
> 
> > Would you prefer these fixed in v4, or in separate patches?
> > 
> > We saw both in QEMU (x86-64, no KVM, 4 KiB blocks) with our 7.3.10
> > packages; fs/ext4, fs/iomap and fs/quota match upstream.  For 1) we
> > silently lost 38 of 156 blocks in one run and 98 in the next,
> > with 98% of the filesystem free.  For 2) it was the page in all 12 files
> > we tried.  We only read mainline and v3, we didn't run them.
> > 
> > I don't have a reproducer or a patch to send. We experimented with
> > always splitting before the I/O, for direct writes too, and that fixed both,
> > but then writeback can fail with EDQUOT.
> > 
> > I used Claude for the analysis and the testing.
> > 
> > Thanks,
> > Haru
> > 
> > [1] https://www.kernel.org/category/releases.html
> > [2] https://lore.kernel.org/r/9be1cb3e-4417-4609-bc0d-67dcfa24aa10@huaweicloud.com
> > 
> 
