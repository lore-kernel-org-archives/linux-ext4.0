Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407463;
	b=uctEbwRr0wMytaiFOVTAkh4EKbQLR9Z58nOzjyyQRJnW2ppPn1+VIGGGuhXXrzcua+bG
	 m9BIUNpwF3J+odGticG9emuDal5Lnmi0btkPWZp7mO5l/SM0Xdq1uzHa47OY6pEqSEuzo
	 EQi9SLTBGn5GGwSPVMgw8YOxia1XjudoCXswWPxaEeRd3FuJYSfPMQ1KRkdEN8CfolkPZ
	 yfaQeN8TCAURYAijpNi3/daR8OT3OuxNmcRILv3jbD4cRAhzIm0XWtigNBvfUWuLxUmb6
	 1oDZ4+wQB3jZBIo4toJD+yq73pRgckF//M4Q4rV7ER0zWAZVkqsQj4cqGiOCeJiIMNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407463;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HdCpynyansH+Hqy7okDWTA2B2dy48h7U/ir4myuIay8=;
	b=x22edo9gJuyFQRcOD/6jsISRYbW1ODiGxVQUQATaY34ayNoTGGRO4XZ9gCSyfYnACWCg
	 fZDRJr9u/gU1U26fXTI7o7P6GbM+n+l+kl5pjU4HL0qI9jGgUoXtVtArAlW29CsRk6KBp
	 GTUNnYDqRcKAXyhg+5g38zOmP14brbjnJcQqJwq3/HO4QBNbjaQdieSYHBBNxklUSQOVq
	 5CGvjt/9lwqmAikyFToNFO1mpLBFITBLgteiiFvIZfXkZ1fWHK0ewr1hBYE6lp2Q7IZio
	 IZGkcnL6pdNAXgNxmhEwhYA9r7cOBPgvW1cEpsHVf3Y8stktYB/723RhuIziTB7Ierg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q+swg3mj;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4F0606A31D
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 07:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D4F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q+swg3mj
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG20biJ1087146;
	Wed, 16 Dec 2026 07:50:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=HdCpynyansH+Hqy7okDWTA2B2dy48h
	7U/ir4myuIay8=; b=q+swg3mjOtkneKfnqyal0AFJRBltnV97CoIPjQWhtQp/gC
	l1d09i+E2bch5jtbOeXP6Dw3G3o7VK9KQTei+C9CAS9h5Fjl8KAG7j2SClciKFfW
	qzyAm9I3qZm5blyWZGXL7WLKwaUz04ueDZ0lBcoMqgR6GnTBI+Vstc9pS47t4eu+
	wq9tpbnmIVnk3b8WJcIUiC6jzIXa2X/fJCudtpB8XmI7ksS/esQIcKJK7PKBFMKm
	6D5BoECCtie1HAJ0sAPMj/VhySnr8WSi2uP+ByIDyRqXofejrg7U6g4Q+yz5k2Pi
	zA8UcGCGjSw/ByppLX5NUvdkAHlWy28ui2UjBWLg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfuy59-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:50:46 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG75ReN647895;
	Wed, 16 Dec 2026 07:50:45 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k34jj5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:50:45 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG7ohkN39387528
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 07:50:43 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3DF562004B;
	Wed, 16 Dec 2026 07:50:43 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A7F5D20040;
	Wed, 16 Dec 2026 07:50:40 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.217.150])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Wed, 16 Dec 2026 07:50:40 +0000 (GMT)
Date: Wed, 16 Dec 2026 13:20:37 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Yifei Chu <yifeichu24@gmail.com>
Cc: linux-ext4@vger.kernel.org, "Theodore Ts'o" <tytso@mit.edu>,
        Jan Kara <jack@suse.cz>, Zhang Yi <yi.zhang@huawei.com>,
        Baokun Li <libaokun1@huawei.com>, hongao <hongao@uniontech.com>
Subject: Re: [PATCH v4 2/3] ext4: don't lose the split error when restoring
 the extent length
Message-ID: <ayJCzWQluJDrYep4@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261212162122.916869-1-yifeichu24@gmail.com>
 <20261212162122.916869-3-yifeichu24@gmail.com>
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
In-Reply-To: <20261212162122.916869-3-yifeichu24@gmail.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: eaNy7q1h745DQ8_eZlmeLUrBPbacssnu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOSBTYWx0ZWRfX3ITnaqR0sojV
 lw9a08TyXa0JDIvVbt2zHE+JmcWQaeCO7VdWMsv/KwkkcyKTuo7oKwUWKjJNLwyp72f1XxNrHEK
 qNsmiJXkWDC8tGUvG6DcObtmGiGW4y8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOSBTYWx0ZWRfX20tQhNpTgIjK
 SSiprE3dIIcMAMdd7AZ/t0hcYaZdXR7ZYl5DIRCDsRVV6fP1GmRF3ITujTuD0FfislJ22LB1dyW
 jHDM9PuouCrDRIK4Xbr4jE+OtfaGiS1wqNlu2S786++qA5FfNCBP9GzpDevm0P2cjKatHHcMwGh
 Sr3IKuNYLMt0vJu3Zu5IfOoGaVCQbT9Rm3tJCSeZ8dXfQW4KPEpZgbGpMerdLch/RWM9Vd+AcWw
 CnKAKGdPHuA8QbKa51pUMcqfvRbycK847Ed694jISND6TwW1+CvKfX03Fl/gkjzktam8p04LW+R
 IQBLQ+CQEHPvlagXrwF6gsCbBghF1sal1Oz2vTPUHU8I/XP/cZIgYCKWi3QnV0/3Hpee0tzGJDB
 801egx1P6DIG6pldf5DGhUd0R/u/I+56SH+djtfkBwYOEmjbQY9vMUFlNYnyhnvR9/iiqoDLHoD
 FCWJI+x3EaPWzec0eVw==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b2242d6 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=pGLkceISAAAA:8
 a=Rec878hXjzUmm1xLRokA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: qzVpmxwLibn4-7jZozoCdtVCvAvPbTKB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160029

On Sat, Dec 12, 2026 at 04:21:21PM +0000, Yifei Chu wrote:

Hi Yifei, thanks for the fix, its valid but I think the way commit
message is worded is way too verbose and difficult to understand. 
Same for the Kunit tests, which get the work done but the resulting code
is ugly and special cased. 

Anyways, adding some questions/comments below:

> ext4_split_extent_at() truncates the extent and dirties the inode before
> inserting the second half.  When that first ext4_ext_dirty() fails, it
> jumps to fix_extent_len, restores ee_len and dirties the inode again, but
> stores the return value of that second call into @err, replacing the error
> that made it take the recovery path.
> 
> If the second dirtying succeeds, @err and @insert_err are both zero, so
> the "if (err || insert_err)" check at the out label does not trigger and a
> valid path is returned although the extent was not split.  The callers
> then continue as if the split had happened: ext4_split_convert_extents()
> converts the range it finds in the tree.
> 
> Keep the first error when the write-back succeeds.  When the write-back

Calling this "write-back" is pretty confusing, this is just the extent
split path which is used by writeback, amongst other paths.

> itself fails, its error describes the more severe condition -- the length
> was not restored on disk either -- and it must replace a transient one:
> reporting -ENOSPC after the journal was aborted would send
> ext4_split_extent() into the zeroout fallback, which issues I/O on a
> filesystem that is now read-only.

How can this happen? Can you give an example of how an critical error
can get overriden by a transient error in this path? As I understand, if
the first ext4_ext_dirty() fails with a critical error like erofs, then
the 2nd would fail with the same as well.

> 
> The kunit test added by the next patch checks the two things a caller
> depends on: ext4_split_convert_extents() reports -EIO, and the extent
> starting at EXT_DATA_LBLK keeps its original length.
> Fixes: a985e07c2645 ("ext4: refactor zeroout path and handle all cases")
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

I think the commit message can be greatly simplified to something like:

  ext4_split_extent_at() truncates the extent and journals it before
  inserting the second half. When that first ext4_ext_dirty() fails, it
  restores the extent back and calls ext4_ext_dirty() again. Since we
  reuse err here, a successful ext4_ext_dirty() here can overwrite the 
  original error and return success to caller even though the extent was
  not split.
  
  Fix this by using a dedeicated variable for the 2nd ext4_ext_dirty()
  call.

> ---
>  fs/ext4/extents.c | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index 54a51da..b3bbe6e 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -3200,6 +3200,7 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
>  	struct ext4_extent *ex2 = NULL;
>  	unsigned int ee_len, depth;
>  	int err = 0, insert_err = 0, is_unwrit = 0;
> +	int restore_err;
>  
>  	/* Do not cache extents that are in the process of being modified. */
>  	flags |= EXT4_EX_NOCACHE;
> @@ -3289,7 +3290,18 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
>  
>  fix_extent_len:
>  	ex->ee_len = orig_ex.ee_len;
> -	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
> +	/*
> +	 * Restoring the length is best effort.  A successful write-back must
> +	 * not replace the error that made us restore it, or a valid path would
> +	 * be returned although the extent is back at its original length and
> +	 * the caller would convert a range it never prepared.  A failed
> +	 * write-back means the length was not restored on disk either, so its
> +	 * error describes the more severe condition and takes precedence over
> +	 * a transient one from the first call.
> +	 */
> +	restore_err = ext4_ext_dirty(handle, inode, path + path->p_depth);
> +	if (restore_err)
> +		err = restore_err;

The change is fine but the comment is not needed, it is too verbose and
the code anyways is simple enough.

>  out:
>  	if (err || insert_err) {
>  		ext4_free_ext_path(path);

