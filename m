Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504131;
	b=siTh8HhpojLHNjgh+OtqpsBmDxM7tSFxKM9t4f4II/XCbNQtzcdSlf+vptqdMLAgSHtW
	 +1G7fkAM7wf6gWqPHdqPqrDfkMcMKVzEYSRpZdWaS6iwzt3GBmCGails/IB0V1N8Uo6Zk
	 +P3cpIMQL5Qebmq9ixNb+tcjwieE0lF5w4Yw+lIIgR07DoKO/T9zwXMtQ11w93g1YRNsy
	 XOB3Raxe6y3YiaAn39i41u7QFTzu79z9ZORs//HoxgZIZ/o5EOUpcHIv5hGmdPuWj38By
	 1enO8vGK4w7J6Pirq3UJ9C/hWt1aV4WZXKqz1tKCpPf+gu/L+sdbsumKkHsnEXH3meA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504131;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ItMYYd4g00nFUKUA8UOnbwtDMdAZX2eg1ZYd7ohHtzM=;
	b=ZtqisElq4VVz9GRPfPY4EHTtsj4wFkyALu73/UVBUg0/Bq1s3SGYtjvk2r+M0ahEvk6F
	 E2rc4W/IxQw6mNPmw0Yxlq67xs8FU+rhrQgznYth/hXjh+1QFFNGFZ0ItxneLzKC+BlW/
	 0SXICCl99vVb4ld8OvnMuUCaSzX3fv3cjAHGmeplGN627PTDbTgdHic3L2gGyAxac8Zx4
	 mAUmTK27KoiZ+f+Jb1F+3YkwwdONVK9vaR/kXTLIkDg9rQTQVzyxCb3RH2PbVujJgwvHG
	 lWNNpfvItCqj9nThHZPjiXvtigyKMRKJ0OcMsaN1e3HGGZQIfU8EG67TfK5zen/7AlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpgxgKss;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA89606A31F;
	Tue, 29 Dec 2026 00:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpgxgKss
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A8D81F000D9;
	Tue, 29 Dec 2026 00:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798504131;
	bh=ItMYYd4g00nFUKUA8UOnbwtDMdAZX2eg1ZYd7ohHtzM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OpgxgKssL2s1xBX5SItDB3SQEJXFftM8oF+eYHJMNredOrsm599L1rpQzl3iXL5qH
	 ickk8BFegNAX65eZ+c/qq8/LYx1ncavSWrfJsbpJzxDNmjZwVMHPeJzOPPyju8uc8l
	 a5fpTDT4c9l8WF0pTHCAlgJwYmC4Kx1sFY2843SBWKXu4S668e5SLBnllBEPQqApUb
	 xmG2iNUi0z2DVLK4HewcQZB9OICU7vmkKQKRlVyLFKEb7+jGVDBEk+cMAxfzMNlaqn
	 pQSxw9tmNFSadHLw04xVGYFABe0ZdO6UGK6oGCljG0jakaIcWcN3sXvuY4VMH3wU67
	 8lGEW5WOIGewQ==
Date: Mon, 28 Dec 2026 16:28:49 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: tytso@mit.edu, adilger.kernel@dilger.ca, libaokun@linux.alibaba.com,
	jack@suse.cz, ojaswin@linux.ibm.com, ritesh.list@gmail.com,
	yi.zhang@huawei.com, linux-ext4@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ext4: reject encryption of indexed casefolded directories
Message-ID: <20261229002849.GO2550@sol>
References: <20261228140618.3605718-1-shawnq1@163.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228140618.3605718-1-shawnq1@163.com>

Hi Shawn,

On Mon, Dec 28, 2026 at 02:06:18PM +0000, Shawn Shao wrote:
> An indexed casefolded directory can be created before encryption is
> enabled. Its htree may use a hash other than SIPHASH, while encrypted
> casefolded directory entries require SIPHASH. Later lookups or
> insertions then reject the existing htree as corrupt.
> 
> Reject installing an encryption context on an indexed casefolded
> directory before converting inline data or storing the context.
> Unindexed casefolded directories can still be encrypted before indexing.
> 
> Fixes: 471fbbea7ff7 ("ext4: handle casefolding with encryption")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> 
> ---
> Tested: The supplied QEMU evidence reports that the baseline later failed
>         directory creation with EUCLEAN after encryption was enabled on an
>         indexed casefolded directory. In the patched run, setting the
>         encryption policy was rejected with EINVAL before the inconsistent
>         state was created. The log identifies Linux 7.4.0-rc7+ but does not
>         record the source commit.
> 
> fs/ext4/crypto.c |    5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/fs/ext4/crypto.c b/fs/ext4/crypto.c
> index 002ba8837d33..000000000000 100644
> --- a/fs/ext4/crypto.c
> +++ b/fs/ext4/crypto.c
> @@ -168,6 +168,11 @@ static int ext4_set_context(struct inode *inode, const void *ctx, size_t len,
>  	if (inode->i_sb->s_blocksize > PAGE_SIZE)
>  		return -EOPNOTSUPP;
>  
> +	/* An indexed casefolded directory cannot be encrypted safely. */
> +	if (IS_CASEFOLDED(inode) &&
> +	    ext4_test_inode_flag(inode, EXT4_INODE_INDEX))
> +		return -EINVAL;
> +
>  	res = ext4_convert_inline_data(inode);
>  	if (res)
>  		return res;

I suppose that rejecting makes sense here for simplicity, since hitting
this requires filling a directory past one block and then emptying it.
Please mention in the commit message that this is preferred over
updating the empty htree in place.

However, the same bug exists in ext4_ioctl_setflags() when toggling
EXT4_CASEFOLD_FL on an empty encrypted indexed directory:

* Setting EXT4_CASEFOLD_FL makes ext4_hash_in_dirent() true while
  root->info.hash_version is still non-SIPHASH.
* Clearing EXT4_CASEFOLD_FL makes ext4_hash_in_dirent() false while
  root->info.hash_version is still DX_HASH_SIPHASH.

Both hit the same dx_probe() mismatch and should be rejected too.

Other notes:

* In the commit message, explain how an empty directory can end up with
  the INDEX flag.
* In the commit message, "uses a hash other than SIPHASH" rather than
  "may use a hash other than SIPHASH".
* The code comment should explain that encrypted casefolded directories
  require DX_HASH_SIPHASH, while an already-indexed unencrypted
  directory uses a different hash.
* The documentation for FS_IOC_SET_ENCRYPTION_POLICY in
  Documentation/filesystems/fscrypt.rst should be updated to mention
  this additional meaning of EINVAL.

- Eric
