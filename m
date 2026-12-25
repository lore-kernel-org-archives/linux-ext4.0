Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.189.189.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234329;
	b=CNX/HCkGTH6vfZWwfJY0P+tERl8td8dVPysvhTkkrUCSPnVD9/4tHmhwj1S/5QgIZ2Wy
	 LmVOfFdZC6oKys0/EmfX+nVRcF851Jl3eI886Wa/gJZGgPHr0c1egpfrrnjR7z4f++dNC
	 3/vT8n35XKNjNjfxPfkQrj6JrsCPHH0WltunBktD1D+/tN0ldMMACFR7Fev5wYiCQGAVL
	 nH7X9avnk01ZeGaSClMgObLQLGnDVQ5ZTLdK5byKvZ2yeCVUSqaCrVnQSrxBLK/fhJyWb
	 DYln3uOcH6fipDa8T8zuBSApYV8B2LzYJU6wTntGkSKeEbPg41YDN3DPm2jB/Z5m1sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234329;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tHjIQmEQ/RQIAWQ3BTQK1no/TOe00F6JYNFqTbita2Q=;
	b=TAzeLoioYGhRaq8vAa9FiXTI89pRPx+qoRra4oQ7W+kWmwkUrnnjNH6zhj9OQnVrVyPw
	 ZOc5fe4Q6HXKYPltc7F17kYDWJnKpeoznPWeFSm8RHkexWJ8gK1gyDndxWC6/40X0dFLg
	 5g66Jz0FmevmffWZMDcw5PozfUWs20Itk3ICfjJNkyTcxL0e380MpFMJLCJivYhEztch1
	 wr2CdMD5sZa4Fr3uNT8kF22DerVKk4MsuBwV46O+wWKwt2D8DMEQxdne3khbYEep8VZdV
	 9i5AmfjLkFPjPkj5ns2of57YVJzlMXEwLcKk4U32KlsHUpW1cYImbIJXoxFHTU4+FkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ten.jp;
	spf=pass smtp.mailfrom=ten.jp;
	dkim=pass header.d=ten.jp header.i=@ten.jp header.a=rsa-sha256 header.s=hina header.b="jSmTnzT/";
	arc=none smtp.remote-ip=103.189.189.57
Received: from b.same.jp (b.same.jp [103.189.189.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68759606A327;
	Fri, 25 Dec 2026 21:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68759606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ten.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ten.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ten.jp header.i=@ten.jp header.a=rsa-sha256 header.s=hina header.b=jSmTnzT/
Received: from b.same.jp (localhost [127.0.0.1])
	by b.same.jp (HAKO) with ESMTP id 3BD3E1626F0;
	Sat, 26 Dec 2026 06:32:01 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ten.jp; h=cc:cc
	:content-transfer-encoding:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=hina;
	 bh=tHjIQmEQ/RQIAWQ3BTQK1no/TOe00F6JYNFqTbita2Q=; b=jSmTnzT/SSMc
	Pu6VH0BBXW2Pwfuh4MA1iSr5iZgqvrjCyJnulF2bfw3H+uxhPJAT7PCFX2NRIZ5F
	Wty4NEw5e73bV3+cP6shDXC0bXpbwvtxRAnRpEmb8ObblxL9XEl1Hs9WnbxtxhD/
	dZPTEbhcRKNPwrqyE0O6idzHyKbc1bNIDtc5dW7mylUphRDPbMNUmI+6QepzJH1D
	rzE3/FZgt8T4AGV6fyt2jofefO1EhmcZhcN7yJ/nxYoVAn2ClVANT7QCN431H4OK
	WfnYVLeng32ivE+d78ywhU/8XOwNFaW6TuY/luIrP2DKhXoilAPDkpeFDKpIeceH
	1c+jZsfs5g==
From: haru@ten.jp
To: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Cc: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Zhang Yi <yi.zhang@huaweicloud.com>,
	"Jose Fernandez (Anthropic)" <jose.fernandez@linux.dev>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v3 00/14] ext4: fix endio zeroout corruption by tracking to-be-converted unwritten IOs
Date: Sat, 26 Dec 2026 06:31:50 +0900
Message-ID: <20261225213152.13218-1-haru@ten.jp>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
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

On Sun, Dec 20, 2026 at 01:50:12PM +0530, Ojaswin Mujoo wrote:
>   Patch 1: disable zeroout, this can be backported by distros as a quick fix

Hi Ojaswin,

Thanks for working on this.  We build our own 7.3 packages and still hit
the bug on 7.3.11.

First the backport.  7.3 is a longterm kernel now, projected EOL October
2028 [1].  On 18 November you were thinking of patch 1 plus Zhang Yi's
POC fixes for 7.3.y.  Is that still the plan?  If so, could patch 1 get
a stable tag in v4?

If it goes that way, please also include the free count change from
his second POC [2].  It's not in v3, and patch 1 alone wasn't enough for
us.  We do get ENOSPC instead of a silent loss, but we also get it
when blocks that were just freed would have been enough.  And if the
file is opened again after the error was reported once, fsync() returns
0.  dpkg does it that way: sync_file_range(), result ignored, then
open() and fsync().  When we wrote files like that on 7.3.10, some were
lost and only sync_file_range() ever returned an error.  With the count
change on top, and Jose's exception for EXT4_MB_USE_RESERVED, every
write went through.

Now the other two data-loss paths.  Line numbers are fs/ext4/ in v7.4,
and they match a79543c10b20.

1) EDQUOT ends up in the same fallback (extents.c:3512), regardless of
free space.  A sync direct write converts its extent in the writer's
context, so a hard quota limit applies (workers and root are exempt).
If the split needs a tree block and the file owner is at the limit,
dquot_alloc_block() refuses it (mballoc.c:6284), and the rest of the
extent gets zeroed and marked written.  A concurrent direct write still
returns success, but the data read back is zeros.

From reading v3, the refused write now fails if there is another
conversion pending in the extent, and its range stays marked (patch 8:
"we just don't clear it at all on dio errors").  After that, any later
write to the rest of the extent that needs a block fails too, even with
nothing in flight.  You called these leftover marks a known trade-off on
21 December.  That's fair if it takes an I/O error to get them, but at a
quota limit they are not rare.

2) Once a conversion has failed and fsync() has reported so, rewriting
the same cached page doesn't help.  The buffer_head path, still the
default, cleared the unwritten bit before the I/O (inode.c:2460) and
nothing sets it again.  The buffer is still mapped, so the new write
doesn't ask for a mapping (inode.c:1386), writeback thinks the block
doesn't need one (inode.c:2315), and it is never converted.  fsync()
returns 0, and after the page leaves the cache the data reads as zeros.
Today a failed split already reaches this state if the extent ends past
i_size, since it isn't zeroed then (extents.c:3885).  With patch 1 it
always does.

Would you prefer these fixed in v4, or in separate patches?

We saw both in QEMU (x86-64, no KVM, 4 KiB blocks) with our 7.3.10
packages; fs/ext4, fs/iomap and fs/quota match upstream.  For 1) we
silently lost 38 of 156 blocks in one run and 98 in the next,
with 98% of the filesystem free.  For 2) it was the page in all 12 files
we tried.  We only read mainline and v3, we didn't run them.

I don't have a reproducer or a patch to send. We experimented with
always splitting before the I/O, for direct writes too, and that fixed both,
but then writeback can fail with EDQUOT.

I used Claude for the analysis and the testing.

Thanks,
Haru

[1] https://www.kernel.org/category/releases.html
[2] https://lore.kernel.org/r/9be1cb3e-4417-4609-bc0d-67dcfa24aa10@huaweicloud.com

