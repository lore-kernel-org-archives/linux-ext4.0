Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756389;
	b=5mD+Wno1OsWq+jjp2zRc34QSVN8LuXbI2Tl0rQJy0cKK1MZptOwBThzs1VA9r6qTky+v
	 5ZZ2b5ztLofg/0jh1NZsCmgUqS+wR6TGx2zbLX19VbCvaFEdzyPOXhDKEIX93LpxO+blB
	 hAkgCoN44h2HNaleqTWVvmrg/80vtApp3ycDdultzo1ur4zIJKGsXYZA/c9sNitQ8qhgj
	 5c9DeWQ4md1YEQ5zpAWYs3fkviGPSHa5pY/NtDqF25m//zo40QsrCeCT+HQMJD9ZVl2hK
	 ut7FDCUn4PVtYHMg3E6Wv+N6wKgk2xjwMKegqCXSr3t5KJB7UYTowxpBI3oybwLIQFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756389;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rvufdSwjsJjoSLh5zEn3RMCiY2RBIVRKKa2vcThvxBY=;
	b=OBzoZWhor4LgjHX1zPVjT/e8ytaQp1kg6TPmmEXfgGvNlki4orHTpnBfT7OkDEKnDWwp
	 8tXvI8asJeWI26vVPTDXF0oXClXgrTLi+/Rm5VoInr245vH983+2bKJuL5YyqNzpb/Buk
	 3tLkhz2gKcZL+jrsVAaPr/FMfvBFIf4sN9tn0C1X/oqFpR34m0SaSUbKuG6IbMVQuHKgA
	 /B8LD+MDoRfph+51BcT8SDtE832KFGxlJZq/Jpy0Con1pqpONraq9cfNE9P1zAZzZWMxi
	 jeXuWuVbZDjIQu00nBoB6YgQ1o2Gl16UB4YLcz/Gv0QL8UWUNjvKlCGk+Yyo/hSa1tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=abdhiiUE;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43107606A332;
	Sun, 20 Dec 2026 08:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43107606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=abdhiiUE
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6Ur6f2055683;
	Sun, 20 Dec 2026 08:46:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=rvufdS
	wjsJjoSLh5zEn3RMCiY2RBIVRKKa2vcThvxBY=; b=abdhiiUEt2PLJa9qP4Emk7
	+iJk+Vln7fWFtN5Wy+/1+dpoJA+OVXFLnzgWDn9dzFQpGHI5CyWBuJnnOu2R7CDt
	g760mm2JEU1zvUGMHEoGNczwISmhDereBGGKyFQlPzodFRdt82mhvx6Oq+GyRUCX
	2gRwOCnzYRieR1oPGkEhK4btCaRh5jq53n/QwhwlJxjuS4wykNFOmCSLk5eF7H4W
	/+NqClwzxNlLDv4M6RHgpHsEnCCFzTduYRT/HlcB3EbiICCYilWs0SFCziPEi5oV
	t/3YFk0ADdRy7mHlO1k08n842peuCBO6BB3LaebBKhHynkjSwyxBUf+blo3nNiPA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk3v5h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:46:17 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6YMpH794645;
	Sun, 20 Dec 2026 08:46:16 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mv90jm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:46:16 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BK8kGxv29033056
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 08:46:16 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EDC9058083;
	Sun, 20 Dec 2026 08:21:20 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 451A15807F;
	Sun, 20 Dec 2026 08:21:17 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.149])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 08:21:16 +0000 (GMT)
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Date: Sun, 20 Dec 2026 13:50:23 +0530
Subject: [PATCH v3 11/14] ext4: don't zeroout if conv pending ranges are
 present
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
Message-Id: <20261220-ext4-endio-zero-bug-v3-11-4c55cd5fb5ae@linux.ibm.com>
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
X-Proofpoint-GUID: -3ei4MNywV8tDMFLDt5h0Xe-UmZVGSSa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyNiBTYWx0ZWRfX2UaGHH7boN4H
 bm0vcb4y80oZYzn6+PyNDy4cxNU8UvJ0g6AW2+9tM6Je3NaXmgCHeezLqbyLNwQnY7KnTU9sqmE
 9Ye0cVJkzDlAbHdTxpMBCfXKx2NDM60=
X-Proofpoint-ORIG-GUID: 0VOnuIddN9N30J8Bl-EQUT9KdwDt8ZpK
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2795d9 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=LjoMMIoOf8s1WctAbxsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyNiBTYWx0ZWRfXyBgihAo/x8JU
 EeFpRIsa+dt8FeZa+219IJTAPdLvIYwgIHoRj+SyPGHumOKVyWXgCUf0+tmylnCD81hffTDv/lf
 ukHL039B5yeKOhSAlF4b2HK8HoFN6DcCkq0D9IYXL4VpHYhKeFVr2Ng/6onIyKfiUm1HmG6cQR0
 +BmmeJGTCgA/IJJLT+tcBCj/M0UJAcg43xcQ59k6IQmH0GkfI5o/yO3pOrUf4Tw5RQkp4FzVn38
 Lt+2gL5CQXgBtftxCKgWrxIOsFmfpvhAAdSw7neTC9EsJ8li/p7s0hi1Jgh5TTxjzjPwjhqDTSb
 gnVK2Dpjnq7RNI+74TsNB78emaVzdiv2DQ+7fwKaeRq39ijm3yIg30h8TTHuGyGJrHf8b9sH+9i
 JlwPzVartBc4Mprw1NCGNs4ZSIpWfKp8m0OsMAMf0RHU/gRkDWCDmZ63dIYspvSFWhLdbOrVGO9
 1eIFTjZdjX7JZxMJxjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200026

Currently, if ext4 is unable to perform a split due to an error in endio,
we have a zeroout fallback which zeroes the neighboring ranges if they are
unwritten and converts the whole extent to written without splitting. This
is helpful to offset any transient endio errors, preventing data loss.

However, there exists a race which was causing us to zeroout valid data.
This was as follows:

1. Make an FS with no reserved to root reserved blocks and fill it
   completely.
2. Delete a file so that ext4_sb_info thinks there is free space but
   mballoc doesn't have any (until txn is committed).
3. Now when endio kicks in it eventually reaches:

ext4_handle_unwritten_extents
  ext4_split_convert_extents
    ext4_split_extent
      ext4_split_extent_at
        ext4_ext_insert_extent
          ext4_new_meta_blocks  // extent tree split/grow needs a block
            ext4_mb_new_blocks
              ext4_claim_free_clusters  // thinks we have free space but
                                           mballoc has none until txn
                                           commit frees it
              ext4_mb_regular_allocator
                // return -ENOSPC
    // ext4_split_extent falls back to zeroout
    ext4_split_extent_zeroout
      // We try to zeroout surrounding unwritten ranges. This code has a
      bug where we zero an unwritten extent which could have valid data on
      disk whose endio has not yet converted it

The main issue is that zeroout assumes any unwritten extent is valid to
zeroout but it could actually be a soon-to-be-converted extent holding
valid data. Patches leading up to this patch have added a new extent status
cache entry that can indicate such soon to be converted extents.

This patch modifies the zeroout path to query these extents before taking
the decision to zeroout or not, hence allowing us to prevent the data
corruption.

Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
---
 fs/ext4/extents.c | 37 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 7fb48bbece43..d0c5f5463bcf 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3337,6 +3337,37 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 	return path;
 }
 
+/*
+ * Check whether the part of extent [ee_block, ee_block + ee_len) outside of the
+ * range in @map has any unwritten range that is pending conversion to written.
+ * Such ranges hold valid data and so must not be zeroed
+ */
+static bool ext4_ext_has_convert_pending(struct inode *inode,
+						 ext4_lblk_t ee_block,
+						 unsigned int ee_len,
+						 struct ext4_map_blocks *map)
+{
+	loff_t map_end = (loff_t) map->m_lblk + map->m_len;
+	loff_t ex_end = (loff_t) ee_block + ee_len;
+	uint64_t lblk, len;
+
+	/* Check left side */
+	lblk = ee_block;
+	len = map->m_lblk > ee_block ? map->m_lblk - ee_block : 0;
+	if (len > 0 && ext4_es_scan_range(inode, &ext4_es_is_convert_pending,
+					  lblk, lblk + len - 1))
+		return true;
+
+	/* Check right side */
+	lblk = map_end;
+	len = ex_end > map_end ? ex_end - map_end : 0;
+	if (len > 0 && ext4_es_scan_range(inode, &ext4_es_is_convert_pending,
+					  lblk, lblk + len - 1))
+		return true;
+
+	return false;
+}
+
 static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
 				     struct ext4_ext_path *path,
 				     struct ext4_map_blocks *map, int flags)
@@ -3354,6 +3385,9 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
 	ee_len = ext4_ext_get_actual_len(ex);
 	is_unwrit = ext4_ext_is_unwritten(ex);
 
+	if (ext4_ext_has_convert_pending(inode, ee_block, ee_len, map))
+		return -EINVAL;
+
 	if (flags & EXT4_GET_BLOCKS_CONVERT) {
 		/*
 		 * EXT4_GET_BLOCKS_CONVERT: Caller wants the range specified by
@@ -3756,7 +3790,8 @@ ext4_ext_convert_to_initialized(handle_t *handle, struct inode *inode,
 	 * It is safe to convert extent to initialized via explicit
 	 * zeroout only if extent is fully inside i_size or new_size.
 	 */
-	if (ee_block + ee_len <= eof_block)
+	if (ee_block + ee_len <= eof_block &&
+	    !ext4_ext_has_convert_pending(inode, ee_block, ee_len, map))
 		max_zeroout = sbi->s_extent_max_zeroout_kb >>
 			(inode->i_sb->s_blocksize_bits - 10);
 

-- 
2.55.0

