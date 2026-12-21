Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837313;
	b=FBcX0aHfby0L56WJ9t4GhgIl4wbK5kpNN0TMFFR1ak/pGX18WTXjRnCrxtRmfozGKTc0
	 WkOslA+opX8J+ZqYIaxuSpFwu54O+HdCopLcOb79nudFMR3LxKyKaV1DULZpTSqEWCmar
	 MtinVZW+LYUppmBd/qIL6QhM1F4NhX0jOXodnYGrxyI4hGDwfQKE+WKxNJ9kg6RzYVFrF
	 mqX3w8OctxU1BxJz3G+D/bRIIFYqdIhWN9FzNl2dNruReDMAlgZH2sUHm00KKEBC99R/P
	 xR/+PswiSHdOy2Hk6oFPRbD53k/XQuHm//lEN6Vjqjq2oVFIAWzvf1EDjUlpsh8Cpew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7VSdBe5PoG5q5I1HVTDEHKYq2pKYEC+7kNYPsNIZmfs=;
	b=ZLmw31x2iBSDH4XDnTp6PZzPZT1LQL0ZaiUyg+wC2OHYRR3S+Zjy2+YYSHVzF7AyJr1S
	 4El8WCXXVfvi2xqIdttN4pusAjAmXcHZx2Q5Vu0rIJzRCl16RP9Ia1icav8aB3fJSAFBi
	 9mOcGDL2XPP8kx7RYTbk4Jief/sPMRTD7TgWsRV7Qrt+CsHvZMBjlXQbxH+cWpdGMKCut
	 sxx3trprtZ/oJ8Okk7AbG3WFxGJ6NNqcJc6bwvuYxtskQGptfsr+jLfTa2NIGEuIeqYoe
	 5kj3WQ6TYpOZpJ/SknYF020qG5AVhFt8zcEuyT8nkoU4ceGxDHt7+3UO9J6AQWZZFrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Mvpvww5J;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2A0606A333
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 07:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F2A0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Mvpvww5J
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL50CXD508901;
	Mon, 21 Dec 2026 07:15:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=7VSdBe
	5PoG5q5I1HVTDEHKYq2pKYEC+7kNYPsNIZmfs=; b=Mvpvww5Jl68HmS8/r2ffHP
	RhrBSkEoRNmWKb+vPdpqlR4x9PLQUZvAfycqGULrJktD1vINJbUEgo3ze/yDWT0t
	TgciAI4PEjQJWz1r5FIW85AW78EAqkmUt4G3WHu/x9m28S10XD2VTaK24rWwwFpP
	6e1j0los8fdzilEugBzhmYRAaasn2fu5bPeR/ps6/WTvKjHOFnBOKIAQDDMPC8sm
	mm+miVUe+TrD9tnhQMMRPgLsKjxN2bFp4ujBEPFnz0ZlnF1bW6d4ZSqsKH3mL1iV
	czQ/SD6lyTkT8kRbuWsFElLovC8s43m3HeJWOy9oz9iRhAg8+40OGIiumB46q7Sg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkusqftg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:15:10 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4amcR193126;
	Mon, 21 Dec 2026 07:15:09 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jutxh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:15:09 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL7F7lw47513918
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 07:15:07 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1984920043;
	Mon, 21 Dec 2026 07:15:07 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0888220040;
	Mon, 21 Dec 2026 07:15:06 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.39.19.187])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 21 Dec 2026 07:15:05 +0000 (GMT)
Date: Mon, 21 Dec 2026 12:45:03 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH v3 01/14] ext4: disable zeroout fallback in
 ext4_split_extent()
Message-ID: <ayjR9zRj6hYeTBJZ@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <20261220-ext4-endio-zero-bug-v3-1-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280191@kernel.org>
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
In-Reply-To: <sashiko-outbox-280191@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX9Pb23y4czSpT
 XzyQEotEG1UtbYq36dN/LcVuP+9rOTw8OouwouM3pWPEY3nc5TwvVa+TBG0ivRthMbglQgg7Dup
 rEyA3rnUF1pBaLFNazfq89Qz9EVJQ8pDRyzN+RcQV/qAIMQbzfONwF0Tv2SP5Wc9UDCXdMNqHGM
 Bb/JcagGs/axpAYQOCi8afV0L2wON4AX5vepr2zSXlYR+17WyCmlnrjhKVtDl5ZuGKAeT0cIcZ9
 +xr3KPGIQVrEwZZD0DRjD9RXfKYgq6rA+hExl01ltnCrsZYrLbv5AFrEuqD0aSVTaKdv2DshVil
 F7j0vAOXkDlSC+vR76E4DuUJHGfvXMxswBQDoJbfEuDRQE24WLnbQVAgjSXpy4yHvVLbr6EpUqi
 gmLemwrei0XXLYIYngSRwmxqLwc/2beMqt/Eh8eLq62jitUSPlmEtKf6XJHVc+YtNuhGKaicS2N
 1e2bQJ+8qLjKx5Is2Ow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX/bMBLHDpO/Py
 uPb/DTCF8vBhDw/5LABKaPbAu7vFnCXuWqzN+s7O78s+VQL7TnLfg3sfbVmGnWSmQNjnVsBePT5
 B1Uz5wIaDoqFfuSstKRfbWKvb6uUX5I=
X-Authority-Analysis: v=2.4 cv=U6oHnuru c=1 sm=1 tr=0 ts=6b28d1fe cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=c92rfblmAAAA:8
 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8 a=cRkM5QFPA1eHrx3BNGIA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: -bpDmR_yOWSPVwaUsj5Vb8KbM7SOvwjc
X-Proofpoint-GUID: -bpDmR_yOWSPVwaUsj5Vb8KbM7SOvwjc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1011 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019

On Sun, Dec 20, 2026 at 09:00:53AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] ext4: disabling zeroout breaks 15 KUnit zeroout tests in
>   extents-test.c
> --
> 
> commit 079e0f2def65b8bafc2a1b3734b946fe91ddc60f
> Author: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> 
> ext4: disable zeroout fallback in ext4_split_extent()
> 
> This commit temporarily disables the zeroout fallback in ext4_split_extent()
> and proactive zeroout in ext4_ext_convert_to_initialized() to avoid a race
> with in-flight endio conversion of unwritten extents.
> 
> > diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
> > index b65b0261ee5c3..a8d0a0aa1d11a 100644
> > --- a/fs/ext4/extents.c
> > +++ b/fs/ext4/extents.c
> > @@ -3512,6 +3512,9 @@ static struct ext4_ext_path *ext4_split_extent(handle_t *handle,
> >  	if (orig_err != -ENOSPC && orig_err != -EDQUOT && orig_err != -ENOMEM)
> >  		goto out_orig_err;
> >  
> > +	/* zeroout fallback disabled temporarily, return the original err */
> > +	goto out_orig_err;
> > +
> >  	/* we can't zeroout? just return the original err */
> >  	if (!(split_flag & EXT4_EXT_MAY_ZEROOUT))
> >  		goto out_orig_err;
> > @@ -3766,6 +3769,9 @@ ext4_ext_convert_to_initialized(handle_t *handle, struct inode *inode,
> >  	split_map.m_lblk = map->m_lblk;
> >  	split_map.m_len = map->m_len;
> >  
> > +	/* zeroout disabled temporarily */
> > +	max_zeroout = 0;
> > +
> >  	if (max_zeroout && (*allocated > split_map.m_len)) {
> >  		if (*allocated <= max_zeroout) {
> >  			/* case 3 or 5 */
> 
> [Severity: Low]
> Does disabling both zeroout paths break the 15 zeroout KUnit tests in
> fs/ext4/extents-test.c?
> 
> test_split_convert() injects -ENOSPC via ext4_ext_insert_extent_stub for
> each is_zeroout_test case and asserts that the extent is zeroed and
> converted, so running CONFIG_EXT4_KUNIT_TESTS fails all 15 cases.
> 
> Although commit "ext4: re-enable zeroout fallback" later in this series
> re-enables zeroout, this breaks KUnit bisectability across the intermediate
> commits and would permanently break those tests if backported standalone to
> stable via the Fixes: tag.
> 
> Calling kunit_skip() for is_zeroout_test cases while zeroout is disabled
> would keep the KUnit suite green.

Yes makes sense, I can skip the zeroout unit tests.

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com?part=1
