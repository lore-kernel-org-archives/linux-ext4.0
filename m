Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322371;
	b=yBqQF0B+BWnatMN05PxCqfyGR9nCSwHeV3ra9b1aZFn2AazJMWzL1I6O1Exzt8TBTM+3
	 D5zadWoFXrTiuU8U+2GYF3HP/EB7SM2G2KPd1TbzPwnPOOleLn7tyqt1FWRxlJuiOg4Ga
	 +xhfx+NNZcXDonocck8lcCPsOOPTxNfTXGYW7ARxMe9zcaylqnTvV6LsD8eekPt9F8VTZ
	 sbdmrLi5ATgfwHQQCfImAm1rIeHSIOhw/02sfxcokG4lTvHgEdKDAmOqx55KL4YLNyh6o
	 uVGSargBaWhDaUUXLxg1HOW6jKOg0c4nkT68R1J9Q9few8b6X9V2dlviCh0cwqLsM1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6btzlXwdNmTDYz8tGpsa9GtlGCP8+MJEyAjs/cTaxs4=;
	b=t0ncBqrS7PTiqb8vdcYa6wH2n/QrZb2a1R5WGtUkGQDIn3r1uy99AFVr7Oqpo3THfkFR
	 yt8JIrpffi0eW0SCVgbpGteqRfRLtrL9ZLfeczSQuOQZc98C7sxL+v8u9Vx4DUEElnG75
	 IO6sQvEtFid6ZNyJlxI5FT+nqK9KzoDpR74dbt+of49wYaStrXWSKIaZ4AKxK0sisux1E
	 wKZdl03ccr1vvM+8TKs1qXl4jUkzkNaZU3eXbPnlRtrIcoHFwk6p1nhA045jddFMw1aL6
	 0QQBFZnTE5M7ZWWYpnv8qZreC8UeS8kUvovmoIbBcTIcUuM8udqOEVDC9CaAKsagNKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKhYdWX9;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8F0606A6B4
	for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 08:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D8F0606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKhYdWX9
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so89313eec.1
        for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 00:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322369; x=1797927169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6btzlXwdNmTDYz8tGpsa9GtlGCP8+MJEyAjs/cTaxs4=;
        b=AKhYdWX9FchYIWQTPvMTwDXEbXPLEtOnf8rw5vnuYN+/lVdQvY8fR4JQphXh0aAhhf
         xQVAiZXCZZq8/Wx4JFnhqPBKrovJEVOlXYLV+du/fsWoU69y0uFXXCMMiOyqr3LUqetT
         SH1/1x4epU65WFXLmQ+BQEIg2oZPepuZQL4JO3badk9wteTsRB7MVqb0lHZ8VwgTPFBY
         hJNM70pJafKAHWl1w6TihQ4zYkSLVPPqJZBAxZbfsi+Pc9yZqL2B78OgRppH9scH5IUG
         mfi9e/M2p8vHZ/9/l+lRm5vahvTjF9D1t2F8jWEl6KcTH8FuorqU6dtdIfcjXk1k1ZzG
         mCEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322369; x=1797927169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6btzlXwdNmTDYz8tGpsa9GtlGCP8+MJEyAjs/cTaxs4=;
        b=rqyHoOtqhrTWeiTxhUyiKfqqu7pBljvUke8i/pldwllH/3sR0IlxAP7pKRGD+kGxHU
         sE3v7R4dGALZ63HlhUcBssq8wrq7b+Hq2tYvWC0DREOJD7YAKaVfShlf9Z1LMEKeZvLk
         LzKq0JMTfKJ+9Pxbw0Ti4YM4xE2tyT7bMVC9pF605ekjaXtNENFCY/jdNSKM0qCwRmF9
         GlWmxN1BKXAp4YbAeFAxP1h3LZ8jtnC6j0L//Juh2JhQIThQlpTtROL3x7Ttw0Q2ixnV
         YkPJG60nydpocJqZ4UHaxhjVZ/ETvqhWYjaJ1mSKDNvdvqoJUHwIX14O1r9cRMEYUXiQ
         0Q/g==
X-Forwarded-Encrypted: i=1; AL+hErElMQME5OwI8IVwVrIYVzjNuQvphxrXxFIPjbnfHlJhPJFNjFAngyES/GQ2mq4bcHOyWt4EmHy6qsWe@vger.kernel.org
X-Gm-Message-State: AB4q+uH8ShBT2osRpKZ7aXIqwNPOou7OusaW8scSENqVK1hA3XX61zoi
	4S/gluNBjJzFUBtQW8oT34cS94KEq7E9Ir28c9IbIjpdfsuMFMi1lWB4
X-Gm-Gg: AZFdTZfUDEml+2wnBDph5aR+V70mbzjCABa43UfRxTOdJl6dYFK6y7NVO/94JD3jIY7
	pR3J3xM1nEugAuNhH2L1UhJ9LExiIwlN+U3aQ/uP/rurkwSuitBNAeWeRhPxYugbmpPX6/p44fE
	kMFpL3PjLQeElqV6nOjvIWI3R/Tr3aLTglh2aS6uUoAQN43T1MTUp1rwaJkruy6e0C2bMWxoVyT
	7SVMkgfBYN1UeJYab1QKpa8ISCZBR/SacwoZ66fO7a0Fy/BPeuLwnHWVSipCpLt9jDAaCyIKeZP
	R2kzCYKQt/X8VPAoRwa0j8kB4VazzoVSfIoKdMt4mp1Np2Y50iU8e8qBHqliDK3VWTF8gWv/T6h
	1kxwvVxMbN4ItcC0j1iEqvgoCV94wpLq7DAcGywx5ueO4euCxIOgjiSUIXS1Ng9GOqMDo1PmMCy
	stb3wLQl6yJscXtwQe2bWvc6cCivZYbP0hmvfesjrjRRdSO04+TI9E9ZINNO1TG+F0lN8D0Dm6I
	j3fnpYTyZ3I0yYbOJwG2+KEynQw0C7jk7h+DFJi9u43o0HEPazxc7nla5h6kCqs6tBs7BamLPIR
	CPi16AIFywn/9wQwkkgYSfnJSXknPZuzCj77kA7+O5DHkhCYAM+vaIshsOR9/2wFtq2sW7LhzPl
	VIB2y2EFhN5b5nP+lHmDPSmCQFtWsC/u+P469yTnhGP5JON9uhvT68f+raeI=
X-Received: by 2002:a05:7301:5f06:b0:386:95e7:8497 with SMTP id 5a478bee46e88-38a40ba74b3mr2018892eec.28.1797322368955;
        Tue, 15 Dec 2026 00:12:48 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:48 -0800 (PST)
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
Subject: [PATCH v5 3/9] filelock: block new delegations after a recalled one is removed
Date: Tue, 15 Dec 2026 08:12:25 +0000
Message-ID: <20261215081231.96219-4-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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

When a breaking delegation is removed, record its inode in the shared
bloom filters before clearing the pending break. Check the filters
before adding a new delegation, nfsd's included, so a recall on either
side blocks the other. Both operations hold the inode's flc_lock, so the
new grant cannot slip between removal and lookup.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 3435f012195b..640117dad3ca 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1629,6 +1629,9 @@ int lease_modify(struct file_lease *fl, int arg, struct list_head *dispose)
 
 	if (error)
 		return error;
+	if (arg == F_UNLCK && (fl->c.flc_flags & FL_DELEG) &&
+	    lease_breaking(fl))
+		block_delegations(delegation_hash(file_inode(fl->c.flc_file)));
 	lease_clear_pending(fl, arg);
 	locks_wake_up_blocks(&fl->c);
 	if (arg == F_UNLCK) {
@@ -2089,6 +2092,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 		goto out_setup;
 	}
 
+	if (is_deleg && delegation_blocked(inode))
+		goto out;
+
 	error = -EINVAL;
 	if (!leases_enable)
 		goto out;
-- 
2.43.0

