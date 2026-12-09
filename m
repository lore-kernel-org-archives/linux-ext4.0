Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799895;
	b=EIUgh0RxZLn0ziYGYRFL5pMqe5q4q+7OpWenQg3x+CxVWfvfdBzsVa6Dmu+2G7AzRtgE
	 4nWWYM3RVybOpWCgRMckj7+lChQ8DiZmZFN4UjjsDsYjbvdzw4/ZbCJKzxk1iQmM06qaF
	 dLcSbKl/MHKuIFuhiNyn7/Ko0xdjdCJUhmW2SMhNs+8LNDxLHHLm5VXNJ4to9Q1wLpp37
	 RuhzAThaoVcRC5M/xXFoz0n7QdNclridZU3aaD3X4kMNdW4s0/5iQvH/szz4YpYWXAM4X
	 18pu+2moTl0qwYbCF/HZP0z3C6VigcX3JKzloVTYFS0AexjuHHP1ijsHTIduCZqP4tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799895;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=BUOydpmHvQXkK781rZ+AbLqwdtXCFPEsyS81KNBMe24=;
	b=GLrcsetR3qCVZuI6kmqhT7xfyVnKiBDASx1ryl/wwxHcBe3SkqsKGn3Tjm+OsyfTS146
	 RF1KcIGbdR5vjAruonvRkDctITa5maF78vmeDFQiPJtRqgJMyy11uUK45AZ6LL7GNBAlS
	 eWQcuKxlkqAXqStjcaJVugKkvLYQKp6+/2BldA1THZTpjlePR3HHNkN7NOkVswMYFZYp/
	 Xn+eJ/BV013/abCJINEqlgyOESvSD7Mx36u4+m4+AzmBOQXftBvDQMMqjq4guHY1ZL2jv
	 tsVyddeHKklatgAX6+5iw2pm5ng2G5cZkBB6rFQFDbnyL5rkfFEXk7Zcy+tWX+OHmAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jg4jINZA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F66606A32D;
	Wed,  9 Dec 2026 07:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jg4jINZA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 108CD1F00936;
	Wed,  9 Dec 2026 07:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799895;
	bh=BUOydpmHvQXkK781rZ+AbLqwdtXCFPEsyS81KNBMe24=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Jg4jINZAjdcU5U1HkEVjIQPdbU3C6Nz2CG6ulcqam5KVTMUpUzLoL8mD+WtqsLdhh
	 Y0exGeSZBjfYtfC5Gwp3giagOF2gb1P9th7qzoKSfs/SfmMb55H6Ao8ctaQ0qS7YLr
	 9WY0bgCFfaQNL8WgsxbXjykTZipkqOJJUJKmPIrvrd2F7GMXNkNx2yjPzaMTAiQnUF
	 fZaN0Y9HNcVMme30YMEY56UM4pUjPGoPbP0Hp8TiZC3yiJd8dBWEZWxZqNWJBVKthc
	 HbXsaY76M1VkV2IbcsF/7oFfP02lL5MyiKx9jIbthRijbJQ1512pk6IV8y4yr2Fcc5
	 8T2The4Ya4DyQ==
Date: Tue, 8 Dec 2026 23:04:53 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: sariorkunemin@gmail.com
Cc: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>, fsverity@lists.linux.dev,
	linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ext4: don't enable verity on inodes using the buffered
 iomap path
Message-ID: <20261209070453.GI2380@sol>
References: <20261209-ext4-verity-iomap-v1-1-63635f0b4fbd@gmail.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209-ext4-verity-iomap-v1-1-63635f0b4fbd@gmail.com>

On Wed, Dec 09, 2026 at 12:16:09AM +0300, Orkun Emin Sarı via B4 Relay wrote:
> From: Orkun Emin Sarı <sariorkunemin@gmail.com>
> 
> ext4_enable_buffered_iomap() skips inodes on file systems with the
> verity feature, but the feature can be set later with
> EXT4_IOC_SET_TUNE_SB_PARAM. Inodes already set up keep ext4_iomap_aops.
> FS_IOC_ENABLE_VERITY on such an inode then writes the Merkle tree with
> pagecache_write(), which calls ->write_begin. ext4_iomap_aops has none,
> so the kernel calls a NULL pointer.
> 
> Reject these inodes in ext4_begin_enable_verity().
> 
> Found with AI-assisted code review (Claude Code).
> 
> Fixes: bdcbb0f19e92 ("ext4: partially enable iomap for the buffered I/O path of regular files")
> Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
> ---
> Regression in v7.4-rc1 only. Needs the buffered_iomap mount option and
> CAP_SYS_ADMIN to set the verity feature at runtime. No reproducer was
> run; build-tested with LLVM=1 W=1 and FS_VERITY=y.
> ---
>  fs/ext4/verity.c | 4 ++++
>  1 file changed, 4 insertions(+)

Looks okay for now, I guess.

Acked-by: Eric Biggers <ebiggers@kernel.org>

- Eric
