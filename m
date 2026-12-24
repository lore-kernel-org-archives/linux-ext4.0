Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798135342;
	b=brZtSQ2vWAFJvcICh3vrLs/iiB9R+p7s7Fdfnc/t6MLLBTgY7qkQOoUAYtLKIU3I9UHe
	 HFf3jAitdOCitHv24PVRfKu5abMpWjrPOm/p6cW672lauugPsqe7m2xuXp+5h7VIDJ2WB
	 tbGzS5aOYYNUUCUbHEGE4LgZZnHQjvZGGssNrTvaTskCyfBVjErEJy3uwI6JEYv53pqDj
	 FLIGCDsN2BonMSTTVY2jJXXX1ssUgRw4jqGazTt+J7NJhAXkZAITdOdVjVyM8Gfw9otwK
	 L4hF5gzffdYqoddPYhwhPGRqRke52K0kcH3M2SLz6crXd3GsScnBhJmDvjpRBg+vSdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135342;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=F8AETpA9I95ilf0AdnfCemOUEO3d5hHF7HhljkDzDNs=;
	b=MiiHcCmlQWeQ/S5flZ51NBw4Q1vaNPtId2RjC8U0+jpdp8HBQNpfT6gn5qH3zyc3VCfM
	 GHkX5LM5pNfRpE9U6Frva7C1KBW2Jh0Hle8A3gDJ0Dyzaph7wFcEH6SENS1T7pIYK5/A1
	 62F/X7zZLy6W8QrL550qLsk8o8auZtLfpWPSJPrtBnc6mypFOuz8zBicj4Uc/MvC3mh1T
	 D3HkLuMfELSZfif7sIAQF1Oe0trW7jxHHd554gkaGXE+EUXWrBROMKs/sMg7ZGnVBymgt
	 ad7Z7nan777kqbIbOBR/kwZAKm3pyITK7htcGMMYkV2gb2KlcBkiHTIc2xVPksf+TUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qYV6GmU0;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B04606A31A;
	Thu, 24 Dec 2026 18:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qYV6GmU0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=F8
	AETpA9I95ilf0AdnfCemOUEO3d5hHF7HhljkDzDNs=; b=qYV6GmU0r/3IgR+twg
	Xb2CxJsvl9ftMOrYRAtsthC04dwyU7ZafKoE3duQ3OyFCONMFy/efli0GYZQtPIH
	xNFO6vW77/Vl6m90JpIt78x2gbiMpP8iMWLshPomx/95kNwKJZ9g6G19Digz+di/
	20eMW3u1YMiAwKQcDpwtxtBNA=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3l4AKXi1rXV9KRQ--.57152S2;
	Fri, 25 Dec 2026 02:01:47 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Tao Ma <boyu.mt@taobao.com>,
	linux-ext4@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ext4: fix inline data creation race
Date: Fri, 25 Dec 2026 02:01:09 +0800
Message-ID: <20261224180146.3171463-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:_____wD3l4AKXi1rXV9KRQ--.57152S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWrWkAw4fWF48KFW8Kry8Krg_yoW5Ar1Upa
	9Ykwn0kw4qqa4vgFZ7K34jvryjvan3G3y5Wa4DK34DAF1UuF1IgF15Ka45ZF17KrWkZa1Y
	qFWjvrWrWa98GrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07bnhL8UUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8gu-xmstXgtQ5QAA3m

When ext4 creates inline data, it clears the extent flag before
setting EXT4_INODE_INLINE_DATA.  A concurrent read can observe the
inode as an indirect block mapped inode during this window and
interpret ei->i_data as block pointers.  The in-memory i_data array
still contains the extent header initialized when the inode was
allocated, even though the on-disk inode block area is cleared here.

Such a read can access unrelated filesystem blocks and cache the bogus
mapping in the extent status tree.  A subsequent write while
converting the inode out of inline data can then use that cached
mapping and overwrite the unrelated block.  Invalid block numbers can
also trigger filesystem shutdown.

Take i_data_sem for write while changing the in-memory mapping state
and clear ei->i_data along with the on-disk block area.  Set the
inline data flag before clearing the extent flag so readers that do
not take i_data_sem will not mistake the transitional state for an
indirect block mapping.  This follows the locking and state transition
ordering used when destroying inline data.

Fixes: 67cf5b09a46f ("ext4: add the basic function for inline data support")
Cc: stable@vger.kernel.org
Signed-off-by: Forest Huang <foresthhys@163.com>

---

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24.
- Kernel: Linux 7.4.0-rc7, x86-64, KASAN-enabled VM build.
- Compiler: GCC 14.2.0, Ubuntu LLD 19.1.1.

Testing:
- Unmodified kernel: The race PoC made an unprivileged pread() return
  the planted marker from physical block 62218 at round 766.
- Patched kernel: The race run printed progress through round 9900 and
  did not observe the physical-block marker.

Reproducer and logs:
https://gist.github.com/ForestHYS/dc39d733530d8da9d3ee66ab0b7b5bcc

 fs/ext4/inline.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

The patch was prepared with assistance from AI.

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index acdc65ce4796..cea3fec5be17 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -327,16 +327,19 @@ static int ext4_create_inline_data(handle_t *handle,
 		goto out;
 	}
 
+	down_write(&EXT4_I(inode)->i_data_sem);
 	memset((void *)ext4_raw_inode(&is.iloc)->i_block,
 		0, EXT4_MIN_INLINE_DATA_SIZE);
+	memset(EXT4_I(inode)->i_data, 0, EXT4_MIN_INLINE_DATA_SIZE);
 
 	EXT4_I(inode)->i_inline_off = (u16)((void *)is.s.here -
 				      (void *)ext4_raw_inode(&is.iloc));
 	EXT4_I(inode)->i_inline_size = len + EXT4_MIN_INLINE_DATA_SIZE;
-	ext4_clear_inode_flag(inode, EXT4_INODE_EXTENTS);
 	ext4_set_inode_flag(inode, EXT4_INODE_INLINE_DATA);
+	ext4_clear_inode_flag(inode, EXT4_INODE_EXTENTS);
 	get_bh(is.iloc.bh);
 	error = ext4_mark_iloc_dirty(handle, inode, &is.iloc);
+	up_write(&EXT4_I(inode)->i_data_sem);
 
 out:
 	brelse(is.iloc.bh);
-- 
2.45.2

