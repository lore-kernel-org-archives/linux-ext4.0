Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650949;
	b=woLzSfXHLWQtTwxy/OTrNFO33/5St5thYGcGJbOingkTP2ouLjaO8EWiW9VXXELHx4Pc
	 HB4y+gWgUMH33wVNslLr5DeKYUI6mFN7mZzG/PXO4IjG0hxhnHSvxv/Whn9x298pmxVpZ
	 +OmuqKf0pCE3P0iBj/+ZpQ13Z5/5P7w0nou6dt1VpFDbH706vTLLfYwh8Gp7WQzxnulVH
	 /oBaH9Nn6NPy3fRUjsFbXGEfTmDlf8sbXznAO7hVvx3z5G/zfnOqqrWQNwnzUIaz68mp6
	 B/uw8KwrhhIuN5e3rHjGwVlHRI+DAs/H0+dKEyDzCf8gKX4X9idD62pAwxOHgs1zt3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650949;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=pxQ5EzW27E4p4JZ3Wsyueg2ttqYOH8Esv+ASPLYycq0=;
	b=sxDg4EovzjF7ocJXY5KYjBiBbsbNHMjFUWZwFHHwyYWDJe9/BCOzNAspOg3NX64GWNcD
	 LZu7bgy5V+JLrtrkdln3Iktfvq9palLfVzTHtzOJGgBYV3BWp8RBPXSTwnn0aDuKKuCNk
	 4pq8z+0iObPNFEJhShUK9vc8JOO8qalWmrwTi2znYIu7qdlRrNDzxN8U/2Zn0suV263r+
	 gqe7zK7ExA2ssduSC+tOA7vGVJQjgVKOtQFYYiRBOxErXjxyEzsJixhQXx9lFzQ3DZhon
	 I2x12UBMZQSOx89gbAZUDxKM5uUABeZWQyWPXG6oBuNybAoqfZq3fvNkF9/+tFUZjFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ugreen.com;
	spf=pass smtp.mailfrom=ugreen.com;
	dkim=pass header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b=R8avNI8X;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53DB606A339
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 13:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E53DB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ugreen.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ugreen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b=R8avNI8X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ugreen.com;
	s=pkvm2402; t=1796650885;
	bh=pxQ5EzW27E4p4JZ3Wsyueg2ttqYOH8Esv+ASPLYycq0=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=R8avNI8XJDE6Ygixr/vmcjQCN1RBcTQGOoLegc5KHoPqAImSmC2OtxYjSV93ag4oS
	 B3KRa2yLEP05yNNxo4cmaDwCpa7Ia4ga6LeeXDjtmpxblWQr8IVq6MGXxa9fISJ09V
	 13Br3K/WSWQVI5uvvxGRd8czBU99ZR02DgANIuIg=
X-QQ-mid: zesmtpsz3t1796650869t9764c3d1
X-QQ-Originating-IP: rNlH4i3kP88WW9bUmv+CnH5rrHbdla4jjrkQdXbZaOM=
Received: from ubuntu404.ugreendc.com ( [113.90.157.158])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 07 Dec 2026 21:41:04 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 17933382659447309244
EX-QQ-RecipientCnt: 9
From: Warren Xiong <warren.xiong@ugreen.com>
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	linux-ext4@vger.kernel.org,
	Warren Xiong <warren.xiong@ugreen.com>
Subject: [PATCH] ext4: fix memory leaks on assertion failures in dir KUnit tests
Date: Mon,  7 Dec 2026 21:41:02 +0800
Message-ID: <D11930959AEEC058+20261207134102.20858-1-warren.xiong@ugreen.com>
X-Mailer: git-send-email 2.43.0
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:ugreen.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: N2K7JO7TcIoEjoYoN8JjPvp6vYP2rucExYKbx2wrFT0XDomvGnhgLXF2
	cziddu0K0EmotzTb89VmnRwfPSbRuDMcCtsqKhFzC/ppucS4/hIN7nl2gDXA8/tevkQPn8A
	KWA3TrTMKGXHVL1AmFYthAyxgaVlKflEzgioJ3E4/hcWJJaa1we81Rs7hwtYnAZwYXyhHQu
	cxqTXDOwHnoBzb5IW++FkmVi5BTYq9PIMFtvX+Pp1kn5FefQ1s0dkgnTnwf+9G3zI6THjbI
	SbLe8q4xTmgILx9hq/FSZxqt+8/CuW+18P3D5W5TJlWbCpuajU2HzsHqTNUHYm31zydHc53
	DXnLvLJw9kuI4yCMk1l4sYNf5W3lMbex5X3zPx8H9f/tocaSAizNap3mVGZcFzbQOUT4X3+
	rCtw3ImZtU/SuglYVT6X25B/WSaeOmw2VeALrVeYJ7F6JzHVdFIixCZ4oVsBrQfNVeSkYCZ
	hL0XlDnvPELmCEkgatRtTz/TKNr+WJ2Xz6jMfkwUSKZgo2W614uFnSqqYTfikcXypcSTdKK
	ws3jnpbxGwVp2ed5WoXbQfcx6RBqvgoFnaq8hrAOpJwxYvHn1QHgNNOLydv8h21sRhSzO3H
	RgsNG0PxlsxjmlqslYPKyQdePVaARkSZ1hEh2J9xP8zFaiGCCo3Tgvv+tG5BcBU3UPuxFkI
	eUZw48hTNwWiDA+Ngd/ATUoM4AjjmT9MGe9w4x+a6N5AnGGbAxrFT+6xDGAZKKqlSBZVX6C
	1j7y4HPsJRmCLIxBv7kxr+YwUobRhe17t0wdsAH9kdb1tIflp9xE+YxQDjla47IzyuKGBE3
	wRWg/oQ+eRW1I1wymTmvPEN6kiIJa37uMOs9GaO1KUtTNNsh0/wxka0kJCz0aDKF+QxRioZ
	zzpeyMk1S9Ljv6u8Znge2/o2T8Bb8376kqiJToJBIPTBTFeyKS9Zn8n6vQCv/yvTum0BzqK
	/qwsVWlQgW9hhugya1PGmukynCRuLl/ZFd9qHtQDxOM0rATeXMvXXvsvI8j9l9hnM++enFE
	rbMowX06z1ZK0/Pxedaoul2Rdea8g=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

Several directory KUnit tests allocate directory private data through
ext4_dir_operations.open() and release it at the end of the test.

A failed KUNIT_ASSERT_*() aborts the test before the release callback
can be reached, leaking the directory private data and any allocated
HTree entries.

Add a per-test exit callback to release the remaining private data
when a test terminates early. The existing tests clear private_data
after releasing it, preventing double frees during normal teardown.

All six ext4_dir_test cases pass on UML. A deliberately injected
assertion failure also confirms that the exit callback invokes release.

ChatGPT was used to review the directory KUnit tests for cleanup
issues, draft the fix and changelog, and design the failure-path
test. The submitter reviewed, built and tested the patch.

Fixes: dedf8d3fe774 ("ext4: add KUnit tests for fs/ext4/dir.c")
Signed-off-by: Warren Xiong <warren.xiong@ugreen.com>
---
 fs/ext4/dir-test.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/ext4/dir-test.c b/fs/ext4/dir-test.c
index 5939fbfd8..ec514da24 100644
--- a/fs/ext4/dir-test.c
+++ b/fs/ext4/dir-test.c
@@ -983,9 +983,21 @@ static struct kunit_case ext4_dir_test_cases[] = {
 	{}
 };
 
+static void dir_test_exit(struct kunit *test)
+{
+	struct dir_test_ctx *ctx = test->priv;
+
+	if (ctx && ctx->filp.private_data) {
+		ext4_dir_operations.release(&ctx->dir_ei.vfs_inode,
+					    &ctx->filp);
+		ctx->filp.private_data = NULL;
+	}
+}
+
 static struct kunit_suite ext4_dir_test_suite = {
 	.name = "ext4_dir_test",
 	.init = dir_test_init,
+	.exit = dir_test_exit,
 	.test_cases = ext4_dir_test_cases,
 };
 
-- 
2.43.0


