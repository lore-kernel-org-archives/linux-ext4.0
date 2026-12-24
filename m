Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118064;
	b=qKvqmvh/u/jKElWl+ICXad358XqtKiW1N7Uf8PpL09thbVN3Nhv89Qjvsey0rbrHRhXm
	 l9jpkDgXqTaaMh69cYv9WUzJa9j6FyU70aMz0OWhhdzRQMXEjqZNzoKlbHPW+qXmkQHC0
	 ZBKNh38ZmvsGQVbS4sb69OjnRIqPbD4Wd6MTouXjVemkfdscgzp8VPWY7aS8U1lbnaKxI
	 ikCCMVbwNxmEm1vU3+1iFeIYcg8xy/bsDB3OvyotezP88wSkUc5mMZqdiNwtaueMuig5p
	 UcC11X3gaMN+TMMTtRdY/89yaz8E38TqIH9k9GnMwy12csfRROPsxiPSbsowvq6KOGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118064;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=svHpNryLmbjK67lx5DVQBZwqTb0rpPb5HXuYrRk5RWw=;
	b=JyGtNJZwltfwZtcxQ9CtaqcDmU50sJobs93754tpfZG8AJ+QEUx3QFjHQbrg53jAFUp1
	 t0Csa8PFTdJpacN7kE6CL885WdKQCPNG4SSoFKOYzi/069IpvZdKadW6u+qmyiP+3Rft3
	 vT85bfdut1AgO42neKTmiQ3OnvqoHG/c2LrqmYDpcesPdiuejEiaka8LzdA+EGfXW6oVr
	 907oxSVp5wJW7R3wfjWC9Z1KmtO5KaLcITEkdoWFr48+omeaXM2zInD59ob4qvSimBmG+
	 SsuuZ5KKrSxDe10hGShDOcEBZWHUvYRFOHfSOoZT0+UnxZ6am/nH6seOnh2Eo++lWHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="KTv/sMTd";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318F2606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 13:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KTv/sMTd
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO9UIk92059101;
	Thu, 24 Dec 2026 13:14:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=svHpNr
	yLmbjK67lx5DVQBZwqTb0rpPb5HXuYrRk5RWw=; b=KTv/sMTdK1G0+HAlZygpO4
	RRoDp1vEGpx6bdjoz0hNAslgw6PHdUtpiKNASsivKrruraK1XCfsOF7nAvwXmhHL
	ytYlyIkgXgoc8AvSnWBlODVEvSP5AJ6rFp5ypUHERe1AKzc2oXwkzlYVShzmLhx4
	BLr1awzmZCzG+SuolvZrNjacBu//H+KZnyNDNIb9eMjEMAgDy+40qzxs5VOIxtyr
	eRrr63Tmeg+9BLOxJjTk3nrWXBukELZA7iX+I/zKY8orOVulenDe0omTVNP0V4da
	P8uEr4vPFYGFArP5k3CTDDLaC251BsIP3UrzLib1Xitqbtmv3NYJmR1lb7QtnVpg
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uf3cws-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 13:14:20 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD4Lco2737121;
	Thu, 24 Dec 2026 13:14:19 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jr40vnghj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 13:14:19 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BODEHgD13566358
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 13:14:18 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D55D620043;
	Thu, 24 Dec 2026 13:14:17 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7BFA220040;
	Thu, 24 Dec 2026 13:14:16 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.214.113])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 24 Dec 2026 13:14:16 +0000 (GMT)
Date: Thu, 24 Dec 2026 18:44:13 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
Subject: Re: [PATCH v3 00/14] ext4: fix endio zeroout corruption by tracking
 to-be-converted unwritten IOs
Message-ID: <ay0apbOTPBKcp6jW@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
 <sashiko-outbox-280214@kernel.org>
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
In-Reply-To: <sashiko-outbox-280214@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MSBTYWx0ZWRfXxDalnqn5U9US
 CZxG0BC/GP3EjWgB2FmHlDoTUku4gdMKnx0vbmaseBBwf8wsKvvILNqf4zIcAUDVYFT4WyIQ6B2
 xpAgW1pxNI8vbdd6wfnF5UYdx2v5nzHRcFp6jUPs9AulRTSPZkx+EGDy2wA6LomlrFBpfBmGtwO
 u2GCEoUxUFS4qQEYfSEdSZH62EFoeKU/Ixwa9Azhjj88wqVMBBYhFGhwMRB1+UdjsPjTWdzj9cT
 Ha6FMoupa4GUo0dkttGxE8yPbqj1V1gavLiFViyqL5x7gFaMRTl69cYr2xhtcbPgJEay2p69LSK
 xmsnMHJl0NdCYfQy4y6jt+TlEEj7eURiEJ0jI64gc1nBjLWeM+9XoREc0uGgeu2bm09lMJTbx6P
 2GGpqKTnbNelf6LGpVeG0FrtNRzCEiKlISdztB1S62VIQG+OFVpFtK5SShbO61mORNGXHkzmwAm
 BUvBz79ZiXOIIS6N/8w==
X-Proofpoint-ORIG-GUID: ccvzyQk-VfK2FwMK52fDapNNzTsOOQzP
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2d1aac cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=c92rfblmAAAA:8 a=xqNOfqPpc6Ui-axc9_YA:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MSBTYWx0ZWRfX/7gaTiK+joGe
 Ffgcf4qkjjfGEBkzB/6QjKqBYT0v6N/T5kvAXpBGzdgetCEqxqzE2ygNGWsUu8C9SBqNTyvA6tk
 LMrGEcmtQkdgoAdPv5paU3BXmTP4uWw=
X-Proofpoint-GUID: ccvzyQk-VfK2FwMK52fDapNNzTsOOQzP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240051

On Sun, Dec 20, 2026 at 09:17:11AM +0000, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 14-patch series:
> 

So I went through all the issues. Some are valid and I'll fix those.
There are a few issues pointed here [1] where we might need a bit of
discussion.

[1]	https://lore.kernel.org/linux-ext4/aykTJ6biXsgxzTjt@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com/

I'll wait for some more reviews on it and otherwise on the series,
before the next revision.

Thanks,
ojaswin

> - Patches 5 and 6: no issues found.
> - Patch 1 ("ext4: disable zeroout fallback in ext4_split_extent()"): 1
>   potential issue (1 Low)
> - Patch 2 ("ext4: only drop es cache if extent changed during split"): 1
>   potential issue (1 Medium)
> - Patch 3 ("ext4: introduce CONVERT_PENDING extent status type"): 1
>   potential issue (1 Medium)
> - Patch 4 ("ext4: reset resv_used and pending variables on retry..."): 1
>   potential issue (1 Low)
> - Patch 7 ("ext4: add support to track convert pending ranges in..."): 6
>   potential issues (4 Medium, 2 Low)
> - Patch 8 ("ext4: add tracking for unwritten to-be-converted ran..."): 7
>   potential issues (3 High, 4 Medium)
> - Patch 9 ("ext4: add tracking for unwritten to-be-converted ran..."): 5
>   potential issues (3 High, 2 Medium)
> - Patch 10 ("ext4: add tracking for unwritten to-be-converted ran..."):
>   3 potential issues (2 High, 1 Medium)
> - Patch 11 ("ext4: don't zeroout if conv pending ranges are present"): 4
>   potential issues (1 High, 3 Medium)
> - Patch 12 ("ext4: add tracepoints for extent split and convert"): 2
>   potential issues (2 Low)
> - Patch 13 ("ext4: drop extent status cache when zeroing extents"): 1
>   potential issue (1 Medium)
> - Patch 14 ("ext4: re-enable zeroout fallback"): 4 potential issues (2
>   High, 2 Medium)
> 
> Detailed reviews have been sent as separate replies to patches 1-4 and
> 7-14.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com
