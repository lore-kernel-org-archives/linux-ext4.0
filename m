Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418343;
	b=fStTryJGfEtWB1JxLcesogz4AunHTOGsbAnZUcFsT4fYfuiTwv8oXdHfi7SJsi79jn+W
	 cS6eyVNcgbcFb6MOGxYh/+SFpzhZYrcrTHeViL8Nce9I/JtbvIem8wNOfNCyHW6A0Kt1a
	 otzaX6aaaXS2FeTqsekMZ3Twzf+LZoAXjoh4JDePneHoAC6DDHJJxNydwLc6pRpeq4jsT
	 fDxIln+hSim2b5XRc0nD4WaFvL2QFZACQiOJPA+/D1dORd+3ucEePTB6QNQTMp6Mn6K27
	 G/n/nr8WIcWH0SIY44DA+KGGS2nTNz3p2YFJbQf2jpomdSwV2okBT1Q5VO6LBoISl/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
	b=jygxfAng0xfMP8FjYjXMs1GIiGk21ejRVTF87UNukcVlOcDJ0ZVuq3h0/BiKnjNJm1yQ
	 Sr7IMw3FErJ1BPF8KD2OhqzNKt8m/xw61oOsk1Fmd2Ez14HVsSfX8tunCrrzjazV47BVe
	 H7q4tRePJWW6UQIofaFWw5KRjB9QVU7JaiZxQ5ocJwHyyT3PNstZY48EmZBX/XunOWzfU
	 MqWVf3IlgY6tExn+0v10Sa0MqwIIjw8oLwCYcKcHOuBxYyLozlfPqYj6iCLtvIjTptTyP
	 v88xc6X9n3SQIYbz3b2uNMCaTrnG6WOKXqpYvr0ft0wYLRlk1SHXRPN+DzsDcQvrXPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="E86I/LGy";
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3379F60A261C
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 10:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3379F60A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E86I/LGy
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1083145a91.3
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 02:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418341; x=1798023141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
        b=E86I/LGyK+qVb1KNdPOWajaSYXUaswccw6Trq//H0Ih5SNxZRIxEcAavt8r/nBzA3f
         BXL4Nk0RXxo7WJabzSyrY+T/Glf8EVzhXRc3UwRCM/0Lh1aAw0F2Kl8BSmlLtEr66xvh
         Gm8T8BtcFlQiRmVQN5n+N49chku/gTcEQ341S0D7VQBTypgAt6t6i3FoE/+WrvsTD31y
         b1LWPkZG16asnUj9DaA2hMGfDB7Uh+iWN6yxd6W31p7eR6b6cSbd36TaAmS2ZU2pVBeN
         MIJH1zNtbMTlsS5/zqKMzfke2hS+S3kzzftjs/kk7eSzHd9waWFtQkMx8RsWutTqWFJU
         K6Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418341; x=1798023141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
        b=qCJXlZ3p0fK+dxa1Xx14HjZ8KsWdK5bIAczaG26GKjWHDjqf53A/X7CUZJ1HopJUb6
         dWmWWd7ODo+jtSEBjEay7dttP4N/Pa+reetCDQc+r1Sn16/e2mKLc40Q6plefyJAWJtm
         DnBDJuuml2l6jk5wtK8QuqEY2mSkR2REEyGrJCbGL8PLgfr9L6DNNaOTqAwWGW+/LguR
         2gW5zPrE9BcMmsZSAbZb002hqhfFASS0dB7XRHbJwrdd3zznhgSiFbxlQkUjOBbEPwXu
         MqhQQX6rAqJC+JvzuBilmgMCHJ4l6IB8bg9MREWekiNRKxPgdAHZi0ocXNcIUj5Q8q3o
         q3Zg==
X-Forwarded-Encrypted: i=1; AL+hErHjJoTMUasHXnv82b9tn43LI+Ss9H8sHZ14KUwEtejJzVJg1ZGnI3npI0wfF0jO92HKLEPgvTc/P3hs@vger.kernel.org
X-Gm-Message-State: AB4q+uEtaGnq1w/8JdMFc/KhEcBOWZjRLP6E0kB+Wmx9kXWm0GQPN7jw
	Bd5WXN12TPeHyd+wlILTQtcmaXO5SBJePfRxCbcd4uDaEzEIYosyucU7N8KfDPGEuYQ=
X-Gm-Gg: AZFdTZdjKa7IsKYbf/rhV5NBZBKb7OgUFPqLlUHjkhXIkojGvwXi4eWZuj6eSdldX3M
	T/G3BUvT1KDIi3vt5Q+hvzNj88QAFaCnubxx1jA7xeIZ/Bk1PAe+hdOe6KAdTPUQgEakQJIC1Pm
	ZTW8ifmpJoQg8nZpeTZFxh38OHEW6TvNZ/rtJWO70nFqfOWOfwmxIDqmoGb26WoxpddBA+XmYYv
	I2+ylnXO5WrfOcMNxTyt5YlWWV+mGCEemjxOltjKBLr46z1uyCIMZeM/EaVY93eTx24z6LLx6n1
	GcJiJRdOtFrBpGw6lJmt7H4wZyAc2cLOm66cpr9GBisB/ZpmWb0NG3sPJZDvFIIcd1b/t+0eVZw
	sGUv+s2+iNiTTvPmyTTIyKXsi4zY+J/rTZcttlB6D6HrzbNLR0gtNaitfcvQNzLB0/E92uXL3Bc
	Crfh950dnQOls0CpEorB6AYjwIFBq2iX/0aWgifd1JJ5JkZfG+bFue6FsY5Ujy9pqa9iviwH+XQ
	kwzrAh+wxThKw23FCY3uucNapRQSrqyIVR8nJldryWOiMbEw6sAaG59qtZa9sxoZPVH9lwMm0dc
	Axq4cZxq1JFVDuWeW1bt2WcfQqmY8LKMP9rVDyC0CI4b7T+c3toVwHffu1HJL4h4yy5QH9jVxDj
	xMQGIivpd7kOfblk=
X-Received: by 2002:a17:90b:4c81:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b94c7732admr1533255a91.3.1797418341559;
        Wed, 16 Dec 2026 02:52:21 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:21 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>,
	David Howells <dhowells@redhat.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/5] samples/vfs: show the project ID in test-statx
Date: Wed, 16 Dec 2026 03:47:37 -0700
Message-ID: <20261216105146.1375614-6-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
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

Request STATX_PROJID and print the project ID when the filesystem
returns it.  Show STATX_ATTR_PROJINHERIT as 'P' in the attributes,
the same letter that lsattr uses for this flag.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 samples/vfs/test-statx.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/samples/vfs/test-statx.c b/samples/vfs/test-statx.c
index 424a6fa157..148ce814cb 100644
--- a/samples/vfs/test-statx.c
+++ b/samples/vfs/test-statx.c
@@ -143,6 +143,8 @@ static void dump_statx(struct statx *stx)
 		printf("Uid: %5d   ", stx->stx_uid);
 	if (stx->stx_mask & STATX_GID)
 		printf("Gid: %5d\n", stx->stx_gid);
+	if (stx->stx_mask & STATX_PROJID)
+		printf("Project: %u\n", stx->stx_projid);
 
 	if (stx->stx_mask & STATX_ATIME)
 		print_time("Access: ", &stx->stx_atime);
@@ -163,7 +165,7 @@ static void dump_statx(struct statx *stx)
 			"????????"	/* 55-48 */
 			"????????"	/* 47-40 */
 			"????????"	/* 39-32 */
-			"????????"	/* 31-24	0x00000000-ff000000 */
+			"??P?????"	/* 31-24	0x00000000-ff000000 */
 			"????????"	/* 23-16	0x00000000-00ff0000 */
 			"???me???"	/* 15- 8	0x00000000-0000ff00 */
 			"?dai?c??"	/*  7- 0	0x00000000-000000ff */
@@ -224,7 +226,7 @@ int main(int argc, char **argv)
 	struct statx stx;
 	int ret, raw = 0, atflag = AT_SYMLINK_NOFOLLOW;
 
-	unsigned int mask = STATX_BASIC_STATS | STATX_BTIME;
+	unsigned int mask = STATX_BASIC_STATS | STATX_BTIME | STATX_PROJID;
 
 	for (argv++; *argv; argv++) {
 		if (strcmp(*argv, "-F") == 0) {
-- 
2.43.0

