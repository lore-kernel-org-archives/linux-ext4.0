Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433666;
	b=xpbhJZvekfnVbBCqF1yjsrcKuaxZeiQNeoNw2vLZFsMG1/1DyhT80SQ/4acidLGDctW2
	 VPlVPtnqDq6UZM/Y/IBcKLGiM8cDpaa8ljdcC/5gwWo0VxWglluA7L/COooKPghG1MCun
	 lNwIEwBdWJ7t7OGHv8fwreBpe5wOSSmOc44gfBb2A/io4jwSwyZYum3j2fNricz0MRtPS
	 zJG3lRM4SySzW0exMLxtSGGBA+e8+9O7JWHUNjuU4AzqywKAb5kMsHZCpjRH3yCV6KjmS
	 fjVJxy/Z4MIBrQSiqzVsj9cdzPHlx0wBfFNbNoNdA+4QxpGq6yIbu9AtQHGtEwfCILA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qhnfa6TSpwh8EqVmHJ1AzvzKFGFEktpAEXg3xaud41Y=;
	b=nUUWbH8aVzufPnaa4PVlpE6+e42DdEDKnBdLiNLU3QCCNVs1vSPD8/SSzSpd/Z6Pw5+T
	 mRE489cKTCTrjUn0QbIfbJ8d89fhmE2V5MMPv5Sq41UOlgMXV12/h1T3dzrCSebCcexGV
	 24NzYM83Hpgwiuxa8jJq1PVNSGp5/5waSfkCxekinqzZ9UhkN95ozzjyVaa9nTeaF+jI5
	 +PerOaNENqXlW3+lBNllCFWCSO5nVG9+t/hd/dNsx86mmQ9Y9gi0pCapgf7hbJn7N/4/U
	 Ejf09SJmQKnh7eJlpNFsBzTplToCiSnE9U2NyZ1BOO/6TmMf8iO+/FaEhof2T2rLdyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mind26rj;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CEE606A6AD
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 15:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2CEE606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mind26rj
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so492801eec.0
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 07:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433665; x=1798038465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qhnfa6TSpwh8EqVmHJ1AzvzKFGFEktpAEXg3xaud41Y=;
        b=Mind26rj1KJba5727Gnda6A5PHPi6BNvANsfnH1jf91KBVXK3jWaNpxoLMvIfk7R+Q
         Hh+86Xo5rRhMs2XWB3D6GNMcVouUBE+Q+OrozJG4Yv22cOgoO3hw+RNKLGUqKTOnQmXB
         oBEPos9UMorLMhy+XtMKZKlrC8K5GAf5X2yZ/rkS5+EAY+h2iQiZOiBolBoD2BK2Lc1G
         Hriu6lqqUhqbeKH35EnbUgSpSydJa+0O43ZCsuTiWRhLv7dPBADwFPf/Jh8Il/EnNR03
         RIRk7iFuyDk4BW6dgeYaMAWe/R/AAxLWypCTlXMVy04OzStqNghK+fH/ATntewkDJ7aD
         6MEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433665; x=1798038465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qhnfa6TSpwh8EqVmHJ1AzvzKFGFEktpAEXg3xaud41Y=;
        b=Y5X9mOLtOheichMFPnmtko8m/MKEE1/ve0emw5lStiDVKB/2mtRqjnD14WMfq5VFGv
         KoThy/CxmFAAWZ5v/fdxu4F8fZIltLkszyp0mm6RDjbnmdb23jhGP1QIKn8UBi4eteo3
         HAD7JuYcTBN28oALlYUyYGbg832SMkKxRXv2GK3GkKyWqVjS/MwcSTY+dwVgXR6Hm19P
         pFItDefjlsIvY1MfIXwygAujBlHRU3kW6aKFTH0+7WcoUl6g/auF3ZJT0bOfZ3sueLow
         3ntYRWuAeF1bCVqChp2LAZO7KjvzckthF9MRl9r4YSVmbCywobFgiO9Knxq9/4VsIQGf
         Z/kQ==
X-Forwarded-Encrypted: i=1; AL+hErH/5gVWXu+75XSO8bB02DIVjIYV53HNapn0jPAKc2yWN/HkNtmL2tcRNe4cT9GmBCwk7gAR6zZWd9iK@vger.kernel.org
X-Gm-Message-State: AB4q+uGrM9jzRwHyFsotA5ulgCCinKVhs1W0Pgh6FL/pBVUCZQqC9EnF
	m6AecKLWOcCI50c/HwROBnOSDbZWcIW2PvfrJDpm2KqQjuAkkL8H8TBB
X-Gm-Gg: AZFdTZcQa7BF2WR5YBvPiz97obe7KBXqzF45Dzwt9WRHQsae8zOQw9kzWp6FF2bIN+J
	hDEa8zYLTgTjJHz7J/fId8aSlyDGWYMxwid/x6Mw0e1syQwAl1cbc9rEPHwmlzgbiCY7AeM3zwX
	fLhhRSt+SQJN31oz/kkjlZ5kzzH72ajgkgbDwtuT10U/gaRcaBllf1FnMZ7uzo8OPp+y7NYv2kW
	NJWXwsNEr62/2MxI1LEeamESIsdYnh4U6FgL/Nv+GHfLbJoqHp0kk9Sahn/ivsRT9shsn/reSEr
	vK4jPgPA9DpAwTIbHu6I1vVmVHqtkHVz6ucxIgHaOFOC+amdgs4gU2JvK3jLo8MQa7v0UaBRT4J
	3QkzPeRlPArPsd6iUp13XcZg3BTt69et8/hJ6cQrQ6oAjw6LsuWCdagpT/+J8hYCKJObpdLzhsv
	GSpSYC0oFB7ug7rpZLs8y7cO5WHGdN0y084nwhcfWqhLq2I8lEFIymmGXsOBKrlUIrOIad1yrki
	Xm11J5tzFfjDAVC1xrF+rT00+VjYvzq09TZGLpYZGHLululuj0eiFsI/nDGFJcxcaj9uAbLkb/R
	X4uxRZ23uD0+UDVDwqIkoSW+L+XygrE+6hgC9tzf7tYCGxyTJRgEKpvDgsG25nr5xdxv44i0Oye
	3LY+nfKiJjiPysh+vdJWqLOlaT2vG0VQvxeH7epsWtyQdgMfcUn7AicX/WbEUTYO9sVgEuu3cio
	k78UCY
X-Received: by 2002:a05:7300:8b86:b0:386:bc19:6a30 with SMTP id 5a478bee46e88-38a5769f9b5mr3490038eec.20.1797433664714;
        Wed, 16 Dec 2026 07:07:44 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:44 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v6 03/10] filelock: block new delegations after a recalled one is removed
Date: Wed, 16 Dec 2026 15:07:23 +0000
Message-ID: <20261216150730.96063-4-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A VFS operation waiting for a delegation can see it returned and
restart, while the owner obtains a new F_SETDELEG delegation on the same
inode. The new delegation was not recalled, so the operation can keep
waiting for it.

When a breaking delegation is removed, record its key in the shared
bloom filters before clearing the pending break. Check the filters
before adding a new delegation, nfsd's included, so a recall on either
side blocks the other. Both operations hold the inode's flc_lock, so the
new grant cannot slip between removal and lookup.

Computing the key may sleep, so generic_add_lease() computes it before
taking flc_lock and keeps it in a new file_lease field, fl_deleg_hash,
for when the delegation is removed.

After a recall, F_SETDELEG on the file now fails with -EAGAIN for 30 to
60 seconds, also for a holder that returned its delegation at once. As
in nfsd, an unrelated file can share a key, and a user who causes many
recalls can fill the filters, so that F_SETDELEG fails with -EAGAIN on
other files too until the entries age out. With leases disabled it
still fails with -EINVAL.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c               | 10 ++++++++++
 include/linux/filelock.h |  1 +
 2 files changed, 11 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 61f33e70c873..1ea8a3809004 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1640,6 +1640,9 @@ int lease_modify(struct file_lease *fl, int arg, struct list_head *dispose)
 
 	if (error)
 		return error;
+	if (arg == F_UNLCK && (fl->c.flc_flags & FL_DELEG) &&
+	    lease_breaking(fl))
+		block_delegations(fl->fl_deleg_hash);
 	lease_clear_pending(fl, arg);
 	locks_wake_up_blocks(&fl->c);
 	if (arg == F_UNLCK) {
@@ -2055,6 +2058,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	if (is_deleg && !inode_trylock(inode))
 		return -EAGAIN;
 
+	if (is_deleg)
+		lease->fl_deleg_hash = delegation_hash(inode);
+
 	percpu_down_read(&file_rwsem);
 	spin_lock(&ctx->flc_lock);
 	time_out_leases(inode, &dispose);
@@ -2104,6 +2110,10 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	if (!leases_enable)
 		goto out;
 
+	error = -EAGAIN;
+	if (is_deleg && delegation_blocked(lease->fl_deleg_hash))
+		goto out;
+
 	locks_insert_lock_ctx(&lease->c, &ctx->flc_lease);
 	/*
 	 * The check in break_lease() is lockless. It's possible for another
diff --git a/include/linux/filelock.h b/include/linux/filelock.h
index 4131599a14cb..ed07ede323df 100644
--- a/include/linux/filelock.h
+++ b/include/linux/filelock.h
@@ -150,6 +150,7 @@ struct file_lease {
 	/* for lease breaks: */
 	unsigned long fl_break_time;
 	unsigned long fl_downgrade_time;
+	u32 fl_deleg_hash;
 	const struct lease_manager_operations *fl_lmops; /* Callbacks for lease managers */
 } __randomize_layout;
 
-- 
2.43.0

