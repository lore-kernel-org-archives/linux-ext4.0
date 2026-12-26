Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798275107;
	b=pvlTFWsqQApOs3E48U3SpGPXCEXdPWChVPHEPeCSuawBTfM3/PAYH3Kcaeg3wIjCzN6A
	 0vMrw4lOgCL0RBzlTnJrkkNeer+ZogkSGJhDb1Jt/aBAkd2cHFr8kJSmsGDEPQI80k/bj
	 yjnc81YVX5lNtPb8/pM6EojwfA1bA+snKEnn/s2/P+5YUq8hihx1MhzKqfiwT9FnIoJUA
	 4ak/Xwo+/Q0xYhTrU2U75xsZAklSgPBVA15N/3qgbV5xLgSVjbCkCQhsJc95vzOLwMag8
	 SNrTuXQiIMirafihU5fHrvFPgyrTbWcG7llW7h37U+fzTGFfrrEQJqbotlWvF0HWDlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275107;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tpfbsFx5WuR/+BvYGciNET7/Rc02SLN6kZbdE60wpR0=;
	b=L03loofvKi8qFkRwfcvE4TZ7TGfLZ8f6kTfBw3ocL4/HtPc71WBCVvDVxT6xN5WZYIPm
	 vOS7wTUpitRhrGHUHtcMlMLqHS485utycdSkvH3yYtR32qxMr3MOZBOYTvlv6qg8XdPfP
	 /Xw19Pv5oRCM6FUqS7Wa6cUxAq2QT7otwzVrtuSRPksvUhAsDgul+585PtKTzLrfWSkcP
	 QYp9+/+yjsqrsT9Wi2sCQlbz0fkdoFc4Oegc7mCkUfnt1C8kTySUMfNRtlH1QOpUpM6fU
	 Q577EeqAWXpYSRbldPPTC+lv97BW6Q6V19FZpMT8Q4SIXF9Wq7nSkAc9lCd4Y9cGtJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DED606A6A5
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 08:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1DED606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so1497472eec.0
        for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 00:51:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798275106; x=1798879906;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tpfbsFx5WuR/+BvYGciNET7/Rc02SLN6kZbdE60wpR0=;
        b=T3sjf/ip5LRmVJpYyz67AC3ZvEoLlohY5Hk5wItW5csrDB6olwiSTjPGaJlKjZiWD3
         odgAlDWzwhERgHko8vEpcxkuymgCMaMXD+hcM/0wyJEeLKX9d2g5S6inCRQZN/13nSfU
         XFKEeBvxtOod7a9F+ksgFT9RE2ibqIU7OvqyyUccL2axQ6VqfAdzKCGSjaXcBnJGRT3r
         GFK6aZQ72m5C1On0XA6+kbTX45ABMOhBnrQQ16FJHncUrDdb5+bPgeQE/pwJm8mGFLSc
         xckn9xqjQgBE6GAEv+5d4HRlh2eeOKHxucw1P1MK8Suzg+rNCv3BPmTUjR0KR2EcxZ4M
         M9DA==
X-Gm-Message-State: AB4q+uEeL9P4WVh3SA7xE1iFJL7Q80Up58JfzO8zLBcFkmD2XnRVXo3Q
	6ER+BltXN/glwl3YC7l7mKWkuOfziE2grsCe1NOJmOTJJfgCB9wPEfCq
X-Gm-Gg: AZFdTZcEqICOShct5DeCot4V5hyqM3UcJQ7iWHFoSBCUkOjOoxj1xS1/+/WFTL1HJIP
	37qIQ/4d8aoLQrIWCav1J260woqztdJKwuo9IMq4lt/p1SAUELqKJ/6U8TkyJQHTANZ9bKik80z
	tznhO3JjROR3WCJci/IFsAzL/1Zp+OKLU4uRDM/2OgEkhXVwNcYIynzat6MaGihRoqpmXwyEuIH
	hIKFdX8nznO0kYHBVRYGzcZXtvAtxZ+rrFxGPLeCOUTldfL79mgAL9s+sWD2+Gxo5gl6n+q9x6y
	BqNfSGaObPUSrgH9KjEiZ/P1BusLkTsa/CfBfkM1R2P8rqA2WC9BcE6sr/tTazo+BwhQd12Nv1T
	1f8DqEkz5hmNT00HVEGM4giggYeacIrIDLE2Tg4AQDn7L8ZD5MqDLcmqHQnKwOSSJ54j/8IHanM
	k/Ejil3LhsiaC7V92nyo1N2K65GfD9aLww6KaixCAQgxizDDmK1+a2bQ9BaEwuINkLWDUWVU9om
	+ZqvAV49QbOhXdI1SbHsqIdWlmp1yPV1OxsHbjd/IArrUdhNqUfaA9imY2yJVyuLNaVq6I3R82A
	qD2FVvbvpwt55ZRpEvRJRowCiOSxNx/9dH87zfEBua8A1QO38wY=
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr20332540eec.1.1798275105781;
        Sat, 26 Dec 2026 00:51:45 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm27653237eec.12.2026.12.26.00.51.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:51:45 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com, yi.zhang@huawei.com, harshadshirwadkar@gmail.com
Cc: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: fix fast-commit range tracking for hole punches
Date: Sat, 26 Dec 2026 16:51:40 +0800
Message-ID: <20261226085140.2926933-1-yifeichu24@gmail.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ext4_fc_track_range() records an inclusive logical-block range.  In
ext4_punch_hole(), end_lblk is the exclusive end of the full-block range
removed from the extent tree.  Passing that boundary directly to the
fast-commit tracker makes it track one block beyond the punched byte range.

For a punch from byte zero through s_maxbytes, end_lblk is
EXT_MAX_BLOCKS.  The tracker calculates the range length as
end - start + 1 using ext4_lblk_t, so this inclusive range wraps its
32-bit length to zero.  Fast-commit snapshotting treats a zero length as
an empty range and emits no DEL_RANGE record.  After a crash and replay,
the original inode can retain references to punched blocks that have
since been allocated to another file, causing cross-file block aliasing
and data corruption.

Track the logical block containing the final byte of the punch instead.
Using end - 1 converts the byte-exclusive endpoint to an inclusive block
endpoint and also covers a partially zeroed last block.  The exclusive
end_lblk used for extent removal remains unchanged, so this only corrects
fast-commit range bookkeeping.

Fixes: aa75f4d3daae ("ext4: main fast-commit commit path")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/ext4/inode.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3115d83610122f7ae8af61949708c..f2b7e2e15c95 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -5451,7 +5451,8 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 				      EXTENT_STATUS_HOLE, 0);
 		up_write(&EXT4_I(inode)->i_data_sem);
 	}
-	ext4_fc_track_range(handle, inode, start_lblk, end_lblk);
+	ext4_fc_track_range(handle, inode, start_lblk,
+			    (end - 1) >> inode->i_blkbits);
 
 	ret = ext4_mark_inode_dirty(handle, inode);
 	if (unlikely(ret))
-- 
2.43.0
