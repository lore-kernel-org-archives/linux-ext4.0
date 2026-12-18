Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575723;
	b=nq8KORJEt7jUcCTmWVLCtNEOSSrJqUiFHu3TQ2oBi/1+YWZypk209SFVQX552b81y7o9
	 +2SIF/W9dDxDBJ3YwRssQd/K2+U7bV4AOwynHox9jjH6eScUTz/JGErireKHtC0ekWksq
	 mlUUAss1f3I+b93g1jCaKmc1oNH/3Gl4UKGJXSCLVCQROMoGryT977Pmys/kdvoe4Zing
	 Yt6Ip7gl/5N96PIx2PjRr1ATsdrvJjoJlzntOdnuooqd7xj7DS7qYjk7kCfVh5msfH5C5
	 sGrrJaAtOaWyH2Gpez2aEi23fSHAFpvolYnJKvzd6E29fcciM8Qj5R6akZ9kMs5isTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575723;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Sbw3hnwpNUv1yKlFRzGRDpBqB8Ce5f4v0kHDi8LjPqE=;
	b=P0d9r/HA/VbyFwJnTjNKRG611R4ttmLHxrO7QyApjDZlW7vaRK3koQ2AG/g6nCo6K8rl
	 1E+ncf5p9kOXK6JRdhfeX7Lmbo/wu8UmX2PqVCG8FGccR2w+NdcXPBd/etSaiIGlRetJz
	 efV+pzR6eJMf633xL0Ku+2jBLoNR4aF1HuI+LVwT6kj0UobHFxJxVMF/x1aMRx97u6+J6
	 0qOL5VF7zYloCAGoOcn6fA3+eIAPhN3U6sV21JBn+GcPPQdBmrv5a4Gi/bdYNtvlcIPg8
	 MsaSkYP33AFz+kJbvcYLDqqH6cHtcu+lceQ6fc6NkHZI6cfW/LxEdzOOq+WotiOMOOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MOAl3MvN;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C75606A31D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 06:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MOAl3MvN
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI622aO649583;
	Fri, 18 Dec 2026 06:34:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=Sbw3hnwpNUv1yKlFRzGRDpBqB8Ce5f
	4v0kHDi8LjPqE=; b=MOAl3MvNgP7bBJ3NYj3FeiDxxY+ykvQRkvS2/lwfM/iAEN
	UHdVDj5J+36Yd+7Uwjh2ApJp7KUx2Gw5DVAnAdT+zje9meRo7xFOi3Fj9MB/xLvB
	wo7HRB4u3irN/G0zq83NFthIIbzu+Bh3Vj8fZ9v3iH6mW6GNpz5Wz2GcN3PybHPf
	B2MQG26j95SAfYQbwqYjs3NgTx0O5HBplqaJZ0FaKTyOqmE4r2ErLn/bMzVsR1nW
	v0QNE4SrU6lnkpnGDNlGgEySbVlp4iYEAo+JM3rAh90NFYuNtHQ20UydaRzDELOi
	8poZOj/xwmJrOEw+4Lt5BHzpEzf8msYPrfOfDQ/g==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jmy6u83cd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:34:58 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3nNSr3951195;
	Fri, 18 Dec 2026 06:34:57 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmdg63y2g-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:34:57 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BI6Yte141484614
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 18 Dec 2026 06:34:55 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9284320043;
	Fri, 18 Dec 2026 06:34:55 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8628620040;
	Fri, 18 Dec 2026 06:34:53 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.39.17.237])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Fri, 18 Dec 2026 06:34:53 +0000 (GMT)
Date: Fri, 18 Dec 2026 12:04:50 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Yifei Chu <yifeichu24@gmail.com>
Cc: linux-ext4@vger.kernel.org, "Theodore Ts'o" <tytso@mit.edu>,
        Jan Kara <jack@suse.cz>, Zhang Yi <yi.zhang@huawei.com>,
        Baokun Li <libaokun1@huawei.com>, hongao <hongao@uniontech.com>
Subject: Re: [PATCH v7] ext4: don't lose the split error when restoring the
 extent length
Message-ID: <ayTUCqaYeEOAfrcf@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261218012016.1086664-1-yifeichu24@gmail.com>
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
In-Reply-To: <20261218012016.1086664-1-yifeichu24@gmail.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNSBTYWx0ZWRfXxo8+xXAvURBP
 213sP8YaBnxKHD7jVk20QcXtYdWwmPI4jt21RYLR6d9esVLwaf8PWOC2gcceZPqx3KQqp4lLmaL
 4FGmlYzjXWxq11T6nFCOu0iPzgIhSAtMbCwTsbNQWSR3Rejw+ijiBRch4AE+4J1IxAx4am9+B/x
 1ec59zpk/dBJA5k1X6keq+7fUXDkqyZtJj8C7SuDMidP6RJ+ezDYCObQZhNYAj4ReHxpb09bRko
 DIcGtThexU0DZ7hF/fQEbaIyRKuGaUq9KafZPcRgsfjOdNyT/OfHnRrAgzKxZjjyeAruNekMr2g
 FPPjO4yC0VbdjEBE51gqvbWaqjNyVlG+yCGxi//U9M374iX/2iwgsVUbqaW8R7SeE+iUoupROh6
 JkYrK3FsDkniDNpWuaBEa1GNtZmQIjTnGhUH2tTAn+prxzd87Xxl55gPtpEIjQj8QhvkOEB9v/T
 BM0oui+/VRjrZFixdUA==
X-Proofpoint-ORIG-GUID: a9ALjWD0lFH_9qNqdC_cYd5YchTRUzvS
X-Authority-Analysis: v=2.4 cv=WsG+otfv c=1 sm=1 tr=0 ts=6b24d413 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=YZvvmDTqA2K6X5gKz-EA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: LLMtEGP2Jlfdld7GWqNJSq4UBLmQ4TdK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNSBTYWx0ZWRfXxR0R8Ait8qjU
 CzLmaZ5an3mboKzCx9/gxwd+jYDEH2QBYF+BzAsKCgIwl0Dx/iBKIcw42nJsT4DTfzn0J3G41iE
 HtrUG9D14pePqQXLJ/WqsunBrULkQEQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 spamscore=0 priorityscore=1501 suspectscore=0
 bulkscore=0 impostorscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180025

On Fri, Dec 18, 2026 at 01:20:16AM +0000, Yifei Chu wrote:
> ext4_split_extent_at() truncates the extent and journals it before
> inserting the second half.  When that first ext4_ext_dirty() fails, it
> restores the extent back and calls ext4_ext_dirty() again.  Since we
> reuse err here, a successful ext4_ext_dirty() here can overwrite the
> original error and return success to the caller even though the extent was
> not split.
> 
> Fix this by restoring the extent length inline when the first
> ext4_ext_dirty() fails.  This keeps the original error instead of
> overwriting it with the result of the second ext4_ext_dirty().
> 
> Fixes: a985e07c2645 ("ext4: refactor zeroout path and handle all cases")
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

Hi Yifei, I'm happy you've decided to help improve ext4 code but your
approach to kernel development really needs some changes. You are
relying too much on your AI and sashiko and it seems like you are
treating the list as your personal github repo and not doing the due
diligence before pushing stuff here. 

I'll point a couple things you can improve which helps us work better as
a community:

1. Your v6 introduced a critical bug which would have easily been caught if
you had run ext4 kunit tests in your local machine, which takes hardly 20s.
Please take some time to go think about the patch you're about to
submit, run tests on it. Atleast kunit tests and -g quick fstests. This
is the bare minimum, more complex changes need more testing.

2. You are sending new revisions too fast. Yes sashiko points valid
things but its advisable to wait a few days atleast for human
reviews so we can ack the design. (Unless something is outright wrong
like v6). Otherwise, you'll end up with 10 revisions in 5 days and none
of us would be able to follow whats going on.

Hope the above points help with your future contributiong to linux.

> ---
> Changes in v7:
>  - keep the extent length restore for the insert-error fall-through path;
>    only remove the fix_extent_len label, fixing the regression in v6
> 
>  fs/ext4/extents.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> index 125f628..73dcf58 100644
> --- a/fs/ext4/extents.c
> +++ b/fs/ext4/extents.c
> @@ -3238,8 +3238,11 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
>  	 * after ext4_ext_insert_extent() returns,
>  	 */
>  	err = ext4_ext_dirty(handle, inode, path + depth);
> -	if (err)
> -		goto fix_extent_len;
> +	if (err) {
> +		ex->ee_len = orig_ex.ee_len;
> +		ext4_ext_dirty(handle, inode, path + depth);
> +		goto out;
> +	}
>  
>  	ex2 = &newex;
>  	ex2->ee_block = cpu_to_le32(split);
> @@ -3287,7 +3290,6 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
>  	if (err)
>  		goto out;
>  
> -fix_extent_len:
>  	ex->ee_len = orig_ex.ee_len;
>  	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
>  out:

Otherwise, the changes look good to me. Feel free to add:

Reviewed-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>

Regards,
ojaswin
> -- 
> 2.34.1
> 
