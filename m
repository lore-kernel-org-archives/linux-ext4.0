Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798113533;
	b=HI8Ap/2vYzLA3zr+mBPZHcIq+uRbxLF+tvaSH5GbhuhGG2hbL3CAbPi6JOrgL8XEaOlW
	 RBsl3vdXwY8od0DALJtNC2+cX1HbzwfKpcNU/g0Sn93t/qgwl1Qg+fOLGqw5B9j9bnW7I
	 fJoqHR1zAftUFgHDemg4/YpzmHDbiagLRwmdY4Y6ywN18h0WqnGYA5qH9rY2CXkWuRIG0
	 pGDPe+RpscoXRD+9UHSn23kagGJITWAiMH5xgo/zwzfqehOuMrNRmZv/I6PPMPxaWb30P
	 jr/9ZM3RuuF4Q1OlQ0up1rPMtJzNDfgcqRI5+CioNUvPSTrmqqnvihoPBPHXi8cxhew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113533;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eRSIypqkkZkgWw9D6k3InUU7y5mgNhSEH3BC5kJcvW4=;
	b=2ZFFYXjOijjqiBdQNZKcukVLS2wGrNtrZZKmDpuKWFOX5Phu4VeBnRifwpPJoxoBIKE7
	 MQgtqp77abfenVuJkosUszpJxneQ1GixiA9S54GKVq+pPyK/lUhNlkQH/VF1PUjE6AahR
	 go1A5A70iV84xSLwGro+yFPCzyd9t1wEds6zww6M4AOQboEoXS3XNzaLuyBs1HH0RCmhU
	 GILILnJQXa6kfH/iEh8zsjD6AXZHSF2/DsTKyIA+cbJHj1KjJ9yBwmDW69DD24Lrf2S/O
	 pmvvRq89y456zjDHjlp+lcC2g/KHzLOF7WL2Im3wSQDeeZhw5y8XHQ9OA9SLwG7142Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcfoB2yE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B543606A327;
	Thu, 24 Dec 2026 11:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcfoB2yE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798113532;
	b=OsihimYH6KsGt9rIZhWrAj5Btnb4fbLB65lNhXdxpx2OitzEszvhKKRJvpAK1iwkk2Qa
	 JJH7f2BTyOFz/0k21KsddvM5x/8cTEkrQOgKOKl3bVTNBHIhlHnMost8ki7XGNXt5c3Zj
	 Jq0XKFy8vjsqgi39Yaog/o//o4MzDUpbm1a8OTlJmN7LBmSZM5Tsia0GQv1vXFSKQAT3E
	 n0HkZBmGgDOnItdYjd5eA0TDFSjSbptUIwqpcJzZ6yc1rvTy8bp0TpyDqCtpyttDWyGos
	 bn+diG8TCR6icgG2pyGMFqK53Spk1lP+m+M5TaMYE1P5MDHRNd0ko1ud1X9oTDTlzkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798113532;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eRSIypqkkZkgWw9D6k3InUU7y5mgNhSEH3BC5kJcvW4=;
	b=x/u5LRBksYvbNPKbaRhxuVFRlgFdBt9wN3bEJS00svg2psYI+5+aPbzJj8f7zfIoNwSJ
	 75LV16YupzGAALMj2OdTqKEMwzUUXpC9e8HAbdLFGvHWwLJChvNes09GNU+EBb3jB1oxJ
	 ehENaKV9InyycSetIlP8+7LTuZj+lwHWqTuJSp0brM6vHDQ+wV5B8W+rvJt1VFE1ZKDJK
	 RaX8YrUyPaJltKiuSGAvt5TqwV6lZoTyWEXT63ZZ1/TIJ3VMU5TrDsGesaDpdqwxqN4I7
	 Pq5LWvdhPoqF1oQ+sT8xdGGvSsOGTvtKVo9eztQn6yYacwlNlj+eayH+0KezHcnGP3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 62C731F000DA;
	Thu, 24 Dec 2026 11:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798113532;
	bh=eRSIypqkkZkgWw9D6k3InUU7y5mgNhSEH3BC5kJcvW4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AcfoB2yEXkGjTS/tmMr5xERK399JmD/9fnmmCtuxJ+t1hZSZ5R8sFkh2y21Cm2bfP
	 YINfmXX3P72u5zbe0pZG0l0nDhGAEkXkyu/sFT35IOC0Xv2GHg/FapBLa5Hr84XHhi
	 WjpUeHFzdvO0nBGnWBerCohYf0ZJZelhgI0KZ74R+N3nuXkgnetqd2eOK1MY0k8rKn
	 neyXfrvcnAhkqjJ3WSlMeyLH7E3CBud+wahidEe8hFZOexa09NtAEbQtPrmx9Qxd4C
	 +YT4CjLIVKKweOMYeQ5H1Nw6bE78h10LvPyV3AO2+fg4EPAq1/K3EHD6gTcIp2UKhp
	 8t2lyEjvqWQsw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E262B57513;
	Thu, 24 Dec 2026 11:58:51 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 20:58:50 +0900
Subject: [PATCH 2/3] ext4: keep valid groups usable next to a faulty bitmap
 in the cache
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
Message-Id: <20261224-mb-faulty-bitmap-v1-2-ef15dd836a4d@samsung.com>
References: <20261224-mb-faulty-bitmap-v1-0-ef15dd836a4d@samsung.com>
In-Reply-To: <20261224-mb-faulty-bitmap-v1-0-ef15dd836a4d@samsung.com>
To: Theodore Ts'o <tytso@mit.edu>, 
 Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Lukas Czerner <lukas@czerner.cz>, 
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, pdaejun@gmail.com, 
 stable@vger.kernel.org, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798113528; l=1864;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=9otnhLDWh9Y4nTemBMmsPFBZ+R50kh6xz4Y1eDCkb2k=;
 b=e8R2gad5S0IauKJBCzfUEMlDjXAFQ1ZV/i8az7dbNfcA3ilUgWI1AExUc29EgAn2OAUfTKy7s
 7Uc97g/+FKdCBgScfv/53pjKCaV2huQrhL06txSRvladGEBUtsAWjNc
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

A buddy cache folio can hold several groups, for example two with 1KiB
blocks and 4KiB pages. If a faulty bitmap is already in the buffer
cache, ext4_mb_init_cache() initializes none of them.

The valid groups still count as free space but cannot be used. When the
filesystem fills up, delayed allocation then loses data.

Skip only the faulty group, as for a bitmap that fails while it is read.

Do not apply this without the previous patch. A faulty group that was
initialized before can now load with all blocks used, and
FS_IOC_GETFSMAP then reports it as fully used. If it is alone in its
folio, the first loads still fail.

Fixes: bbdc322f2c60 ("ext4: try to initialize all groups we can in case of failure on ppc64")
Cc: stable@vger.kernel.org # only together with the previous patch
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
With 1KiB blocks and one corrupted bitmap that the prefetch had already
read, filling the filesystem lost data in 3 of 3 runs without the series
and in 0 of 3 with it.
---
 fs/ext4/mballoc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
index b78bf33f95..15f15a77cb 100644
--- a/fs/ext4/mballoc.c
+++ b/fs/ext4/mballoc.c
@@ -1437,7 +1437,7 @@ static int ext4_mb_init_cache(struct folio *folio, char *incore, gfp_t gfp)
 		if (IS_ERR(bh[i])) {
 			err = PTR_ERR(bh[i]);
 			bh[i] = NULL;
-			goto out;
+			continue;
 		}
 		mb_debug(sb, "read bitmap for group %u\n", group);
 	}
@@ -1460,7 +1460,7 @@ static int ext4_mb_init_cache(struct folio *folio, char *incore, gfp_t gfp)
 			break;
 
 		if (!bh[group - first_group])
-			/* skip initialized uptodate buddy */
+			/* skip initialized uptodate buddy or faulty bitmap */
 			continue;
 
 		if (!buffer_verified(bh[group - first_group]))

-- 
2.43.0


