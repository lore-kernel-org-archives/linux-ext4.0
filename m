Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820988;
	b=VHynI+ZRb172M3Tv1UMIQKgjaANJcXP3xABkwMBq51htLOXtRgR984fGk4igHaoQgyhJ
	 fnPgvaHPpfFrJ1WmrlLANl+MNTTq+ic5GmwDM61tdyGmngiUXZXM3PLKGxUiIArdEf2rv
	 yBtkmpjYhRrz+e5gzNij/SW0Y2JpnRSHHIfDEbqyRYIUVV42oj6Lsf2An+ZtT2+huUjeD
	 3SNW+HCTGLVVhqOQfdWpU02oeXjUDPp8qEhbk3+rg/a2uPosIMUztb9tmaEqI8i05gWa2
	 Ni91SREY+EuyW/flKUk8MRmTIQr4XvWbsa1GWqZ/0+TRX/dHRUmDJmWB3Ak3owmwDRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820988;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vKPPEC0gJI3NHUVsjpxYqFGs0GwbQppcm1yfFQVZEAA=;
	b=Ge+6AExi31cbxWrhiHDk6lQqyaGaVgT4QYnC0/6s7bLC8mFJVbTQ+rHenwXMi2UhhDhk
	 obPLovLlUh2wPnml3x44Y0fhT415uzKX31/zQgUB8wPBo6RwcT0BtB3kzpOTkJMgQ0E5t
	 JD5MR3pYkUncPH6PzLxvkweLdQwsZvWWWziibYqz6k/qtcZjFUtiLJnyh3fpfZ8FDumnX
	 T+0dXMyBw0ygggSKzSPd3/HUOXelYkrqUpGfYojRq6vy2ym5y43Tno2V6NrtXYxTLU6nu
	 P/BHSzWDUq9Doh22E7EalaJCDwYNyfsPtK+0CgoGwJjpr6xPwj0YO56E2C4dcGjoUBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=coovtoPU;
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B65606A31D;
	Wed,  9 Dec 2026 12:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B65606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=coovtoPU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796820978; bh=vKPPEC0gJI3NHUVsjpxYqFGs0GwbQppcm1yfFQVZEAA=;
	h=From:To:Cc:Subject:Date;
	b=coovtoPUTul+7TPYWAtLkyF68FlcngY791ntAu/oVH0BusnccbRAheATVLY84oaCL
	 /zNsnbafbgshgy19MU7YL2a9PhcsOFnKFf2aN4B+UGtTY7MndHo+SVqRQrtO65soNI
	 B2hO2D2+1Q6at0x6529hsiVElpR70fK1wEGP8R0I=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id E0B262BF; Wed, 09 Dec 2026 20:56:11 +0800
X-QQ-mid: xmsmtpt1796820971tn9yydb3b
Message-ID: <tencent_637E0D4DA9C5EC14D1BD4097AD6242A81005@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GevpqaKte0feHf5OHPXwaQpQTMJn0zxggldSt/NJOtbE4joDsi5
	 VEk1G48ran3W7qpEsd13YrgBdZ78WiJDIYY+Yi9/tx70WnZewdnm9NXVlm3Cxu01XVDIXv6FuPeH
	 UZSQRn4fUIEGbtFyAnoB8+t8UQDetxQ/uafd5Qub/ZLbZXDImzwTutnXDV4339djqvrjTfLcxgS5
	 6vcFVBz5zjNbkQIDI4WaR/0Fl7TPegsoF2G2cgazcGLpnjpSBTAhdUrtJAZW+PZ6xjvV4OGrLQzM
	 4KMe51nE/bINYbKlVZiEezqL69OYaW2ol549fqE+0/7GlyD9s4I53l9WF/IKDNjZ3HIJiMqunnUU
	 hZSt0X9uuBQNpt4PMvdChrTNxuUDWu+UqMJuwOkTgp0o2PKY22SyBFzedfspI90kC91GHxPdIWQn
	 eFX4dtlAMUuva+B69iPUFF1tL2mAteMeTbFetxiZOHTafbitugB3wGmaAQrmPrPVJVjEsIwSVL1i
	 ib5GQQhM/++92/CTDGHmU2YYXQOWdGTB4I2LHmaBP/s2r6mQ/2Y9pfoLbKl4N/yCN/13o3sT7kxG
	 XGavIOqPcgPLqFK/sR44mGYV1VKPJbIPSHt9G2Lii5q4qU0H+uYnfs1pvCA0uZ1sMnqPC4r9M1TE
	 R3jQA5HmWDWyXTZixyZzPeBmAgv82hbhoOMhWNPlXC/XK2VFgU0l1OTRDbjk17ia/rEWZ4fh6cFU
	 S4IlsyeJ21VpxOpnC3mEcOKp5mx6DW5hh4+lF/xju9XoAU/xSW2EyB/VKuxtPgNEHyA4qP15ApL8
	 jN6XHyRBcrozj6Z0GaxAVjVmUF/GJ85in2z2fthNFuIngXQcInYjeioqUJCEguwcJxHcWkswp6kF
	 0ZshrMuHpNLVmkaqTU81+iImiSLyrGUW04WKTtjmvn0LaUDTrNtRqkX4Dt32qN/gi0TB6QZ6FmUk
	 kiiYcsAGLJUBxj9EHFstJaa3iZnTm5v0ZI1YX+KX/ZKWtTbeE1HdQZrFMAC9MXY3z13JZldHL70z
	 gqPSbw7MRfJr/PhPcTmF7PtUz49LeJskoZkWppQhpHns1/vIwzNvP/N8/mT8hTgyNMa+Y+g52bGU
	 hrcIFg
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Jingyi Sun <1045704958@qq.com>
To: Theodore Ts'o <tytso@mit.edu>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] ext4: avoid 32-bit truncation of writeback_index in ext4_do_writepages()
Date: Wed,  9 Dec 2026 20:56:07 +0800
X-OQ-MSGID: <20261209125607.445-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In ext4_do_writepages(), `writeback_index` has type pgoff_t (32-bit
unsigned long on 32-bit architectures), while mpd->start_pos and
mpd->end_pos are 64-bit loff_t byte offsets:

    mpd->start_pos = writeback_index << PAGE_SHIFT;
    ...
    mpd->end_pos = (writeback_index << PAGE_SHIFT) - 1;

On 32-bit kernels with 4 KiB pages, ext4 supports files up to 16 TiB
(MAX_LFS_FILESIZE), so mapping->writeback_index can exceed 0xfffff
(4 GiB). Shifting `writeback_index` left by PAGE_SHIFT without first
casting to loff_t truncates the byte offset modulo 4 GiB, causing
range_cyclic writeback to start at the wrong offset and wrap mpd->end_pos
on the cycled pass (potentially skipping dirty ranges above 4 GiB).

Note that ext4_iomap_wb_submit_zeroed_eof() in the same file already
uses `(loff_t)mapping->writeback_index << PAGE_SHIFT`.

Observed on QEMU ARM32 (multi_v7) with a mounted ext4 filesystem and a
>4 GiB sparse file (writeback_index = 0x100010): range_cyclic
ext4_do_writepages() computed mpd->start_pos = 0x10000 and
mpd->end_pos = 0xffff instead of 0x100010000 and 0x10000ffff. With
the loff_t cast, ARM32 produces exact 64-bit offsets matching ARM64.

Cast `writeback_index` to loff_t before shifting by PAGE_SHIFT.

Fixes: 1bfe6354e097 ("ext4: process folios writeback in bytes")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 fs/ext4/inode.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..7b9516d9d015 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -3067,7 +3067,7 @@ static int ext4_do_writepages(struct mpage_da_data *mpd)
 		writeback_index = mapping->writeback_index;
 		if (writeback_index)
 			cycled = 0;
-		mpd->start_pos = writeback_index << PAGE_SHIFT;
+		mpd->start_pos = (loff_t)writeback_index << PAGE_SHIFT;
 		mpd->end_pos = LLONG_MAX;
 	} else {
 		mpd->start_pos = wbc->range_start;
@@ -3208,7 +3208,7 @@ static int ext4_do_writepages(struct mpage_da_data *mpd)
 	blk_finish_plug(&plug);
 	if (!ret && !cycled && wbc->nr_to_write > 0) {
 		cycled = 1;
-		mpd->end_pos = (writeback_index << PAGE_SHIFT) - 1;
+		mpd->end_pos = ((loff_t)writeback_index << PAGE_SHIFT) - 1;
 		mpd->start_pos = 0;
 		goto retry;
 	}
-- 
2.43.0

