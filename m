Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754860;
	b=va19ew/SBRh2pbE0fbqp9Ap+5S1hNbEHQBzv/PyQiSSuan9VZSwGm1ch+NREnhXDjDCk
	 fyY1+QFvXrYyV0Gfe8ladZdRrHkSwb+B9bZPTtsrKO4nQTSPgrV2LZNeglIKNgdkT1gcK
	 L4tKQ8gfDEuoc1uK9lPegnO2aekPkgGYfoz1P4ZtZQ9mH+/3FNASgE3XfXRRiE8ljcb+d
	 iebrIUXV2zYyjPowz6KKyfpy3IL2EyE+MOsPhuxtmfrnS5jfqSOgBhU1fr60l4BXekz30
	 6UjgEOKs7nCGrENN8D3TteX70ZKwO1xUKygQWIy8Ew8JmcI7ZLXlw9nF/5TpTSq9+1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0UGuA5V6tJX0LTLekluilCJYYCf+2tytYjT8FdgEcJM=;
	b=qf7KJFlpu3L85YxdZy3LkRCGFKX544prH9UsXpJN+Lfna3y73q0GQ5KBYhVmJkcnoZLD
	 EwX6V95ehOGYi5vLPYvnwmhOAETUNpCrrRVjTEucmhDAcZSqnQaBk8WNvLRbzFK+NMP/F
	 EWIfwsGbJrJXs9gFHHh81ppJRZ0XbyGjxqfNuH6YY+0ky91eznUZp1YUtxtMZmn115nTy
	 dj6UdkKdJIt4eTraXajFRfBaYMozzxpZCtm7Aai37gKIhiAbBR+gS4yaganWTs2baLLF0
	 144Ye0PSQmkZB3iNYNxE+FIg7iYFH0T2bE16aVcCWV5TJPTOIFyhqKlb5tPiwBrkpGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YE9ng4hL;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4BC606A338;
	Sun, 20 Dec 2026 08:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE4BC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=YE9ng4hL
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6WwEX2059022;
	Sun, 20 Dec 2026 08:20:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=0UGuA5
	V6tJX0LTLekluilCJYYCf+2tytYjT8FdgEcJM=; b=YE9ng4hLiBn7hIMzqdFuff
	q1GkTho+ptKzElbu1wchNCeK9DUQpKjENEDt8wRZvSGmO6h7g+wWCrMlKuBe1bWg
	FWBzoPjNSmTbGpZpMy4MUD6yYVPQhjupHLs/J5IkQvBFjKtZBUdllUhZeNn9XhLs
	VJOrvBqfTEpLi6qmeGdeEuTCtT3E2I0qCqejPgoxcgcCHrMC6KPKC+R5M54mEc1w
	oBaE3YWtqw13VQriIVTXl6oslxtJaDWsWz+YDoVwzYo2JE70IF+BUm8kGmJSQorD
	I+wLJ6zYo/9BDMh+o987onxVJmgfQOjU5qSWjjDrHcVb+/51hVXbEdqk+v2KI1Mw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk3twa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:20:44 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6YeVN794767;
	Sun, 20 Dec 2026 08:20:43 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mv8xyd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:20:43 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BK8Kg0c22938316
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 08:20:43 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D98555807F;
	Sun, 20 Dec 2026 08:20:42 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0C3BE58083;
	Sun, 20 Dec 2026 08:20:40 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.149])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 08:20:39 +0000 (GMT)
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Date: Sun, 20 Dec 2026 13:50:14 +0530
Subject: [PATCH v3 02/14] ext4: only drop es cache if extent changed during
 split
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
Message-Id: <20261220-ext4-endio-zero-bug-v3-2-4c55cd5fb5ae@linux.ibm.com>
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
X-Proofpoint-GUID: C09ktZlnyM_uzYTb5XC6rd9ZuoD9qZm8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX/zTd8QIjkOs9
 EX6lzFQHRs3T6T8fXP1hINvmzDOXAO53nUJXcSS4XWlF3d+Qp3AOjyFQ2kxLHYSGuYYQ4Hq3AU/
 im4v5KNpLbz9fP5BgcT7jvO2ynlzQYg=
X-Proofpoint-ORIG-GUID: 2rYCUXpUSdYN2IXEI2AxdeQAsqww8qVS
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b278fdc cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=1JpoNqvlC9nJ0bl_4nIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfXy8pd8gEXRcD7
 cVT8V2aT4glEtH1LQ2j4Q5fy8BpS9aXVfy2C/0vP0MgszNJoqUqAs3aPJ7YKsK0yEQhFAbuE8tT
 DlQ59n/JdMnb+Ny4R47g6PTsxeI1td8enVnMWFAzXaoLWWzUaL+4oKLVtl53u3dsigo/xFDQaPJ
 zU2E++E3HmzYF68gvegOo1wpV+SZje3RSyNNDW2A51EDC07RSekLZefkdhjnBqSYnBTMnT+pqH/
 HsiJZbTlHV53z/hG7Yc0yfG4Smfi59uKJQHWAD8dyR65mAl4LsAv+hiEHqzR+V+NO8Al2qgscpW
 ykLi92FgYYAPd6gBKyaDJYerUFE3+idesAa194QnhWnq3ueSi16WCyXG6rOuYoWrWOKnrJ8q7pU
 6+o0hw0w1tLcfSzH0HItoj5V9IMIXs75zYyVGWA7ojnNc1cGpkhTS1JZEtlC2j/Vj+pVM0s+iDN
 WXR/dqsGdelSNK4citQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200024

Currently, ext4_split_extent_at() unconditionally drops the extent cache if
there was any error during split. However, there are cases, like transient
errors during insert, where we restore the extent back. Don't drop the
extent cache in such cases since it remains in sync.

Upcoming fixes in zeroout path would depend on the extent cache being
present for transient errors, hence this change is needed.

Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
---
 fs/ext4/extents.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index a8d0a0aa1d11..7fb48bbece43 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3229,6 +3229,7 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 	struct ext4_extent *ex2 = NULL;
 	unsigned int ee_len, depth;
 	int err = 0, insert_err = 0, is_unwrit = 0;
+	bool ex_changed = false;
 
 	/* Do not cache extents that are in the process of being modified. */
 	flags |= EXT4_EX_NOCACHE;
@@ -3262,6 +3263,8 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 	if (is_unwrit)
 		ext4_ext_mark_unwritten(ex);
 
+	ex_changed = true;
+
 	/*
 	 * path may lead to new leaf, not to original leaf any more
 	 * after ext4_ext_insert_extent() returns,
@@ -3319,13 +3322,15 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 fix_extent_len:
 	ex->ee_len = orig_ex.ee_len;
 	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
+	if (!err)
+		ex_changed = false;
 out:
 	if (err || insert_err) {
 		ext4_free_ext_path(path);
 		path = err ? ERR_PTR(err) : ERR_PTR(insert_err);
 	}
 out_path:
-	if (IS_ERR(path))
+	if (IS_ERR(path) && ex_changed)
 		/* Remove all remaining potentially stale extents. */
 		ext4_es_remove_extent(inode, ee_block, ee_len);
 	ext4_ext_show_leaf(inode, path);

-- 
2.55.0

