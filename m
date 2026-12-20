Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754854;
	b=Norev3YGj1SSHL4mz7JIFU0dlVx+62SGdu0hVk8jJQb36LRjFze09DNWTdKqHzUT7LBk
	 zQ/ADzS2164z5rkXgfrArIR4EnyQmPma6QVpp82z3p/J+9DiixD3fyFPnILOlI33vEc5c
	 I1hhGzoEwSq8Kco1XJjSDLbHrExXJFSNCtSS54XxOUYEgIJCqtK2ul1a25koENzmGf5Qn
	 0BBDHoWxuQvEkl5Evh/bHDK8WPnkjQZkzH8L8hAkuOsQlRZRp2GF4ZMosNdszNhcpYNtK
	 1FsfQ2Ed6NaeLjgGJUn6tbsslAMLLCwIVFt3sbZ8Y38lHowQl7uGNfJFUte8BVmbQJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m59GK0hU536YHUS4a11HQqklVp6O0ZWuptmg0lDoD1c=;
	b=eHzLv8rmCJYUQhWLfl9cM8MGwHOcGlJqW6GgXYtUhw4qu2cbkBmzEVkQGfQDX3uF8lRe
	 5/YgH2KyYLh/mhHhm2nD52XMP9zcZlEPd2U15KF7QCv1/OeLVSqB2UX2Psgq/cRvBJorL
	 44fAIBYQz2e2UP4zvq7bOHDHML3+Aj/reKORq2u/x+2auZJ/DUD204+gdeRlDEUZxort7
	 pGQ8ulO+MQT2+AfLhA96jKpQyx5ijROybxUwl5VKP2qBhzcsfPcFwfkC8a85Cc981e75o
	 Nw5On295OQL1l2Lb+VQR26kAc5mB80gKgkKcnWTWTNSp4H8+ol72E3TOSwAnjGyb5aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FAYzhZSY;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B11E606A31A;
	Sun, 20 Dec 2026 08:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B11E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FAYzhZSY
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6VErS2035969;
	Sun, 20 Dec 2026 08:20:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=m59GK0
	hU536YHUS4a11HQqklVp6O0ZWuptmg0lDoD1c=; b=FAYzhZSYAZqOytdLNdaj6/
	+ecdby5Yf4npOi0d/qn1r5yLg6S3O5X5Zq7JOK7B0ivEwxlAom96FQyDVgRZNPjw
	Z3ZdJR7I4Z7M2gnXE+MQXm3/hG1XzvzU6I3eLlp2XOJ5dL7mZpfw5wi35FDthsV6
	u/O9yDy6Y2+Mu0eL9/auWXWvrACAS+d0oci/ORv6bYKLP4AfHJBdBlPGOHXmpL9S
	NwKkSveDOTRY4nwZkRn2kL12otHYILIZLfvZ+A65yvbg3h3csxNKab/3ve+qHkIV
	MSeh2uqIaMk/5kd6t/Ce9waNg9GDurM3vvfJsclyVQnlyfL00bjPzejZDJJFKpvA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkusku59-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:20:40 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6YLRw1517691;
	Sun, 20 Dec 2026 08:20:39 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xy8md4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:20:39 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BK8KdUg64422222
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 08:20:39 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 694D458087;
	Sun, 20 Dec 2026 08:20:39 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 364275807F;
	Sun, 20 Dec 2026 08:20:36 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.149])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 08:20:35 +0000 (GMT)
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Date: Sun, 20 Dec 2026 13:50:13 +0530
Subject: [PATCH v3 01/14] ext4: disable zeroout fallback in
 ext4_split_extent()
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
Message-Id: <20261220-ext4-endio-zero-bug-v3-1-4c55cd5fb5ae@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX2PivEYhewLyx
 o2uIaOzQ9NcIb1msQz/rOOor8F+BGkq3hDv+I1JZcdt6cAGBQrnkaPZYv8YXUwtDzt1I86Jp+R1
 VppTahdtcmlrAUnwLe07aYNua6fOo66tNqZOOF0S8uh+nHwrdmRZeXYHVYs3A6Y5LEo0phT0qPw
 0DAd3++Us+Gs0Pk3oy1LCQI/+YhdBy1KPLrQxifWsFWeG/lUumQXvWm/UL/tn2LosnDA5wELIlJ
 OyNgGYVZqU25BebJfPUMILcNgr/sqzJZWG8tmWyi/79K1hDbq+yd5wAiMsbwl8j09m01uIl19t9
 VcrMwCjoFo+mebgs2NeR92uPTO43nFXXWjl5SxsqzyBnJuG4xCRbmmFYxeY81Ev+iu2JlN9opy9
 872OrDd2gMVh58/T/pPze2TT0lKcDRFoQtaNRc8kKnHtkaDG35gsMc6omMeX5sFAVS8vy9D7WNp
 TIFL1WPZaq2FoRR24ZA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX4kNJyNWiN/1k
 CG/f5Ejp27jZ7vHhJmjFHdrs7G4VU3HpQVtiuI3HdP3Gb9D2Ln3eXr+RcOfZ/oppI/evI0lMoNl
 dSDlaNu9ROGbTt6m2En8RWKv1s5fdBg=
X-Authority-Analysis: v=2.4 cv=U6oHnuru c=1 sm=1 tr=0 ts=6b278fd8 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=GbNiBhjgiue702D6AfcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: -NWi_9Dvn72t6F231uC5JIZA-Bw4NFLI
X-Proofpoint-GUID: TrQhv2EvvZyCs5Y1bndLcYWsOg11bW9x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200024

The zeroout fallback can race with in-flight endio conversion of unwritten
extents and zero out valid data. Just disable it for now with a plan to fix
the race and re-enable it in future patches.

Fixes: ea96cb5c4ae3 ("ext4: don't split extent before submitting I/O")
Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
---
 fs/ext4/extents.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b0261ee5c..a8d0a0aa1d11 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3512,6 +3512,9 @@ static struct ext4_ext_path *ext4_split_extent(handle_t *handle,
 	if (orig_err != -ENOSPC && orig_err != -EDQUOT && orig_err != -ENOMEM)
 		goto out_orig_err;
 
+	/* zeroout fallback disabled temporarily, return the original err */
+	goto out_orig_err;
+
 	/* we can't zeroout? just return the original err */
 	if (!(split_flag & EXT4_EXT_MAY_ZEROOUT))
 		goto out_orig_err;
@@ -3766,6 +3769,9 @@ ext4_ext_convert_to_initialized(handle_t *handle, struct inode *inode,
 	split_map.m_lblk = map->m_lblk;
 	split_map.m_len = map->m_len;
 
+	/* zeroout disabled temporarily */
+	max_zeroout = 0;
+
 	if (max_zeroout && (*allocated > split_map.m_len)) {
 		if (*allocated <= max_zeroout) {
 			/* case 3 or 5 */

-- 
2.55.0

