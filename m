Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745266;
	b=n4FLN8A4b8IeIYxho7zZx3HFf4EBxMVnwtiDsodmMNCCtJDTRPYZ1AzLCbi6/11/9JRh
	 JVNUQKAaJ4qb+85kGRJryQsLzSNJnwQFhS1qX/xuduy9ouzYGzfmH1ytz2zQWE0U+iO5I
	 H2/BMop0YmJ1r5zu+c/4I/ZsTfp+9Oirxs7e8fow9fhtl1RU71aONoiExl9VALJWI8YYe
	 WySJwrbfI3ca5RA76ESTN+CyEiQGB2gQJJnJarIv4xoTHOAF5x2tmfRXRdLDKpnA44GZn
	 2MU1PgZh49wGmIXGCmf6TFUWa6GyhfF1k1mWpwMtA/2dXaoX9e337sICvldtBqGeSxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745266;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pGrqa4vmBHoumd9jwviFOOmZEcKVBMRsxg1/kF0mbiw=;
	b=Jtw0ND1x6Ebg2Gtrb+eXYdSzdjE+0v96DH31X61ipXxffRp6K+wkLto2QFZb77ArsEm8
	 FobqcQqNOmHd8I57Bu/erNWN7aVShR7UhllVcUOhIm/QwRo98H+jnKEhQenAnQ/cX2Ke4
	 VTptRZK/Lk/d2+67hzHfZAyOkGXhQHq23C8mVCXVEXq0ZNOfx46Mpvs0plQgtm7Qy4hjc
	 tDFOtykq1GzW/X2R325u8DONaZoVOCZNlVt1cwNeIpUNMMwd4NWOxB/9lL8Ly9Jb4jCeo
	 60REYZQ1mwG0yiCeRhkjyhvKIp8q/velQ+yfeWocsJ0jEG5dXMkDuoM/6XIShdYN9cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WF9fvJae;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC607606A31D;
	Tue,  8 Dec 2026 15:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC607606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WF9fvJae
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8F06TI3700643;
	Tue, 8 Dec 2026 15:54:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=pGrqa4vmBHoumd9jwviFOOmZEcKVBM
	Rsxg1/kF0mbiw=; b=WF9fvJaeZcyZvC4EaA22MnGZN6jhbijMMYJM57/UocjaQb
	0aPCbcMXSxHboQtxAvJ3EhMcrSdQ++4CEeg3WFLTb/mpuYlHJ9wI+Ou1cB4ov0bH
	FJQamlWwS1DBsb6uRKPfnFQds1OmT0weuU0TDVYAx98IIfhELRVtSJfsC56g3/Ip
	DU8yVBDHcQU0ZLTNctqoVHQH7xIZ40WSl+mURGftsYPR7WZKt9HLyE6GAE5Miija
	rGZP/nWEm2OZBMMr8kobWHR04ajSBhxEprePUyVHuYPqsto3LgrkIqBIv2qlJ0TH
	gSLTwbRqhDvc7UOCFHvAKR+rPgikC1aDgSh4jT7w==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qpv7e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:54:11 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8EnRRs1512429;
	Tue, 8 Dec 2026 15:54:10 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee281dkx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 15:54:10 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B8Fs8IH51970342
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 15:54:08 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 57FF52004B;
	Tue,  8 Dec 2026 15:54:08 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8F93820040;
	Tue,  8 Dec 2026 15:54:05 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.214.218])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  8 Dec 2026 15:54:05 +0000 (GMT)
Date: Tue, 8 Dec 2026 21:24:02 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: "Theodore Ts'o" <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
        Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 11/13] ext4: update extent status cache when zeroing
 extents
Message-ID: <axgoGinO54eEUfeZ@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com>
 <20261127-ext4-endio-zero-bug-v2-11-4106968e4d15@linux.ibm.com>
 <27dc0f03-f986-4157-aa5f-c26b418255a7@huaweicloud.com>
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
In-Reply-To: <27dc0f03-f986-4157-aa5f-c26b418255a7@huaweicloud.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: _ScluzQSi8n9lapPcXARUc1J5RkESrt2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NCBTYWx0ZWRfX+J3BknouSnfJ
 DQyF/yXzhoD6O6bq5oqYPvaRIZ8HxTDeYOc5+ejc6dpX5q+B4c9PWtiaLyRtkgY6T8NrjXosSTC
 qeUVioY4x3t5xJKXNBKQ4E0tr4q9Oz7RHH2BREJszq2q3SXFeP6UQMgQjIgxr2+mLwioxdA8y7c
 VF4W6eEXuDVctwph2teDfosfkLr8ox8GM4tKsKodBI0dqL2fNkADtkxXD7qX0mOqRiD+qcWbwi8
 PrEgN50sEvG4jNnKo8o+s9kTvPSrNqUV7iemk5Swhr+k0S0r98DpVI8vhIrHDTBJxmoxllUMFsf
 3Eb+ZvA5aOzU/2GW9QLvB/OcIhcxGbbIAPm/+imy4I7kNiMhat+s/QG5WhHFuPQHcGWzWrsUndF
 0SIXa7BvjB3jo13U/6L7cw2bLCO5pb/qBo5s97cRZNs/twlX3uKt/6nvNmBzxRkja7ewOIEHebp
 SQFjRnajh2q3OTqYm7A==
X-Proofpoint-ORIG-GUID: d0OqKunvTEBWRzBrgVk0CqoZluE3hep3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NCBTYWx0ZWRfX6Cxv6Ybtl6t3
 yazSwVOe/kGE6Joc4vS5kPb5IwuAKgPry6u2GYFG6xDhYkoVSwm8Ntk+W2DTnfuyV47yH87MlsF
 vAyE43R/D+VQN0z2y5Tp0g0XSySW+xE=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b182823 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=WU8JqQtmVHMXYk3qsmUA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080054

On Thu, Dec 03, 2026 at 05:31:56PM +0800, Zhang Yi wrote:
> On 11/27/2026 11:10 PM, Ojaswin Mujoo wrote:
> > In case of zeroout fallback, make sure to mark the zeroed ranges as written
> > in the extent status tree. Be careful of only doing so once we are sure the
> > zeroout has succeeded and we have converted the extent to written.
> > 
> 
> I don't think this is correct, because it violates the EXT4_EX_NOCACHE
> rule. In the writeback context, we do not hold i_rwsem or
> invalidate_lock, so we must not load or insert any extent cache outside
> the range being mapped or converted. Otherwise, this would resurrect the
> issue fixed by 402e38e6b71f. The comment in
> ext4_convert_unwritten_extents() before calling ext4_map_blocks()
> already explains this.

Yes makes sense, but we need to do something about the ranges we just
converted as they might be cached as unwritten while the underlying
extent is converted. How about we drop the extent we just converted from
the es cache. This way it can be re cached later and should play well
with other paths including collapse range etc.

What do you think?

> 
> In the non-EXT4_EX_NOCACHE case, I think the range inserted by
> ext4_split_convert_extents() should already cover the zeroed part. As I
> understand it, there should be no need to insert it separately, right?

Yes right.

Regards,
ojaswin
> 
> Thanks,
> Yi.
> 
> > Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> > ---
> >  fs/ext4/extents.c | 26 +++++++++++++++++++++++++-
> >  1 file changed, 25 insertions(+), 1 deletion(-)
> > 
> > diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> > index 0f5d9f3c42a9..e8ebc518e58b 100644
> > --- a/fs/ext4/extents.c
> > +++ b/fs/ext4/extents.c
> > @@ -3341,8 +3341,15 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
> >  	ext4_lblk_t ee_block;
> >  	uint64_t lblk, pblk, len;
> >  	int is_unwrit;
> > -	int err = 0;
> > +	int err = 0, i, nr_zeroed = 0;
> >  	loff_t map_end, ex_end;
> > +	/*
> > +	 * zeroed[] is used to record ranges successfully zeroed so only these
> > +	 * can be added to the cache
> > +	 */
> > +	struct {
> > +		uint64_t lblk, len, pblk;
> > +	} zeroed[2];
> >  
> >  	depth = ext_depth(inode);
> >  	ex = path[depth].p_ext;
> > @@ -3397,6 +3404,10 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
> >  			if (err)
> >  				/* ZEROOUT failed, just return original error */
> >  				return err;
> > +
> > +			zeroed[nr_zeroed].lblk = lblk;
> > +			zeroed[nr_zeroed].len = len;
> > +			zeroed[nr_zeroed++].pblk = pblk;
> >  		}
> >  
> >  		/* zeroout right */
> > @@ -3413,6 +3424,10 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
> >  			if (err)
> >  				/* ZEROOUT failed, just return original error */
> >  				return err;
> > +
> > +			zeroed[nr_zeroed].lblk = lblk;
> > +			zeroed[nr_zeroed].len = len;
> > +			zeroed[nr_zeroed++].pblk = pblk;
> >  		}
> >  	} else if (flags & EXT4_GET_BLOCKS_CONVERT_UNWRITTEN) {
> >  		/*
> > @@ -3435,6 +3450,10 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
> >  		if (err)
> >  			/* ZEROOUT failed, just return original error */
> >  			return err;
> > +
> > +		zeroed[nr_zeroed].lblk = lblk;
> > +		zeroed[nr_zeroed].len = len;
> > +		zeroed[nr_zeroed++].pblk = pblk;
> >  	} else {
> >  		/*
> >  		 * We no longer perform unwritten to unwritten splits in IO paths.
> > @@ -3450,6 +3469,11 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
> >  
> >  	ext4_ext_mark_initialized(ex);
> >  
> > +	for (i = 0; i < nr_zeroed; i++)
> > +		ext4_es_insert_extent(inode, zeroed[i].lblk, zeroed[i].len,
> > +				      zeroed[i].pblk, EXTENT_STATUS_WRITTEN,
> > +				      false);
> > +
> >  	err = ext4_ext_dirty(handle, inode, path + depth);
> >  	if (err)
> >  		return err;
> > 
> 
