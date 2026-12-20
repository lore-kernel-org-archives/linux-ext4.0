Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754885;
	b=FeDdO5mIZcuV8FGaRUX16g1r0qpblSvbqR789Ia4Lw9mcxy0PvqFxdq5Jl1SfQ4jTFop
	 XgUM+ZAA0oDzFZCtVMIbCOAZPKfQEmJo++f3X2S99gO55bfaMI4tzpWIBHiT5mrgYYpfS
	 cPinWfoevttayM4v3emuXMoRsaA/CvZfVTvS2+na7wiCVGqPCLolvYTZAgBokSumVL/5h
	 bgIYdwox6QhR18ODeNAAI0Et5sXBqFLoVSBJYYYCz3Xd4wFkFbDOWew5ogA0MSW6kXsKD
	 bWmlehY2MNheqRlqFpq/rygQDIcMw6oWOzxqIjIfdGV4QzE5OGAJFEtNGkvzaVHKFVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754885;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DwuqN3VxrN62CiGtDqV54Z//hhESOl8h4umBFMvWcOo=;
	b=FyHO/ZDvl0aRDfmM+5DY9Qt5hXklHGzsTLm5ig4YCILLAodrtmQbc64vRUXkvoeESkyM
	 xog66UedOJxvZpA2R3fjJou/rBVf76wSbtxstS19QPschgm8JqvpDZ9FdZq87GXl3mE74
	 lo7VRZXm2zz5n73FjJdVPmoyLHRtIDrB1X7dWo95D3naXGJSoGcthCvPvG17L4/bE+T/q
	 Xnhspfo3PXJR59oZvXiM94Mdm4IgrbvYp5WaZqEVuzJjQkjvQ4cD9FzsFcGBfIq3KDkLH
	 RAHpWnVENLqkN7m2RjQNnNjIg8Cwqr/Oq61hMC4KHdNEbdHGDAsAuUuJozm9l7amBPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QF53VT4m;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9569606A686;
	Sun, 20 Dec 2026 08:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9569606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QF53VT4m
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6WF4n2110508;
	Sun, 20 Dec 2026 08:21:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=DwuqN3
	VxrN62CiGtDqV54Z//hhESOl8h4umBFMvWcOo=; b=QF53VT4muy7gqPlfkYtsvb
	igP9JaK+3H1BR/etKs87fKz6/BlJnHnh5tg5m9EmFyxjo2vcxaGqSy9bp4JbiL6v
	5sFDD1ZCUMaVdeO8Ud2ocLmehGYanVBL2hhuInqVtduSKPaTiEfHBZDEk6V0Qj4h
	S9hlUmXMNk6NeyLnmoCbXmbp7C1DGEyEUuQKXii6vPP1ucqMKqNRRj+/luKWVFo1
	sFHtZtoCZ3rYn+7ri91hrBicyhaUl0KyQcPEzVP1BCVP+9cfU76fXfH8zQU7e4v3
	gicoW+6i92pfkMQ3ySMFXkBhCHDrHGOO8JS/bEVRiz1zuAZs6+mtAejAZvcRWtaA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2ueh4gf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:21:00 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6YHho2648907;
	Sun, 20 Dec 2026 08:20:59 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rgrt8h-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:20:59 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BK8KxSH58196244
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 08:20:59 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0DAFE58087;
	Sun, 20 Dec 2026 08:20:59 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 597F858086;
	Sun, 20 Dec 2026 08:20:55 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.149])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 08:20:54 +0000 (GMT)
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Date: Sun, 20 Dec 2026 13:50:18 +0530
Subject: [PATCH v3 06/14] ext4: refactor create=0 early exit in
 ext4_map_blocks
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
Message-Id: <20261220-ext4-endio-zero-bug-v3-6-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
To: "Theodore Ts'o" <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
        Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Zhang Yi <yi.zhang@huawei.com>
Cc: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zhang Yi <yi.zhang@huaweicloud.com>
X-Mailer: b4 0.14.3
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX+/cZ+06Tjhc/
 mdMSXLw+ghhDfi+Rpb7piyR2gjm9fr9ERDcKYppe6JrOfS3T+xngizAAYeAs+v5dzHeUmbVa3rn
 8jummp9au1V8ClrIOfgXDz0w5Dr3rTOefBl/gbmsmKc8EUP9PZay1XKlhAme80CmF8y6cA6B+hN
 F8XLoS5Yi/pVKqvyiQj09QO3ToVoecdy1RDzEnyjRX7KGfiiaKR9HlbVYSbIaJGINKtrClzV1yt
 6yMLApRCQt+QKbvlD4u8sZuX7m9bN+w8cudRk/5XZVUMTJqXl011LXi4iETHGMrzo/MPCHnLQzJ
 kcDrhm5B28eXPG8LGIzyZtqjo1IfxdJQlJJxwKpAxJsQ7Ubfyv9tE53XFN0EVn1Z1YK02fdTa7i
 JYjY/nudZjdaEY6J7ByUKqDDJdqQVLOXNEph+CUHwYsJ2DAwrNFUYw+Sv8Xc10XPkNMIdlbrjV7
 Myoa+xcmfsB5Fp6BTvQ==
X-Proofpoint-ORIG-GUID: VxFOe5TbaJqhKpR2yDFCdTd-_xSMqKbp
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b278fec cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=AiHppB-aAAAA:8
 a=VnNF1IyMAAAA:8 a=VhZLVUq77MDdgpzIXlYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX2D46kZVfF0NH
 M809GyQ08rrFpWgHoRi0rU3tY6tXGNplHiZsOqLQQKDI3l4wBGeaE5Rimn0Ag2gJ2qvqyReB4fK
 0XqCEcAe4aVt5wNeTpEvMX659w5th3k=
X-Proofpoint-GUID: cOaAtIR8Rk4jtqGUD4lJDal9vNctO9dy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200024

Refactor the early exit when ext4_map_blocks is called with CREATE == 0.
This moves down the exits inside each if (retval) branches. It makes it
cleaner to apply upcoming changes where we only want to modify the
CREATE == 0 behavior for retval > 0 branch.

Also move check_block_validity() call only when we find an allocated
mapping. This refactor has a minor behavior change ie we now check block
validity for unwritten as well as written block, which should be okay.

Suggested-by: Zhang Yi <yi.zhang@huaweicloud.com>
Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
---
 fs/ext4/inode.c | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..922ba406fdc5 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -876,16 +876,6 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
 		goto out;
 
 found:
-	if (retval > 0 && map->m_flags & EXT4_MAP_MAPPED) {
-		ret = check_block_validity(inode, map);
-		if (ret != 0)
-			goto out;
-	}
-
-	/* If it is only a block(s) look up */
-	if ((flags & EXT4_GET_BLOCKS_CREATE) == 0)
-		return retval;
-
 	/*
 	 * Returns if the blocks have already allocated
 	 *
@@ -893,6 +883,12 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
 	 * ext4_ext_map_blocks() returns with buffer head unmapped
 	 */
 	if (retval > 0) {
+		ret = check_block_validity(inode, map);
+		if (ret != 0)
+			goto out;
+
+		if (!(flags & EXT4_GET_BLOCKS_CREATE))
+			goto out;
 		/*
 		 * If we need to convert written extent to unwritten or
 		 * convert unwritten extent to written, continue and do
@@ -905,12 +901,12 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
 		    (flags & EXT4_GET_BLOCKS_UNWRIT_EXT) &&
 		    !(flags & EXT4_GET_BLOCKS_CONVERT)) {
 			/* Contains EXT4_GET_BLOCKS_CREATE - mark mapped. */
-			ret = check_block_validity(inode, map);
-			if (!ret)
-				map->m_flags |= EXT4_MAP_MAPPED;
+			map->m_flags |= EXT4_MAP_MAPPED;
 			goto out;
 		}
 	} else if (retval == 0) {
+		if (!(flags & EXT4_GET_BLOCKS_CREATE))
+			goto out;
 		/*
 		 * Do not allocate blocks for holes in the context of
 		 * data submission path.

-- 
2.55.0

