Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795927058;
	b=sUFSEja86jXzFpRV1ve5TpSnrUaPRytWaBSLV02qA96ugLjP4HeQwmzN0NQSYXv3FTOm
	 RBU0xG2RwQ9GSAji3ubrWrIVCNCqCYn5hxpUKHSZGuC7nUY4/XlK8KqVkn6ZoUupe9Z6b
	 q9pPCDHOA7/JtFHeOpRV1d4Wu9Le0+lZpimXSAKnfZCyKy9gOMHQxgY62GKejLWgW6CfT
	 DDVwISnuGh6GF9lX7LQGrAscLzpe4FoJycxSovgdFjaSNZPyacIc5E9+MURbCik8Uexmy
	 nxPsAYWe3hl04oSIlVafegf8li60d/lz+0iiB80fwQZqq12s4mT+wxnuX67ROT2u/bQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795927058;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6LTbqj1eKkBItfk8IYrDYB/niYNr9rtwpW3L8fkEzgI=;
	b=V38e4osuogD6IC4BIlSn+cc5NwNczl+UJCyUNWzBI2KjHicOwiwI/HhlekXvg/d6av/y
	 jMTq6S/ecxocJHg6oZiVVab486qGQ7+tfkNV5Px3Si0hiYfKmFC4OFQKbWnqTclrqRyvV
	 xb6cOlPnX9f8bbDnSZZ7nRH252XxV7zTYeO8zBhc35K+/muUVGS/025FziBSzWGT1uLlo
	 IPq82h87VeKlxaoVDQlTvxz/GI7UGDB/uXa8HxCVd2vMM0/PY5+rDDUmxVEsPZM79JE/0
	 WFWE9yfxNXULdCHKHeo9qE+WSOETxq3tDxA/mnOYxWoUBai5owQEGZ+AZp/6iCi4VRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWSeeh5A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E9F606A31C
	for <linux-ext4@vger.kernel.org>; Sun, 29 Nov 2026 04:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWSeeh5A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795927057;
	b=HW5kkhy4dATc7xJlVTGBpgafwWIIJwpL2f7oahIkgYXlzWMXaAmHVHqsgicbIlE9OQvr
	 N1bPhZnaJztCt832QeqnLJZLUe86oD7Iho2C6FcAbgC1K867+S9mIRuwLhc5sy8XiDYXA
	 OG0vf2Q45hGd9RaEfFipqq5qoZpvvr4+4pdQihQ66VYPQ3KMxIdLaJkt8o6X8081lOJmM
	 a82pVmjI3g4k3sQc8w/eUISxF5E7t3vMyv3SONYxeNJUDswMi4EPLoMIIrdPe0InEs/pp
	 tneJz5SVYZVAE3GCmMYTLNxIrcFsicD6X/eoAQ2hDmGeE/p0x4BNgegfv9lVRMbn0Fw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795927057;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6LTbqj1eKkBItfk8IYrDYB/niYNr9rtwpW3L8fkEzgI=;
	b=3tki4B0hllJpKMds33Gx6yBGHOaRLoloW38RVb4DEQA1xUAXUyVA8e+aOed9rx3M0LQv
	 6v7UBBJ2ZUlZxr1++cWpuuCSwma4lTDblpr9VmUlUfdBjNRY6qN/h+dj0xIHpguVF1aMr
	 hi+IngvzxVVHvokrMLUvi3x7Vtu2fJ1pfGJn7rQXp4vkZX/fpQATsUo5hiWPVRX5Onpcc
	 40k1+viyAnXJrPw+diS39kW8eIQ96z9PNoApLROEL+GAnzfm8PFgnwmbxm877RzE83PY2
	 UlMzHI1ACwgce1H1kTx/0FUXIHMu4N3hSDYWPfkpPMkO6kV+UUr06ZLMYzpgF7rqtQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 620A71F000C1;
	Sun, 29 Nov 2026 04:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795927057;
	bh=6LTbqj1eKkBItfk8IYrDYB/niYNr9rtwpW3L8fkEzgI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nWSeeh5AhysS+10YVOWnCy98Y7PH4UsuJtqKLvf5nLn8xsrqqQRuQjxwwV6KihM7r
	 roYGgG588zyzF6w5FVjOW1374hj9CCiwPGUr786GKpyCkPRTV5uzpKEsONXfLRpRBg
	 cqfPdRAbCetTBP+OSfgJu8EOsftj+/NH8ANu0dh6UF+54+5r0C+a2qvAotT63WNgUQ
	 NBYCut8U0mCvChBdL7W0PQaynrBF1vPX093WbNf6XEKgYmU+7dLCs+yR9mcDdvSNfN
	 9lB8HRIu3YVd1seC+SnLL8PHcoeWEsdBs7zmlZ/A6au8VetNIsqgnoxA+Zt8JaDO2h
	 gAZlgbGZjsG7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D51E84E32B;
	Sun, 29 Nov 2026 04:37:36 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Sat, 28 Nov 2026 23:37:35 -0500
Subject: [PATCH] ext4: do not report interrupted truncate as filesystem
 error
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
Message-Id: <20261128-b4-ext4-eintr-v1-1-dc38ab39d1e7@northecho.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MwQmEMBAF0FaGf3bAhGw2phXxoGZc5xIlkUUQe
 xd8BbwLVYpKRaQLRf5adcuIZBrCvI75J6wJkWBb642xgSfHch6ORfNROIWvT93igv14NIS9yKL
 n+/XDfT+qtTbPXwAAAA==
X-Change-ID: 20261128-b4-ext4-eintr-d876d9f48256
To: Theodore Ts'o <tytso@mit.edu>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, linux-ext4@vger.kernel.org, 
 Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795927056; l=1984;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=cgWFKxM42IhWnHwwXuHwp7OymtM3VGB9erlqWixPDmw=;
 b=QlWjpWzLxivcmoNlrWRzqbQQwC26F5UV288BJdgIrdmDcV2jvR1o6bNeHES5rYuci6kmXIKW5
 /m+MDvU6cSjDC35PQS1iTjUxCa0Gv3hKfM35NZCHWlNFT5+ddS4+Olp
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit

From: Christopher Lusk <clusk@northecho.dev>

A fatal signal can interrupt the buffered iomap truncate-up path with
-EINTR. ext4_setattr() then routes that transient error through
ext4_std_error(), which sets the filesystem error flag and can remount
a healthy filesystem read-only with errors=remount-ro.

Ignore the interrupted error only while a fatal signal is pending, so
real -EINTR errors are still reported.

Found by LLM-driven ext4 concurrency testing.

Fixes: 68738d77ce86 ("ext4: implement partial block zero range path using iomap")
Signed-off-by: Christopher Lusk <clusk@northecho.dev>
---
Tested in a 2-CPU network-less KVM lab on v7.4-rc4, both KASAN and
non-KASAN. The stock kernel reproduced ext4_setattr:7161 with error 4
and an emergency read-only remount in 3/3 runs; the patched kernel was
clean in 3/3 runs. e2fsck was not rerun after the fixed validation, and
no other buffered_iomap configurations were tested.

Drafted with LLM assistance; I reviewed, tested and edited it.
---
 fs/ext4/super.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c04..112dfae7a738 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -43,6 +43,7 @@
 #include <linux/iversion.h>
 #include <linux/unicode.h>
 #include <linux/part_stat.h>
+#include <linux/sched/signal.h>
 #include <linux/kthread.h>
 #include <linux/freezer.h>
 #include <linux/fsnotify.h>
@@ -1022,6 +1023,9 @@ void __ext4_std_error(struct super_block *sb, const char *function,
 	if (errno == -EROFS && journal_current_handle() == NULL && sb_rdonly(sb))
 		return;
 
+	if (errno == -EINTR && fatal_signal_pending(current))
+		return;
+
 	if (ext4_error_ratelimit(sb)) {
 		errstr = ext4_decode_error(sb, errno, nbuf);
 		printk(KERN_CRIT "EXT4-fs error (device %s) in %s:%d: %s\n",

---
base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
change-id: 20261128-b4-ext4-eintr-d876d9f48256

Best regards,
-- 
Christopher Lusk <clusk@northecho.dev>


