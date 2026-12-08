Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758149;
	b=K+WE0simsyr/RRG4XUDX94tK85iedZv+3lsuyldrVGTQIHUNBzQdeHnBpVeYwYr+ASjX
	 pxP7v0TBElgJtNlPnEjOZXy5E46EjyUaiHL+tcCnf8lWZ+BpwOCZWtADVzUGXgVw/I6yE
	 FApFRKNTZSZ8xXzloKMv5/u4IE0NGrLc8tw2vXuTAukqsndwNJqrffIs3B0qhzuV3CEi/
	 ETtbX3u8903c8GTQRZ3Ui5DzJG62j9qr5SskYVwOc61TyrzWo42fK2QWse5FaJtJK7rEf
	 G2nlmeQQUSfS3SSbPXUbC39A60a2jIFGF51tRs2kA/vkyuLawqA7xJfXQEzGNPpTJXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FpOaZ9FHB+2fXxR16CdrVIeiFZ9P3wEnMNuO1f5F4zQ=;
	b=4kk5coNWDMiH21qo/bI/nLrgUeNlJxtkovSSManvT2rvn9hw7P6X19/uuOE10iDCcJ9p
	 Cz7w6q6VoVS9ZdzOAroVK1IiAW1APoNDj8C/1d2100R4KjwYAt51eCoHUqSRE13e2pOhW
	 4Nqf+nyFku2OLBayU5PpezwOMuS6Wt0aoTHHQSRDJqBevmuIJk+ukNhY9wUEutiyuQ4c5
	 WdcPeSH+dNTN9gJEsf1q8Hdh7b7xa46KJ2+89dfcFqWeQhRrh5Urvv6YGmNMXpFpQV3jg
	 s+TsEZirFqS+yh7j+patzqXkMgwRDPAPdnpxdN+egfQPHjhqh7FS6RxD8WM8sLJtS3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Kk1cnwL;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09500606A31D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 19:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09500606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Kk1cnwL
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386c336eab8so1360939eec.0
        for <linux-ext4@vger.kernel.org>; Tue, 08 Dec 2026 11:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758148; x=1797362948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FpOaZ9FHB+2fXxR16CdrVIeiFZ9P3wEnMNuO1f5F4zQ=;
        b=0Kk1cnwLFTNP0mOMxqWro1GgcpOgDFLARnUdCVDw4xGsGaphPLg/hYPchlVpvSOFCA
         gtKbiHep/VlrQQtZBsNaVITvIPfMg23lms/KdL6hTYebxeC3jyQ6EqPUNmmEiOHhFlTo
         PbtFpRTF4SJuxhRhLM/c1fTHw7sh2yJEwAj/G8I3dmo61BhrIUPlT4Hwn13/22MuFKLF
         IkvssnrKOJkekLrsXp2QaFXyXrCmKWLNUIu5Kl/hU2M+oqvZK5nyv+i27KBdienRHJXk
         us7mEcHFWSRPinNP7BMxaNMF09n/I22uZ+qJElA4ZxyxMywSWsqObP3bRNLo3kHb+a+e
         ZrLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758148; x=1797362948;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FpOaZ9FHB+2fXxR16CdrVIeiFZ9P3wEnMNuO1f5F4zQ=;
        b=Ke+J1+MxUHVRi62TYCxFZB2irA73MNCTUTXga3Yw/BXCMca8vMfYMNRDnFBmhHiIbZ
         bYBkB8FnEkTN3tDacPjef1nZJkkLYIW5PlLaPRY9JTrugiLvHsxVMFjyjf0E46NNDCOy
         MN8H/iHyV0eHwpXOLh3W9dcqJb5iaNJBT5RahtXgSrkZuvXGl4Go7XFYPXz7znkl0gI0
         bnL7Mh1IXXeOFyPYDopr38Wy4sNWGuLwf9Sazpoa8X9fYSuN2OZJFw0ZAm9FUNfKDi7j
         Wfg1QnCHNyTIZeuB0P5v+vVoEiizNpKBqev4LbgiskgGCixNnX4ON9e/SQAXX7awZRcO
         5kUw==
X-Gm-Message-State: AB4q+uHhM9dl35iJxmLZKAd62+XG19s/2rqs2xVoGOZdkc/GJ5+fRcoW
	mU7Y1+Cq4SOhY+zuZ1b6WM4f+8ddHyzw3e5NfljwVaBx4rzdFhumDX4hIfht015pigs=
X-Gm-Gg: AZFdTZchX5dPSYellWpnOsN2+zGGu0S0KyPX9aHqMaUNZ0ja37Z0RTCHcmhRzJJ5gVJ
	PjOS7Q6jWHGJ+ERCARWytBFTwrgBiVbHqD44yOI/dRfzlyUUtbRWtQ5XN/jOlWngQCwyXmOrV3l
	gf38jbHFnj0ahUkkp8Bhy3Kl0DL3feoOecaeOBW616J7LVxOg0dbBsfeY7eTTy3A1/LyTM4C860
	CJbCfc0se/7JK82F7rCGQ0jFdMvCnGzfzX+JtnFdkv8gHJh7+ySlC7qxTgcIz5SgPkgAVtSsWj9
	KaQp5Tz60xh7UrzmJd/OjvCBMmJH50uudOqqmt+uqxma63XsNr4ivwuHmnM1RmsSIGlfCv0MELE
	O1M7Fa8rpVPychdNP5GOL9erCbVNJZwHcExUFUq/wGo83pPMjWgJlNOFbfWuSrnhqk/AsvlRJJ7
	jl854gQSbrfWce/W7sgOTnN2xorPiMaWviHElKKsmdgemv/VzMRe+LH52uTMioSJRUKAbNIKnJY
	z8U2v7EEhUBxk8M4JgLySXqqxBJ6DyvnvYyRFFt8egJCjim5wnOmugVI3pNq+H0D7iAPSEyz08B
	xXv8utt2LhkanRWWihO5w42dXri61+Bs0Z5ecc7oBO8s+RHJRCUStFfoHmcE7AjUDZ/cG2sMSYQ
	Cu8a8SAqPpTl+ZGw2CGL5nf8=
X-Received: by 2002:a05:7300:d198:b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-389bc3a750fmr426589eec.12.1796758148076;
        Tue, 08 Dec 2026 11:29:08 -0800 (PST)
Received: from localhost.localdomain ([2601:645:8100:18e8:d8b0:a411:6a02:78e8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm11598568eec.10.2026.12.08.11.29.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 11:29:07 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Harshad Shirwadkar <harshadshirwadkar@gmail.com>,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH] e2fsck: stop the fast commit scan at a head with an old tid
Date: Tue,  8 Dec 2026 11:29:03 -0800
Message-Id: <20261208192903.35658-1-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

If there's a crash after a file is fsynced and the journal then does a
full commit, for example after

    echo two > f2; fsync f2; mkdir dir; echo three > dir/f3

and the next periodic commit, then running e2fsck before mounting
throws away the whole journal. e2fsck prints

    e2fsck: Invalid argument while recovering journal of test.img

and f2, dir and dir/f3 are lost. Mounting the same image recovers them.

This happens because the fast commit area isn't erased after a full
commit, so it still starts with the head tag of a transaction that has
since been fully committed. The scan expects the tid after the last
full commit, so ext4_fc_replay_scan() returns -EINVAL for this head.
jbd2_journal_recover() then fails before the replay pass, and e2fsck
marks the journal as empty, so the full commits are lost too.

The kernel's ext4_fc_replay_scan() makes the same check but returns
JBD2_FC_REPLAY_STOP, so it replays no fast commits and goes on to
replay the full commits. Fix this by doing the same.

Fixes: 81a6b0109d44 ("e2fsck: add fast commit scan pass")
Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
---
I hit this on a crash image where logdump shows full commits for tids
2 and 3, and a fast commit area that still starts with a head for tid
3. The test sets up the same thing with debugfs and fails without the
fix. Happy to send the repro script if need be!

 e2fsck/journal.c               |  2 +-
 tests/j_fc_stale_head/expect.1 | 18 ++++++++++++++++++
 tests/j_fc_stale_head/expect.2 |  7 +++++++
 tests/j_fc_stale_head/name     |  1 +
 tests/j_fc_stale_head/script   | 32 ++++++++++++++++++++++++++++++++
 5 files changed, 59 insertions(+), 1 deletion(-)
 create mode 100644 tests/j_fc_stale_head/expect.1
 create mode 100644 tests/j_fc_stale_head/expect.2
 create mode 100644 tests/j_fc_stale_head/name
 create mode 100644 tests/j_fc_stale_head/script

diff --git a/e2fsck/journal.c b/e2fsck/journal.c
index b906b201..4478d7fb 100644
--- a/e2fsck/journal.c
+++ b/e2fsck/journal.c
@@ -615,7 +615,7 @@ chksum_tag:
 				break;
 			}
 			if (le32_to_cpu(head.fc_tid) != expected_tid) {
-				ret = -EINVAL;
+				ret = JBD2_FC_REPLAY_STOP;
 				break;
 			}
 			state->fc_cur_tag++;
diff --git a/tests/j_fc_stale_head/expect.1 b/tests/j_fc_stale_head/expect.1
new file mode 100644
index 00000000..ec4eef6a
--- /dev/null
+++ b/tests/j_fc_stale_head/expect.1
@@ -0,0 +1,18 @@
+test_filesys: recovering journal
+Pass 1: Checking inodes, blocks, and sizes
+Pass 2: Checking directory structure
+Pass 3: Checking directory connectivity
+Pass 4: Checking reference counts
+Pass 5: Checking group summary information
+Block bitmap differences:  +(1--1147)
+Fix? yes
+
+Inode bitmap differences:  +(1--11)
+Fix? yes
+
+Padding at end of inode bitmap is not set. Fix? yes
+
+
+test_filesys: ***** FILE SYSTEM WAS MODIFIED *****
+test_filesys: 11/320 files (9.1% non-contiguous), 1148/2560 blocks
+Exit status is 1
diff --git a/tests/j_fc_stale_head/expect.2 b/tests/j_fc_stale_head/expect.2
new file mode 100644
index 00000000..15286553
--- /dev/null
+++ b/tests/j_fc_stale_head/expect.2
@@ -0,0 +1,7 @@
+Pass 1: Checking inodes, blocks, and sizes
+Pass 2: Checking directory structure
+Pass 3: Checking directory connectivity
+Pass 4: Checking reference counts
+Pass 5: Checking group summary information
+test_filesys: 11/320 files (9.1% non-contiguous), 1148/2560 blocks
+Exit status is 0
diff --git a/tests/j_fc_stale_head/name b/tests/j_fc_stale_head/name
new file mode 100644
index 00000000..be5dfdfb
--- /dev/null
+++ b/tests/j_fc_stale_head/name
@@ -0,0 +1 @@
+fast commit area with a stale head
diff --git a/tests/j_fc_stale_head/script b/tests/j_fc_stale_head/script
new file mode 100644
index 00000000..ae77cd4c
--- /dev/null
+++ b/tests/j_fc_stale_head/script
@@ -0,0 +1,32 @@
+if ! test -x $DEBUGFS_EXE; then
+	echo "$test_name: $test_description: skipped (no debugfs)"
+	return 0
+fi
+
+SKIP_GUNZIP="true"
+
+$MKE2FS -q -F -o Linux -t ext4 -b 1024 -O fast_commit,^metadata_csum,^64bit \
+	-E lazy_itable_init=0,lazy_journal_init=0 $TMPFILE 2560 >/dev/null 2>&1
+
+bitmaps="$($DUMPE2FS $TMPFILE 2>&1 | grep 'bitmap at' |
+	sed -e 's/^.*bitmap at \([0-9]*\).*$/\1/g' | tr '\n' ',')"
+$DEBUGFS -w $TMPFILE << EOF > /dev/null 2>&1
+jo
+jw -b $bitmaps /dev/zero
+jc
+EOF
+
+# JSB: s_feature_incompat=0x20 (+40)
+jsb=$($DEBUGFS -R "bmap <8> 0" $TMPFILE 2>/dev/null)
+printf '\000\000\000\040' |
+	$DD of=$TMPFILE bs=1 seek=$((jsb * 1024 + 40)) conv=notrunc \
+	>/dev/null 2>&1
+
+# HEAD(tid=1) left in the fast commit area
+fc0=$($DEBUGFS -R "bmap <8> 1025" $TMPFILE 2>/dev/null)
+printf '\011\000\010\000\000\000\000\000\001\000\000\000' |
+	$DD of=$TMPFILE bs=1 seek=$((fc0 * 1024)) conv=notrunc >/dev/null 2>&1
+
+. $cmd_dir/run_e2fsck
+
+unset bitmaps jsb fc0
-- 
2.39.5 (Apple Git-154)

