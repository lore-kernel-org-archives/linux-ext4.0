Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044963;
	b=FgkJcCwPvRHJGYMJrTCr4rpSHjmt+JSOzFyI7m2HeNSbf2a5Ho0KoqPhF/4V+Kv9DBC9
	 OjGPu138k/9tY7HuxkrL+Hy4xIXKuowOXZExp7EcrBDcWQsz1/koJv9MnYCCzU7HKC9XW
	 3545B5m7dETNp5/0cgKFNBaIfRPlw/61IWMFMQw3lB6UvlWtEHOZ75z9vyxYYDqp8Mycw
	 Yo2Yw48gAeyNuMxXGER0rY03b5I1gbflhkhuzt23xW02DRk/yLOF0rOVGrY+LNBqmTIXA
	 e7qdn7iQNsb4UleeCY4h2bzxvmug0UtMmkiOyaTcT8fO2GvBKbKEtOoOLXGWUZOfjWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044963;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=asMUtailRPaALx5ZCGVvJyo7+UlOokKeW0UtY4c+yNc=;
	b=Z7ox97uiDCKl8idw5nnLW4JZ5OM5nOOe++GPbhfLok+1qA6C8IDDSpam3WLeFQuqSf1Y
	 0nG758d8cHD5bJeV9fc7kwAOiuS8Frv4zW3k4tkxgSaoMuF1KxO+x0a3VGnhZAjVnkaM5
	 9dAyVeKWh9OENF//+f0eCRt91XPuLYozDUNw6ApkFk7An6Jfy1HRk+AoOFkGf93N73VX/
	 aZU9moZAiWbsCNtT+rdzMpeRtTfEkNrcDWU28Hpkvimwe+zkbwXqQW19lzxSbciTA68Ro
	 CtuO9Q+9/m/wFWzYUiPCt3z8LKIiVigOoA+mC0xX3ttTK3xDg4R0DXlaPM4OKUupW1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y27TjeaV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCA2606A680;
	Mon, 30 Nov 2026 13:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y27TjeaV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E9531F00924;
	Mon, 30 Nov 2026 13:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044962;
	bh=asMUtailRPaALx5ZCGVvJyo7+UlOokKeW0UtY4c+yNc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Y27TjeaVeB0AgfIQ2YnwqiQ00NX5howOHuDiP0f/niAdjtgNqrqYe1Bq2tzQhzViN
	 wGxvD7R+c3yAHoA/TQhpGYxv5sq9/SUlGJHSd1bHM0RBr8gr5sjdrVf5c0qzFUrTa2
	 CNwykQazjilaVAiFe6xj397f2qdonhYtDMOUImu3JwqNLZma6/Lfwnq4ExTfa6EJgK
	 ybQCNtg+jnQ/16d75BPj34t8uVnDnsREsAeK51KnBluq2OCh7KBjUG0tb81xnxLF2F
	 i5FaDYIT7ibB64/CQIyaBrZ578PsoKRKWUTmYO8+2X49RQJWN+i3+9imiOzrPzHZ8Q
	 8H1AxGkT8ZZbw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 30 Nov 2026 14:22:15 +0100
Subject: [PATCH 3/4] ext4: split the flag checks out of
 ext4_ioctl_setflags()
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
Message-Id: <20261130-work-ext4-setflags_migrate-v1-3-80f1875cfadc@kernel.org>
References: <20261130-work-ext4-setflags_migrate-v1-0-80f1875cfadc@kernel.org>
In-Reply-To: <20261130-work-ext4-setflags_migrate-v1-0-80f1875cfadc@kernel.org>
To: Theodore Ts'o <tytso@mit.edu>, Jan Kara <jack@suse.cz>, 
 linux-ext4@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-04696
X-Developer-Signature: v=1; a=openpgp-sha256; l=3377; i=brauner@kernel.org;
 h=from:subject:message-id; bh=NUNKaoapUgnfPQlONeHtaATAo4NP5CyrLhu11RwCm5g=;
 b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTzVkwzuRRStGfdY4ani703fD/2hu3AS7sj2wy6g07lz
 Pob97lQqqOUhUGMi0FWTJHFod0kXG45T8Vmo0wNmDmsTCBDGLg4BWAivscZ/gcc4e69JlPLFXJ6
 8cSXvo6Tbn3esHPTF+vzdUsds18V2uYz/BWSaRDzXF3nm534tkp2Ye2LtrNWdQw31yqvmvD/NVN
 sORsA
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Move the checks that refuse a flags change into
ext4_ioctl_check_setflags() and call it from ext4_fileattr_set() before
ext4_ioctl_setflags(). The next patch needs them to run before the
project ID is changed. No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ext4/ioctl.c | 62 ++++++++++++++++++++++++++++-----------------------------
 1 file changed, 31 insertions(+), 31 deletions(-)

diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index a541f67c274e9..d341e5dbda108 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -587,61 +587,58 @@ static bool dax_compatible(struct inode *inode, unsigned int oldflags,
 	return true;
 }
 
-static int ext4_ioctl_setflags(struct inode *inode,
-			       unsigned int flags)
+static int ext4_ioctl_check_setflags(struct inode *inode, unsigned int flags)
 {
-	struct ext4_inode_info *ei = EXT4_I(inode);
-	handle_t *handle = NULL;
-	int err = -EPERM, rc, alloc_ctx = 0;
-	struct ext4_iloc iloc;
-	unsigned int oldflags, mask, i;
+	unsigned int oldflags = EXT4_I(inode)->i_flags;
 	struct super_block *sb = inode->i_sb;
-	bool others, to_ind = false;
 
 	/* Is it quota file? Do not allow user to mess with it */
 	if (ext4_is_quota_file(inode))
-		goto flags_out;
+		return -EPERM;
 
-	oldflags = ei->i_flags;
 	/*
 	 * The JOURNAL_DATA flag can only be changed by
 	 * the relevant capability.
 	 */
 	if ((flags ^ oldflags) & (EXT4_JOURNAL_DATA_FL)) {
 		if (!capable(CAP_SYS_RESOURCE))
-			goto flags_out;
+			return -EPERM;
 	}
 
-	if (!dax_compatible(inode, oldflags, flags)) {
-		err = -EOPNOTSUPP;
-		goto flags_out;
-	}
+	if (!dax_compatible(inode, oldflags, flags))
+		return -EOPNOTSUPP;
 
 	if ((flags ^ oldflags) & EXT4_CASEFOLD_FL) {
-		if (!ext4_has_feature_casefold(sb)) {
-			err = -EOPNOTSUPP;
-			goto flags_out;
-		}
+		if (!ext4_has_feature_casefold(sb))
+			return -EOPNOTSUPP;
 
-		if (!S_ISDIR(inode->i_mode)) {
-			err = -ENOTDIR;
-			goto flags_out;
-		}
+		if (!S_ISDIR(inode->i_mode))
+			return -ENOTDIR;
 
-		if (!ext4_empty_dir(inode)) {
-			err = -ENOTEMPTY;
-			goto flags_out;
-		}
+		if (!ext4_empty_dir(inode))
+			return -ENOTEMPTY;
 	}
 
 	/*
 	 * Changes to the journaling mode can cause unsafe changes to
 	 * S_DAX if the inode is DAX
 	 */
-	if (((flags ^ oldflags) & EXT4_JOURNAL_DATA_FL) && IS_DAX(inode)) {
-		err = -EBUSY;
-		goto flags_out;
-	}
+	if (((flags ^ oldflags) & EXT4_JOURNAL_DATA_FL) && IS_DAX(inode))
+		return -EBUSY;
+
+	return 0;
+}
+
+static int ext4_ioctl_setflags(struct inode *inode,
+			       unsigned int flags)
+{
+	struct ext4_inode_info *ei = EXT4_I(inode);
+	handle_t *handle = NULL;
+	int err, rc, alloc_ctx = 0;
+	struct ext4_iloc iloc;
+	unsigned int oldflags = ei->i_flags, mask, i;
+	struct super_block *sb = inode->i_sb;
+	bool others, to_ind = false;
 
 	/*
 	 * Callers that don't start from GETFLAGS leave the extent flag out, so
@@ -1058,6 +1055,9 @@ int ext4_fileattr_set(const struct mnt_idmap *idmap,
 	if (ext4_mask_flags(inode->i_mode, flags) != flags)
 		goto out;
 	err = ext4_ioctl_check_immutable(inode, fa->fsx_projid, flags);
+	if (err)
+		goto out;
+	err = ext4_ioctl_check_setflags(inode, flags);
 	if (err)
 		goto out;
 	err = ext4_ioctl_setflags(inode, flags);

-- 
2.53.0

