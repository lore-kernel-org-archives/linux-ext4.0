Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419746;
	b=eRw4cEvTkTG88seqbirFSOuT33UvcmLIB5DQ1yiEGrJUfpwrZM5vtx3ATAW8xXQNTx8d
	 5mjUT41fLUYIKRNfH1/E2wpXCo/3cf2WK9Lkasjddd8RkxgZq/ilZoAV05YSTiUHyMRjd
	 aCfpPkfRVdWF+2686YBfanh23Hq0wLVX+UiDu6ICsH+7aLB8xajPKydYmt+8vEnwlVxCM
	 PIXfaSEuFybD+1i9btnB8v6f+fNE/7RPIqGvXZI+dYvjY7WZ3gPVSZphAQjcq9ftqAoW4
	 EkNSPmi7t7pgRH5xhq9Hqkcyp+r538vzB2PYu2ukCIY1Ix4rf2WDWPlal8i8Ci8LyGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419746;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TGDARGE07r6DPeJB/cX4OwI0G079+AnemUFjsV+O/CM=;
	b=bRs3xb5/jWwYxSy0YdvT34+DpnOmzhtYNFZr3mRKOX7OEpdPHc907lSgoP2/8O7Ao74n
	 caUre5QkRMXH2i6Gnfpqn4FN/S3DSMl6StPPGohOFrfjHjnAR69IpiBVtKdFAV5hrIMJX
	 U2EogeceB3CuQ0KeOsNasT7FkT9o9g0lFG1URTqzUa37MKdSpgwcrrpbkWTWOWgAXGMFU
	 atsM7vc9raVr9c5BSYn/4/YVu0OTiKsjIkpWFGcYOlrCov41D29zpkjJIyIheMOW/33V1
	 YLxbbXFpTIMGwP+ygqHuy885syYRzhUw5PxXqtdx6bLZ0N89jzMvTkFEknEHaV2Wz4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=neX9L3tc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17109606A31D;
	Wed, 16 Dec 2026 11:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=neX9L3tc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EE711F01569;
	Wed, 16 Dec 2026 11:15:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419745;
	bh=TGDARGE07r6DPeJB/cX4OwI0G079+AnemUFjsV+O/CM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=neX9L3tcT1Tbm/WYi5GHUCqHQN/1og07o+O+Lec08B1I7Puy6cWBaEsa57xALLBfo
	 Gzz2In/Sg4zGQKwSvEvuNS86dh9V8iY8XvUw1bPq+BEBr09241Qd2tiss8PH3JvXzT
	 G5DwcHqS9Ra5Mk3thpjxIKqkVuVgdbnCuTzNAAtj4K55xT5g8QVgXubwTfLOhO7A4I
	 Za0FUbWN6Z59eHyYG1EIpDy7qaE2qM/ZollJPPfVbcww8XC8dZ7rb5XOmipK4ne8Bg
	 QzjtOJDIxD/+gPTpzON7Cy1GbHry5jsl/g78mbhgYoYczj1mTpAn4RtuEMuOA6BdQi
	 MEr61ZoEb0+aA==
Date: Wed, 16 Dec 2026 12:15:41 +0100
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH 0/9] fs: don't copy fiemap extents to userspace under
 filesystem locks
Message-ID: <20261216-annehmbar-demonstrieren-umher-a9c8682dd44a@brauner>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
 <20261215075746.GA26944@lst.de>
 <20261215-klemmen-orangen-brauch-cdd869665860@brauner>
 <20261216061453.GC19999@lst.de>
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
In-Reply-To: <20261216061453.GC19999@lst.de>

On Wed, Dec 16, 2026 at 07:14:53AM +0100, Christoph Hellwig wrote:
> On Tue, Dec 15, 2026 at 10:00:23AM +0100, Christian Brauner wrote:
> > On Tue, Dec 15, 2026 at 08:57:46AM +0100, Christoph Hellwig wrote:
> > > What tree is this against?  Against both mainline and linux-next
> > > I get git-am failing due to fuzz on the ext4 patch, and then an
> > > outright misapply on the gfs2 one.
> > 
> > v7.4-rc1
> 
> Isn't that a bit of an odd choice?  It's weeks old and has lots
> of known bugs, and in this case would create merge conflicts?

I didn't consider it all that relevant because this clearly won't go
in for v7.5 anymore.
