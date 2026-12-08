Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692150;
	b=xyU4ksZhzQ4eWq52Klg1kcbumuG2V8/OupIhh6XFda92bQ9PhzHHnVA+2eqsmw3Wxr1b
	 kmayt/TMXnmK4+uI7FgcCMEGkQji+QEWnQsQglFymyRSO2XtD39g5TxzDBrADc3P5hvkL
	 l9OioIWvYk4nJkfQzLaNN6zb+5PLJ2+SAuL3vV4VVcvHTt4DXVZnTRqK54gV1W4bgI7m5
	 /tY5xIsmCrGAghjKM+3SGAKZtM566P4aV8YWlQGrZJ0Z3RcRr10xah/G1mYT/ul3MBaN3
	 14fXYBg3vyHeT2W0X4ZmhIneohfS4eHLWO648To2YWKYz1gUn+JfMFg3MI+lnNixBjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692150;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=MUzugO6HAHOu/qhcTDjxFhqzsVmd4sgKCX04Qlt+naI=;
	b=xaFQqDkY4qQGRgVHV4hVxgTyTbBA6xksCkUlBGT+obS+Jxiho3vtZjNFv4ax7d7kJ8Tq
	 P5QqioVVqCZOCwf+HWjcNSu4Fxqi9bkIFT1vdLStNfGgoHLSp6N4Kppp/+7FnKLk6P/9S
	 87sAtMQxkpp1PyhfDZD2pNLXq1RxqnUxppE2oDoOIVOQtUsCuFLVQcyaSKPyshH4r4sy4
	 ItGMDqGUU7Ms8AU1RFK50lQ25h56fpbqAUS/IdO4u9PFXND9ogsjNzhtFTYR5jwA9DI2f
	 nl1XhUVsSGkR5LyM73haq7QHnljfd5lE3Hzfj+RM+vsWoqHHFDhgCj/TvBQaKTYJ4cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ugreen.com;
	spf=pass smtp.mailfrom=ugreen.com;
	dkim=pass header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b="snOoiY/+";
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD3BA606A31D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 01:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD3BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ugreen.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ugreen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b=snOoiY/+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ugreen.com;
	s=pkvm2402; t=1796692099;
	bh=MUzugO6HAHOu/qhcTDjxFhqzsVmd4sgKCX04Qlt+naI=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=snOoiY/+k+Bdaxz29yZ+UukO6VauPbb6HtGQq07u116TLBUXsZ0vG9PbniG2waj86
	 WfaYtZpG5Q6KmjCkeYF9hMapc71fkamnbjTY9xPgmp3fvJoKG8WTUhsEi5GlI/KfkA
	 EUwzB4pbgqB8U72eS8nsguEHhEOrQmdHuvDmY3yI=
X-QQ-mid: esmtpgz11t1796692083t33656ddb
X-QQ-Originating-IP: V6UiAqX5/+N5/Awlo2kEW3T0u7ZkaNdecr9G4XJlVb4=
Received: from ubuntu404.ugreendc.com ( [113.90.157.158])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 08 Dec 2026 09:07:58 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 171100313564833798
EX-QQ-RecipientCnt: 9
From: Warren Xiong <warren.xiong@ugreen.com>
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	linux-ext4@vger.kernel.org,
	Warren Xiong <warren.xiong@ugreen.com>
Subject: [PATCH] ext4: verify full block contents in move_extent KUnit test
Date: Tue,  8 Dec 2026 09:07:54 +0800
Message-ID: <A552AB15CF3F09F0+20261208010754.39691-1-warren.xiong@ugreen.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:ugreen.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MzYKD6Rz9Kb8otEHoIXwz5hVAwrLaOrFMEjkJWFxCxhMN9V2BRI+ueQP
	zJlW2u4nnKmX2yTDdW06pbvNmToyPcdgW8V8uBoG9z1wACJ8EevUXKwH+byMBfv6v3MJJKc
	RCTf1wCFv2UY4Z6zHr/dypPI4pvtuzeQVuUlMjjJTSB2F23qCPhsqD8Tx9A3/FJvkEndy0L
	BoQOerFTTGaPHoQTgaz6FB3KM1kWvSN3HO0/PCOFIfX4bR2QyZ952GktKc/kCZ30XmMCsxo
	RlKzKFDYzWOWzdxk1pWpngxlLKxEWsdx2haXx3QOQAgiVj3wfarPXX3rIGARjWlHqp2eHqI
	7dfQWfeHUx+YSCQwbcvJgHsV+6Z2m8/Ybsj97t0wZ3LVDirSCOHmy8HGn21IBVIst9qj18w
	Ky7UArpE9qljZuMrVJF6i2VS0J56APgqEOmUNt105/6jxvYHvyI4YyXj3gGZ4pN77vkBmGd
	EOdvoLmuGuS7JYli5MUDAcCadxYxeeLnHFE7d2WHAu33+xhFhfLhIfoq8GTf6KdaJPq7ytp
	jcVXCqQ0tvdCcyTRpcmfmbQTAD6NJ2GxhSEkYRAW4yFjA8zhK9pNYrkf09RQBYY03Eq0+S/
	5OppMD5HJkrhCedayYCKOZGXBA1oAt59MRI+L3nQpVAwH9BxpJWvOUeYXqOSQtyFvlX3t70
	9wA3HwuI7aHj7xERzGZ52n9JdFH0NVogVRyoEOM4mgohPj3BhG1Mg7xrXaWEILwrTsZpJZ8
	21/mNiY6D+Z7UbBS1mMlM2IqCJ5AxMbA7fqfx3QDK76ZltWPOLWVDyZcmAVj5JU6kbsrL98
	8394ZAnxQrVxpgvZ4Nb0892PV8/500qbUtcg6oZsMQ99eur/p9tkFvgk26w+EXYJJdBgT13
	VnI/RvH8X0QWtGyNvMf9kgoY9JxRkhA1AJb9a1Is6PdAIyNEInaD5p5Vrf7nne2uJ753J3A
	qOFO5uq7Z/CS29wm9+5GOgJPfpRIZ5MISxy2Z0h+9EOK2cLnQfYQGio7yYU+32D4Lztqm9S
	FdX51Blw==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

The written extent move test initializes each filesystem block
with a known byte pattern but checks only the first byte after
moving the extents.

This allows corruption elsewhere in a block to go undetected.
Use memchr_inv() to verify the contents of each entire moved
block against its expected pattern.

All six ext4_move_extent_test cases pass on UML. Temporarily
corrupting the second byte of a moved block before verification
shows that the original test passes while the updated test
correctly fails.

ChatGPT was used to identify the verification gap, draft the
change and changelog, and design the corruption injection test.
The submitter reviewed, built and tested the patch.

Signed-off-by: Warren Xiong <warren.xiong@ugreen.com>
---
 fs/ext4/move_extent-test.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/move_extent-test.c b/fs/ext4/move_extent-test.c
index a3e002f14..9060ae277 100644
--- a/fs/ext4/move_extent-test.c
+++ b/fs/ext4/move_extent-test.c
@@ -930,8 +930,11 @@ static void test_move_extents_written_copy_data_and_split(struct kunit *test)
 		KUNIT_EXPECT_TRUE(test, folio_test_uptodate(folio));
 		KUNIT_EXPECT_TRUE(test, folio_test_dirty(folio));
 		addr = folio_address(folio);
-		KUNIT_EXPECT_EQ(test, addr[offset_in_folio(folio, pos)],
-				(u8)(0xA0 + lblk));
+		KUNIT_EXPECT_PTR_EQ(test,
+				    memchr_inv(addr + offset_in_folio(folio, pos),
+					       (u8)(0xA0 + lblk),
+					       i_blocksize(orig)),
+				    NULL);
 		folio_put(folio);
 	}
 }
-- 
2.43.0

