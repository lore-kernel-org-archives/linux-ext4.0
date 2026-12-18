Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590649;
	b=MWFF/sGOS4R/1b21sG2yiOh4IWmZPM06Mer8ShZkhMuaGohoGJJVh17+2S9BTfeTuolq
	 22RISiW8MZ1v5L266RWqJnzqrc6qxGV+TdxPiBNIakVadWlN65pwTaAsJ0D2lSky+kEEl
	 kLQyfYQ8YMfjG2T74T6QQ+a/qDGZLpjQW62jlsJCQrkfS2A11gIJbZHnToYSR80+/PzA3
	 d/dakBHC4x3EgxKBj1VOkwexSknbWB9GYB9iiGEdqucl+uG/Ah6uYHuaqk8qnUXvpH4KG
	 cxDvzZByLa2wFQENGFViwql7oYjrOAF+QL1O0p7w4OyYIguZBKQeEdiNWOF0N+/4wdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6bVu5Ty7NJWPtDdkZtPUW0rYxttZArph6dJION/dLV8=;
	b=0qGUahyVxAGPnTQw0cuGViH9CEJPPqWXAN9Xx1oT4kokTOy93QXl3ES0vi0wNuQYscuC
	 GM7XVAapsqkolUr2tQG8+0/T3AJKuxz4DgZgI6VxCBJ+uxWVJhHhFbUNYmRSoosVjPjR+
	 iby4Y8/KhQzaxpn+TyrUzwNlVf9nOsDx9mH9zfpVM/nL2Vd7HQzT5LJJQ/tN7LQdg/KMY
	 VwFnslocxE5kutx2ALaAKJ8ZficzfAP+CIzQws0a3kj45FEAsbuX8lMp1bYjMbyycg7m/
	 AEQZKAZdKLmDSEZM36wTn+z7avON+bAnJT6irHE2kmzqJyjo6gpirACPqPBUKX+TLGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/bfEJ8S";
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A32606A6BB
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A32606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/bfEJ8S
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-389ac2a1c91so153369eec.0
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:44:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797590648; x=1798195448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6bVu5Ty7NJWPtDdkZtPUW0rYxttZArph6dJION/dLV8=;
        b=e/bfEJ8SMBfmgYNDGlKbRqyTTyer2gl76CRvUarabd2pqHLIMohntEcSLaGg2MsPss
         ZSCWC28/OAn6lAiD9uocoi02aI5AepxI4MwBcYy/O2FSpT5GI1T0pxSyOpKsiG4x9fyX
         XZQvTZxq9iwC/M4LMh6tHDJghl3H5ScHzk3YOziLag2ykc9guTiVNZjT7pP5QxI48eeT
         CefYsAMaJWduqYMQfJrn7aAaSayXA8yczEKCMXAo4yBc8OvsUDbFlaNgIpNlPg504PKm
         /LHJLj4BPhMnWMtNi8IFV/W4th7UMJhD3wS698mxNpkPQ6dkfLl7cPp6xgSIJCssegdC
         BqVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590648; x=1798195448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6bVu5Ty7NJWPtDdkZtPUW0rYxttZArph6dJION/dLV8=;
        b=2s5uZvPgnANffipM1GrQ+MixGejmDq/K2XQlJ6YAnj1wH47+wtIU7Zo2vbNRMo2dSC
         13WzA76YHzkhTCDdKtDoMcecT56lHFlVBJpwwYd0JJp+K1mts1CPsbzxiIC3WRfXEVB+
         NOkG8HLYGD5CX4tsSR6z1U2PenQAi/m7b/rKorKyBO/TZ0uU10v5448ieIzN5kNLIODS
         zO1TzhpQhuHVSkLUcN8jHBMOhlg40or54GBzEEX622MdhhesAA6SlTyatxzEODndv4cc
         Q8uQByle2+lYlhj8M421jq/oLdQ4E8SQvxE//ZU+pYvz20ZOWyRe6E7hgy8jLgkdfrYQ
         dLrA==
X-Forwarded-Encrypted: i=1; AL+hErEgSsnKqNNIY1PSiKtyZAPBfjfxH6p7VDPPST/0oTzm6/rsyfl1Zi/Cw/Mdohjk7ClbgJb+fNm548Xi@vger.kernel.org
X-Gm-Message-State: AB4q+uEpI/bnIo9/ZbZwE9GZ2KPUJ2bRtAOZnfKfoYkh02pwWxI3Vmi/
	t2gtHkFcoMhO3x0T/n7axpzYxXsOPGIFoJquMbi078HTNkK4D7pTGAbf6ynjZwBFbx8=
X-Gm-Gg: AZFdTZdJaCJfgNTapj2k+2IIztGm14C3W3pVswCfhEXQdOOs8rG6Go6WwEnBv1REekY
	spGxpc8QK9xHHgS/QzCWww1Ko/oIfnonG0kSuaQM2sxR8kTeEj9/V8HuyiNVy1bZjQ/5r4tKL2o
	yG0hUuZIXq99RlTXirUlQEKmT1HPDDqLYlMcet9EioDJDNrxHvH9c6E0ybanqtm64lP53fJLzgw
	52SH1s+H7lKDN3FZidIirusNVoQZ307VI+71OPwLxtBdC24IW4ZUwg4qtnKAGyCkLV86Zt9aViu
	Mw4I+00z6FfDh/vLhadLnOc4FQqOQZFlpmsUIqohynvhK5EQH5uYjnIrn6+21IxfR1ac9ukyvAE
	Cy+BPZlWH0JYO8hjTk2ZR6pphzQMLfek3bAjfz2i+SZDmtSYHTky2o6K1PvsSJ7SJ2AwAKFDsNQ
	1z7fFqBUnxLxXw0LHxGiePWoZtBIRduFiw8/EKqvHoCaYOv1BXfNv/ElK4zvChRiVYd4ticVx3m
	uPDWtqOxvRE4Y13mVMQI2rFu6uElPCwl8sDf1vUtm4KE6ZYvAGinQoIpRhPDCOK61t4I34Qc/uF
	m1vlHgyKYjJt9jyfQVFO56AUswrHWD0S0QXEwwoMzl3UnwjJUqdsCHb3BGVkw5uOiI6h4Q+gcx4
	tQMHKU6mJ4NsFWO1hRCRS63mSaTPeSvcIySQFjU4aw0ndK7T614PEGlfDIJE=
X-Received: by 2002:a05:7300:fd07:b0:36f:202c:48 with SMTP id 5a478bee46e88-38a84d759b9mr2199650eec.14.1797590648457;
        Fri, 18 Dec 2026 02:44:08 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm21884803eec.18.2026.12.18.02.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:44:08 -0800 (PST)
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
Subject: [PATCH v7 04/10] filelock: reject changes to delegations pending unlock
Date: Fri, 18 Dec 2026 10:43:49 +0000
Message-ID: <20261218104355.47010-5-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218104355.47010-1-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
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

generic_add_lease() lets a holder change a lease it already owns before
checking whether a new delegation is blocked. A holder can use that
path to change a delegation marked FL_UNLOCK_PENDING while a VFS
operation waits for its return. Each change wakes the waiting operation
without removing the delegation, so it goes back to waiting and can
wait for another lease break time.

Return -EAGAIN for changes to such a delegation. F_UNLCK still takes
the removal path, which records its key before clearing the pending
break.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index c812316fe207..18242eea32e4 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -2099,6 +2099,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	}
 
 	if (my_fl != NULL) {
+		if ((my_fl->c.flc_flags & FL_DELEG) &&
+		    (my_fl->c.flc_flags & FL_UNLOCK_PENDING))
+			goto out;
 		lease = my_fl;
 		error = lease->fl_lmops->lm_change(lease, arg, &dispose);
 		if (error)
-- 
2.43.0

