Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890118;
	b=BFITyetIvWyf5t/ameGPgREiS8qEzszrN64IX7waXE0FU9YNJKmquwU9ZjXrozeySr7j
	 uvlVNSOp8xPv2iA9FbuGYHJpaoyYm95+qCJN0ctt16WUJ9TfMmk+KXotUSNMoj1rVVL4c
	 6oy4DJnuDZwo9xn/f7PIYKyetMonagvq2pM+osNUtwKqBHWpkPmpVlz9JFAaZ7hln3+WH
	 4cQq6IVcIBnPiTdYqIPaCyTbCKargc7FQcKjuOkfJBlYZA6KioDi49CNgD/SzSpTIBMzE
	 t1Z0NjVHvSoqDaHXuuAHQhtkjQ23et2+ngCJIjHI5FXz0GlqR2kchlCnHYVYX92I31Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tw+rBsv+qJyvzU0I+WkcWmiMsUx5SeiRNVC2ad7GNEY=;
	b=naY4xw5/xVrN9IBREbIjXHLWttqnCH6Qj/cch6CpSZmUyM4JZnly6jurA1c/Ep9KTOcR
	 P73zTzWPkKl91AW0jRGIhbboODP/xhYvWnx4Ho1NqeEpeEbhJsjKcnzLSvZRyLk1ZCk64
	 qsXndwJBUe+bN+IturzASjsip90hy6vdPPlqwmMu3q6lDfviyyDqBr9GDqGAngYg95Gu7
	 gfOty/0lmqwu4feeMFqp9jDX020mwhvGAyavhZk05b1F0vNRHqmiMlmH+072JOQgqcZG2
	 nBsPcH4fr1tOKcnCl2w+rZ1IUbY66d+0EUI4F003GH9r6UQZRL7CRZT2RPade9L5nsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVHqJTz5;
	arc=none smtp.remote-ip=74.125.227.202
Received: from mail-pi2-f10.google.com (mail-pi2-f10.google.com [74.125.227.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131BB606A32E
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 08:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 131BB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVHqJTz5
Received: by mail-pi2-f10.google.com with SMTP id 41be03b00d2f7-ce116651417so830592a12.0
        for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 00:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890117; x=1797494917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tw+rBsv+qJyvzU0I+WkcWmiMsUx5SeiRNVC2ad7GNEY=;
        b=MVHqJTz5sj5OEoiTCh9/IJBZd1YN7VLvHDbXtjfdsjsLmacyzP2+ddpSc2PPuaU4z9
         pljwI4FiKV16DOcVVZJTmuQiA7wDsVgtwNx4oZ2oPjMTrQmdDMsp15KTIMNggzupDvt8
         sFmcmXebJ5SzB+hIgKUKQJtWbmHUYH156WVvMN/l1IC2HBaBatqNwQllc8WMMXYr6wa4
         DkG4MCI7PCfLYYfVXGNDSzYoP9IyR1oSz6XqMHo1z9Vyupl9OBSbxxgefMpDg9Be1plo
         6p74rg7jtB5WMuLLN5zXwyEeIcgjn/cNCVHUyC0WuvAgvMoqGjHjWRCPVTDa7gwZCS3J
         jnLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890117; x=1797494917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tw+rBsv+qJyvzU0I+WkcWmiMsUx5SeiRNVC2ad7GNEY=;
        b=GeiCTmPMM830UVYerKVRf71GsCsJokFJcQ8boWgtXdtiFJ51UtKBrhjjLqEHzMU5X8
         y3+ZnZhSau3bIxty/ZF/aHwzQNKyeZ2eTxTU4n6GmnhY9rhYCKuc/0ZWhRsl1cEgeqFV
         e+8Jao2HnZ5TMxQQt/YVqaRZtHFwjgwWbOdo9zFAkwqHVtryWINmiIvuDurGCmGkvMT8
         Ej3zNE0P1sfpngaRoJyTX9IC3Um3ORCen6+yu5EHdnRbZIwz3vrXE2y2ny8YKfRob1Qs
         tr/aOIC01kTAGwO/TR4Nv/THg77PnZ72oGrXFesFUPOR/jWElTaryW9AQkeIwfOrZSsd
         1i0w==
X-Gm-Message-State: APuU4Z/8mplms3FadMbuszbhupzC7xwca/Iu6TGHNyJHU4bCYPMqVDaO
	YKLGGyYWNm9OQTNtLGfkZUIhxHG46Voxjqo5bdqGwG/y/TbFv1wUwvfFXmme6+RHrfCzhA==
X-Gm-Gg: AZFdTZdIhM9hYDeyOyipDr4Dwif7A+lUU70pAS57fnEeNHXZZtDc80qtlnyoVf5444O
	JJwOb6s9RhntST9g23QlU7Ai95TcyUAqYC2SbCH+gHDRGV7GoZbUlKKHPoN9qrnYCk4XZwFCV7R
	Iav7NMxdxBdKFhAw/oSVSWlAYxtFOUYzQKC4QWckhsp4mePBPbJkLcMfJ59Lrjf3vURXokvxxRT
	wRDBsCe6ztVrhm/PXkJWPL0RdbBPJ+faOd8nGyvZQ+KodQC7COMmmeiYv/5QHYFMV9WjcUlhvxl
	q95qUuq4CRls7Qq2P3tvXe9MEoP/47VuntWPnk7aFwG8f2Rlu04/JsY6shDbXzSg+50CJUbX9fB
	YPHrjgBxj/eNFTM06NL3DBQmw3R6Viu6o6dNdbMwP4ZEuYQ1ASUh+HUkXOA4/iuMdqqwRtsUHjl
	qAfZaTzvwus2MmX4iWQjMfxyptLWFfCZydQ8p/5IcCstaSK/XOt6RfACshPmMWf0wsEL18pOIrS
	k6XwowqyMSRXrQ4DVhwbDPxBgTsJl0TjltRoI6J0/AHe+Zwy4JcbEOzahz2kgfvc9StNj5483Wa
	uMbTKPHrvixNVlQYO5XKjn3wUAo5CHB4K3PTNwaYfw==
X-Received: by 2002:a05:6a20:2d2a:b0:3e2:b87a:9cf with SMTP id adf61e73a8af0-41c5c9a0bbamr6591152637.68.1796890117230;
        Thu, 10 Dec 2026 00:08:37 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474f4casm2984963a12.25.2026.12.10.00.08.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:08:36 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH 1/2] ext4: don't lose the split error when restoring the extent length
Date: Thu, 10 Dec 2026 08:08:29 +0000
Message-Id: <20261210080830.538569-2-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210080830.538569-1-yifeichu24@gmail.com>
References: <20261210080830.538569-1-yifeichu24@gmail.com>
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

ext4_split_extent_at() truncates the extent and dirties the inode before
inserting the second half.  When that first ext4_ext_dirty() fails, it
jumps to fix_extent_len, restores ee_len and dirties the inode again, but
stores the return value of that second call into @err, replacing the error
that made it take the recovery path.

If the second dirtying succeeds, @err and @insert_err are both zero, so
the "if (err || insert_err)" check at the out label does not trigger and a
valid path is returned although the extent was not split.  The callers
then continue as if the split had happened: ext4_split_convert_extents()
converts the range it finds in the tree.

The kunit test added by the next patch checks the two things a caller
depends on: ext4_split_convert_extents() reports -EIO, and the extent
starting at EXT_DATA_LBLK keeps its original length.  With the fix
removed, the same test observes err 0 and a length of one block instead,
i.e. a truncated extent is reported as a successful split.

Keep the first error: the split did not happen and the caller has to know
that.  Hitting this needs the first write-back to fail while the second
one succeeds, which is why the regression test forces exactly that
sequence through the kunit dirty stub instead of relying on a real
failure.

Fixes: 093a088b7635 ("ext4: ENOSPC error handling for writing to an uninitialized extent")
Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

---
 fs/ext4/extents.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 125f628..3ac3a29 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3199,7 +3199,7 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 	struct ext4_extent *ex, newex, orig_ex;
 	struct ext4_extent *ex2 = NULL;
 	unsigned int ee_len, depth;
-	int err = 0, insert_err = 0, is_unwrit = 0;
+	int err = 0, insert_err = 0, is_unwrit = 0, restore_err = 0;
 
 	/* Do not cache extents that are in the process of being modified. */
 	flags |= EXT4_EX_NOCACHE;
@@ -3289,7 +3289,16 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 
 fix_extent_len:
 	ex->ee_len = orig_ex.ee_len;
-	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
+	/*
+	 * Restoring the length is best effort, but the failure that made us
+	 * restore it must not be lost: if this write-back succeeds while a
+	 * previous error is pending, a valid path would be returned although
+	 * the extent is back at its original length, and the caller would go
+	 * on and convert or zeroout a range it never prepared.
+	 */
+	restore_err = ext4_ext_dirty(handle, inode, path + path->p_depth);
+	if (!err)
+		err = restore_err;
 out:
 	if (err || insert_err) {
 		ext4_free_ext_path(path);
