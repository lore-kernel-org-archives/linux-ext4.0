Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754882;
	b=oGRRBqVECMjua+7xn5ihPaz7H81rxTiJDON/PmlOh9Tu2EFXT4oy/hn6JW9UFj1pm8un
	 q5rZeOLZQUHmrFjBWWnXugLVTGMRu9BIm7xdky4Cw6cnaXiP14t66NQ99k0aCg/bBJEW2
	 02NZRUeou/inWAUkGPZzrQnVeb8G46ORt5qXxtR57AyBzZ66Oa0dLh9rhpouUpygn3mf5
	 KzPRVlEfA8yi19RNy3I9NQ5id6ohCPGVmu5rVAwkpUCJ1+x8TG06y9LqUcQYgZnzZlueA
	 qbuihlf/KFy8sjvNTskUFUhciAZQQ6H7EzbhmbGYEnkFxv1zDnK8ZPupTZ3EKbcPGFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754882;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bewEBfIXxHGco0Z60YKcgcCCRJF1EhuqD8VagkWqXb0=;
	b=kmkgmGWGmobblZG6vavG3h4sSNtn6TnrF/4IvQ2CzkU2cPhHtvhGAHezN04tpvaVEvUX
	 IgQBBCd0YnYMoU/W7mQV06gxPpnFkQr9WHNGUjDeXFIN/tVjer+yqAa+snrxVms+HjMV1
	 Fawi9nVoGZw+ra1byRhNkmtA34hjNvczlsHewfzdHtfTdHq+BQOSHtClFLZQnSmQf0cNA
	 ZfiymWbg1OEuY+PacmVAEuCnjV1ZIbyoenArzvbwkGDkRDHz/GgS45ZScHNlX9xKsbppw
	 FKkyIOQFgOblXttpO/kem76pi0MEmRgzKrOybKJA8h1hwG7/ypBV1E8Ims+MczOwx7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YzBTXgqW;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25983606A31A;
	Sun, 20 Dec 2026 08:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25983606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YzBTXgqW
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6ULqH2034644;
	Sun, 20 Dec 2026 08:21:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=bewEBf
	IXxHGco0Z60YKcgcCCRJF1EhuqD8VagkWqXb0=; b=YzBTXgqWriZqH2LQJ2xkXR
	piKmusw0ffluCQCSPdsLMFvsDteI1iTtk9iQGbkzBKHhxBC6T0JIpq51pwBovZjm
	9A6/T1ZPQxaElJ+tzFenvDeIm0xPPQxhDDzZa1GijjrOLM4j8FA0wW1+aMwBRL5e
	OLOFxyI/gASB292EzVvPM6n6R7rXWXp8VXbdhpXKMVPNDM9840Y5a8wBn7QKZ5c7
	tXi4TTAVRU2d2ZWwYEY8O4KknnsjPxHR+vVPejUyT1y+SS1gbXWnEFhL3rMyZovs
	9uOQOsf8GjrST+HxmH3K9vohOBiqXqrw4lorvBLRCay9nQAcXDQ0SoMGXxMsJv0w
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkusku62-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:21:10 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6YU9h2649171;
	Sun, 20 Dec 2026 08:21:09 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rgrt8w-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:21:09 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BK8L9ED14942916
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 08:21:09 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 16B2858083;
	Sun, 20 Dec 2026 08:21:09 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8FAF25807F;
	Sun, 20 Dec 2026 08:21:04 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.149])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 08:21:04 +0000 (GMT)
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Date: Sun, 20 Dec 2026 13:50:20 +0530
Subject: [PATCH v3 08/14] ext4: add tracking for unwritten to-be-converted
 ranges in dio write path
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
Message-Id: <20261220-ext4-endio-zero-bug-v3-8-4c55cd5fb5ae@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX06J2FNr8TJKP
 2nHrkODwEF8aL4nF7869WYG8MzDca0qnFKyoeK+DJwXgGiRcHD3ZrkEI50UEDzQ0Xig2a+HsSZn
 MUVjWdmnJW2CWMIDl/DQoqEZiggf71b3Z3mCemDkpiuSzvxl5VTGpYxN7xzgnPRmoPOzRm7mh06
 9XMenrinfTkf3v7MBfvAE0c4RQU/B/sK11D3pL7F4fnlTWuXc+13MP9JVTvs3c6tqAkvzJU3IFN
 iCwUR+ss/cCNIbZnLoz/J6Sb7/4bZ8WRPeauaeBWW5FALWqZSx+9h4MBsPLTPYo8D7/tOHhPwVc
 FfQS5DNh1Z8C6s6q0YGFkAzD7RQ/sdv94kipsNOkmvEkhaqO8klHJEzs0EqUy7De+6l/WSuuQqy
 MaNYk2Yu68CRcopxXDwLWcjbdq+s0M+Q0XaJzx5eSy8KDqhCvn6Fz4XAXZ+p9Ty+Zeo6EGns4Ie
 pWHt+RJn7cJcM78Nadg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX4YN+WJAwmcx+
 PRizpnCf2sQ4bLVFAYwM7sP8brZU3BGiWmJyo3CsyB3BZpD4eTxSUPwtc+1ZBdquTCNxpNNJY+r
 TjJkMcFnuxVFoSymXdL0C3MgNtHM51A=
X-Authority-Analysis: v=2.4 cv=U6oHnuru c=1 sm=1 tr=0 ts=6b278ff7 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=ec3QARzr2DIZ3TiO7H0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: CMti-zdp6ke3lBuVKFdJZL_rnLHa9Hka
X-Proofpoint-GUID: wgoFYjm44ag4Q699qvEjBj6Fi36Vddmm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200024

Make sure dio write paths pass the EXT4_GET_BLOCKS_CONVERT_PENDING flag to
track unwritten ranges that are about to be converted. This enables
tracking such ranges in extent status. This avoids data corruption by
allowing endio extent zeroout code to avoid zeroing over such ranges.

Error note:

Ideally, on an IO error we should clear the CONVERT_PENDING bits since they
will not be converted, however, this is not straight forward in dio. This is
because nothing stops parallel overlapping dios to mark the same range as
CONVERT_PENDING. If one of those fails, clearing CONVERT_PENDING would be
wrong because the other dio is still depending on it.

For simplicity, we just don't clear it at all on dio errors because:

1. Clearing unconditionally exposes the range for zeroout corruption that
CONVERT_PENDING was designed to solve. Not clearing it is much more
forgiving because it just disables zeroout fallback on such ranges.

2. One side effect is that we would end up leaving these stale unreclaimable
CONVERT_PENDING es entries but this would be rare and hopefully future IOs
would consume the stale CONVERT_PENDING ranges if this happens.

3. Solving it would require much more intrusive changes to refcount track
each CONVERT_PENDING extent status.

Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
---
 fs/ext4/inode.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 52ac425b2cff..ac4ee98fb6e4 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -3990,7 +3990,8 @@ static int ext4_iomap_alloc(struct inode *inode, struct ext4_map_blocks *map,
 	else if (EXT4_LBLK_TO_B(inode, map->m_lblk) >= i_size_read(inode))
 		m_flags = EXT4_GET_BLOCKS_CREATE;
 	else if (ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS))
-		m_flags = EXT4_GET_BLOCKS_CREATE_UNWRIT_EXT;
+		m_flags = EXT4_GET_BLOCKS_CREATE_UNWRIT_EXT |
+			  EXT4_GET_BLOCKS_CONVERT_PENDING;
 
 	if (flags & IOMAP_ATOMIC)
 		ret = ext4_map_blocks_atomic_write(handle, inode, map, m_flags,
@@ -4060,7 +4061,10 @@ int ext4_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 		 * especially in multi-threaded overwrite requests.
 		 */
 		if (offset + length <= i_size_read(inode)) {
-			ret = ext4_map_blocks(NULL, inode, &map, 0);
+			ret = ext4_map_blocks(NULL, inode, &map,
+					      (flags & IOMAP_DAX) ?
+					      0 :
+					      EXT4_GET_BLOCKS_CONVERT_PENDING);
 			/*
 			 * For DAX we convert extents to initialized ones before
 			 * copying the data, otherwise we do it after I/O so

-- 
2.55.0

