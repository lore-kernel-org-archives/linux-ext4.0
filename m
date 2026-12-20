Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754860;
	b=miUpXjaDz+hR3OmqKm8IMt5R2fawTorYoSos8DA2E1F5loeD7wUpbGnbxKKw53NLuM2K
	 /QIHqvdL4W8v9lwZ0ZApLE8Q+/nA64+BTfAZ++t5rgFHZ1RTOOSwFO/VOFb7yPerlD/zZ
	 C4JY1OaRiiOBxyQPdSjGx0k+ZLVOmNBNZMQNPP67vhpbb/CxJGfRaZx15mBe5h6VNnXMO
	 5y0hEyeXoT71/NvrRCfJCwzttiEkesR/nOD7hRt+v5QuXzNP0BUKEwX+Q1nwN1OVkQ3+3
	 YfpI99gLZD92mLEjP/eTM4PBiDIQXt1mx4Kwv//SCHKU7irZMqloptZHKSxKuvVlP7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YcBc4kqQjWT9Zrtm++QpKXMqZ3rHVStu3NyupD4Zq7U=;
	b=nJzEDV9Z6aR+ocDW/8p88q1u6XyDY9f7BnnEgXnmodJzorFu/uyZLUpYtFcQWmoG9djv
	 vb/2+ZMWtkrotARjbCVpSd/uyc17H+URx7IGfqhB7IXLsN2UmKpOF29KAWPD+yIF6R0+4
	 uwSJj0kB+VFHBNrtUZ+iP+5JMRx+zF8MDb2l9z4Ui8GOB4Gxj4ijKmzKcPT4OU+FMtuQE
	 dna7IHbZsfk2TQsKsxzl+9TqdP8HIZCEi+wmySDKy6HL1bW7P9psFUSt3yHwDMAgmChy/
	 yw8nA1RGDCNXZfUW+B/rJh+gkmIO0iMx3FtackbmlrnRQ/R7urnKI7LwCQy3Lv/cPFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MkFfTiRM;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E2F606A339;
	Sun, 20 Dec 2026 08:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E2F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MkFfTiRM
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6Vm9J2183743;
	Sun, 20 Dec 2026 08:20:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=YcBc4k
	qQjWT9Zrtm++QpKXMqZ3rHVStu3NyupD4Zq7U=; b=MkFfTiRM3nzTD7A4fakmFM
	W+zaBLzG+QtfmmqPv+ga+It+msVT8zG+eCvH+WXpCH7VNqvILi0UbO0gvVT7G388
	ESE84wAmnowEhv66KPrAn/DjpgXnDMJReoP41KFgPPNSxPDK7Io8qdA9Q3PNLR1K
	xIuf0udxDsXZS0DISmfqOkjqLrMsyJONgHnfq9W44YbCskx2VmYshD3JYwRjMUbg
	IJlMJuFv85Z83Zin0D9iKVETNy5M90ilN3mXDI2ezEJ+9lMG23CAe2DxzZUpi6UI
	qtTDO3Nke/tcrT1ALGcsHitLRLOJuPfifx8EDyJZo6RvoaDTY6Po7+HXezfljcow
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp4uu9s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:20:52 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6YlWH795109;
	Sun, 20 Dec 2026 08:20:51 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mv8xyp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:20:51 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BK8KoHA28246664
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 08:20:50 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8962E58084;
	Sun, 20 Dec 2026 08:20:50 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 450D95807F;
	Sun, 20 Dec 2026 08:20:47 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.149])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 08:20:46 +0000 (GMT)
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Date: Sun, 20 Dec 2026 13:50:16 +0530
Subject: [PATCH v3 04/14] ext4: reset resv_used and pending variables on
 retry in es insertion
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
Message-Id: <20261220-ext4-endio-zero-bug-v3-4-4c55cd5fb5ae@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX/7+GQJvnyhGe
 9BOSvIFJgiDbTql9uE/EDVJm4Mo3qL3XY7inv/XNlLZBV1qBDs443mJ2uPHz7brAy9N3KpO0ety
 wyA2rXtPqJh1dxUW5pEvxsstVJHBSv4=
X-Proofpoint-GUID: b9a9aQCfqjVjzTnz2G9lF9tuSm7Bciii
X-Proofpoint-ORIG-GUID: fNOFqKQQqtjXGa3yckGVTboBeAyVAT7D
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b278fe4 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=cSEQubcvrZrwrwRHA8kA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX4M11niqp8oyL
 TpShfD0t37bei1+g5xBPCHqfQX0K69MGC4ajQUV4lpvhP7akle0gHj9UNTBcT3VhUzyzj8jwjbq
 ZFqopVkavIHLU36cNYQAWfxDhsHSa91lXnwxNXmbPtvNHC9BMITKmOs30jlTj3MIvgziAWwQ1ec
 1nk+cI1LzkY5KKQk3xbmcncyh6cRJVxfD7aQ+a8pszDeL/LbKr71TUV0pk2agkuLxSKT9Ne3iAv
 UwpIy1qmJjMBSD1YzabOIeN7s0x+y63iKAopiQOu3i+siWXMnD39gjLw34NWXejWbi7oIP9eJCq
 APY+wEoMRPwZshnz09u2snhOxsccQWJJO0fjdLdWEOsoH6c5Rn6tGSGPjTGnBTzoD7AegMrqjeP
 yO9QhMVh5Nv1DaHWKM6GnIvyPrz3yrMaBcJT7y2+s7DSyMZfx12u5cx8Xbdn5BGPQ/vvbpbDr0h
 bvotj2zQWjLdcwfdcKw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200024

With ext4_es_must_keep() returning true for convert pending extents, we can
wrongly double deduct reserved blocks in ext4_es_insert_extent() as
follows:

 __ext4_es_insert_extent()
   __es_remove_extent()             # sets resv_used > 0
   __es_insert_extent()             # fails with -ENOMEM,
                                      jumps to error: due to must_keep
   ext4_da_update_reserve_space()   # 1st reservation deduction (resv_used)
   goto retry;
     __es_alloc_extent()            # preallocates with GFP_NOFS
     __es_remove_extent()           # returns 0, leaves resv_used stale
     ...
     ext4_da_update_reserve_space() # underflow

To prevent this, reset the resv_used and pending values before trying to
retry.

Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
---
 fs/ext4/extents_status.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index ac9ba117c64c..7b3a04db32dc 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -1003,9 +1003,12 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
 	 * again.
 	 */
 	resv_used += pending;
-	if (resv_used)
+	if (resv_used) {
 		ext4_da_update_reserve_space(inode, resv_used,
 					     delalloc_reserve_used);
+		resv_used = 0;
+		pending = 0;
+	}
 
 	if (err1 || err2 || err3 < 0)
 		goto retry;

-- 
2.55.0

