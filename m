Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590742;
	b=IpIcE9IJoUdqLBgTAdFD+TtiqFdu1ohgbRyqiXld7GwpVM9/v9dqO5pr3lA5mOpnIow2
	 E7OFkMetnAo4Jrf6LxQdw9dvgiKxO0+LOjqlz6B2+GBOI98k8JIa+2OvFDIEH5sc7rNlV
	 84pXTdIATWjm+MaEHVIwODOtqZSJC0iOJgFg2esKrcHuyVVvoSl/8+/HMWcZ5zSLCYEpP
	 bEmogHTRL8J5To9kLIDiLfUDH6AA1MmeR9pNv/xNhEWt+Uz5/Y4a5i5ZX0lVRlS8GQOUK
	 igRl1S1lN7BZKqsCH/zMJIeqhOWaZxbYFJ5IxjG7KUEA0SvTpKxhsE5atftrLLNIbuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590742;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dezSLf/1BCQxN1hm9Lt98RKuHIWjqC2T07hAOpA9nc0=;
	b=PFvsPVULLQfqRDYc0MHUzDDSy2dOtM2CsT7kxvQGUpjIxaUneTXgC06j7WbjbTeNblwO
	 aHpcTpYmFHyAFDVPlpDGTXLl6Lu9r9UQgqX5NrEfJnQh02Iv39bDjJdraAPS28jixMcGu
	 oVBL7hHrIOYxpNSvIPQhVipita4uAqihxU6laUS1UbvPZMEiN84XzjRKEE66csNkOYElI
	 qnISwBY6hqIpdOBojDS3uLlzVBnyYEGl4T8xblc2ukOhW/DTVCvf7ieVpmb15V2FrXi30
	 MCAvMvAW0zs92uAbC+l7xgodp4YVq7eDz6qq4Kd8u44DFk+567R5fYSaDpCtMpeVNIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPwJRa6c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B7C606A32D;
	Fri, 18 Dec 2026 10:45:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPwJRa6c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CF9A1F000D9;
	Fri, 18 Dec 2026 10:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590741;
	bh=dezSLf/1BCQxN1hm9Lt98RKuHIWjqC2T07hAOpA9nc0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YPwJRa6cexjFTQf6AOHXtkgReIw46C+FSMPozl53jGGpxq/X7YEQcf9RiTRfWtgfd
	 xC86cMh0BUrCmlQJNIEyy2hlCBJLuZHv4BWEBclMXo034VUkr6FSc2jTcYjJF8bgcL
	 lKtzf9kZTMME1mBu8xsilUXUHjPjdRoB/cM3Sys78xBjVV9+w5ESU+odUr0N0nUlol
	 EZTrWm67oB268qMnNyBc8DnR+vyERPVUIQTr8iuDjTzqHBys7IYjDEkCZDkG7j+sOe
	 BKLfjwffNGtD4lDuOWuR7xqDFNeOthQ3vgeecUlWl25bLDlT8VKLTjUV4Wdgq5fvXS
	 D8c+fOUY45GTg==
Date: Fri, 18 Dec 2026 11:45:37 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christoph Hellwig <hch@lst.de>, Eric Biggers <ebiggers@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, Al Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Theodore Ts'o <tytso@mit.edu>, linux-ext4@vger.kernel.org, fsverity@lists.linux.dev
Subject: Re: [PATCH 1/3] fsverity: add support for offloading bios onto
 fsverity_read_workqueue
Message-ID: <ayUM0LbsbHYRnmSk@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261214144609.436320-1-hch@lst.de>
 <20261214144609.436320-2-hch@lst.de>
 <sashiko-outbox-268801@kernel.org>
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
In-Reply-To: <sashiko-outbox-268801@kernel.org>

On 2026-12-14 15:02:51, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] fsverity: missing CPU hotplug callbacks in
>   fsverity_init_workqueue()
> - [High] fsverity: self-deadlock on stacked fs-verity via single per-CPU
>   work
> - [Medium] fsverity: per-CPU concurrency collapse in
>   fsverity_bio_complete_work_fn()
> - [Medium] fsverity: missing !CONFIG_FS_VERITY stub for
>   fsverity_bio_complete_in_task()

this would be needed

> - [Medium] fsverity: fsverity_bio_complete_work_fn() lacks
>   cond_resched() in drain loop

This should probably also better to have? these data BIOs could wait
for metadata for some time

> - [Low] fsverity: duplicated bio task-completion batching from
>   block/bio.c

-- 
- Andrey
