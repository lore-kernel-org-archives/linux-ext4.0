Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266181;
	b=sbItlWAHLPZVlX6EYz9uW3/II+pDCImp9rDLaGJ/vhstB44I9hy1TCOnt38mYQ3GiIq3
	 tBz73wAUTKfSAPy9rKyIXgSkqPYgas0CcexitLpOT95/PYO4sz1ZkAc0ElyS49Cj/E0Dj
	 qxWi0k3j+hdk7j/H3j/kqUgmgYZNfSPxh1BvPNJ5DLhzQlgfrKhaI3zvvMK6nycFVnwGI
	 3G095mdCgl8fvkbrtdl3t6w8qJ9Six55UYYeJB9lnp69RCmxhA6b7Ewnvgb5L6f2K1ThT
	 ++S8rU51l5Vq9EbhyecuYtQXZY9YuscRtsk56pywKq2GowBiWoUAZrc98rFOW9tDibw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266181;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NOOqXB8DHURbMpRaxOg19DMUgf8Eg7e0mue1lH+ro6A=;
	b=v6ViCcMQnq18pD7gu9WHdzSmsLGV4kWCWP1eZ1+AGv/sAZL6+2o3a8wnNSh9vqH+Byz+
	 G+F9xJSM2fUdpXFODQ5hJgMWPAVj4cNZTyt/0LQhqnAWyv5ejkA7qjLLxVCM7p5DpJUVf
	 LBJyfE9pFZBRZZJOpQlV5GXO8GR81Fxx12A2dzWezDtJKXpW5szCfky+mfOHkxuF+5sQp
	 YNttfHHEjMCz2iOwjPoku6aeYhp602plS68nZAuYUpMuq1C0JA4OCsUwrbMsM5dedk/Xk
	 zCgRaAGchn3X+A4RbjJYD98Gkhx4ara9lRuXQeaWsWtryiM4/9OZa5oYbxkDz3wIuDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j77PsImM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B0E606A334;
	Mon, 14 Dec 2026 16:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j77PsImM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB1051F00936;
	Mon, 14 Dec 2026 16:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266181;
	bh=NOOqXB8DHURbMpRaxOg19DMUgf8Eg7e0mue1lH+ro6A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=j77PsImM/BkL0wX4TAkO4cce2h/UGWgsGAHm/VBgaYI0yr/8ARXHB+BPPSiRWlSTm
	 3pEDTFEHN/5W3wam8CoV10vSRK+Ivmjlj9nfE5Yh8QCyTs3sTmtIIeeGzwQE8VFlbJ
	 04NHs09D1FFNDLNYp/1WbBbDcXTAsHihsvaaSDKXErAeUrssmwuVzZlQEVRkZgh2/7
	 4iTO2zfFzkjpFoR2H0ewujyjH26yNl3GsXS51xF3GTA3GNLRFqvOisaxAFHMDdE/3o
	 6QkSwLT5uj/qx4f6Ui7CQcs/DKhb05b5C1I3KObG30pPVSQ53xu8Lau2il68sihTGl
	 Dx+Sp+yrdhDiA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 14 Dec 2026 17:35:43 +0100
Subject: [PATCH 2/9] ext4: continue EXT4_IOC_GET_ES_CACHE behind a gap in
 the cache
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
Message-Id: <20261214-work-fiemap-kbuf-v1-2-f7b64765130b@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1701; i=brauner@kernel.org;
 h=from:subject:message-id; bh=7NqY5YYkrYhiUDqp4wodBQVZvekJfZtulsHB0DG/BVE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIBruRYv35+7Ky3NXqwiW+hFp8oyZL2XMs05f/
 R41Z4KfOmWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayAa7gAKCRCOsFbVPuyx
 LejyEADV/w3Xi0D7Vg6uB5Lz4wUXk+whA0S5mgIYwL8sFJ2XURLFoFuUy0MXv7EhrBb4s4EbUTK
 XZ8OHoLBXahW166ipjVsYCpj+Z0Vm35z/cstXjfMYB3hW6/2HCd0mVRe3G5qm9NkpdtiFjNHAYM
 LnOPTyYauYZlJ8+LERdCUfuXghRJWYbjdHrzdxrTohUcarULO3VpTBxSRCo1WgPFoRWoKuFD9wh
 qNxaCPUTq8ooygUo6KzwyD3QOd06eSxYc/BphlFRtDdzG04IHmq12NSpp/+LCZr5kh/puA4ddOO
 UAWdcli9j5qWhLgMG5141vdHyVCvmZWS81SHp/Z+/6enkmjnn9PLITUFkfai+Bu5gPRCzfD4xnA
 ZhUBD940v4zAj1ShN7cRXNboBiRzn0xhkSoqW1HtD8VehGYQp35faYXzFCrSNJ1kt+aac2qyTNi
 xYbTTfg/pi7jmdq+FoxATzGGiDgtGuVZSyDqbKjv9WNEisa1Nxb/1bz38/A76fVbn30dE5Y11u3
 qvIa7gJDWNVqgJVgzkwe/e/B7QPim8o3p02SxtbCRZpVhTG0s7DEWJZVKw8Cop/3jON5oAi3XAQ
 VOHG5Yz8xBPO68xY5PEsV4/7u47JAVR8qufxbOsMArEfImcS/Com0wad2HujMYiP3K0FRb9w1IL
 xxKwG4C2UWHyyKQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

ext4_fill_es_cache_info() skips the gaps between the cached extents
but if the block it starts at isn't cached it reports nothing at all. So
a caller that continues behind the last extent it got, like filefrag -E
does, misses everything behind the first gap that follows the last
extent of a call.

Continue with the next cached extent instead.

Fixes: bb5835edcdf8 ("ext4: add new ioctl EXT4_IOC_GET_ES_CACHE")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/ext4/extents.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index ad0d80e33f60..cf8e2d918b32 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -2218,6 +2218,11 @@ ext4_ext_insert_extent(handle_t *handle, struct inode *inode,
 	return ERR_PTR(err);
 }
 
+static int ext4_es_is_cached(struct extent_status *es)
+{
+	return 1;
+}
+
 static int ext4_fill_es_cache_info(struct inode *inode,
 				   ext4_lblk_t block, ext4_lblk_t num,
 				   struct fiemap_extent_info *fieinfo)
@@ -2231,8 +2236,15 @@ static int ext4_fill_es_cache_info(struct inode *inode,
 	while (block <= end) {
 		next = 0;
 		flags = 0;
-		if (!ext4_es_lookup_extent(inode, block, &next, &es, NULL))
-			break;
+		if (!ext4_es_lookup_extent(inode, block, &next, &es, NULL)) {
+			/* Not cached, continue with the next cached extent. */
+			ext4_es_find_extent_range(inode, ext4_es_is_cached,
+						  block, end, &es);
+			if (!es.es_len)
+				break;
+			block = es.es_lblk;
+			continue;
+		}
 		if (ext4_es_is_unwritten(&es))
 			flags |= FIEMAP_EXTENT_UNWRITTEN;
 		if (ext4_es_is_delayed(&es))

-- 
2.53.0

