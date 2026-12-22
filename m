Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964482;
	b=yr25+HYiTYtDlE8MN0x/yUDNBNNgcYoP7S5wj9HZ+6c5RnWswUaUk9PZfICwK/FWx707
	 pQowY9d+UMVro5dRQ6MztYhbzNkdlOeeBjX4T7LugVCJ01Aq72DBJ3odvZbVQGPmDyZRJ
	 SNmly4dJwmMlcc+eE3vm5N8bQTA6dQuV8xQ5YLq3meteChUuRlQ0hQOXKNqhe+iX3Wrh4
	 mihI7v4zwLpeC9zEOVHxciNHbPxSPLuZlvtyhZQIyWAKZjVlnuF9+T4606VNQw5MNvTfU
	 GVOxpul8lNgq9pFeB5/BKvaEwewA2BkcPjqi2p1qII5QEqG7AcejImMao0YlC4VfA5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RO54puCQdPhiUYzuzp936l4Pu1dOc3JBOeO0Yx4ub+M=;
	b=z+1C/wxKBBK9ca3s18/pVVEINcZ6ugXjdc+H0w1WVI2rKy5bi1HPbqo+4neqYMBgoTAf
	 xaY4gCX+GvbTMr0+BY0D+Fgy10CqNhXcaW8uPRjWhbjwYxdOkUYAWudkeiL0Vm5b1Ioda
	 sYTpgTGRGlVlHtK2Pb0i6Is34TJpGwhMEO35kF8yyhDfVZELPmu2SBVTqrfaf39laTRYV
	 bHcLjzEWDudRxyuyV3lV+05LpkiWOr0hdt+GoukDBoB3SPAMy0PQV3X8PDqBtqIdtusch
	 uY4RND9d9alDF01G2+ZWahLz/D+55WVZ659X7uaE0FahKPwdxvAPmZz0l/dV7QDygpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hIkAZjcy;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1FC606A333
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 18:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C1FC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hIkAZjcy
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso853238c88.1
        for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 10:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797964481; x=1798569281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RO54puCQdPhiUYzuzp936l4Pu1dOc3JBOeO0Yx4ub+M=;
        b=hIkAZjcyZ9tngUgSm30jyqxwyZo6XU+DzWqWkhEofpXwbztks8ORTLkMkcHagu4pQo
         JUjrC7jhuD/VqeOUBiCuiU36StfLR9IJ6OnJQUob7y5IcXqasShZHnwk3wFSa8OXFDft
         0pSCT5JUzuNuM4wkWcleLmIl8SGf+YUEjVMpI+Mw2qAu4WNBaIFevvrINEEkEXaaPmoB
         OmIfnOqYK+Vcaf4ZC0iLviicQ9bQFSeVQB8G4ZkZHYuEuFn+exVWeIWIHpChwTQdzVzI
         xx01I2pPTPSrhOKwQAAqiJFr8pge4IyNEcH26rNhLjJWZEDV+c14362tz4Bjg47urFHu
         1B4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797964481; x=1798569281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RO54puCQdPhiUYzuzp936l4Pu1dOc3JBOeO0Yx4ub+M=;
        b=MmVJ0jhN5k6R/kbp1rV6t6nnvRrF1cisUYlovDvyAsKPE/UcE9RBnpK3qkrsBnpIms
         6idNjj9mZ13PzWBl+/BrkyFs2ogRbsWaAn5KzsoB1gjA4iyR4pns7Nd63hsrIwoUlL5R
         UcTosxMDF4HZb892Z17tJxBSvqCDh2qqPZRnxd/3XGbIzjmanlTXeRP4FS3URkIt5hRq
         HFnGTfVA+NeVoqg5matWuwD74egf2FQFRE/pwGCy536c4eDheWfgE/uV9ekr5pLPxtvb
         9hWo9S6Kg8IzOqbAFDvpTrR+tvJGSIbf3R1WwhKOb/S53daACX9FhUH/6/IYzfwcWXLV
         ogzQ==
X-Forwarded-Encrypted: i=1; AL+hErElikbf9YafKRr2cKiOgm1ReNylhIbQbQHYUYOgTYV3+6SIAIxcB6RqwO847FY2RnbXb7g6tIROeoyy@vger.kernel.org
X-Gm-Message-State: AB4q+uF3ldE2TXjb61n1pXVm3UkPzmZgtIHavYAsOp9DQ1EHLgie7L83
	OahT82dPuhw8rWa/IEPTdub8CC3hNwG2K3HzGUFaXVhfX0+wdTkvdZUw
X-Gm-Gg: AZFdTZd71f7+aBZaiYdr7szzreJEES43WUVDeezNQSIbVl1JS5keAjP3tAfw943UW0j
	ao8zVyNzpqEL/SJmywA4mwo3hYV4Jx+yVr/OTGk5dvikT6eyufRbrRuvOvymUxz0bT7MaV96Rm3
	VghXuzU8aYdYgcFG5K+WRBuE73WimcoG4cOVpTR+wysJYKciEPuGSRp6+WBpojQpAO6jATAqzuF
	LZFgrQv6HQu1XowuboVP2vhxsOoVg9oJsF5L7OrD/2jxW0xaz13ZqlGAL/dO6rkMW/wsVdrZPRh
	rfQbcwBL1MTLfyKJ5XSUOyQt1pFgdVp3Ihu7pGhugxWbI7VwoEfErMjcmdP+k9Zyd2Be6ThpLxJ
	SmtJAJNA+8fSyFTVlumLe+RS4g0nlhN0gwcROSrCjfk//Z6olqaptdM2kS8SV3Qlk8TpN7gzeu6
	5SsOFm7VS+Ldo8aWJFAXhJQpEpCzqwdgPDeEa9JE+r0EG0fuQ0ODS+dq5xuvL7jjJqAnFoxVrmS
	G3pYvwKd12jpIRIU/GXjp6GMlmRCXrjEvaKuD5xDM2ZGIUhc4Pn7vzA3T4Jm7booSnhwr+J5YaV
	EY4e8LNXTLi6tgxhgMgtJnv58pEfmMQqeMeNFf4xtYfztIK6yyBfBQ+g1S352J7xbqXEB1k7Hbl
	TPCA=
X-Received: by 2002:a05:7301:9f04:b0:389:d22b:8c52 with SMTP id 5a478bee46e88-38b1829d674mr4052768eec.13.1797964480498;
        Tue, 22 Dec 2026 10:34:40 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm34953468eec.16.2026.12.22.10.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:34:40 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Wenqing Liu <wenqingl277@gmail.com>,
	linux-ext4@vger.kernel.org
Subject: [PATCH] ext4: destroy percpu counters after their last user on failed mount
Date: Tue, 22 Dec 2026 18:34:23 +0000
Message-ID: <20261222183423.701621-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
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

An error during a mount can schedule s_sb_upd_work. If the mount then
fails, __ext4_fill_super() destroys the percpu counters at
failed_mount5, but flushes the work only later, in ext4_journal_destroy()
and again at failed_mount3. The work can still be using the counters:

  mount                              update_super_work()
  -----                              -------------------
                                     ext4_update_super()
                                       percpu_counter_initialized()
  failed_mount5:
    ext4_percpu_param_destroy()
                                       percpu_counter_sum_positive()

The counters pointer is NULL by then and the sum takes a page fault:

  BUG: unable to handle page fault
  RIP: __percpu_counter_sum
   ext4_update_super
   update_super_work
   process_scheduled_works

The check in ext4_update_super() is there for counters that are not set
up yet. It does not protect against a destroy that runs at the same
time.

kmmpd is another user, and its race is older than the work. When it cannot
write the MMP block it calls ext4_error_err(). Without errors=continue, or
without a journal, ext4_handle_error() then updates the superblock
directly, with the same check and sum. kmmpd runs until ext4_stop_mmpd().

Destroy the counters after s_sb_upd_work is flushed and kmmpd is
stopped. Only flushing the work earlier would leave the kmmpd case.
Paths that get to failed_mount3 before the counters are set up are fine,
because destroying a zeroed counter does nothing.

Fixes: c92dc856848f ("ext4: defer saving error info from atomic context")
Reported-by: Wenqing Liu <wenqingl277@gmail.com>
Closes: https://lore.kernel.org/all/CAOxCwqnNNLNhWL8EYqJT3pt=Y+OsUnAEPmE+4RuRYGacGoez1g@mail.gmail.com/
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
The report has no reproducer: a fuzzer hit this five times in five days
on an instrumented 6.19.11 build.

Tested on 7.4-rc6 with KASAN and lockdep, in QEMU. The image has a
journal and an orphan file with a wrong magic number, so every mount with
errors=continue schedules s_sb_upd_work and then fails. The race window
is small, so the test kernels had three test-only delays: 100 ms at the
start of the work, 500 ms before failed_mount5, and once 3 s between the
check and the sum.
  without this patch: page fault in __percpu_counter_sum() on the first
                      mount
  with this patch:    86 failed mounts, no report. In the first one the
                      work was between the check and the sum when the
                      unpatched kernel would have destroyed the counters.
Also tested with this patch: 91 failed mounts of the same image with the
mmp feature, and 36744 mounts of an image with a bad group descriptor,
which fail before the counters are set up. No report.

The kmmpd case was found by reading the code and was not reproduced.
ext4_put_super() also destroys the counters before ext4_stop_mmpd(). That
is not changed here.

AI tools assisted with the analysis, the code and the changelog.

 fs/ext4/super.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664..a91734d 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -5879,7 +5879,6 @@ failed_mount6:
 	ext4_mb_release(sb);
 	ext4_flex_groups_free(sbi);
 failed_mount5:
-	ext4_percpu_param_destroy(sbi);
 	ext4_ext_release(sb);
 	ext4_release_system_zone(sb);
 failed_mount4a:
@@ -5912,6 +5911,12 @@ failed_mount3:
 	flush_work(&sbi->s_sb_upd_work);
 	ext4_stop_mmpd(sbi);
 	timer_delete_sync(&sbi->s_err_report);
+	/*
+	 * Destroy percpu counters only after s_sb_upd_work is flushed and
+	 * kmmpd is stopped, since both can call ext4_update_super() and
+	 * access s_freeclusters_counter / s_freeinodes_counter.
+	 */
+	ext4_percpu_param_destroy(sbi);
 	ext4_group_desc_free(sbi);
 failed_mount:
 #if IS_ENABLED(CONFIG_UNICODE)
-- 
2.53.0

