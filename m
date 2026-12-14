Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253535;
	b=p4YcbDNpl7dfJ7Hx+Oa+FGoYQICNV8Dsm853a+sxgGP3Do0eAhodn+ytCbI1VutYTte6
	 gwPhn2UPa6bk4h+Zy7pc/Nt1RYcWYCORZPyYU+mln2ndP60brv9IQvEIj9ZXUCP+rqHWb
	 hBUgAZykdZ+GC+Lrq3yjcO91mrxTJyhr97lZ0LxiwkvaQ4tO2r/8zWaPsvn+8kryanoDh
	 mIF0N/ESA3FNIwDL17KOZV3jGZDOtHmfRJWzSD4RMyzFOt/1H2nV8wUIFls67gv9J4U0P
	 HYetPP3TLEE+ngQ+iiN4OHk2bRzq7eFM8R25o8/rHF1NdTb8Xfw5qqBfhTrq+eAk7Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HG3AQy+UrTzuQhoFUDjzZ8LPWiDJNlfvSvYTgzIOilo=;
	b=ZhLXEpG3xEMNLX5rqZH+Xd9+GiOe4IrU4R1e6qzqfqY2WzQxVloA3vXREwBgkg0meJZ/
	 xf/dkWDZlMZM90evR/gpewc7s+TLgaGf5H64PykhTLmoXXYgOnLXSVnZPclvdNZrtajtf
	 +VTPioyy7ugVXLcPecyy5s9VfYjMQRdlgpbL0TiMtXWytPVrpPnSNhpq0D0ota0RtiMZv
	 srSw266IiimKBYS0TTgs3wsUewqBCp4PFVkPa9SuEwAGgJmRxqfN2h6geH/iodajYei1+
	 JJHBVg7H4CLJ0GHp/eozJDuz5C/d6XcjfD7GuYTAx+lP2lIpzs5UWkzgBwcgX+S7qjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=QLRtaz4y;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10617606A31D
	for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 13:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10617606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=QLRtaz4y
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd84544573so7003865e9.0
        for <linux-ext4@vger.kernel.org>; Mon, 14 Dec 2026 05:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797253533; x=1797858333; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HG3AQy+UrTzuQhoFUDjzZ8LPWiDJNlfvSvYTgzIOilo=;
        b=QLRtaz4y6TmtDhMMEVJlMA5pi9xH5KV0P5z7wOXyQiFtV4dhXuy2wYgV7o4VWbSx6x
         oMwI8iaOcTYxBWXTDHzvmL2NWhBckE7Mr26cC4S6YUN7gJKV92M0j+7jZw94JKcxYuX4
         wztu0OcHB1ET0fDpsGYjMJa/9Gk24Woh3CpJWxo3gBgiVq+GJz6pUnVdMJ5t8IX9av3z
         7/iMLBk7dJJa3Jxh2VhK7senC7lFpa+XpzlwrZllCpFX3lPV3XJ8Yrie5mI/7VVp+z14
         bckFAFWuCTVCx5HiQIxSd/PrGZ7u6vJk1XXWn6LfMtZxNGtByqkrxpILOG1gJ+oo956A
         V8bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253533; x=1797858333;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HG3AQy+UrTzuQhoFUDjzZ8LPWiDJNlfvSvYTgzIOilo=;
        b=JmtVFKC/eY8AyOnFkoTA4GFy84niv/5syiZ1HrRef3PqDNouiXQ2GHdFmpL6KVcAgk
         aImPY2aW1WbR6HvqfO/5Br772lnbs1gZE1Q9oVqP4D90ztWMrSsPHBvl51m2J21al6oe
         yU6ojMaUvVUNmMJBCiuhPiXiJEeh3uYeORzJrlJakBm4moca6H49qpcJrnpw1y3iA56x
         qTOab615Oz/vb0SJqXjvS+VYed+IZ4CqVj75rmBOWiWcceYcM8ECpxJE3V+owRMFk+Be
         1F8pe+SYpV3iSKFYkrnJI9k4YM7YnV6AnSI05H29NWkDEEy7TquPJ1lFyKzBjTxkt8Qv
         +jiA==
X-Forwarded-Encrypted: i=1; AL+hErEUqxFMkTZMxm1RiNGr3y0OWJ2i5GeHq3lD3EtIoCtVIGTgYFlbhwS9Uvm30rTtTrDPdI2zrRrjKyYK@vger.kernel.org
X-Gm-Message-State: APuU4Z/DR597Hx6puazy2SIhPQQPeFo4HGQknV03YE5CPSvcJk9meofM
	N4QZCtxHGmAA/Gp7Kz09PObqrYD4LBheTvEHJtkxrjOb5PrrlIHo1FQUT7o6oQ3johQ=
X-Gm-Gg: AZFdTZfaX7mPhEju0POcmiXh9WSBKwEfh7QKKVkw7mleueNlvUYjnPpU97VeJrNU/qL
	6KMok6JqJE8Dd9zHiikhDdgSVLbTK78jgt+WWMa7mHM0d8awHrbFPBDcNyAkHfvEvbB1miEWSRh
	0gFG2qTHG9E2hqaRRGokJiSYgB4xp5yT23gtrlP0JXFjVox5zr5vL77zdwekCkvVA4pSx7bVPE0
	4Wn9H2NwtmeUWJRf4LS1GXPNozhuBa4HlXJIEG4y7SOlvr7D4GtTx14N03fhTLzK6wXn7K0FL7s
	pbwIlTPuxxhLTxMvON3BZTu6Er+5H8cXNdtZBu/LAXuBKXDcJG17ecoPL4vrP5c0UJhaV9H+2Vl
	G0mcpzz2e2NdJagpC9v01ewsrEWePqVaXwJDZECwBDJEK8ldIQVmBxRzkmJmIPmeqfxSCp0t84+
	vSVnfm/Eh/F80NIty9YEyXi/Vtd1PJM35YDD+zjMl9uuro3VOQGIqKqyKLh5UiNzExlviwR6+zM
	ZZ/mL4G3g/cGjuQ8dAgmvQzljz2zbZ4Jub4IQN3VGifI+SGdj8zUmrL/u+fKKZ3hKzRCsZZJq2q
	4bnwjM2a1H9c+rX9JXgTUc77rLMzxDcqvN9xUjEdxgFSag==
X-Received: by 2002:a05:600c:6209:b0:49f:ce78:356d with SMTP id 5b1f17b1804b1-4bc34d7381emr112635015e9.30.1797253533066;
        Mon, 14 Dec 2026 05:05:33 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd819962f1sm74423195e9.4.2026.12.14.05.05.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:05:32 -0800 (PST)
From: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: Deepanshu Kartikey <kartikey406@gmail.com>,
	Arbab Haider <arbabhaider649@gmail.com>,
	Qing Zhang <diasyzhangqing@gmail.com>,
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
Subject: [PATCH v2 0/8] ext4: fix data loss in inline data conversion of regular files
Date: Mon, 14 Dec 2026 14:05:18 +0100
Message-ID: <20261214130526.1892040-1-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converting a regular file's inline data to a block journals the data as
metadata, and a later checkpoint can overwrite the file's newer writes
with that stale copy.  Since ed9356a30e59, every truncate that grows an
inline file does this.

As Jan suggested on v1, regular files now use the existing helper
ext4_convert_inline_data_to_extent() (patch 5).  Patches 3 and 4 first
fix that helper: it lost data when mapping block 0 failed, and did not
retry on -EAGAIN.  Patch 1 is my earlier checksum fix [1], which the
restore in patch 3 needs; patch 4 is my earlier -EAGAIN fix [2].  Both
keep Jan's Reviewed-by.  The rest are KUnit updates.

Qing Zhang's jinode fix [3] is independent and fixes a separate crash
on the same truncate path.  Arbab Haider's race fixes [4] conflict with
patches 3 and 5; the MAY_INLINE_DATA race he fixes in the old
conversion now applies to this helper too.

Tested in QEMU: the reproducers in patches 1, 3 and 5, kvm-xfstests
ext4/inline -g auto (no new failures; generic/393 now passes), and
KUnit after each patch.

AI assistance: Claude Opus via OpenCode analysed the bugs and wrote the
fixes, KUnit test changes, changelogs and tests.  I reviewed the code
and tests, ran the tests myself and checked the results by hand.

v1: https://lore.kernel.org/linux-ext4/20261126201258.1553196-1-petr.vanek@e2b.dev/

[1] https://lore.kernel.org/linux-ext4/20261125143841.928615-1-petr.vanek@e2b.dev/
[2] https://lore.kernel.org/linux-ext4/20261130094048.1869586-1-petr.vanek@e2b.dev/
[3] https://lore.kernel.org/linux-ext4/20261116054424.62067-1-diasyzhang@tencent.com/
[4] https://lore.kernel.org/linux-ext4/20261126070748.272109-2-arbabhaider649@gmail.com/

Petr Vaněk (8):
  ext4: recompute the inode checksum after restoring inline data
  ext4: drop KUnit checks tied to how inline data conversion fails
  ext4: restore inline data when converting it to an extent fails
  ext4: retry inline data conversion on -EAGAIN
  ext4: convert regular file inline data through the page cache
  ext4: test that a failed inline data conversion keeps the inline data
  ext4: test that inline data conversion retries on -EAGAIN
  ext4: test inline data conversion through the page cache

 fs/ext4/inline-test.c | 143 ++++++++++++++++++++++++++++++++++--------
 fs/ext4/inline.c      |  65 +++++++++++++------
 2 files changed, 164 insertions(+), 44 deletions(-)


base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.56.1

