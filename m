Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502433;
	b=37XG1CQE5/n+q4ZVEvnmGqYplwzXXN/Ei7WVGDHQoVDAfDt/SesSEFhJvTnqq2rkK9hq
	 hNzILwp/NTKdQp5a5I2O9TAyEZ1cq1cNWgA0oBuBlulAlIkCY0/BwPTxyMjfu4nBBRHmv
	 imEAp9VRRuvEZD0EpXp+eu3NX9EpMf9lUj4FikZaPjQrg6NvM7CziaA2LLcb2LijQ0hmN
	 kwei/fNS5Io8xwkwxU3iGXOzwQZPeFF/byKv2NRUNbp8a+fTpvJI25kpAYZ1kAW/VUnqK
	 wBx8ew9hK2w79xMDi0QoD9JXvm+nIfScuaqoG/4ThE/74uF0Aywvv8owgZiAfxAZRbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502433;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QBQ388l+Jo/gNFzo3PsLqNjfbMU+gNlBEEDZbDT30FY=;
	b=25Xy2H0hXz0BHgs5xZarHHt6SYNV76rSgbosu+BT4UX453XmskcCMlxrwzq2Ii5mC0N/
	 0rFHlWBn4P926uaqSgLHOHjwNUn3I0gY+POM/LNcmI4bOLL607hUsGSDNvj3nQcJFL4gB
	 pTKnpTIaT53MC8WWyjiSlrzSO7v2T3567d2hETYwXxbRVkeCSZ8Af5SwQKNPS6mVMN+uC
	 k+MPDBHjHSR3mjmCy3nkCI2oGpa9xsUe3ijptc9ZehG/OTaUsUC+vsPGHt0h8qLxWGOZT
	 bTghkBol4gCenONcg3S8cfoYUCgLWZbJPbb7Tl4dpDa+EWps+1rWgcMUxfrhCjwHTCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xghg1M0P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5E1606A32E;
	Thu, 17 Dec 2026 10:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xghg1M0P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06C1C1F01564;
	Thu, 17 Dec 2026 10:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502433;
	bh=QBQ388l+Jo/gNFzo3PsLqNjfbMU+gNlBEEDZbDT30FY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Xghg1M0PJ5LBS1IXImdVeOGU0R+32pznNsz4tAkB1oF0EK+BOSsjJwEnwE0rSr2E2
	 1eTUrQD2hu4Sef3a4eLfdU6/2gNZjikyaZMj1V6QpdZC9lzhaxncRMkYXGJZ/l9+Xk
	 tK2MWhard8QlZNiAzaj4/GrReMaBUtfVGyYYEBlpWgyo3qIJd4sG5ZlDsHhZ57DE8V
	 y4qf0BMiIFaJc77wBzgzALbEYDxq6BzSHkUHYYXdPbw7cCon3X2OjFXhiNs+F8eHWn
	 0wlcSYZck4sG27C6EHxqvEn9NQ1GdzIcGRAViN88kPiuDYCRNqFUdTPCcF6ZXp9C8x
	 Ojw5oEPxPLJvQ==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 17 Dec 2026 11:12:46 +0100
Subject: [PATCH v2 12/12] ocfs2: don't drop ip_alloc_sem in ocfs2_fiemap()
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
Message-Id: <20261217-work-fiemap-kbuf-v2-12-2ee947d01c84@kernel.org>
References: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
In-Reply-To: <20261217-work-fiemap-kbuf-v2-0-2ee947d01c84@kernel.org>
To: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, 
 linux-fsdevel@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
 ocfs2-devel@lists.linux.dev, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1813; i=brauner@kernel.org;
 h=from:subject:message-id; bh=O0olU73bPQjq2G/L3Gux5sIetCUcYz8o2Pc/drVAqjs=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrI7W6vzxtrGJS6WccvrA5KYdQxMo7paJBfa1Pa
 qMqDrKJjTeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayO1ugAKCRCOsFbVPuyx
 LathEADRt9az5yeMqdUhDFO0TftKxMAu3CeoM6vHtMs+4Pv2CXhijFg37//IfXU6X/Sqxshse6f
 Q2rgH61eMPvFhstOs5bavJnVu9Fk10LNGVilS4tzUbUgSib+BVYardWcjqfzm3iaV267EOmGt4d
 e2Hbdo94KjuP4reh23PbQoonuQkPW/Lr0XOiSRn6bep7CpSfoD02ySNekQM6HRAtNqbIFBimo6f
 kuJtYElaVkAG65zlkZlA1tIPj1VzivcJoAFGeQHoISJPElp3jZ/gLUihVK/fHwpmsWJdHtwZSj0
 42K1tFfQ3sFwT/Dv5OAgY2LfL/ciUDexJ+cnVvqy81UzUAOjKb5HsrDNR/QLgFduddhadZS30Mh
 DkSlDA5WewIk7t6CQ1tefJHvYxmFic7CJYnY77r6wzwOx+rLPAhKxLrbRIJ4/ir27iTKZ/kJa42
 paGyjp4+9tU9YTRFnYgoooJz+pfYonI/CmZzFxssPeBpou5sWynHjHH4/o09f+Sw4bgaxuwxz9m
 aVjZXVmNXNxgTr7qPW+np+gftThMmejlKMLqQovF3vdVlD9K8s8NKcN9fYLb6Gj2ESxP4KfEruS
 /OHyc5HY6zIVnzTtRBw2lDA+WEDe9bdM8NKXUaW7lYittwYGyDdVjyd5HDvDXx8KQgVzbrG0gzH
 wrCQU92tpm+i3ZA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Commit 04100f775c2e ("ocfs2: fix recursive semaphore deadlock in fiemap
call") dropped ip_alloc_sem around fiemap_fill_next_extent() because a
page fault on the extent array could end up calling ocfs2_page_mkwrite()
which takes ip_alloc_sem as well.

Now that the extents are copied to userspace after ->fiemap() returned
there can't be a page fault under ip_alloc_sem anymore. So hold it
across the whole walk again.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ocfs2/extent_map.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/fs/ocfs2/extent_map.c b/fs/ocfs2/extent_map.c
index eb5dcd17d437..8054663daff8 100644
--- a/fs/ocfs2/extent_map.c
+++ b/fs/ocfs2/extent_map.c
@@ -735,11 +735,8 @@ static int ocfs2_fiemap_inline(struct inode *inode, struct buffer_head *di_bh,
 			phys += offsetof(struct ocfs2_dinode,
 					 id2.i_data.id_data);
 
-		/* Release the ip_alloc_sem to prevent deadlock on page fault */
-		up_read(&OCFS2_I(inode)->ip_alloc_sem);
 		ret = fiemap_fill_next_extent(fieinfo, 0, phys, id_count,
 					      flags);
-		down_read(&OCFS2_I(inode)->ip_alloc_sem);
 		if (ret < 0)
 			return ret;
 	}
@@ -808,11 +805,8 @@ int ocfs2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
 		len_bytes = (u64)le16_to_cpu(rec.e_leaf_clusters) << osb->s_clustersize_bits;
 		phys_bytes = le64_to_cpu(rec.e_blkno) << osb->sb->s_blocksize_bits;
 		virt_bytes = (u64)le32_to_cpu(rec.e_cpos) << osb->s_clustersize_bits;
-		/* Release the ip_alloc_sem to prevent deadlock on page fault */
-		up_read(&OCFS2_I(inode)->ip_alloc_sem);
 		ret = fiemap_fill_next_extent(fieinfo, virt_bytes, phys_bytes,
 					      len_bytes, fe_flags);
-		down_read(&OCFS2_I(inode)->ip_alloc_sem);
 		if (ret)
 			break;
 

-- 
2.53.0

