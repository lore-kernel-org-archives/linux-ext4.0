Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137124;
	b=kakfToSHInosxg0nwjJ7+hWC6ggjPry2RTqCKbpYknNRfaRNkM6tbb5j8fLJVDzbrmzr
	 d2bs59PnlMgba8EBqice7TFV3Tz5/3rIIzBbf/BeYaE8YNdWxeWfaEDjR+6gMGWl9uojZ
	 S7Z09hDvM0dkGmh2v6qRCGbGUM2TR+FNPCPH8tutFDYYXLchQqWyqjvb7NCIKGya8xT62
	 6I+2jbcqgjnduQu381zTzc1EKACXIvwsvWTEMmCWGmS6sijITQE9RzV/XnVtwAZoys55u
	 nkKMcHjC8wtFHSYqye2kNaxPfPqTTLrfPHZ10cH+F3eIPVmtM5ygGyB4Ysnn1DYSVJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ogGevWGMGAwc0U9etksRaCYjNwIPnw5iFIGnd/7ujH4=;
	b=wQnIyYl4aQm/jKGDcwGAjugCxxuSElaadPmCo4L9OEEaCr2nS9b+xLcrm5d0tWg8qq70
	 Yu+MbhKXfK1BIgr6KJlj8EssBpPvCiVbKM8bvL/Wa9qnRZ1Sb2giHPTqnCKlP6PSYEdZq
	 OrLApzDr6OcbCKqunoqE9UR3zvzC/s6s9oTQY8lT9Qdx73ltc92jZuCrTP59mJRa76iV9
	 +5maqGjqyikrUdfXGsMA6E+YgihY4BaLLcczhcmJfWvz7Enk7UIH6Pl4psgr9JBJD1FEQ
	 OtcQRnTWo8Sar2AcYVzub9MQKBA3KsrK6KoYqjN4uCziuBiqdF2ku/ZWLVWz6Ev+EBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensec.in;
	spf=pass smtp.mailfrom=opensec.in;
	dkim=pass header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lvlPX9zB;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6325606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 18:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6325606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=opensec.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensec.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lvlPX9zB
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71e0105c82aso1538546eaf.0
        for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 10:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=opensec-in.20260707.gappssmtp.com; s=20260707; t=1798137123; x=1798741923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ogGevWGMGAwc0U9etksRaCYjNwIPnw5iFIGnd/7ujH4=;
        b=lvlPX9zB9Ze+9BWlD7a5kuwiBpF7EF/7ne5gwFF7TB2QkJzGMQ11U1acCnhZ+6USvQ
         OYHkr93wAvpqX7GsU5DLGuNjE0m1aFI6aeDyqwozUIz7xsb1rAbkBiWvujCV0StxnD+2
         Ks+aFH6KFpnodePNIXnw+hpBXSO2kcnNSfFmKg/ohaEF9Q05W5ag8nAs3YMjjjETblkn
         NZNsfDzmBHJwVxttYInvl6aztZBoVjyJcZVGmItY/gh+CL0fEtQhgdl0uPHXKYRum7v/
         0wuZBgvhO4fjszRM0ZDEofqbl45ch3TU0QovyYbNk7mxax5MtQtsBF6qFqSH2duUz+X8
         Tu5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137123; x=1798741923;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ogGevWGMGAwc0U9etksRaCYjNwIPnw5iFIGnd/7ujH4=;
        b=2TPNQ5RUyw2Pm9kvAhoghP6ARKw1vqZIsrGMzRpX/xb0gY50QOlNynNmqTI50IgS8l
         4Ltwo54WtQhbjPSnWY5zMP/qXY8JTR4sQ3+DcYydRhlorXBXkARiw9Z+odmCPeco/1p6
         vF4i/jUrCzc4jSa8/35j939nb1jonKOTePmGtjroPxkrc7cDpZtQxzbK5/LvGp2eTfqm
         xpR4YxnaNrPbfMmhX7cwcM8+X+dYP0jRR7U9m0bkz57k7YCZD4sU2MwsJpaBVwSxjN6+
         ZJwDgGOHKfa94YOwCmez7ujjXXf+sNmGD+DhrNLA0xi5maSgbAaxCF+50frC7jCCEEgz
         8icA==
X-Forwarded-Encrypted: i=1; AL+hErG7mJgMSNURlITEGLBjAVgTy45Ez6B7YCNj0HRHc9Pr6H9DPsrBwNH5360+FyImr8Ra8+W0cXyDJR74@vger.kernel.org
X-Gm-Message-State: AB4q+uGt7lT2+iOQqt0ATgfWcHlXDCAeu+bw9+x33Y8E5jk/zmkEqIgv
	lG1TR1x00zU4jsGIYEYAVBkGeiel1GoPf+u/tp0FsVophPZgD2726gI3lCy4DdZ0DnrR
X-Gm-Gg: AZFdTZcjfnkqOrnOfoQdPcHW32R3ZCSwCtKgk+UjpeamTwJX8NtCmfO9dLHp9dHuIIT
	DqNbze/eqrFTLlrV8ho3RQzo09s4iwQwmXpliJe2Z3ti7JWygmmLJuS/jlvd+4epbx0N0KKwdKe
	MiRvbuk17B4KGwgt8LrJuH9eRlP4VT/DAuA3p9zCFnd8E3WQ4W6U73wdJXxanAzdGbH5Tkt6gRt
	veN+CKocn6HgNU/s9hDKo1Et3psxZWZwDY46Cp3EDo2ylD4UQzUzUovLLCaSebkYXHxxDEpHcp4
	VvHslblwvwv74/xlOFAqsqyWMKI54JhqwEfqiGDrPYd1YBHUewkHumR92qT2HX4SoGFkHgdsWV8
	IKRaqYmKH/oYgBXZiqZRm6uVlGbu74slQeSO0A1d3+9GzqsyHdf/KSghdZEItIca7sH0K3npb9/
	w8GbmAr5jPXf6jUFQnGiMcYi7TUN2OJFzob0i5/3VBts7LT4pH+9/EMewvSUWZQWqPnokUaE5wI
	Rt2t0Cge426bUI/xEBy/NWHph8aqMujd+VEBuCOvtqkvDzf5cwMzWO5BEk48QaN5r8lizrOiSHQ
	dQkYI8NDP5iC9BVD6Xith7yR1kErWB/HWSbH7jbYQ44MBQv8MQ+Pfe67JBjO7mWvAq9xlrDCmnz
	fy24pzXaY8aLkK/E=
X-Received: by 2002:a05:6820:2d49:b0:731:3ae8:93ad with SMTP id 006d021491bc7-73ac6f273c1mr6989573eaf.60.1798137122624;
        Thu, 24 Dec 2026 10:32:02 -0800 (PST)
Received: from m66706.contaboserver.net (m66706.contaboserver.net. [207.244.246.6])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6a89f9c8sm13421760eaf.12.2026.12.24.10.31.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:32:01 -0800 (PST)
From: "Kushal Khemka (OpenSec)" <security@opensec.in>
To: tytso@mit.edu,
	linux-ext4@vger.kernel.org
Cc: adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	brauner@kernel.org,
	"Kushal Khemka (OpenSec)" <security@opensec.in>,
	stable@vger.kernel.org
Subject: [PATCH] ext4: refuse unwritten extents in ext4_ind_migrate()
Date: Thu, 24 Dec 2026 12:31:54 -0600
Message-ID: <20261224183154.4092583-1-security@opensec.in>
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

"chattr -e" on an unwritten extent can lose blocks. They stay marked as
used but belong to no file, and only a forced e2fsck gives them back.

ext4_ind_migrate() uses the raw ee_len as the length of the extent. For
an unwritten extent this value is 0x8000 too large. If the extent starts
just below logical block 2^32, start + len - 1 wraps to a small number
and passes the EXT4_NDIR_BLOCKS check. The function then clears i_data,
the copy loop does not run, and nothing frees the blocks.

An indirect map cannot describe unwritten blocks, so return -EOPNOTSUPP
for them. Also use ext4_ext_get_actual_len() to read the length.

To reproduce, as a normal user on ext4 with 4k blocks:

  touch a
  fallocate -n -o $((0xffff7ff9*4096)) -l 32768 a
  chattr -e a
  rm a

chattr should refuse this, but it succeeds, and df shows 8 blocks less.
One extent can lose up to 32767 blocks, so in a loop an unprivileged
user can use up the free space without owning any files. Enforced quota
stops this at the limit.

Reproduced on an unmodified mainline kernel. With this patch, chattr
fails with "Operation not supported" and no blocks are lost. chattr -e
on a small written file still works, and the ext4_migrate KUnit tests
pass.

Fixes: 996bb9fddd5b ("ext4: support simple conversion of extent-mapped inodes to use i_blocks")
Cc: stable@vger.kernel.org
Signed-off-by: Kushal Khemka (OpenSec) <security@opensec.in>
---
Christian's pending "ext4: don't fail FS_IOC_SETFLAGS after applying it"
changes the same function and keeps the raw ee_len, so one of the two
patches will need a small rebase:
https://lore.kernel.org/linux-ext4/20261130-work-ext4-setflags_migrate-v1-2-80f1875cfadc@kernel.org/

 fs/ext4/migrate.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/migrate.c b/fs/ext4/migrate.c
index 807bd30341e6..1f39dd93c37e 100644
--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -680,7 +680,12 @@ int ext4_ind_migrate(struct inode *inode)
 	if (eh->eh_entries == 0)
 		blk = len = start = end = 0;
 	else {
-		len = le16_to_cpu(ex->ee_len);
+		/* An indirect map cannot describe unwritten blocks */
+		if (ext4_ext_is_unwritten(ex)) {
+			ret = -EOPNOTSUPP;
+			goto errout;
+		}
+		len = ext4_ext_get_actual_len(ex);
 		blk = ext4_ext_pblock(ex);
 		start = le32_to_cpu(ex->ee_block);
 		end = start + len - 1;

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.53.0

