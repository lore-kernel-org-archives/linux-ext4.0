Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266178;
	b=FUCsRljGHLV9wzZrxD5cMzb74vT6TkGo/nV/dPV0m5j2Y9Bzwq1dDnpHi4YeLJ6qh2D7
	 G9tWlUvff/Fpl/u5TRV2ECG0B+OTJI5uHbMssazgf4ZMOW4+RtdS6u5RQkMY3NbRBaPNS
	 fu5A1L1KSjCCorveCQaQ3BFqXkpJw8vPKX9VRobnlZw/qscZ057k+q4hmA2DEuDs3lhM8
	 lPmuwlfYX1qq0vARGs40Zy4dlDHv2vbWii8fjy7Vmy0VEZi3cVgaq7NB49Zm2f1hT/6XD
	 hKgIhPz3Rs6j2Pa0ZJGLrdBRRtX1kNi0fFuL7pumuJvgapgxEQ5VKuCr8uQyd5DM2BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266178;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MrgBI/8tNswGn8B3iBMnCXLM8gHVD8XUxFdUcpGPEqk=;
	b=Qo9BhvrDbWsoM4mEOwWKvUsEAORhcVEhzZx+PsdnZNQKHWR5oyYBeogg965p/asMvTKT
	 7UeFptlqPbi3Uhrw8ILHvL/HTHNi6Tc1cX8Pci8vPXRkyuNJUsRZJirQxPq5G7LHpc8Zt
	 n3465T5Pft5KgIQtjuz2LOn4aNALsa8spEG2u4wszlUi6rE+bMY18MUiMeIeYXT4JVrVo
	 vgUNOc0nNDluz2r1ewL9GuGVuvfBWL4w50xRLmnF4fAzexTKsTacpYXu/PlofdUc/yyGQ
	 UhU4ew4L4/BJc0TnTMowPOo7nJ8XBc23m+HwoDMd61SX+x5YtDdMquz+EvfItMi1HTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LY53Ilo2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B721C606A327;
	Mon, 14 Dec 2026 16:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LY53Ilo2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D6221F01564;
	Mon, 14 Dec 2026 16:36:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266178;
	bh=MrgBI/8tNswGn8B3iBMnCXLM8gHVD8XUxFdUcpGPEqk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LY53Ilo26tbW1fKPUZ3Qhaoc5zTbYXtikBQUHYBdCcj+jVdiqkCgnVcV9gU1uLhjF
	 MCRUQ1ZtSUKDZCFZpbg0R+0PJUc22V2bU7NgNXleVZdAXF883dsvfJgDr/PgbWEwoQ
	 JaIFjQ0dIhA1lY0bQS5wDr7LeVnnawOb5oHh8xs4rrNwuIhaJGqz/qayKnmo8z30HH
	 Dq2ybzKLwpj5ZMt7HVD+mWxj4lE7183q81XdFlRea/v6pQFN6MQk7H2w4kZh8ixjUz
	 kghY9MLCV44HYx7/NXtUa+/IOsVuzEpSxb8Xdco8LcaNX60fzswJGM1DxY3QdB6fpO
	 tY7R15x4JOPLw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 17:35:42 +0100
Subject: [PATCH 1/9] btrfs: don't report ranges in front of the fiemap
 range
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-work-fiemap-kbuf-v1-1-f7b64765130b@kernel.org>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
To: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
 linux-fsdevel@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
 ocfs2-devel@lists.linux.dev, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2800; i=brauner@kernel.org;
 h=from:subject:message-id; bh=ylrUdbgG2QCJMUyxgeNW+Erzhe4BJwZmVONnJt4PRd8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIBrswv1q40d509RG2OrNFKMN1fcFwc57Ne9+M
 WE2uw+mp3uJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayAa7AAKCRCOsFbVPuyx
 LbHND/wMqZo33HKvVoAgqj7tbzfMUtOl3yQIVN2SK1bBy92tuJGjttv2j0S7YeB9pqD/5Usw7pj
 l6agnSaewMQ2Wa2CEwV993d4hGJgT0RX/2INqgldFUYb09N/K1M//+bLy+Lo4Hpjm7x/HMXNIJA
 q432OxypVfkidRoRh8gxecUsfQyJNvk7w33xWipwajVs/BBGy9mXyAOwlYyoqMBWAQKD+NcO25a
 U1MyTAdFhtVnjN+xRj9OQemBBDag8PYxGrJrSmlmwXBDxPv1FkfeJ6Lv4nd20xsBwdlC9DXw+Fw
 lCwFoIHE76OEhEZEpXzdkB6a2oGo9yRpwgwRIMTiTNn/1QRbVQWVE2g/QmfuY/RJuy/uQee9dE5
 N3MaB5h5kTasmTyH8FH0tPNucClKMUR0EL81emLXN5HsfYViD6g2kD5kd+yDupYISuWepzTvsJD
 yX9F3YGVDKqe10l9xWPWbPteOU1Fsa4Y7qr6ocAwsbbN7pf+tZ0hWsSb+vHKQBfC05jntq35038
 f/0kBOGoOOSfuco8U+YdNxN5+mn7cIYaBrUbgM/y9Z1jXxRLPWbrNmoathimqDm16I0znhEFVdj
 i1KAIVN0oDqD8Cn0v8UAE/48HXm21vtBtwhIryd97ewVZBsJx/g9NrrwwQVVHMHaakMLUEC3N6+
 qD2TFEhOzrAUhSQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

If the fiemap range starts in the middle of a prealloc extent or of a
hole we process the file extent item from its start. So we report the
delalloc ranges in it and the sections of the prealloc extent between
them even if they end before the range we were asked for.

A caller that continues behind the last extent it got, like filefrag
does, gets the same extents again and never gets past that file extent
item. And we do the same to ourselves when we restart the search after
the fiemap cache has been flushed. For a file with a prealloc extent
that has 100 delalloc ranges in it we report the same extents over and
over again until the caller's array is full. And a request that only
counts the extents spins until writeback got rid of the delalloc ranges.

Start at the beginning of the range instead like we already do for
implicit holes. Note that this means a prealloc extent is reported from
the start of the range now if the range starts in the middle of it.

Fixes: ac3c0d36a2a2 ("btrfs: make fiemap more efficient and accurate reporting extent sharedness")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/btrfs/fiemap.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/fiemap.c b/fs/btrfs/fiemap.c
index 7a2a97180099..fdd3611d659a 100644
--- a/fs/btrfs/fiemap.c
+++ b/fs/btrfs/fiemap.c
@@ -687,6 +687,7 @@ static int extent_fiemap(struct btrfs_inode *inode,
 		u64 extent_end;
 		u64 extent_len;
 		u64 extent_offset = 0;
+		u64 hole_start;
 		u64 extent_gen;
 		u64 disk_bytenr = 0;
 		u64 flags = 0;
@@ -731,6 +732,11 @@ static int extent_fiemap(struct btrfs_inode *inode,
 			}
 		}
 
+		/*
+		 * The first extent may start before our range. Don't report
+		 * the delalloc and prealloc sections in front of our range.
+		 */
+		hole_start = max(key.offset, prev_extent_end);
 		extent_len = extent_end - key.offset;
 		ei = btrfs_item_ptr(leaf, path->slots[0],
 				    struct btrfs_file_extent_item);
@@ -756,15 +762,16 @@ static int extent_fiemap(struct btrfs_inode *inode,
 			ret = fiemap_process_hole(inode, fieinfo, &cache,
 						  &delalloc_cached_state,
 						  backref_ctx,
-						  disk_bytenr, extent_offset,
-						  extent_gen, key.offset,
+						  disk_bytenr,
+						  extent_offset + hole_start - key.offset,
+						  extent_gen, hole_start,
 						  extent_end - 1);
 		} else if (disk_bytenr == 0) {
 			/* We have an explicit hole. */
 			ret = fiemap_process_hole(inode, fieinfo, &cache,
 						  &delalloc_cached_state,
 						  backref_ctx, 0, 0, 0,
-						  key.offset, extent_end - 1);
+						  hole_start, extent_end - 1);
 		} else {
 			/* We have a regular extent. */
 			if (fieinfo->fi_extents_max) {

-- 
2.53.0

