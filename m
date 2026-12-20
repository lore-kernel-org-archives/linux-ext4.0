Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754903;
	b=JqqY8jOeGG+PO8achYZ9RdVJpb/yX5EtIzASvnKRTVgdN7r/WHBb7EO2h5+0bPagESHS
	 DDBmRIgLjsFMTqJ0ONE/Uv+tjG0CLkhbNpmt+WWp6xu5I10mAG4iz48EDhgPEExPSyQZx
	 0LDycBkD+shgGFoCyptd1McGifNt3dXl5blAhTS59LkLqqG1BCs3fM2Qmll4oW2RLjfdR
	 e4o3LIWXWGborAyZdBTymqyltOYzkc4bhPuqsCNECZee1qEsTy2AOv4H3NLWyZLxBmwXT
	 rIg5rwF4vELJJSnnJ5Wpj8LlNJ9i93qZJW9dMQSqXccH20uF9OR2joxlJpoMX97gx+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754903;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cM3mu1M6sP58kCvrB2SS/o0qclPQ7l9p/Swt94RPOVU=;
	b=rkDd03PQX4H9DZvJnTCibBtD0yaj+zKVh/iaMshCnmMCHUqpGCHCswo65HVAVCBs1jKS
	 mBuyJ/D2R4rj3ZMMuYR+Mzrb5iqvf8p66T6PK+2W/gAlEqcTHC0bf5SPp7kYtxWiX0NYB
	 y/tBIJ1Eeo1At/C6EBSusUqnMkfbpJdzr41IdUrgjQYEX7l6iZuyVmbiyK2+WjFIfputs
	 cS7BM7kL3LqgSDhFLhDyqzvyj0ROVGl8Z7BdRt4ULZ1sbbxyj8mqfNuoKOh/ZiFw4mDy0
	 xEkFyBlh3HM0FnGRY9ffi7GgR/ZRczyow+fhishjPgvepiqx/OzbeqNUm0kowfu67Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="V+/jq8ok";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BB4606A33D;
	Sun, 20 Dec 2026 08:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47BB4606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=V+/jq8ok
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6WpY52185056;
	Sun, 20 Dec 2026 08:21:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=cM3mu1
	M6sP58kCvrB2SS/o0qclPQ7l9p/Swt94RPOVU=; b=V+/jq8ok5g/SdCX8QdbP17
	xQpqe5WAjNKgj/RAjK4vc1NYiaZ0mjGt3REqlMFI8ESZ9C0Yw9xOfVweCwn6q35m
	TxS4/gjP1T/Y/hr6tpBwXZxU1C0t7UK/Ye6rjQhrakHHUNv99VN7FkJVgspSQcdS
	m3s5iTLNH9oEYIvk9l5oNAwiG94StSb6N8v1PwJZ2L6mYA8gYxqqhtL0Eyg22w71
	dp+wu6gJFnA0tYwjKMCMguWOXeBzsCHgjPtk7abmVfmKrwtbr4Rk7oBnSfIplUOv
	ZvLWF77sobfHdcLkuTtvSyXniXeJaeutP82eH/Ja+ef5xlxD3p0kKS6yRsuUbJUQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp4uuar-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:21:35 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6YeVT794767;
	Sun, 20 Dec 2026 08:21:34 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mv8y0q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:21:34 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BK8LYwn22348366
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 08:21:34 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DA9755808B;
	Sun, 20 Dec 2026 08:21:33 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3A7705807F;
	Sun, 20 Dec 2026 08:21:30 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.149])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 08:21:29 +0000 (GMT)
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Date: Sun, 20 Dec 2026 13:50:26 +0530
Subject: [PATCH v3 14/14] ext4: re-enable zeroout fallback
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
Message-Id: <20261220-ext4-endio-zero-bug-v3-14-4c55cd5fb5ae@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX946hBQm5ChCp
 o4ftWB1geaNDYOKvl+STX9QYBJkVwWo4s2JFsu5np7iQkkjTMMXrA0H6toVZ91eO8YN2eE1xnfc
 7I7vy8evz7QDT2crW5zlLTqdoDNRhEo=
X-Proofpoint-GUID: Vf7pIzngNPQeNCjjaUdEY9sCbHN2NWQn
X-Proofpoint-ORIG-GUID: p_TK1dE963whIve2GGTGsodnRXKvaf2r
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b279010 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=SdtWNYuC67wkuuGfXSIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX0N/bAzlbwj5G
 VtEc5TCHt+iGW4DNGYGBR6voLYY8TluTMOZeIrJyZUNfF82LP7dgcJqHmv+KZqMlHU3Kax6Qo+f
 YLMZyAjtxPkfBl1fSr7kHjfhMh0ZrlNG4yJwlqvvg4DVGnlABRH5Sc3hS/Cw0swgF6dWwIGY3r7
 w736MG5YuZ4zFSxk3gQ/rrRyHVaKrgrfBHsjx24OdRFQAr2/Xulc9x4LOEvs129jdeS8sY33rEz
 DGIpYoGzJsv1ihDw0hTA5TCk69h1CxACXmFJFvYf9Gj7Pgvs0DtOtbUYubqOJoVKts0ZQVgfYSn
 8qtmuV9crE+cxrukTQQPBliXsrtJgGYjfUq3Qfngvv/nOXrjxfXDmlB39xoURGJLsVY6fsS+6NG
 EFeVcf+jAjofdQ8BeCV3YNcacHfYXEaFYEfdb/7p7owwHcPhLcPgHC72BDI6fB6vzAnwoJaGYlI
 O/vRgIPes4ouCOQ4OHA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200024

Now that we have fixed the data corruption and cache consistency bugs
around zeroout fallback, lets re-enable the feature.

Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
---
 fs/ext4/extents.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index c53406314275..6c5343ce54f3 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3571,9 +3571,6 @@ static struct ext4_ext_path *ext4_split_extent(handle_t *handle,
 	if (orig_err != -ENOSPC && orig_err != -EDQUOT && orig_err != -ENOMEM)
 		goto out_orig_err;
 
-	/* zeroout fallback disabled temporarily, return the original err */
-	goto out_orig_err;
-
 	/* we can't zeroout? just return the original err */
 	if (!(split_flag & EXT4_EXT_MAY_ZEROOUT))
 		goto out_orig_err;
@@ -3829,9 +3826,6 @@ ext4_ext_convert_to_initialized(handle_t *handle, struct inode *inode,
 	split_map.m_lblk = map->m_lblk;
 	split_map.m_len = map->m_len;
 
-	/* zeroout disabled temporarily */
-	max_zeroout = 0;
-
 	if (max_zeroout && (*allocated > split_map.m_len)) {
 		if (*allocated <= max_zeroout) {
 			/* case 3 or 5 */

-- 
2.55.0

