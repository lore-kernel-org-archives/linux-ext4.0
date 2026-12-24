Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798113532;
	b=k8qeJ77yg4WcGXORdDkPXnNz71mkPNyI3xg/snVfnbXzRBgZJqYd77IjPrpN5kmlU9Bp
	 cRFJYmjpmMJLLcu/GDrlI7Pk7TFIvfmARGk2uULdqufXPN1I5KGU8hvsCeYL2CoP1R6nD
	 w/Pi0bqYxbvqRRLBAnX3/YryXlHdO3bi5tmcwgu447wFfJY49VY+MyAD5z74RQeLsWRYh
	 PDB/3WlDQ8WtxNy3gQsTRwgg5DPanvNVxAzVR7dIJoHB98GBBir4Zne8Lb82Z7JBHO0qs
	 peyDbq2mHNp4D1/ccfkmb7H658YfS1JXBCqzfqBixRzpml5EtCYClCKJ6hkxQXHxkXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113532;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V6BzfnY08kT2q7Pxck9Eut4JGnivtsYd8JCZA0XGYRg=;
	b=nY0C45MJN+0doMS3wQkfsBhIEK/ktekzvKaIr7lpI6s34xlfM6b/hV/3nn/Y8OQWsK8V
	 Qj8IxScAjc+qtwNn5dv/qfHXbbXvY8HRLwElrPYpDB6FKN+HNQd1o5GMuKYm+5WIxkSO7
	 IY5Izg3Ip8+XtkU7AGGgCj22pn/SrYG+jWv349mxANVYnLWFbTHZ7rEvkFHeKhAW4tIPN
	 vwElcGzytNC9JDlMHFaWBg83G/IrkIQiIMzc6llTrz9bwQaSK1omanjcyEM2tzZ5NpKho
	 puS3v7pKT5PMjhG/0WZM+2sfXoawr/dKlTgCgz7CzyBphpJrZAk2j1auoLyr9vAfG9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eO/h2qZM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C76606A320;
	Thu, 24 Dec 2026 11:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eO/h2qZM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798113532;
	b=240KtwzC2Tm8lwDOnE+PqDmT7sG2WLvEGsNsjN+lHTp6wKW/pkpx0uev08jNF0Jjrw2q
	 AK45MJ/RZYouVa+c3dwRkz+l56QBHXa/j86bgZU8sjh0GhER7KWLmDfRPAWWndjDlkJx5
	 mRAlJrhCwP0jll57ltLksCJHtk08yxonyH29qbJOrMRNyjUyEVpAXl8ZInvIZJonheWPL
	 uM9q5iFJbrNzFFcOxt8hsCa+J+VjidbgRFjlNlRCQgD5YwhL3RKHVXWy33PwrzFQm/dL9
	 VocCBX5roHpEofikWmE8s0/W27IrLJ/pZwO3HBPswCIlWU9sHAZb5XMsFINMy3a5+9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798113532;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V6BzfnY08kT2q7Pxck9Eut4JGnivtsYd8JCZA0XGYRg=;
	b=zvBhWUVg/p6ty+KfWmhEFcSMvJ3H9UL7svBEHWcYcbJx0WplHN4yJ/kXHO3UUbbr/eID
	 Da7e//QMuREhFSVRX+zjvUhHRrHdIHRN2B01whwzjFRlUcXLIpGd1wfdAXQv8ynqVgmO8
	 Mxo+UvIO5RDwr8/dSyzVJdbgb2q2Y+4JvZZh0BpcLm0q1py4912MQtSHsJ0lhnMVaU7EX
	 BRtrQ+/C4OyjZr+Lfog/WjWHtrJTs92xx/NCxiEdNf2AYxm3hKmsIITvKd15i/bn+1fI5
	 ytqWJqjHrUQmbpeqRafindHKzPMVY8B9qKNCT8LmRx/o22OXn/ftuuNyQEVF4z+SRiQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 191FA1F000D9;
	Thu, 24 Dec 2026 11:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798113532;
	bh=V6BzfnY08kT2q7Pxck9Eut4JGnivtsYd8JCZA0XGYRg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eO/h2qZMbVtADACkh7Rg9wsruJxwLjuFSncRM6Aow9qYH5pRlejQd4PIrFWrQ3A+Y
	 TbFOOWcSZ/icXlCgJX9ExQQ5hQTV0B4WLlt+1H9wMDY4/PQbnh9fGOGviXJrJGj+3M
	 j2S+ctsg1a9UuTpVBcmV0GUIVQO1k6XZgdwr9rsu47dwLE3md5HqrwtV9ZuVBzGd1H
	 msmkky9LtLSHy67eAXdVYD1fW93QF3/MmTo1qiMypbBnBp5Z20Tg9SKUk3g2rmjUDy
	 asjrzcqpF/eCZ3z2zeLYHFtGktbMECpziXvuRrhrl5qlvNP3gMcCDnV96F3XLFEvnb
	 9DcY0N7Rgb+Uw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9D0AA5750B;
	Thu, 24 Dec 2026 11:58:51 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 20:58:49 +0900
Subject: [PATCH 1/3] ext4: don't expose stale data for a group with a
 faulty bitmap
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
Message-Id: <20261224-mb-faulty-bitmap-v1-1-ef15dd836a4d@samsung.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798113528; l=2435;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=NBVfKBgF8sCbavTXFhE6q2PhEhAV/QLRQrYezH6iY20=;
 b=mn0QAslnct6E18ZOTPSJByYiZzCNMtZtSkwDZ17q1CyLKmv0rEJH1w2O0GeW56navzGrTp8M8
 L3ZSG0NKY1vDUfENp5NOkOQfKYBE1NdRm7JK9mO/z2pf3gy4YAoPbzr
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

When a block bitmap cannot be read or verified, ext4_mb_init_cache() can
skip its group and still mark the buddy cache folio uptodate. The blocks
of that group then hold stale data.

The allocator avoids the group, but FS_IOC_GETFSMAP reports the stale
bitmap as free space, and it needs no privilege.

Start with all blocks marked as used. Fail the first load of a group
that was never initialized, as later loads already do.

Keep the folio uptodate even without a valid group. With 4KiB blocks,
FITRIM needs that to get past an initialized group whose bitmap can no
longer be read.

Fixes: bbdc322f2c60 ("ext4: try to initialize all groups we can in case of failure on ppc64")
Cc: stable@vger.kernel.org # needs adjustments for <= 6.18
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/ext4/mballoc.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/mballoc.c b/fs/ext4/mballoc.c
index 81a4f45906..b78bf33f95 100644
--- a/fs/ext4/mballoc.c
+++ b/fs/ext4/mballoc.c
@@ -1405,6 +1405,13 @@ static int ext4_mb_init_cache(struct folio *folio, char *incore, gfp_t gfp)
 	} else
 		bh = &bhs;
 
+	/*
+	 * Groups with a faulty bitmap are skipped below, but the folio still
+	 * becomes uptodate. Start with all blocks used.
+	 */
+	if (!folio_test_uptodate(folio))
+		memset(folio_address(folio), 0xff, folio_size(folio));
+
 	/* read all groups the folio covers into the cache */
 	first_group = EXT4_PG_TO_LBLK(inode, folio->index) / 2;
 	for (i = 0, group = first_group; i < groups_per_folio; i++, group++) {
@@ -1416,7 +1423,8 @@ static int ext4_mb_init_cache(struct folio *folio, char *incore, gfp_t gfp)
 			continue;
 		/*
 		 * If folio is uptodate then we came here after online resize
-		 * which added some new uninitialized group info structs, so
+		 * which added some new uninitialized group info structs, or
+		 * after a group with a faulty bitmap was skipped, so
 		 * we must skip all initialized uptodate buddies on the folio,
 		 * which may be currently in use by an allocating task.
 		 */
@@ -1703,6 +1711,9 @@ ext4_mb_load_buddy_gfp(struct super_block *sb, ext4_group_t group,
 		ret = ext4_mb_init_group(sb, group, gfp);
 		if (ret)
 			return ret;
+		/* The folio is uptodate for others, but not for this group. */
+		if (EXT4_MB_GRP_NEED_INIT(grp))
+			return -EFSCORRUPTED;
 	}
 
 	/*

-- 
2.43.0


