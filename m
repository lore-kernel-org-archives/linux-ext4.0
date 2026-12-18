Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580321;
	b=IHvb7U+N8fJOA/Xmt5fU7A1my4Myn/3BcWicI5qeiS7IHFEFMm82b4dIHDmXJSiszHKZ
	 kXF2vdBoPAFJhd5xeosm3BlKE2PMjfx8C2yzuG+oy4vgM4vP+0LREK9lbhYWi2qSFw0lq
	 u27e/KSjAJkxgL7rdSKYt+fL1VpHpgtCpnaiznJ5H+K1JD8dCkkGYIdAVOvQK/I4yn8Bm
	 +JRUfscBi8S6lgRyNKg/lV9N5WtvpA+8RRcxQpGbpUOwWJSIWrqQk/XV5kZmIqkNIwwfv
	 t8X5lBx1pX3I4OUhyPHYh7XuvJ/2ObB/BIDNRV1mCfhZixF3KuyxyFQdJYznusBgyGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=piyiHwD9U0tX/NJe3LmPwj0x29d6pSvZESF+J/HrBHQ=;
	b=MXfTvgXE1hkZul7M38xt6I2oAsfA5lPByJQSDUFyNB+4rVEuKaQK/7qc+1rpb4pkwiYF
	 1Ust2EVXQ/4ZlLKOPkBAN93s2KYePiDQMNiqJikf4xWCmfZ1ojFFf/pBZniYbpMvr2MAY
	 xWoYpgXT3xk2LIPZh9go/t6n+YRNW8ke9L52W7j6i6YO9AEbW91XWFCDbGWdHw9aaOxGC
	 vAGiJewOo+Bf2n57n5ecOMHhigSm5SqJGqdcWjUSBFy8ELTvYg+TpnXlIgyMDFdWJcynz
	 fj2QYp5y6bjh851+/wThogV30jim2U0kTrlkrdIo5M+af0CRKvVhebNRtVj54Gw0jYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="L/3utzkf";
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714AA606A32D
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 07:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 714AA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=L/3utzkf
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f05bc71e01so9738185ad.0
        for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 23:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797580320; x=1798185120; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=piyiHwD9U0tX/NJe3LmPwj0x29d6pSvZESF+J/HrBHQ=;
        b=L/3utzkfk6xEhUfMCRX7qSiCVgwfiBmn0S/TgiEuwfumJEj/p7OVBGT9koo9DxR6qG
         diDpFhEzA6e89Y8EzX3AcPTZt8335yN3bFGphSIVAeaB9byY/WioPyju6QoxoCGv18r1
         hh3RJDOZoGYYFJdIcGd8CunP6G+hztm0t8nDVc8O9A/VIzCKpZocKamBe2LOehN8h2j7
         Ryp8Lc+RAQxO5e30IfB6Yi8bNok+HpZ3EneoRVjy/HxB6JNkJ542YSkEsEaPaaDXazfP
         aWFO0NiBHt+NQ4JzWF0AvMbRikCH0B57Ymg7sP+3c6EknBeG9Y4lIgfa6mMNuHz8Uz6y
         OwoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580320; x=1798185120;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=piyiHwD9U0tX/NJe3LmPwj0x29d6pSvZESF+J/HrBHQ=;
        b=PSXvjA1C+vMsETXBefcN5suQ3EWjon3ptxKWmeqNxux8uLSSg4lGnrxJXkHurXwDam
         uueGOWVFZBycOvMccF9kITfN5Q8xvSiq2t8n+dbvrj7RD1cKI1ZFyo53GMiMIrVGdCsj
         z05tqf6DGylOzs+wMgguqPECVyvb6wcsSUpusP/UcSTGAy8TBaxGRVZaTYNK3Bwv/YBM
         6m0eWusf6g+0UkizK8AE/14T2k8fuxMyVahr+tmigj1hdC8VwhTqBcYN96H31DV/7cbk
         fR2iEZZHUJ/v3tLXJn38DqA2VJMvcuPTAUnIDALELwZSyV07TkFcZXK4zrSZZcfS+8KA
         YIzA==
X-Gm-Message-State: AB4q+uFTO1pUVA8Z1RO5zU7LRZqua6l2aaDXEiDuJQ0ifzXym84MdYJI
	Twg1Wjir8vlYEQ5Nh88vbTzHkJV7M2eombFMx+6Zv1MjCQDt8Jld1nPoPkuRfZuuEB520YQykgP
	8PPkNwh4=
X-Gm-Gg: AZFdTZd6pC4AtL8IPjxGBe/W3UFiIsNXVhIXLnK6Rke1Mv63OXR+v0fu9OARKpHvalj
	7MoGKSh0M9nCEkbeYouMYSmXBw3eqTwemRDLRqfXB5cLDl7AMJpSOG1KWWZkux0drXz2R8JFIbK
	y1Zb6TYnoXlgLGJKYK1FSqYkKhiJzmgQ0vedvRv14vZydIHQR6N4k1ag0DdLWg+q3WMqUJIH+m9
	5MMDz/Xz8EKwkgkjTTYkMTgYq7yxglWZjYHKhiXWtNy1q/jxWu6Kc2eDwGnKkfd6J5GViuj16Jb
	57g3U5+jApJCN/zFy/E8X79LBlfIkY33BM0WYLiD3ZOsvX/AhdEt/jPRuJb+MspWRXDTYAjc8xN
	q15mEQrJ66V0rN3FxN1xsSSDfLVEXu/LbEMPGsYoGKyJSXLSHOHRYkVOmFt794KkPpFcjH5TjHo
	E0481tg4z9goIyaLwJloMt29baOcln/EUN2cbHMR8wbXzy0iKw8PRSBuiDcUmCC6zfrwgz3+dIY
	Z7P5PAaNwXBF8/L3QS+AZbDpjhBCN/2pVAlPQMFOJac13oKLHtjDEL2cEegEnsEEM8AEK/He4E7
	DJl9w8sJ4zhjcupYgiXn6MmOTw9aFv6SEEQJQKb9WyVRfz/4YVK1wbZ/
X-Received: by 2002:a17:903:2350:b0:2f5:3d6:8756 with SMTP id d9443c01a7336-2f548ed8e96mr43281825ad.51.1797580319730;
        Thu, 17 Dec 2026 23:51:59 -0800 (PST)
Received: from localhost ([116.132.239.173])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e395fsm94338385ad.3.2026.12.17.23.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:51:59 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [PATCH v2] ext4: reject page_mkwrite() in emergency state
Date: Fri, 18 Dec 2026 15:51:55 +0800
Message-Id: <20261218075155.2338518-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

ext4_file_mmap_prepare() already rejects new writable mappings once the
filesystem enters an emergency state (EXT4_FLAGS_SHUTDOWN or
EXT4_FLAGS_EMERGENCY_RO), but ext4_page_mkwrite() does not check
ext4_emergency_state().

If a process already holds a writable MAP_SHARED mapping before the
filesystem enters an emergency state, subsequent write faults can still
dirty folios: under delalloc, block_page_mkwrite() with
ext4_da_get_block_prep() neither checks ext4_emergency_state() nor
starts a journal handle; under nodelalloc, the fast path for already
mapped buffers returns VM_FAULT_LOCKED directly without starting a
journal handle.

Check ext4_emergency_state() right after sb_start_pagefault() in
ext4_page_mkwrite() and return VM_FAULT_SIGBUS. Checking after
sb_start_pagefault() also closes the race where a fault sleeps in
sb_start_pagefault() during ext4_force_shutdown(EXT4_GOING_FLAGS_DEFAULT)
and wakes up after EXT4_FLAGS_SHUTDOWN has been set and the filesystem
thawed.

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
Changes since v1:
- Move the ext4_emergency_state() check after sb_start_pagefault()
  (calling sb_end_pagefault() before returning VM_FAULT_SIGBUS) to close
  the freeze/thaw race with ext4_force_shutdown(EXT4_GOING_FLAGS_DEFAULT).

 fs/ext4/inode.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..936643a8f024 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -7989,6 +7989,10 @@ vm_fault_t ext4_page_mkwrite(struct vm_fault *vmf)
 		return VM_FAULT_SIGBUS;
 
 	sb_start_pagefault(inode->i_sb);
+	if (unlikely(ext4_emergency_state(inode->i_sb))) {
+		sb_end_pagefault(inode->i_sb);
+		return VM_FAULT_SIGBUS;
+	}
 	file_update_time(vma->vm_file);
 
 	filemap_invalidate_lock_shared(mapping);
-- 
2.39.5
