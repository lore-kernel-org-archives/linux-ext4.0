Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754900;
	b=CpTKdjB3C1MiFxt6isOT/JfGHHK/xi4BRf1da9Aw3KWBJwHbGanyTwcOWWwj4XoMbZXi
	 SpvbrD2qbc2CtjNW7es3fyIT+yLtNQiHltfoSGrgd0x1Py7S9z2YQnfzJZnD4g1IJE1JL
	 qO/LPtkfxqVFOaX/S8AR2wv9vgFp495hCmgTtcYQR7XrLQrNmR/EAEsd1Z8G+189zH0ej
	 PyfWiOOuHJDIB3unAysnhXU3hzmSFo8IQSfwK9KR/tSixkKSLNMEZd3TFBkd+fu1sQjvX
	 2kJU9ar1DKneQVdkD0d8dyNBm2EZR3xx1HizDt3bJiunpGOBph8AEND4g61IKZ9DGrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dGVEojRAQd6zZHhv9ez+xzBhjDh8jJeuv7aUsrjVzFY=;
	b=C7QvwkI0IswneYU04ID47eqDXTGCL5XuRb6al1nZZO9OUVE7SY5aRMDIJKwMM3r3KRqX
	 aEo9HjroPMe/DsiPh/eGeatIFdrXHhiEs1HCT1Pi3r/c6a6lqEZPN/pU4ITTSH/d5k5FG
	 uWHFamaVe6KCxEDFEdetY6UVQD1Kf2WNLq7kJaxxn+nyZIjFMP1pF5bNcmppg+S5HWzOa
	 8cIIm9c0YCowtwamvOZ4cYPX75ybq4Eji9d9NuX4wyIXXNjV71B5spO8EleUtkP3g2MRf
	 JAmtWjVkT7WjBCTUv3Q+9RmrfhtCyekOg5X8XeEiI28Vl5UWuAhoINbsndY95Fx+e6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K6urCm1q;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027AE606A31A;
	Sun, 20 Dec 2026 08:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 027AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=K6urCm1q
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6WDOn2057644;
	Sun, 20 Dec 2026 08:21:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=dGVEoj
	RAQd6zZHhv9ez+xzBhjDh8jJeuv7aUsrjVzFY=; b=K6urCm1qWMNnoFS1BZVmdT
	1Jdmd/E/AQKnPo7qb32vRkC4WYMfKfrkIo2qLtTuM1hVap+tHSiS8EcjcN4E4SM7
	XGKPoPjEmwcxlc7zQvZUgtwPL0SMaFJ16L/fUPjC0zZ20TnAF3YveSVhoxl1MKL3
	MsfVRd5jiygOavJCjqFb1kFTFb7/wmCRk7QsuHr/LiR5uwIm9voZnygLXGY7FD/P
	GpqUjLtCodrrfnfaxffgG7c2HkLZRwQj+DUdSNPCZEZfY3BFUeaPqGaUE+fvQ/GH
	+NQaJuZsvFLBctEGoEGgsSPMtpadS9dS8EMgnH9ctfhX86v0jl41vw49Z087AQYw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk3txb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:21:30 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6YLLN794636;
	Sun, 20 Dec 2026 08:21:30 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mv8y0n-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:21:30 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BK8LTEf29950710
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 08:21:29 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 735DD58089;
	Sun, 20 Dec 2026 08:21:29 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0FBAE5807F;
	Sun, 20 Dec 2026 08:21:26 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.149])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 08:21:25 +0000 (GMT)
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Date: Sun, 20 Dec 2026 13:50:25 +0530
Subject: [PATCH v3 13/14] ext4: drop extent status cache when zeroing
 extents
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-ext4-endio-zero-bug-v3-13-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
To: "Theodore Ts'o" <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
        Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Zhang Yi <yi.zhang@huawei.com>
Cc: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: 11EKPr1xgAghME8DfOsEOmLBTpXQeYuW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfXx6gDCPuQ1t3l
 cElrA3rqiJKy67GnbpsXNIfSroVT8WNLlG95a8RuhYR42tRNuU8uZvRcx0kY2nOxS8jNQubMlTK
 wS9bqdXA0UDOswj+7vp4JD/1TWHDGtQ=
X-Proofpoint-ORIG-GUID: CcC14At6jsczlKlhd3H309xz9ZXAEv2Y
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b27900b cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=kUgW7OXRow8ycacPdoQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX7TAVSPnnv53n
 NHfrcnJOhM1TP57nh6xvzI/5q2ANBPgzQr7sEUeG6uxrBHy3/M/r698c9BhNmY9z9KffeuIaLeQ
 VyZMTuh0Xzv8DzwQIGMTkgRYLfaRCgjz82lltB5+CJSKnm9oDdU2et9aqCcPj82sKoWj0IPMd6W
 yeh914OXxpiBtjfvHQW05YujSdNa9JCmhjXaoC2vIccFZkcbhxU29GRKdOoVef0RN/aZPEogfsB
 Td9m0ivNgUezvfn2uxpRIFo/a7RpUEGR8ixQCznVjlfF42/MND+DCP+UU2zwDjX9sRLlzEtrKKO
 mVzsgp3zvMGYbnHVU0uK1SzZ/3X8feyVlKMBB4LZkM4VlxTF7AZv+KY4FIdxC04YqvrUzDhSCem
 ETyJCBi/jZhZksGiojppOgdrMrJgAQPI7ng6YbDGABb97lUAjkL18nzCz+QMBRLqRP03DR0SPNX
 DA54HD/2mMpjJzmvPRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200024

In case of zeroout fallback, make sure to drop the zeroed ranges from the
extent status tree once we are sure the zeroout has succeeded. The ranges
are then looked up again from the extent tree, which now has them as
initialized, instead of being cached as unwritten.

Note, we can't simply add written ranges here because of a race with
collapse as described in 402e38e6b71f.

Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
---
 fs/ext4/extents.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b7bdbc9385b5..c53406314275 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3416,6 +3416,8 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
 			if (err)
 				/* ZEROOUT failed, just return original error */
 				return err;
+
+			ext4_es_remove_extent(inode, lblk, len);
 		}
 
 		/* zeroout right */
@@ -3432,6 +3434,8 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
 			if (err)
 				/* ZEROOUT failed, just return original error */
 				return err;
+
+			ext4_es_remove_extent(inode, lblk, len);
 		}
 	} else if (flags & EXT4_GET_BLOCKS_CONVERT_UNWRITTEN) {
 		/*
@@ -3454,6 +3458,8 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
 		if (err)
 			/* ZEROOUT failed, just return original error */
 			return err;
+
+		ext4_es_remove_extent(inode, lblk, len);
 	} else {
 		/*
 		 * We no longer perform unwritten to unwritten splits in IO paths.

-- 
2.55.0

