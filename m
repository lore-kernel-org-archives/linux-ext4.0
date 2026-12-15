Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325228;
	b=v13IyFcBBRIljcNeN0fK+9ET+eggJU2qAb7f5a9bYCXf1jB/Dn35kc092+oG/Xb9BFdG
	 InpBu+3UBkhvWNWbB/VTB3DjsDFG7+ede4+XiQFoFoIll24TkbISs5BguIKhXFNDQAJPU
	 nTxjFBU9RapMiKoJDofXxYko8AKLnDKt0Yk15iRQQoVDH3OtDBykB8eOVYDDhZkhS33sK
	 l7ADlf5Ng5NwsyPGf+U+b3S5bmtbK1f+C5qOcjgiBCgiaUW0UJ4UE3LggGTdaYoieooht
	 Cl5tv/GMoOxuRVfgpy4Sq7q1mZ1dk9IBL1W3VUf1ss5I6AfLfOj7J8CmHdjopl6w9cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325228;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9pyFS3IaYuassdyvUKMyrxRzb4yqndbuqWuGuS+8Lx0=;
	b=T1z4FneiRX0SEwHiOCdjOEHHbyA0H4aYj/YDGKSRuXKnOYTeOwpMybtZkKmXTwwgepIt
	 2dMj0jNJj9ZP5Bt7y91OK8BhfmFt6JXV/KsWEvamRhnp78r+h0G2t3t/UPNurDK4z5NqE
	 3/G9s1WgyCieWP6YsH6w/+Pp2hyrKrES7Z+IY9SdlDAPSsWFdFDdzJUHa+38910cJR1Sp
	 XB3LRJLludQC0lwcq0oAyMSjXeFsC1Zk8gapjws9RWBwxxy1CooceqD5EGv2bw2+dWVDa
	 VjuOZH89uQZ2EU4Q2uBxOYUl9ie4eP/+QO77NTRtyxv0Bd9m8JgFzJ/ZUPksNvdmfrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fv82Wwcg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D954606A322;
	Tue, 15 Dec 2026 09:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fv82Wwcg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F4641F00936;
	Tue, 15 Dec 2026 09:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325227;
	bh=9pyFS3IaYuassdyvUKMyrxRzb4yqndbuqWuGuS+8Lx0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fv82Wwcg3vT4DsXxmtMgWVH6p+0PFSNdj2wjUtfGd9OlipRuCWlZEtNJn76vVHmCH
	 P6R8PZYz4h1GMz3kTJnfRKXe2nZZDnQZ1jPsbQvyn4vi8ZdplLDrPKDgxB9dYGIcxi
	 sfcy4s6PeJkDDQmJn8EFhb8H5m+Q2StjyZJHatrW8Vxu+EidzIG4hr6D+ZXyRqjZY2
	 R7YawIXxygsBPIFl0o3lo8oZNV17rQ02+4sMBvKcDV0HUbBxVEo0A4BoUwNmIDu7Km
	 rCrvoM/l1vpczYuca4M3fifslR9PrdIX7/COxELJh8l80jGRD2nrEkAXVRdQmAxokM
	 W0E9+8PKURGkw==
Date: Tue, 15 Dec 2026 10:00:23 +0100
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH 0/9] fs: don't copy fiemap extents to userspace under
 filesystem locks
Message-ID: <20261215-klemmen-orangen-brauch-cdd869665860@brauner>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
 <20261215075746.GA26944@lst.de>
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
In-Reply-To: <20261215075746.GA26944@lst.de>

On Tue, Dec 15, 2026 at 08:57:46AM +0100, Christoph Hellwig wrote:
> What tree is this against?  Against both mainline and linux-next
> I get git-am failing due to fuzz on the ext4 patch, and then an
> outright misapply on the gfs2 one.

v7.4-rc1
