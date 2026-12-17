Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502419;
	b=eZG6S7mH6csbg9bVW9I37GKmg4gXN9bkuqlnnoDYEx/s4nPJLaoTAulYzzd4sKBtLEeq
	 DgyOtnpjtu15BH911o5cyNH6fVHa5F/MANASiBSljPcR9w/FcTkfO+NYdXkCngYcXA42E
	 dpoDmU9KhGv2MJ1bhrAkKd7Bws7EY4OIZBl/3+UUT/AgRv2N3jw0wQTxiHSzKuZLfInzK
	 bRtWvvK/VfDUOpbyXMa9i0pI6z2HoT7SvbkTHhbXyFAfWEw3I1kdtsSg5nvQAHiM/4X2K
	 SnaOBXVVqX18zfpMiAR2fZlrw15WNDKQ377BkZa5hRRKcoLSys4EzDAOMXV9YdKXlww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502419;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=e48ul/UDk1muDR1TnM2Y0WVdgx69pvLVTnE3DIO3/Tw=;
	b=aA5P6lLMKuMMdCqPqaqIbXKGpxKOQu63qlZI6vJFX9OW6SHEAydLo048oP+abHc+HOoS
	 Pa5f5aRTn+uIfrdilc+aY2WmEnXJE3bnxUz+ITLGQVAXi5vjPRXow63f2eAgNCT7EPpx4
	 54kieS301Q+3mZ2SBi3Zs2soab8/Aw95YoNQ7ZRXaWGKPUvfgTsm/j1B/cSJbYvzCYPZP
	 Ub1L70zfLV2VjaqE2qHp0W7WeaNl5AAOjIIJQStXJBWsN6t6tZrdrmnpe+waJI2NHJf2U
	 iru57rKGgf3EgF4Dd0NnuWEwMg7d4C3I+wmuS4WvXOZLXKDd5C7eVRd/pINM5+2inZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+FkhWNk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF41A606A31D;
	Thu, 17 Dec 2026 10:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+FkhWNk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C76B1F0156B;
	Thu, 17 Dec 2026 10:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502419;
	bh=e48ul/UDk1muDR1TnM2Y0WVdgx69pvLVTnE3DIO3/Tw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=m+FkhWNkp7MPVvLyc6mAcKg1qKNZNB3F8oqzcJFX7+cBRHaGVrSEEbvwrm5B8wadz
	 IVu6RTk/snsfHZR1mi+FE/EJqv+7X0wY2ePuSoQuT3iazpBJ+OQtQLgKrfuMkvK0D6
	 tKI6+e7EK2v2zRnyiYWJaFuhNjNF+FflCRLKk4mwL8W8z6QuwieOC/yajSgTY7aOd+
	 XEdi88Kouj3IcUtUKeZPvU6dHYduiyBRYJtBf1qK6wWLkfHXJDd2pEtFByWFre4VsJ
	 UGwpMmnnPu0QDpSz8MGPbwIJ9EB9stWguMagbDvFbb8w+o6+k0uDs5qUw+RYUQU2gv
	 rkthJ6HpkfXhw==
From: Christian Brauner <brauner@kernel.org>
Date: Thu, 17 Dec 2026 11:12:41 +0100
Subject: [PATCH v2 07/12] ext4: use fiemap_ioctl() for
 EXT4_IOC_GET_ES_CACHE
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
Message-Id: <20261217-work-fiemap-kbuf-v2-7-2ee947d01c84@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1809; i=brauner@kernel.org;
 h=from:subject:message-id; bh=+/ckRjb/zKM9qn1XOrCMMvOAe/L/dxQdcLdWtdi9RDs=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrI7WytXu+TjTfH1QYkzbC+h9hm/U6XMBsuyXh+
 xZ+9ucpGriJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayO1sgAKCRCOsFbVPuyx
 Lft8D/9g1prU4U6tTyw3cZN8PfyAPo5lQivth9/wHwjuCfROCZIQQnT/eybShUDF8eq30OogT93
 h3Afuy/FIs2GsEusLpbjHGIqhOdgYM11XACroVMNTVAQ1Ap3CJjrm54TPNy7OuPtT4yNf2/tw6V
 P1YHNHpUAij/MWbg/ad1kbWGAK8wqCc7qsK2tB38kmerQ23Qo6CQTkwre0PD879WaW5VsN9azBo
 QrlY3sBawL+KPzrsvilywjQ44yNJSXBSgLBCZehlVU4MxfGmTtmUHWofxGUfPXww/iU0gelhcCt
 6uZZOe5rcBlz3r9XPsgtmkCawpxbaYMoNAq7YZGpwsshPMUfJE3gPd0UGX7aZBsi/VjPaEzRdBa
 rDzz58h9m9WGXEeciEUra8r481u4UTbELSR1JV2KsuY0u63HEwYG+SjCaXH50qnLainBcVfg4x3
 9zbSTv1wf/+88VnCF91vI3xf7Ezue2XAgl1P41G3QXACFs5eOhKovroHjFfN6WoWfLv9kRlfvTz
 Yp6WIcJgmdUS+NJ3IKOmQlU+JYBAe67VUHYiIqhUz8eY2ETyUczMPK4cJufBuATFmCkO4BHPOYA
 0j1iYRSRlUFkXKYOlhzbAw5FiQQhhulphUkoIbmDxOMRuJEUdw4ImgHiRnhjwDhbbFpBVGqDuQc
 EVXh+cPzy1ND0IA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

ext4_ioctl_get_es_cache() is a copy of ioctl_fiemap() that calls
ext4_get_es_cache() instead of ->fiemap(). Just use fiemap_ioctl().

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ext4/ioctl.c | 29 ++---------------------------
 1 file changed, 2 insertions(+), 27 deletions(-)

diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712..94eb4125668b 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -1050,35 +1050,10 @@ int ext4_fileattr_set(const struct mnt_idmap *idmap,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_fileattr_set);
 
-/* So that the fiemap access checks can't overflow on 32 bit machines. */
-#define FIEMAP_MAX_EXTENTS	(UINT_MAX / sizeof(struct fiemap_extent))
-
 static int ext4_ioctl_get_es_cache(struct file *filp, unsigned long arg)
 {
-	struct fiemap fiemap;
-	struct fiemap __user *ufiemap = (struct fiemap __user *) arg;
-	struct fiemap_extent_info fieinfo = { 0, };
-	struct inode *inode = file_inode(filp);
-	int error;
-
-	if (copy_from_user(&fiemap, ufiemap, sizeof(fiemap)))
-		return -EFAULT;
-
-	if (fiemap.fm_extent_count > FIEMAP_MAX_EXTENTS)
-		return -EINVAL;
-
-	fieinfo.fi_flags = fiemap.fm_flags;
-	fieinfo.fi_extents_max = fiemap.fm_extent_count;
-	fieinfo.fi_extents_start = ufiemap->fm_extents;
-
-	error = ext4_get_es_cache(inode, &fieinfo, fiemap.fm_start,
-			fiemap.fm_length);
-	fiemap.fm_flags = fieinfo.fi_flags;
-	fiemap.fm_mapped_extents = fieinfo.fi_extents_mapped;
-	if (copy_to_user(ufiemap, &fiemap, sizeof(fiemap)))
-		error = -EFAULT;
-
-	return error;
+	return fiemap_ioctl(file_inode(filp), (struct fiemap __user *)arg,
+			    ext4_get_es_cache);
 }
 
 static int ext4_ioctl_checkpoint(struct file *filp, unsigned long arg)

-- 
2.53.0

