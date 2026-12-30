Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.68.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612750;
	b=fSwWw9acecotkOfve31BY5fDRJFnrgklsur9BIBumaGfOjjRF/V26nzOhE4+9UT8gViG
	 MysoWK/2+dS9NTyY2HU4dMRed30aS4Nlm3KGXI8Ow/nJUFrYzMGzwIZeh9VE2IxUXJJDQ
	 LhAqTr9AWHEhM5O5cXArJZincATipVbsfUAJlrdfE9lChERZJ4o/WgGiGyizKdsixZPpF
	 n9IazPq4AKakeYeAr6jxE+zAVzOplw+ySQ4uUiiJQnqVZ1vNql+q/FUK2mvijqUitkrCR
	 YaJY0VxtR+EOtRNJ4TX9YmuutMZq4Ob3SjlDov1CZAVNdgHsiR2OoYTIMUVWYJ9wN5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612750;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Info-Out:
	 X-Proofpoint-GUID:X-JNJ;
	bh=FT+awS5TWCNFCL1+JKVHjl4Bs43oPA7pdLwVaMVDXfs=;
	b=0mCM+GRuKY7gUTK3yEupdcOL87QAPFHROmQgN3b7uL7iFRauQyLfCjofHhBzkT2TB1J5
	 mCAoZXYhFfo9MHwVrbBsF10n1D8BZo05auMf2FXapTIgL+4etg5J6Pe6ahM/8lPPJVWgN
	 lJ+ILQDS8FN+UKNznNG8F/U2zFnjv0+i71uoYuHoK2QqlfFVrq4eIpV3DrX7WiQcNIJ50
	 m+lYTz2JdbS+69eEp6jKVfY4Ml7tkwQ1MuJAExfYwz2nhrQ9j2cmy8kJfPbEy16khb0RP
	 xSTfDz+WR4Lt/L0yUYSluS6qujF/+9aCwM+fY07JKTAClpW3GS1YFz1kGGElODWqOKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=UZef2FfS;
	arc=none smtp.remote-ip=57.103.68.23
Received: from outbound.mr.icloud.com (mr-2001b-snip4-11.eps.apple.com [57.103.68.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A679606A335
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 06:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A679606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=UZef2FfS
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-5 (Postfix) with ESMTPS id 4D5F318000BA;
	Wed, 30 Dec 2026 06:39:09 +0000 (UTC)
X-ICL-RepId: 01a2c5ac-8bf4-77ed-96aa-52fd528bd62a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798612750; x=1830148750; bh=FT+awS5TWCNFCL1+JKVHjl4Bs43oPA7pdLwVaMVDXfs=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=UZef2FfSL6u9RkyuRVtCPNksqNuxanVN65WS7/2QGiW/r8qy8epTLZgtpcXcuO+BsPDgyVAqMZHWyIvCP/weVqpSGYFcZN+de4G0pEdmuKrwDfYPMKbEPXKq0eDcBo0sURlMxMe2j/v3gsLQmWhzWOX98hsQ8VS+M9W8jr99dyOcW/XQMubMxIEakYbv+jni/9QLTpwqy7EMgDge0zndAVu3ANlOdpX9eLLrDNpaH0Av0a48Ds/MB1wW17Om7sVeXZcpqwXhOCNs3vJCmQ1UsjywBqkl4yyrzOxs3Qkxr+wMoG8XoFKz9pCt/zKefprn85F48lJBVBUheWHy4/QFug==
Received: from fedora (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-5 (Postfix) with ESMTPSA id 15DAE180062E;
	Wed, 30 Dec 2026 06:39:05 +0000 (UTC)
From: "Yuxiang (Kurath) Ji" <kurath0307@icloud.com>
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca,
	baokun.li@linux.dev,
	jack@suse.cz,
	yi.zhang@huaweicloud.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	haru@ten.jp,
	linux-ext4@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [REGRESSION] ext4: data written again after a failed fsync is lost, and fsync returns 0
Date: Wed, 30 Dec 2026 14:38:57 +0800
Message-ID: <20261230143000.417029-1-kurath0307@icloud.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNSBTYWx0ZWRfX7tFn1ON1QW2r
 lWqmVBJYdzpDr+LVQvte4+5mGQbDxmiLENT1vyGTetDfAi82+YsFozuigEdsbjMfvkBTkcnhPTj
 QH0pLlQ+wtZ0t0dJ4HDZcse++jhLF3THgpfAZ4knl11wItBAQJ75/FxQ0jcUnK69vW8ziuWzR1O
 S02HCh8if2Bav3kiozuNbEpQZqgfDWVlaNJXGsgqUxRt2ekMaCmTgy3EaRoqOeWud9paDXVUQDi
 H7ln0sA6Er/fO2j79sloPeehcmn8ZzeqQ/tjhXxqRc6zsrGgMSJ3FVvjwxOXwM4gvq5C8F429ha
 ffaYJqAj0HRs+NvxYva7RlVH+C0SACsanSZNBF5fPgD7ggQ0M8Wl7WoNSuI6+Y=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNSBTYWx0ZWRfX0fAmhf4Ze/A1
 5upAf28GGD16sa5s0d+iloq3AAOn+lsejZfbq06HM5nw8zSFEDEg1Xc50AEY4qFkDOfGcPW9LX4
 HHww1STnJqJLGirDppgqBhaZ6/2R79c=
X-Proofpoint-ORIG-GUID: BZcltS20lyKP4T9aZoA9ChKfb_kknr_h
X-Authority-Info-Out: v=2.4 cv=Y+htIReN c=1 sm=1 tr=0 ts=6b34a70d
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=O1aR1u3RWL4A:10 a=VkNPw1HP01LnGYTKEx00:22 a=4Xuvw5ty44FKcjjuTMQI:22
 a=u51xplLbJFFac7_6oUtg:22 a=VwQbUJbxAAAA:8 a=AiHppB-aAAAA:8
 a=xFdGj9PaMJOhMWvSAcEA:9
X-Proofpoint-GUID: BZcltS20lyKP4T9aZoA9ChKfb_kknr_h
X-JNJ: AAAAAAAB+ekzeOLJCcH8FJY+AIjnkAYwWbNfbeW6WekfVLjAbVLttHu1ebD1VNF5dtdFNN
 bMaAIEOTge8gyNNClzgp5Npr6VtAgUaJxIt39MxHvzf3p2sjB9o9o/TYjrU5CVnUb0l2as
 VN6nfx08YONE3zGqUeM4C0nq92V9eT8dX2g4qcgnm11P7bxtoewL2Sv5tpjDfcVGlmGc0p
 4oM7T8fsRxgQc73cTLjm4eGVzzn9vMgzEvg7xW9nHdZXlNLcfTw8bkY/HTDBrsu+L/FFDv
 4HeDq85NKltbvZtTCo7dX6TA0KLhLFeuTCUbOwEJPseiJI8zVwOcndhKpvEcWSz1IISP7C
 7W2WmVuSOZv4leUK4tr8m9+2TOYMVEef2F8yqccY/cyx9hOxMlWVYEzFUU4UcuXcC3IUYJ
 DNtqQAg0CfB4nbs1jgxKuIGwSV2iBApNppqH+2bqcoMXBvu9wfTIwqHc6BgBkUolvJ1RI1
 x5XPYQHqsOhEe2ESS9hU2pMFMwl8W5VVH8DyyDI+3BxDeJs8El3m5NN4j9bASJIVCaSFrw
 glQCZIFbHJvt4qF5COi9KPK0jPdLzkeEgoNrv0kdLuCpP4SKjHvKPB/vJ9XqMF8km2m+mV
 g91IIGal96t1uatjb3DMNWJ0rIiUpQAEd6nP/yMnH1YsN6488+XOrsAkvTtn4C4llkjFG0
 yU6FCIJoGZ5C8X0skxaBR+QeR8rTcI615HT7kTREd7vzCuoSVrEWaVIKC/50Kc3XKSI7lG
 hZraqEG7eMPS31uz3Mx4d1VhZlmZlPMvvL5fdVAX1AqUIN9tt24C0wZp0IK6qXkuk8EEXu
 JQmfSjMKuJDRsSHSz4duN6vtW63l5U6tOVyLCopZBxQ0oCdkNtugZJEcs3+cpxAHvv5Inm
 w4v4VItUNXZkh+0dF3vupYZoPcFO7CSjcR/oCJGAHO7DAZFv922PbB4fXrpkgfo2anTdq4
 cGbGwaOmlb5b2x21UDR5K4dcbEnOD/XkXlQwr7hQCV4DFmjOWYjgf721iyp4U1klRhg7/J
 LRurGSLfi4XyZt260EDBkguji4x2V6xz6Apb1jL2ZMvEqGR+oZ+Yn5LiDd+DbxlpLvDPmj
 mdEjqjCi7hNbgIvb8Kx5719m2ctH5aX8pB3IA5g7jQlcqulEmszveMyemuIPU+SGaZJp7+
 LaopoQVLnL6I3oQmgMaIXm5cwostGMrLHgNzFpI9FLua7My5nm2+qFu2frTzWHTAmAS6UC
 c6RxNEGaT6xyyYC7p+zZlNuDftdxscPKG+6F37qpZXPcwGdSWPb7RX7PjWs+QOdKwbeDC5
 QTQ/NNMSgS04yXsJgewuC76OzbpXUcyTtj6Yqw6d8w35jftTtL34ZLs0fEiFovatmYmuIt
 EK8Ph5wn0mSdZ+hcS9Sp8alqc0FZgrY5dzOE0IgzltW4IpU8vg58wXl+u00appr0/kN561
 mnm+UrJ1JvK6nk

Hi,

since 6.15, ext4 loses data in this sequence: a program writes a new
file, its fsync() fails because the device refuses the write, the
device works again, the program writes the same data again, and its
fsync() returns 0.  The blocks on the device hold the data, but their
extents stay unwritten, so the file reads as zeros once it has left the
page cache, and after a remount.

On 7.4.0 with a 1 MiB file (the script is below):

  write                        0
  fsync                        ENOSPC, from the device
  (the device works again)
  write, the same data         0
  fsync                        0
  the file, from the cache     the data
  filefrag -v                  256 blocks, all unwritten
  the file, after a remount    zeros

Fedora's 6.15.10, 6.16.12 and 6.19.10 do the same, also with dm-flakey
(error_writes, then switched back) and default mount options.  Ubuntu's
5.15 and Debian's 6.1 store the data.  So does 7.4.0 when the test for
EXT4_IO_END_FAILED in ext4_end_io_end() is disabled, which came with
e856f93e0fb2 ("ext4: do not convert the unwritten extents if data
writeback fails").  6.6.93 and 6.12.31 have that commit too; I have not
run them.

From the source: mpage_process_folio() clears BH_Delay and BH_Unwritten
before the I/O is submitted, and nothing sets BH_Unwritten again when
ext4_end_io_end() skips the conversion.  The buffer stays mapped, so
the second write does not look the block up, mpage_add_bh_to_extent()
sees nothing to map, and the io_end of the second writeback has no
range to convert.

Haru Yang described the same state after a failed extent split, and
Zhang Yi answered that it can also occur with ordinary I/O writeback
failures [1].  This is that case.  Before e856f93e0fb2 an I/O error did
not lead there, because the extents were converted anyway.

I am not asking for a revert, which would expose stale data again.  A
patch follows as a reply to this mail.  Where the conversion is skipped
or fails, it sets BH_Unwritten again on the buffers in the io_end's
ranges, while their folios are still under writeback, so that the next
writeback maps and converts them.  With it 7.4.0 stores the data, and
blocks that nobody writes again still read as zeros.  It also covers a
conversion that fails with ENOSPC, for which I have a test as well.

[1] https://lore.kernel.org/linux-ext4/b8138e92-fe58-49fa-9fd7-db671e56cadb@huaweicloud.com/

Assisted by Claude Code.

#regzbot introduced: e856f93e0fb2

The script:

#!/bin/sh
# As root.  A loop device over a file with holes on a small tmpfs:
# while the tmpfs is full, writes to new blocks fail.
set -e
d=$(mktemp -d)
mkdir $d/t $d/m
yes data | head -c 1M >$d/data
mount -t tmpfs -o size=96m tmpfs $d/t
truncate -s 64M $d/t/img
dev=$(losetup -f --show $d/t/img)
mkfs.ext4 -q -b 4096 \
  -E nodiscard,lazy_itable_init=0,lazy_journal_init=0 $dev
mount -o commit=300 $dev $d/m
sync -f $d/m
save() {
  dd if=$d/data of=$d/m/file bs=1M conv=notrunc,fsync status=none &&
    echo "$1 write and fsync: ok" || echo "$1 write and fsync: failed"
}
cat /dev/zero >$d/t/fill 2>/dev/null || :
save first
rm $d/t/fill
save second
cmp $d/data $d/m/file && echo "cached: same"
filefrag -v $d/m/file
umount $d/m
mount $dev $d/m
cmp $d/data $d/m/file && echo "after a remount: same" ||
  od -A d -t x1 $d/m/file
umount $d/m; losetup -d $dev; umount $d/t; rm -r $d
