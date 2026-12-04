Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365045;
	b=EfX5CutySErowuOyi/noFg9kzi1LJVpPmZ1GZxyV9WJvSUKntnbsdUHAQk6pXhugKnEx
	 /fZsmFY5zXhKso3cRVG9nQ5Hu+7pXvs9pLrz5rDKPwvzBTU+eWVo7NZznwiYP4bETT70b
	 jGhNRxpXoq1VaD0TN6MH4DNwXxHDfySXL7fGN4uJnYMHCGAR4rKWpQOXWYSg3YCNJWbiH
	 jzBvCwpvyk6R3xVaD/RSCSBMm9N12ceVwZCY51oorWBSsFUWLPqQZHvX7ytM4XVxhbxBw
	 /lqmb6aCjeHeSbWJDThfgAniFIrX7Tr06Gy4QsasIhihrR+HzFC1LuUqm6FbjsxhpGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365045;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=X7A7LbGvzlL5J0zM3r/951MOnslawZ3ss7CrCSioix8=;
	b=va1b+S3D1eUtnOZLJIboRb94VENeBHFkZ6t9qJVcLbSTM4+TDCB4Y+zeawIUeEvZazPQ
	 Keuc4v7T0TMAWdQx7/g3W8+IEVJLuLYrHU3cK8lcoBD09FeM4p6M2g30x7ibCY69Hu0F/
	 xwhjD6kQanCCb74iW4bIkzm4jDKDdN0YlUPs/cff0+YyuiaqzDDpDgIVbakk4mENuPa3F
	 CYE7TujYoO0/Oc1SAi1dHCYPg4ZTwQztWU6h6hZVgWfGCOXMkhDEf6PI99UPW7iWnGhIX
	 BiqT6Y0F++95mieliku76A9JvcXB0XJ6WGDwzCJ5QlI8ne1+Fq6wzTlsNTnFKea3ZdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=eqQmzV5O;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B273606A322;
	Fri,  4 Dec 2026 06:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B273606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=eqQmzV5O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=eqQmzV5O5hk7wVeb2zyO8XRlOkha4owI15yvjOSc2AxwksXWDT5BMXu9lNht2hMGU7rSj+eKMrxgX
	 9xMcq1z3HS/DHXyJNJlQS/T5C58O+J4AQpqiIE5xBp/9jOe+cepE6SDqhHgOJtNsUFM4eSGhSFjABw
	 /VJ3kjzMse9IFUJM=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b125af26a8-6e26c;
	Fri, 04 Dec 2026 14:17:22 +0800 (CST)
X-RM-TRANSID:2ee66b125af26a8-6e26c
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [25.255.2.225] (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b125af071e-8c9a5;
	Fri, 04 Dec 2026 14:17:22 +0800 (CST)
X-RM-TRANSID:2ee16b125af071e-8c9a5
From: Jiahao Xu <xujiahao@cmss.chinamobile.com>
To: Jan Kara <jack@suse.cz>
Cc: "Theodore Ts'o" <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>, Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org,
	Guikun Yang <yangguikun19@qq.com>
Subject: Re: [PATCH] ext4: fix out-of-bounds read in ext4_inlinedir_to_tree()
Date: Fri, 04 Dec 2026 14:17:19 +0800
Message-ID: <20261204141719.18432-1-xujiahao@cmss.chinamobile.com>
In-Reply-To: <b5ourxvmuqp3yt27gnnsd7wxsneaw5nehbqmhp3gcfxnkdphdy@nzanp7r35gkq>
References: <20261112091303.723243-1-xujiahao@cmss.chinamobile.com>
 <b5ourxvmuqp3yt27gnnsd7wxsneaw5nehbqmhp3gcfxnkdphdy@nzanp7r35gkq>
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

Hi Jan,

Thanks for looking at this, and I agree with the direction: the check belongs
in __ext4_check_dir_entry() rather than in each reader, since dx_make_map()
and the others reach that state precisely because the check accepts a fake
entry where the on-disk format does not allow one.

Before reworking it, one thing worth flagging so we do not end up with two
overlapping fixes in flight: Ted's -v2 series already takes that route.

  [PATCH -v2 21/32] ext4: don't read dirent hashes from fake directory
  entries
  <20261119191719.1943298-22-tytso@mit.edu>

That patch promotes is_fake_dir_entry() to ext4_is_fake_dir_entry(), adds
ext4_dirent_has_hash(), rejects EXT4_FT_DIR_CSUM entries with a nonzero inode
or name_len in __ext4_check_dir_entry(), and skips the hash reads on fake
entries in dir.c, namei.c (dx_make_map(), htree_dirblock_to_tree(),
ext4_match(), ext4_search_dir()) and inline.c. That is a superset of what my
patch guards, so I will drop the inline.c hunk instead of adding a second
guard for the same read.

What it does not do is validate where a fake entry is allowed to appear, which
is the rest of your comment. I prototyped that on top of the current tree to
see what it would reject, and ran the ext4 KUnit suite against it:

 - checksum entry: EXT4_FT_DIR_CSUM has to be the 12-byte tail at the end of a
   full block, i.e. size == blocksize, offset == size - sizeof(struct
   ext4_dir_entry_tail), rec_len 12, and inode and name_len zero. That covers
   both the inline-space case and an entry carrying the tail type anywhere in
   the block.

 - "." has to be the first entry of the block.

 - ".." has to follow it, but this one needs to be conditional: the
   unconditional form fails test_namei_dx_map_pack_and_move(), because
   dx_move_dirents() does move ".." into a new block at a different offset.
   Gating it on the block actually starting with "." keeps the existing suite
   (562 tests) green.

With Ted's change the hash reads are skipped for fake entries, so the crafted
image from the report no longer crashes on its own; the position checks above
then reject such metadata instead of merely not touching it.

Do you want that as a separate follow-up on top of Ted's series, or would you
rather have it folded into his "don't read dirent hashes from fake directory
entries"? Until you tell me which shape you prefer I will not post another
version of my patch, so there is no duplicate traffic in the meantime.

Thanks,
Jiahao


