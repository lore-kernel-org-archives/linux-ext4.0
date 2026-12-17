Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508008;
	b=5RAznk4uzwExUQWrjBJpvGa6f5ce1E0899AATyGAvqEfWCiDD1w71YIr/2H5oDSxB9yG
	 uD5jzWmcZrqp5qjW//A0j8MM9Xq9aJPHeNRmvw7Qmg9djMpJF2KBolakOc/LOGRbHgln8
	 0RBKbjr7h0NEjV0lO4hUQnsLSASA0Iimi9GLtRpVmgAtKGP8Az1/rJbvLTuoAcJ6LRS+4
	 r0ie+TApiLfHuJjiRXzNkVVUhaU/qxVk+rsQkFMQ4og+rfaIKOVtb/ln/QU3evM7W6auu
	 lFoQEjLi8IlaupwcketRcvVp7+ohyCpEf9V3tlkK0mtuF8slfwwXEo4G4b3G82VEQkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508008;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=cHJ8BVmF0tH0dWc8UhU7xr3wjjrqj9G/Kj1IGZOoRV0=;
	b=ZHuGl9vHKTfLDPvMBwR345hs+pehlpJJ625P6C/Hj7BGHPIAmtxbtcb7ds71gSlpCsMO
	 v77r3Q5YjRxvi7JZVlD9L363Crtkxj7ny2YA74NjRlZp2VXJq8QnhueWZnFUy+1Rp6Skb
	 /RfVHEpi3gmh+iM5tVhkaQzpnUfoFMu5njQ40HJGdTr1D64M5yfflpBN4nhGTDwugotOG
	 ycxzb0cUgCsode4gCVVzFppSDHRqaz3/QraTb/OklBaT2Wc/nlrA4VJ51Wuk8jeq1IRii
	 /THHGSK4qsyzyg8T4ZL6P+LMzIPSXuvNlXiJO6M8VcIQGfC0WFiO0rA9z4oh/n1mKfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XS5m0dtU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C042E606A31D;
	Thu, 17 Dec 2026 11:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XS5m0dtU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53AEB1F00936;
	Thu, 17 Dec 2026 11:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508008;
	bh=cHJ8BVmF0tH0dWc8UhU7xr3wjjrqj9G/Kj1IGZOoRV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XS5m0dtUBlZakdXVu4wPWKJbhMQBFEIEkkZR9uxwnhq9WHXkgpi7ZhYohjTCLXmj6
	 9OfQ6XshhpjE5coJsBWIBP64RQPKnv7Yrsdo3QxQOfLnPkP/akrrnGzb/KrDqHFB34
	 x7eAO0068wrH+ceVGhbPIE+WjjKig8oDEcAJDh/DVmfFdg1j2F+U4gJE0lpkcsi9cx
	 YbIpgtK2vxDXx/A9XU+W5hYgrKNDqfM3brphhIKnQIaazBUcrqBUtuqvRRXJqjWEx7
	 Bp1om6wAFb5kI3jrmg78MFte3MTUCjTnbfAQFRKXoVg7SPrLGOnl3bUdLR+yBKTkLD
	 p+rQRxtFefuyg==
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>,
	"Jan Kara" <jack@suse.cz>,
	"Christoph Hellwig" <hch@lst.de>,
	"Chris Mason" <mason@kernel.org>,
	"Josef Bacik" <josef@toxicpanda.com>,
	linux-ext4@vger.kernel.org,
	"Alexander Viro" <viro@zeniv.linux.org.uk>,
	gfs2@lists.linux.dev,
	ocfs2-devel@lists.linux.dev,
	dsterba@suse.cz,
	tytso@mit.edu,
	"Mark Fasheh" <mark@fasheh.com>,
	"Joel Becker" <jlbec@evilplan.org>,
	"Joseph Qi" <joseph.qi@linux.alibaba.com>
Subject: Re: [PATCH v2 03/12] f2fs: fix fiemap starting inside a compressed cluster
Date: Thu, 17 Dec 2026 12:46:37 +0100
Message-ID: <20261217-zellen-reihum-ruhen-d789c8d1ae74@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-275057@kernel.org>
References: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org> <20261217-work-fiemap-kbuf-v2-3-2ee947d01c84@kernel.org> <sashiko-outbox-275057@kernel.org>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1057; i=brauner@kernel.org; h=from:subject:message-id; bh=cHJ8BVmF0tH0dWc8UhU7xr3wjjrqj9G/Kj1IGZOoRV0=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrI8ufFHj6j2vSimk7sYirmg6UUXm5sQ+oGNAc9 kk3cLfTTyiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayPLnwAKCRCOsFbVPuyx LRvIEACz0TiuahgxM+96YPFk2iwJytq1e+t3rwt5wGTxOAc5FRyZg6kxFlQxp9CMhbjPo8p9JFi gFQvBNJaPyLtvQYknsL+zxsmnO/hI9SOJVKnxCHRdE62ChcF4bvfuq+Om6hpVf7xm29RMbU77tv YiTfi10PFQuGCJe2BYPS9QG0Eqoa3xwUHexD//vi8xKXM7+uUFZz4lBleUgnd1sazsM65nXrVNw E49FlKjzhrh0n8kXjIuKqMrlXf4T+LTNtVgXX3ZO1Dtqkr3ySuyChWR3fMInq7rzecwP0cruUFc iWIeGdRgrD+ooa+hz7Fl4vhg6E1VKQEB8ngtG5x1wJRAKm66nNzDcmEi4sG3d6Lxm1p0s66OZ5F fhcEAYZdcyPmSq7QzfaHP3Y/4gKo+jqRzQSqqzonms4WWzkZLcPIba5VN2NVP6ZFnUg0TF8SFm9 3Krs3pObi+Vk29jDr/YlDrdKNlpL7Bi/Z4vlyzOcEwHH1VaaGnHCkI7qQs6yEnneZA7MTXtn6h9 cxpgDGmEOJAPlMkAOZDPh4qi2tdKLhPEQz2mfD/EEpQxfOxdQeg9xfT2Xph78S9fa2UjW7ciyVW TGLsS/iIKKFdZ5ZxH18lRxZ71U8H+Im9FaUE1i6g+LN2OmDhq/+SN6F3ok+Z6xrCoNG3HOGoYVo /AK7t4FS9X
 JtARA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 10:28:03AM +0000, sashiko-bot@kernel.org wrote:
> > Fix this by starting at the first block of the cluster and skipping the
> > extents of that cluster that end before the range. So a request that
> > starts inside a compressed cluster gets the extents of the whole
> > cluster.
>
> [Severity: Low]
> Does the second sentence accurately describe fragmented compressed
> clusters?

Extents of the cluster that end before the requested range aren't
reported. That's intended.

> [Severity: Medium]
> Can f2fs_is_compressed_cluster() defeat this fix on read-only compressed
> images with READ_EXTENT_CACHE enabled?

That's pre-existing.

> [Severity: Medium]
> Can concurrent writeback race between f2fs_is_compressed_cluster() and
> f2fs_map_blocks()?

Sure, but writeback can just as well change the cluster between two
f2fs_map_blocks() calls further down. f2fs_fiemap() holds the inode lock
shared and that never excluded writeback. The worst you get from losing
that race is what mainline returns today.
