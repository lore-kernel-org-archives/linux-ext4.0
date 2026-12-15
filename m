Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339831;
	b=2QYt1qImSWhF1mBPAYXSa+aykNOKFkbV+CuoReMHhW3mBDaN6uFx/VCEBbT0qsTH2yKJ
	 cXy7E8D3/uaPhcakEldy6Qh/NCCRlvqUt4a/xVSI01vD2iLgSELbx5nhERItdbK3f9JrK
	 roFxKqm9XZkEVqJoY2IiZcmNsUJvmdTFLqud9sbGTNe0YNoSKVWO9uzbOxJCwhJnCSJGk
	 3PcGWsNCaefYuHWOHL2nbymjkcZNWn8i3IjQ7SMGcrE2r8muVFXPAEm81m2QMMDDWcsjX
	 icGk0Twi2UT/TTxvCUuWwKelJ7CaakMe9aBjj90y3we6h6YJV4mNJpxn43d9bUBwKCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=hnkG4BYRn+BPwOe3wobK/CWJzdbITG90EyRbX1E02a0=;
	b=q8uZKdwcNiWkIK60wb4C/F+yK5XDrpa2tK+LjEFhtYvkmAqdCPDDoHUcLoOHeRa5S1/3
	 soSDFRBgSHo/sJweRd4SuXUXPHM5vNGgsbPoPEOWJZRar7vIHQ8EcymSPleVYKxbIdCG6
	 sRp/sYMZoYaK5xWv3M/rXDrYWAkyrJygc8njxPww7MZ0RTTN0aaM27PRPgYANK5RVHOW8
	 pybPIB2oxTV7Gv9Gj9hrgiz2EmgozsMYrHf57hkJ7DtfUbxrJ3/8Pgj3HlOuw1u/ew1n8
	 IMt0I+V8RaMOUE1jENRzhr5B+/oh3WlUqVi39hVwV3aviLayXN9G5UU7rmPOdDj3mSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUMwn6JD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98878606A31D;
	Tue, 15 Dec 2026 13:03:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUMwn6JD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E43201F01564;
	Tue, 15 Dec 2026 13:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797339831;
	bh=hnkG4BYRn+BPwOe3wobK/CWJzdbITG90EyRbX1E02a0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UUMwn6JDyJITBofVSZvHQDsc7QscGJ/nB7R7129cc5r0DwHkT6d4P4OmbS6dd1+N+
	 tdSM2ui+h+MZF5hX9sUIT1o2BOkjI4Ysh+4OIxHyGgpZmLxMyEiE1eJM2BmPGukcs6
	 iYxZpDRHI0LBpShGdFDLF8C8sh3c/QHE3E4nyXVy2zl7TngcnZzjJMVvawynmJQZMl
	 mXHhdaMO29AXLTzdpFhuiMCz0dNbqQkoUueHZ+ORqWjMsx6SkkMhD3103YmtU2t2p6
	 btCPwtJP7Y/8RbZjzhl9Q5YYyWuelXeO/KU7SQW+Ll2PnUX81gVhK1LYvJkRlTEaGJ
	 +o0uisFUb08wA==
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	gfs2@lists.linux.dev,
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH 5/9] fs: copy fiemap extents to userspace after ->fiemap() returned
Date: Tue, 15 Dec 2026 14:03:42 +0100
Message-ID: <20261215-losging-dielenboden-blumen-d3471c9c0552@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215080337.GC26944@lst.de>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org> <20261214-work-fiemap-kbuf-v1-5-f7b64765130b@kernel.org> <20261215080337.GC26944@lst.de>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1668; i=brauner@kernel.org; h=from:subject:message-id; bh=Ezi4rNdVrKze0R/Mud3RKkIhlhH64tKRj2DrI9BNXJQ=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrITqwhfSpGDz7uXVuSzzFdqx/Sw3G1hFG6Ot1a Sn1WznncM+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayE6sAAKCRCOsFbVPuyx LTXvEACjUsctE3Y9F1Btft/1Jzq9LHe2sSPVMBh9uKXrB/WQsLM6Lf2gxe4dxPb+6QHR+OZKlhH qxvdXxfP5npd37bojDkB4Nqr3RHq/A3d8BtQWGM0rf6EIy1opHyJ0bD2HwXXZTW9LePUSp1IZk4 8QOPYceSoessh4vASHGQFQn1xh3WKzbLsMpD2oyZlfeCJU01y8ydF25s0DY0ciBb6GGLP+QLAmR OnPSZH5dEfaBQxgZpITLFzo+xBWgzS+gwuwPsMtRrtrrOiMF4PEEvudtRe3FB0APK1Ycxz1alQt Lvmmavs/fzrNWOJa9MFoM/DS+v0/dg3HcHHai7c3u5iYtrrSiH4gXa0PDHVCvJYzvd5AbYu9LwO DfJhbfbr1ykiqlHdDX4jAKRln9Zj9cB0J7CkmMx0RDwWBqKa7ZoVsq1yA1oa+vTEKtEWwkpi2ZR cWaN6ypQok+ymU4+i2ceinrgMOt0FTXo7cQ2d6hQWUgbCl7XANNpqaVpcs5sf/1osOEQALtOu00 ADNvIbEkqfawDwRHRaPCl10nDAsduitwVWDjCeHDHiAh20mVNQsx4DmyU/w91yEKp7urgn9igpa yRvfRMuQSlz0ne7sokE5YkdZEDTbUs0UYfdXSApunytZqjiE6QlL5eVjBdKFUMvk/Hhx9ofimqF iMnUbv4rYR
 X6KoA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 09:03:37AM +0100, Christoph Hellwig wrote:
> That is a fairly low limit.  And at the same time a really large
> allocation.  File systems generally have a count of extents per inode
> that could help with sizing - it would not be correct for range queries,
> but for the common all file query it is very useful.
>
> For that we'd need to keep the user copy logic inside the method, which
> seems relatively easily doable.

I don't think that works:

* xfs has a per-inode extent count but ext4, btrfs, f2fs, gfs2, ocfs2
  and nilfs2 don't. So most filesystems have nothing to size the buffer
  with.
* Whoever can write to the file controls the count. Punch every other
  block and you've got millions of extents. So we need a cap anyway and
  with a cap we need to continue behind the last extent anyway.
* Keeping the copy in ->fiemap() means every filesystem has to drop its
  locks before copying on its own again. For iomap the filesystem takes
  its lock around iomap_fiemap() so iomap_fiemap() can't do it for them.
  That's how we ended up with three different workarounds in btrfs,
  ocfs2 and gfs2.

The page isn't large either. btrfs has allocated one for every fiemap
call since 978b63f7464a ("btrfs: fix race when detecting delalloc
ranges during fiemap"). And 73 extents per pass isn't slow. Mapping
100000 extents is 6% faster on ext4 and 12% faster on xfs than mainline
because it's one copy_to_user() per page instead of one per extent. The
exception is btrfs on files shared with a snapshot because it sets up
its backref cache again for every call. I'll let btrfs keep that across
calls in v2.
