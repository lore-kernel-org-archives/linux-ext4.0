Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617391;
	b=LD2hipN83xt/S1ztgedj27vPvenB+G3A1W7cgAyMyu/VfQvmJJrCNL1r++7+GBTQIE7T
	 mGEfk3zFagR+gLup7Vwc/EBMTHM874bq7OKONdlnZCNMQChPuVVvxLpxCmghK/X2gc/Yt
	 PBC8slJmrxayJlFcptJWZtZm1qGZEpkkcwrYYO8mjn7DEXMn6F0G8j6uUC8ckeUqdl7re
	 BxUXblBvs12LIIjKWhxzpWfO+IqpVOHSLYNAzMZtVA4ZhXHiDppwNq/ypmKYCAqPKec4P
	 JVyxtlOs5c5XjILHl91t2lJsWM8AGRBSCr/dBznQqyUagYZmBAeI+jjI4uhMfVwLd9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EIBd56GIJ4WG6eWnWOJvxri1Llb0YY3c6w+U3pTGsM0=;
	b=BvulgurlQorgGc4j2DRGB1gQBn2EndRZARURebv/Xc9C9FEiBk3Y1G8TdIKBNO045U4W
	 F8wRxTT/XINSea0LFUznNryVVHWxlfRIPN9IVg3tz5Ic7VZ6q7uHhqLUujFrc/+JwNjcG
	 /a63T6fFFVCbrgf3BoBf84eNJnBCDtxDucBYNGjQH904C/CZ45iXS0p21yvgclBXakL9d
	 hEjlot5ctaNXM36cZ227uCt+NFWHixEEDxoUAPWtQAc7PR5XacBml9F0iDkL0oOnud7/R
	 1XvTpQhCAaKF4tFIQ6U99Poet9RU6N9HAfk0OLQZt+fPFPteQo6+eoHO0DlxJ1F/x0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaH+LQqk;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9473606A32D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 18:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9473606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaH+LQqk
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-951589aea94so26006985a.3
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617390; x=1798222190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EIBd56GIJ4WG6eWnWOJvxri1Llb0YY3c6w+U3pTGsM0=;
        b=OaH+LQqkPqMPrC2UQaQ9n8V8968oKbmTqW1CT3BmmTfn/nQqitLe4utS62v4az+/Dw
         FVkWu6bxwHP2wKV6/vJCfV447d6pgA8WHIHlqN1XlHLwTqETuixy5Pjihai3ASlOhyWo
         lzrA4USu5KPHjc1FxorF/M6eCtKbphPL+lWP9VuELbeimFEU1tZK4j3qE0SFZTgMWrq4
         R4CMRyOqoLUsfvUOb07tJ9gaadUHDAGBKB5WdL3jlcKW/4F3ilrru1Nwo6q1j/ktv3dy
         mNXv5BgKrWdr3yT/47BgmtDKfLPFZjwcy4xWAYxpezCMzB37dIYFmjY2NPrc9LvOqOIo
         Z9bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617390; x=1798222190;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EIBd56GIJ4WG6eWnWOJvxri1Llb0YY3c6w+U3pTGsM0=;
        b=m0QDvgpV8tg5AEjbk3i30SQ7dKJCntAowcTBYziA+JSkPr0UEmIwiJTr91kZ5JCThi
         6xU40ceHqY8PQ95yU9dO85a+oYJ8cIqZKxBFuWQDeofhSJqRkw9XqtN5kryp0jrIsqnn
         5gENFa5t+z6a42p9ml8YHxiD+Tt7szpoiCEyLwG0M9KElrY8q+Y03HA8hqYBcAnOWJJ6
         p17fscdUQurnr3UYLyJ181HKIQ0UCyT8lJgZPwQSKYS/PYEDhEXOVuAQLodSMspcJ7dp
         M7lx5DxnZJcSgEhNOz1AlEmDr1nt6Fc91frmnToK3KxwB/xTEPi+vKQ9a7ul03SLiw5l
         KXIw==
X-Forwarded-Encrypted: i=1; AL+hErHpfr4lZWXdDbRg9CgTnMQVfCQT9sYXorCST83gmD/ey5GZgQDdOGZeWTBLBBmUhOm5+k/ELgnB4otv@vger.kernel.org
X-Gm-Message-State: AB4q+uF3JrnzWb0dHjA2nciSTcBU8f/Ip6xKJOZV04YYAd/e/3SXy8pS
	BWcGmU50AoxviwhK7XWANAzALHrtq8E7FK39rfqucsIVg8iOE1pNQUeh
X-Gm-Gg: AZFdTZe70Etp9vQi9t3mhhKUBFS5wTkmwuxwpv4uQh0dc3QaDzIuqzlHLQYCGGgcmAU
	v+rGPSA3nkxCKjRNr24yq9RSj1Kv7KZps8ghXh0ZCMaYqVMmyx3c+MAG/aPDGdwgVofYmYhLbWY
	i/fPGeU+pSsmtltB2XGn3rEL1U1f80UlkdGl8bV0O0in8BCqumrd8FqplsCi9tKxJ+yJOXgadbu
	bN0/7u6uNOYGH+zGK5WNIcqGxx6+dEZdWn0v58xRYSusS5hlJZfLIQF3amcPVtzVudyioZsL5D6
	QQDt5Wuv5YXTT6xRSsj82cKGzKE82aXka4kddM4ChpWhYBkUIab6xFp3qLFZGO6BWCUwmN44Wkx
	vssouXGKxQoPo/M5+YiaR2oA08Ayfm6IcyCxOEwvP2VRC/5RDA/yvqPSJtl9uWR7sTNuI+J0qgm
	wZNZreZFnraa0m1Cl1cye7sPhFP8jig0maUGSOOMoJku4s3qH0T/TRlqtovTrthPj3CYZ+GEL7t
	NJnFOLXCQhPx/9OvuuMOIZoTb3qpZAb3UvkhFYiSlrsqyDI3HdskHQ5QefRqxfXW8rT0OTYnNWa
	Gi9N3gzPAn3Koobw5cuQvkQftDJnF1dWQglQLLEPkvZqPcEyhPnXMID2l1HGF5PwIY7B+7A+ZCA
	CfEJ5d0MSuejcqA4ebDh4E5X4kCw=
X-Received: by 2002:a05:620a:4142:b0:949:72f0:cc12 with SMTP id af79cd13be357-9504eb60e0amr580403285a.64.1797617389654;
        Fri, 18 Dec 2026 10:09:49 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e0e13d19bsm588059485a.38.2026.12.18.10.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:49 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/6] fs: fix 32-bit truncation of directory page offsets and count
Date: Fri, 18 Dec 2026 21:09:40 +0300
Message-ID: <20261218180946.77-1-ndokutovich@gmail.com>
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

dir_pages() casts inode->i_size + PAGE_SIZE - 1 to unsigned long before
shifting, so on 32-bit kernels a directory larger than 4 GiB -
PAGE_SIZE reports a wrong page count.  UFS2 and nilfs2 support 64-bit
directory sizes and s_maxbytes above 4 GiB; ext2 directories can reach
the top of the 32-bit range, and qnx6 stores 64-bit directory sizes on
disk.  Directory loops then terminate early or compute wrong page-local
state.

The helper patches fix the 32-bit page-index-to-byte arithmetic in
ufs_last_byte(), ufs_readdir(), nilfs_last_byte(), nilfs_check_folio(),
ext2_last_byte(), ext2_readdir() and qnx6 last_entry()/qnx6_readdir()
before dir_pages() starts returning the real page count.  Ext2 cannot
persist directories at or above 4 GiB because its on-disk i_size is
32-bit, so one patch also rejects directory growth that would overflow
that field; this also fixes the pre-existing 64-bit wrap.  The ext2
helper patch aligns its page-offset arithmetic with the other
filesystems before the growth limit is enforced.  The final patch fixes
dir_pages() itself.  Keep the six patches together for stable backports
so that the final patch never exposes those shifts.

At the 32-bit MAX_LFS_FILESIZE limit, the rounded page count still fits
in unsigned long.  The series applies cleanly on the stated base and
passes checkpatch --strict.  The modified files were built as i386
objects, and dir_pages() was runtime-tested around the 32-bit boundary on
an i386 kernel.  The old expression is correct at 0xfffff000 and starts
returning wrong values at 0xfffff001 (just below 4 GiB): it returns 0 at
the tested sizes 0xfffff400 through 0x100000000 where the fixed helper
returns 1048576, returns 1 instead of 1048577 at 0x100000fff, and at
MAX_LFS_FILESIZE returns 1048575 instead of 4294967295.  No runtime
filesystem tests were run; the filesystem impact described above follows
from code inspection.

Nikolai Dokutovich (6):
  ufs: fix 32-bit truncation of directory page offsets
  nilfs2: fix 32-bit truncation of directory page offset
  ext2: fix 32-bit directory page offset arithmetic
  ext2: reject directory growth beyond 32-bit size limit
  qnx6: fix 32-bit directory page offset arithmetic
  fs: fix 32-bit truncation of directory page count

 fs/ext2/dir.c           | 12 +++++++++---
 fs/nilfs2/dir.c         | 10 +++++-----
 fs/qnx6/dir.c           |  9 ++++++---
 fs/ufs/dir.c            |  4 ++--
 include/linux/pagemap.h |  4 ++--
 5 files changed, 24 insertions(+), 15 deletions(-)


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
--
2.43.0

