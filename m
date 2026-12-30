Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.64.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613072;
	b=sfI92VrUH+QlK6Nbi3BSJ3Oyumkl1Vs1/qXXbSJiauzWW70SzyUb71E0SU5LNHmwBqUB
	 ugoBKU9c9HTBINzrT7tvtkt/h2Gz/UIyDEM5KC970EVYyUaD47pyKjVOX4Sq+3zNOg/xf
	 PhZnhlIOKrk0Iuk8pucpV/FcV1y5jTHcC6t2tTtlSEOPBEBvHBOPDMc1C8YOWSQACakM4
	 z1PqO1wmulx91QRxoaPlyNxo+P5qtN98fBqdNEDO2066r0xRyTocj/DoPA7Dt1b0V7pV8
	 HcZUypEjtPrldrjBd/SGLNc7akVX4aO/49tcY6HS79oFe2y989rTbXodv4Lb91/0Q9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613072;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Info-Out:X-JNJ;
	bh=yJNNTral9XZ9iKsQBsmIKxspxeyFxKeOK2XDl5ic7Rc=;
	b=fnfS26XsWqkYII8a65EQRYlyllQ0p5em3h+Ze2fMin5liuV2HmF431uvOTCDTWwq3dPh
	 lNJxqXQDdOeLdIslaf1TCXnIIx6LufCYTGn/m6or2qP5AMvgn5hkjtY5harP7vkI1Y6t/
	 Er3T3Qn++5gvDfIOThf+hGQqufzrhdeRMEIP8WaVaXJN6obKLVFiMIZhGxqBitDNJSKl3
	 lBAncXTmUX+fU4wosJWX2bMey2vmbtobERKmGQCfhxBrwihdsA5U5X/N4lDXCkYD3NwPx
	 I6QoZBne8CJ7tN2Csn+8n8M38KSMfFCH0mMEcgqQWTK2W0xdzkYDQ3EEq37ao0YXXVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=CBNLIsfP;
	arc=none smtp.remote-ip=57.103.64.84
Received: from outbound.pv.icloud.com (pv-2001i-snip4-1.eps.apple.com [57.103.64.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F88606A683
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 06:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F88606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=CBNLIsfP
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-3 (Postfix) with ESMTPS id 312BF1800220;
	Wed, 30 Dec 2026 06:44:26 +0000 (UTC)
X-ICL-RepId: 01a2c5b1-6531-761e-8118-8159be631948
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798613071; x=1830149071; bh=yJNNTral9XZ9iKsQBsmIKxspxeyFxKeOK2XDl5ic7Rc=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=CBNLIsfPazU0qAP7G6J+zJTmpqZXBczGJyuk+MhDadtFBJ1qXuBigS0G7tFafq8PnrihgOqoJ9g5pNsmT1fLEgQiQXcxCZtCrJT8r2lgp3auUdbdcZUZkDFYYVZfmsyp9L+9Ac4KiOvE92y0lYM5TPD+SSoNUpRtTCUcHWspfuav9f/vfK+sIHlvE/qGam1UWnP6YowP7CA+AJzn65SBtDwqeEH2EnF3KoQFhu+/1G1ys33dFIKiCZS8tbHb3X3O0y1/TNo7spL5cj/bRbstcVdapd/cNU4tUIMdNYaw2z0kgryNXJYYlNYNiUjmTTCvM6CpK0X8dcHo3DzYLh+FOw==
Received: from fedora (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-3 (Postfix) with ESMTPSA id AEA3018000AE;
	Wed, 30 Dec 2026 06:44:22 +0000 (UTC)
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ext4: set BH_Unwritten again when unwritten extents were not converted
Date: Wed, 30 Dec 2026 14:44:11 +0800
Message-ID: <20261230064411.4064260-1-kurath0307@icloud.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230143000.417029-1-kurath0307@icloud.com>
References: <20261230143000.417029-1-kurath0307@icloud.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX7DqjnKJeelVl
 /5RglLn4IzsLArjouzdtYhzIt6gbaK6fQnU7UPPlDpFJkcs7XNTh4QVssFsGCRTn3fCm6G1QYe6
 zzc5fvvDmmN0J3drnc5QvM23xwWayok=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX4RBpSduHkrD7
 raMuTdqa1QRMUzo6EjsI9Ts/nv368a8fNNHob4aHwRny11Beh2TjgTjHXdSyxnY+5oEykJEKiT4
 5ESqVp4FFPySmDW/XER3zxMJz0qVbkoVoynxearIyYecFMmrjlZguP2BShE69ndLWimbYIPGF51
 HCIUxXPXz8shlZ3CCmFVIYEOAG6o9Z8tvI4Ej5oh/sFSxY0PAMx24akOe4BHphVsqU1hoDQP1sa
 Cxne0StSz1Jb+GwTKacWGMb1wOkxqORXPmioQbs6JumG5T774H/dhYD/uM2ax9nXoITwZfBpwNs
 ukLB+rXNedqu99hY4vnC/jmVQsEn11QzuNE0jRUwh1Qk3AjhjYM8YwrAxroFDw=
X-Proofpoint-GUID: qKG2jLUEyNHO3ejT64zXFSsA1zQxn2og
X-Proofpoint-ORIG-GUID: qKG2jLUEyNHO3ejT64zXFSsA1zQxn2og
X-Authority-Info-Out: v=2.4 cv=JespPkKV c=1 sm=1 tr=0 ts=6b34a84d
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=O1aR1u3RWL4A:10 a=VkNPw1HP01LnGYTKEx00:22 a=51JdnUhQRHFq8RItG6ly:22
 a=WPebEea6oYzwWx9jdHmQ:22 a=VwQbUJbxAAAA:8 a=v3ZZPjhaAAAA:8
 a=MgxDkC761STRua4d004A:9
X-JNJ: AAAAAAABTlG+P0/r5cxhj2vTI+fxSrJxzvHIsgz+QN003e+MPxy6MxsVGbBJD1PtPY1Zus
 B8CRsfOW3Ky91uRqLePAQ2Yim32rJR+c68bv107Z9GdBJV3gG7mcPzwVa5Fb6B6dpGbhxH
 KLTAVFAgUTeeCOLDRfEaNuXH1QQisvs/KhWp9jK+mi9/9oZnz5ys4b88s1njcW2tvxbcYW
 mHqTaNs5LY2QBmxE6h+M/Dxxhe3spLbrrvX8MS9rWsCjKZQngXI8m2iCYdL3GGuCn8F8Jz
 mmfIxS6mhbAWuh4HKHUY9ZtOZvaKtb1ohii1MP98Ad77juD3ZoYlcHug2fqwZ/K+PmRdKv
 Rbjp4baes/+6io++q1bB1Cc2XSUZby4lf1cViumpIA0choWMyacFYjWBWN8iGoHlHPInyt
 gTeihLpbRiB6+NXnJWIBs7UsEFs3O3WkQ7xhGrQInBmzhLoK1VZF7KalSo/4ULFSJh7EoX
 zWGehXDIrjKRQHERjXFWTOBm10gxkpBejndrbLmpTsbYD2YFZd1I4ZnsQdMMmooldK0dEX
 V6R4u62KkSgTZkPbhgX+RbXxyZooZ+fGi9nCpxy2tdLVM7PsHka9DZZHTJmHqb6HdbaAN8
 PUO1AMFMaa9e7kvfW1Nk2b+KDDUDn0owddUv6WmfmimoomW51fpXubzrbLLk649AZBTL/h
 7vBPxWnEeplIKx3G2SSqdhQEwJ2RDBgwJRJNVUTIFZzg2ZLNh80T1p7LjVazeA7ygh/wHK
 wD3Fsu/c5Y5V5oMX5Xu0waTqG79YlXBEUtfUTLulVeZ/oYFSwadaqeStSsUII/xNBjy04z
 XZ1K/nJYIDf12OGNy4WmD8uw2YI3JdOcM3V1y4pIIP/B5/JG8mvoiqyW3WbeOybMloENRy
 tk2+qW+JvanwNDvsHDK5WaA+mIMX5ZLryv001nZYfiqGn8vOW0xc2Jo54edOJZbsHY1KqH
 CHU6+b+dkE/jI6E/bOXlUHpVu0vKzW37ENX36nnnn9+kE+JCyinY5q9NHvB2M01oec1gJo
 7n2yXb/AkzZBOolT2X5DXvJpQl87KQKRuxn56YJVY5Qt5eWiOwN/Enm+dZmFmsZMnn5ISF
 wCT154Um7iBoTKR5A+XEzoACqlcY4xeqnWd6jPjCH7ioy4esu7HYo7VKW/pQZWP6Z0l3zd
 I5XMHP/OavalsEgpa3DjDWgVuPXs6kD4MVkTBztMPZQMtNVh5sI2lAphhNh9y836y4aXEg
 MyBs5ExUdV2V9T7hX87AEQJdnWiLrpwEQnx11t7uRthw3BUqXu6bP2B4cFCMbAJwmb4U9U
 vtFe4hWrKL6RtiJ50CPwm+iBhmZ/MFonKtBk9uWclGuayOEzcWgFvR3LFXQ9Izf7kNK87k
 vYyz75u0nvsBHZMl8w==

mpage_process_folio() clears BH_Unwritten before the I/O is submitted.
When the write then fails, or when the conversion of the extents fails,
the extents stay unwritten, but nothing sets the flag again.  The buffers
look like buffers of written blocks: a later write does not look the
blocks up, the next writeback submits the folio without mapping it, and
its io_end has nothing to convert.

So data that a program writes again after fsync() has failed reaches the
disk and is lost all the same.  The second fsync() returns 0, the page
cache returns the data, and once the pages are dropped, or after a
remount, the file reads as zeroes.  Appending to a block whose writeback
has failed does the same.  Until commit e856f93e0fb2 ("ext4: do not
convert the unwritten extents if data writeback fails") the extents were
converted in spite of the I/O error, which stored data written again but
exposed stale data when nobody wrote it.

Set BH_Unwritten again on the buffers in the ranges of the io_end while
their folios are still under writeback.  The next writeback of a buffer
that is dirtied again then maps it and converts its extent.  Blocks that
nobody writes again stay unwritten and read as zeroes, as before.  The
path where the I/O and the conversion succeed does not change.

If the conversion fails half way, some of the buffers belong to extents
that have been converted.  That is harmless: the next writeback finds the
blocks written.

Kernels before 7.3 write encrypted data from bounce pages, whose private
pointer is not a list of buffers.  A backport to them has to look up the
pagecache folio first, as ext4_finish_bio() does there.

Found with a test that fails the first writeback of a file and writes the
data again.  Assisted by Claude Code.

Tested on v7.4 in an x86_64 KVM guest with dm-flakey (error_writes) and
with a loop device on a full tmpfs, without and with the patch: 4k and 1k
blocks, preallocated and encrypted files, no journal, several bios of
which some fail, folios dirtied again during the failing writeback, a
write through mmap, and a conversion that gets ENOSPC.  xfstests on ext4
(groups quick, eio and shutdown) gives the same results without and with
the patch.

Fixes: e856f93e0fb2 ("ext4: do not convert the unwritten extents if data writeback fails")
Closes: https://lore.kernel.org/r/20261230143000.417029-1-kurath0307@icloud.com/
Cc: stable@vger.kernel.org # 7.3.x
Signed-off-by: Yuxiang (Kurath) Ji <kurath0307@icloud.com>
---
 fs/ext4/page-io.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
index 059827b96..c03e64388 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -158,6 +158,46 @@ static void ext4_release_io_end(ext4_io_end_t *io_end)
 	kmem_cache_free(io_end_cachep, io_end);
 }
 
+/*
+ * The extents of this io_end stay unwritten, but mpage_process_folio() has
+ * cleared BH_Unwritten on their buffers before the IO was submitted. Set it
+ * again. Otherwise, a later writeback would find the buffers mapped, submit
+ * them right away and never convert the extents, so that data written again
+ * would read as zeroes once it has left the page cache, without any error.
+ *
+ * The folios are still under writeback, so neither truncate nor another
+ * writeback can get at the buffers before we are done. A buffer that was
+ * dirtied again in the meantime stays dirty and gets mapped next time.
+ */
+static void ext4_restore_unwritten_buffers(ext4_io_end_t *io_end)
+{
+	struct ext4_io_end_vec *vec;
+	struct folio_iter fi;
+	struct bio *bio;
+
+	for (bio = io_end->bio; bio; bio = bio->bi_private) {
+		bio_for_each_folio_all(fi, bio) {
+			struct buffer_head *head = folio_buffers(fi.folio);
+			struct buffer_head *bh = head;
+
+			do {
+				loff_t pos = folio_pos(fi.folio) + bh_offset(bh);
+
+				if (bh_offset(bh) < fi.offset ||
+				    bh_offset(bh) >= fi.offset + fi.length)
+					continue;
+				list_for_each_entry(vec, &io_end->list_vec, list) {
+					if (pos >= vec->offset &&
+					    pos < vec->offset + vec->size) {
+						set_buffer_unwritten(bh);
+						break;
+					}
+				}
+			} while ((bh = bh->b_this_page) != head);
+		}
+	}
+}
+
 /*
  * On successful IO, check a range of space and convert unwritten extents to
  * written. On IO failure, check if journal abort is needed. Note that
@@ -202,6 +242,8 @@ static int ext4_end_io_end(ext4_io_end_t *io_end)
 			 "extents -- potential data loss!  "
 			 "(inode %llu, error %d)", inode->i_ino, ret);
 	}
+	if (ret < 0 && io_end->flag & EXT4_IO_END_UNWRITTEN)
+		ext4_restore_unwritten_buffers(io_end);
 
 	ext4_clear_io_unwritten_flag(io_end);
 	ext4_release_io_end(io_end);
-- 
2.98.0

