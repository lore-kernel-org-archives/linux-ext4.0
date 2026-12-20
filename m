Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754860;
	b=OP8R0CM/nUWCqcpazevyG2PCY2RxYnt4xBgWN+k5Mw+UODNmLl87dwK6XJVyrfiqu7W8
	 n1B2ixdgCVsl5wajhrxPKfUHUaVIAlPcm2pGcT+2YFwvJ3LF2VihoUVhClx+aKZDOx9uV
	 4ZXqcYoguRAAKN78OOu+Om8OZF/IeUYbrGtj94MsAV7+CwpK+qbIL2H+O0IcMiSqAXa2G
	 8ShAukb2bpErdCeYy3FfJx9k2ibRDW0Be1MPqiMHfsVHQwTXPqFAM7JmB3tOrKzYP8PDW
	 k0tseTMRk/u9xHYG05W4X+tD1qw73vgPxjI6BJdmKdws/z00zcYIymklSuvsc06QAYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xlDEOqvoIze/DeaaX59SudwYNz4V6vVb785J9PpvY3E=;
	b=GpQCno5ChYWMOtQ7eFTlATA1ZK8BVkyde0e7SgU00ef5UPOU/IBpPP7jv+C7c+iPLGro
	 xYCiOzza5F7oXHN/3kixR6vrd2hlkAmrEFINV+rodGArCtMvn5+u7h9Vc9nBJ3sDjwIsj
	 +1l4Rv8tIAWHMp7Ols7YD/MrNAEYo8Va4LICvFnp16NSBdPRJk7hhBgmm6CcX0qmZqggv
	 B8HFMp9hE8hG/oioWTJt4wdW7rE7ReV07g9PTAy1C3EVb9OtlCQ27Hy8No+AKYqYcvEuS
	 T40f6lJ6OIhmIntH6QXHk1Na1VzGvrCrUj89CofI3WSTEg5m5H6+WB34ycmaqdHlLvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dXdB3SVv;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1B9606A683;
	Sun, 20 Dec 2026 08:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1B9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=dXdB3SVv
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6UWo42054797;
	Sun, 20 Dec 2026 08:20:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pp1; bh=xlDEOqvoIze/DeaaX59SudwYNz4V
	6vVb785J9PpvY3E=; b=dXdB3SVvJ6O24gw8fEBLJx2WMGDywG7vikqVmJjIXXc6
	pqCx+6Z/saPOAUVYWF0gdDp51gnKZp+nXSxd4y6GKsPURHZ12u2SCO/ChjLsFS3r
	TUjMz/DkZMWoiHMStcvsNmOK/SCF2MK6xcXaTCF9MyaNeaVE99mNH6G93rOcnau0
	M/yNzAUUACfB8qUxe7Yk5mJcw54ccCJqmDOW43k9SaboJRvu4U33DcTb5YiAoD/x
	Gm9rTdYQW7NpthpHhavs+wnlTCyEykj43jXh5XwcKJQpl2LsRflwbkJjVpdxmpaM
	tq/ej/QhGQURM0ndCp9rR/q66Qc4lERGwnSY+6cSVw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk3tw3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:20:37 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6YKBE1517675;
	Sun, 20 Dec 2026 08:20:36 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xy8mcy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:20:36 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BK8KZL621889550
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 08:20:36 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 84D8E58083;
	Sun, 20 Dec 2026 08:20:35 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B0A065807F;
	Sun, 20 Dec 2026 08:20:31 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.149])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 08:20:31 +0000 (GMT)
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Subject: [PATCH v3 00/14] ext4: fix endio zeroout corruption by tracking
 to-be-converted unwritten IOs
Date: Sun, 20 Dec 2026 13:50:12 +0530
Message-Id: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOwQ6CMBBEf8X0bAm74Cqe/A/jgbYrbKLUFCUo4
 d8tJMbEyHEmeW9mUC0H4VbtV4MK3EkrvokhW6+UrcumYi0uZoUpEqSYae7vuebGidcvDl6bR6X
 ZEm5LJjhnhYrkLfBZ+tl6PMVcS3v34TmPdDC1H9/2r68DnWpndg4IcrLoDhdpHn0i5ppYf50mZ
 j4KlnkkcmhMweTsDz996vD7A5Z+YPTkkFJBO84dbH494zi+ARdazQxCAQAA
X-Change-ID: 20261023-ext4-endio-zero-bug-ec627ae61f39
To: "Theodore Ts'o" <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
        Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Zhang Yi <yi.zhang@huawei.com>
Cc: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zhang Yi <yi.zhang@huaweicloud.com>
X-Mailer: b4 0.14.3
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: uID0TkPv_lqRk67p0b9hfe4ZMO5UUMYP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX3HA4GnuTMLwA
 4rlXtyDehY6o9LzauIr2hBGYkbhM2wCVhhY1yYcgDxji9T9/hwlzAUM8vrSyvdP6eTYtQFIXWZ0
 IcfuRRCX/XSgdYFIZcIWCGhR/4y1zwM=
X-Proofpoint-ORIG-GUID: 0qDpCgqNx9cJnlnhFQZyTMlvdbw-nKxC
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b278fd6 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=NEAV23lmAAAA:8 a=RPJ6JBhKAAAA:8 a=SRrdq9N9AAAA:8
 a=pGLkceISAAAA:8 a=i0EeH86SAAAA:8 a=yLD_M905c_j36c5rc3gA:9 a=QEXdDO2ut3YA:10
 a=fa_un-3J20JGBB2Tu-mn:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX9GyDSoXY1Hty
 mv9T30ZrIV0MOwU/mQ3CC1AxfuYWz//YJByj+WYL01nYyedoqPtM7efVMz1T6d2PNG1UJspQ17m
 NyVlfEwbPg0sraTdhI6JZnf4tUsaVnZc+SstI5TSbQspPtzM0YorouxYUOXh0iYoWUFaDAysNeP
 vbI0bPyel+SRnFghnHuP7YLrW2BYLZn9wDu5G3oZ/grH/gEnRM6J0skmxTYldi75HAwEJuRnnSq
 pq4e/029dySjPrG4H0FkeyJ2EavIiZA/FkXM9gTzHkBf+CrEbcsDSDNpXnOLsk+zMqdWHeuIXoP
 4vCF739bcb96NaJRAYwrda6UrnXFstT4nWEnuqOdtqptG2r7GALTD1z9+eV208wxa/uGRI8s9Zl
 XJAroxreV5HyokxzWrqMEWwkbvtXSSfAWwyzcJ1gWPamaZ2snjBBWs3VwTa0eh0b1bSZitbY8cR
 Ckna4eLDwFD38kAUP/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200024

** Changes since v2 **

v2: https://lore.kernel.org/linux-ext4/20261127-ext4-endio-zero-bug-v2-0-4106968e4d15@linux.ibm.com

* Allow merging of CONVERT_PENDING extents 
* Drop patch to preserve convert pending when adding unwritten ex as that 
  shouldn't happen
* Refactor CONVERT_PENDING marking logic (Code borrowed from Zhang, thanks!)
* Simplify buffered IO writeback cleanup of convert pending extents
* Also take care of zeroout corruption in ext4_ext_convert_to_initialized()
* Cleanup tracing code
* Instead of adding written extents on zeroout, drop the range from es
  cache. This is to avoid racing with collapse range etc.
* In ext4 split extent at, only drop extent when es cache goes out of
  sync.
* Address sashiko fixes. 
* Testing: Ran -g auto in 1k, 4k, 64k bs w and w/o iomap and with and
  without bigalloc, with no regressions from baseline

** Changes since v1 **

v1: https://lore.kernel.org/all/20261102-ext4-endio-zero-bug-v1-0-266d2bb9e6dc@linux.ibm.com

* The design to fix has completely changed from v1. Instead of tracking 
  inflight IOs, we track to-be-converted ranges in the extent status
  cache. This gives us much more accurate accounting

* Most of the details regarding the design are in subsequent patches
  arranged as follows:

  Patch 1: disable zeroout, this can be backported by distros as a quick fix
  Patch 2-4: introduce convert pending es type and helpers to handle it
  Patch 5: introduce get block flags that can be used to add such extents
  Patch 6-8: onboard IO paths to use conv pending tracking
  Patch 9: don't zeroout if conv pending blocks are present in the extent
  Patch 10: add some useful tracepoints
  Patch 11-12: misc fixes
  Patch 13: re enable zeroout fallback

* Testing: this passes my targeted testing for endio corruption (failing before
  this patch), -g quick tests for 1k, 4k and 64k bs (4k pagesize) and all ext4 
  kunit tests (incl the newly added ones). I plan to run more auto group and
  stress testing parallely.

** Original Cover (Fix design is outdated) **

There is a data corruption in the zeroout fallback
ext4_split_extent_zeroout() when we encounter an error like ENOSPC
while trying to perform endio extent splitting.

The issue was discovered by Fedora coreos community while using 1kb
blocks size on a 64kb pagesize arch like powerpc or aarch64 and the
discussion can be found at [1].

** The Issue **

The issue can be encountered as follows:

1. Make an FS with no reserved to root reserved blocks and fill it
   completely.
2. Delete a file so that ext4_sb_info thinks there is free space but
   mballoc doesnt have any (until txn is committed).
3. Now when endio kicks in it eventually reaches:

ext4_handle_unwritten_extents
  ext4_split_convert_extents
    ext4_split_extent
      ext4_split_extent_at
        ext4_ext_insert_extent
          ext4_new_meta_blocks  // extent tree split/grow needs a block
            ext4_mb_new_blocks
              ext4_claim_free_clusters  // thinks we have free space but mballoc
                                           has none until txn commit frees it
              ext4_mb_regular_allocator
                // return -ENOSPC
    // ext4_split_extent falls back to zeroout
    ext4_split_extent_zeroout
      // We try to zeroout surrounding unwritten ranges. This code has a bug
         where we zero an unwritten extent which could have valid data on disk 
         whose endio has not yet converted it

The main issue is that zeroout assumes any unwritten extent is valid to
zeroout but it could actually be a soon-to-be-converted extent holding
valid data.

** The fix **

The way this series fixes it is by per-inode tracking the no. of
unwritten IOs that are submitted but not yet converted
(ei->i_conv_pending_ios). If we end up in the zeroout fallback and see
there are such IOs existing in the inode, then we don't zeroout and just
return back the original error. More design notes can be found in
subsequent patches.

For direct IO, ext4_iomap_begin() is called once per mapping and has no
way to account something only once per dio. So we first fix it in a
simple way by relying on inode->i_dio_count which is already
incremented/decremented once per dio. The last patch optimizes this by
moving dio accounting to i_conv_pending_ios as well, by using a custom
ext4_iomap_next() (needed because we want to increment once per
dio). Since iomap_next() infra was added in 7.2+ this can't be
backported so kept this approach separate.

There are other approaches considered like completely disabling zeroout
(not ideal as it's a useful fallback) or tracking the conv_pending ranges
in extent cache (this is an intrusive change) however the current
approach was chosen as a middle ground to balance complexity vs
accuracy of accounting.

** Backport Notes **

This issue seems to have existed ever since we had the zeroout logic
however this was never encountered until we moved extent splitting from
writeback time to endio time in commit:

ea96cb5c4ae3 ("ext4: don't split extent before submitting I/O") (merged
in 7.0)

which changed the dioread_nolock writeback/dio path to submit I/O
without pre-splitting extents, deferring the split to endio. This means
multiple concurrent writes can share a single unwritten extent, and a
failed split on one of them could zeroout data belonging to another,
which exposes this issue in the zeroout logic. 

Note that the issue in zeroout was always present but the above patch
just uncovered it. However, for the purpose of backports, I've used this
patch. Seeing how we never saw this issue before this, hopefully just
backporting it till 7.0 should be fine.

** Testing **

I've tested -g quick for various configurations to catch any obvious
issues or counter leaks, saw no regressions. I'll continue to test for
auto group. I've also added some new tests to hit this regression which
I'll post soon.

[1] https://github.com/coreos/fedora-coreos-tracker/issues/2234

Thoughts and suggestions welcome.

Regards,
ojaswin

Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
---
To: Theodore Ts'o <tytso@mit.edu>
To: Andreas Dilger <adilger.kernel@dilger.ca>
To: Baokun Li <libaokun@linux.alibaba.com>
To: Jan Kara <jack@suse.cz>
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Zhang Yi <yi.zhang@huawei.com>
Cc: linux-ext4@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Ojaswin Mujoo (14):
      ext4: disable zeroout fallback in ext4_split_extent()
      ext4: only drop es cache if extent changed during split
      ext4: introduce CONVERT_PENDING extent status type
      ext4: reset resv_used and pending variables on retry in es insertion
      ext4: add es helper to convert unwrit to convert pending without changing i_es_seq
      ext4: refactor create=0 early exit in ext4_map_blocks
      ext4: add support to track convert pending ranges in ext4_map_blocks()
      ext4: add tracking for unwritten to-be-converted ranges in dio write path
      ext4: add tracking for unwritten to-be-converted ranges in non iomap buffered path
      ext4: add tracking for unwritten to-be-converted ranges in iomap buffered path
      ext4: don't zeroout if conv pending ranges are present
      ext4: add tracepoints for extent split and convert
      ext4: drop extent status cache when zeroing extents
      ext4: re-enable zeroout fallback

 fs/ext4/ext4.h                |   9 +-
 fs/ext4/extents.c             |  73 +++++++++++++++-
 fs/ext4/extents_status-test.c |   8 +-
 fs/ext4/extents_status.c      |  67 ++++++++++++---
 fs/ext4/extents_status.h      |  13 ++-
 fs/ext4/inode.c               | 107 ++++++++++++++++++-----
 fs/ext4/page-io.c             |  52 +++++++++++
 include/trace/events/ext4.h   | 194 +++++++++++++++++++++++++++++++++++++++++-
 8 files changed, 481 insertions(+), 42 deletions(-)
---
base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
change-id: 20261023-ext4-endio-zero-bug-ec627ae61f39

Best regards,
-- 
Ojaswin Mujoo <ojaswin@linux.ibm.com>

