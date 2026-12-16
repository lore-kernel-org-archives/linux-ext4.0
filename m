Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418487;
	b=TMYk8kzNZTcl5+yoyVZwoUH6r8qnvv/TXpni7tL9QCglGazqQSDahuVG+5nj3/QqHxZZ
	 R/s5efVsA9osXr8ndCZrMzIZlnKUIyk/Biy3NmvAbM60+roFXUkh80MMz3NqwgX2UuhOA
	 xIpt/pV203zE1DDHCe7O9ALXwnxZC86/k+RYr2udd5crzcYWpXyw94QxVIrZZlp8DBpyP
	 TWWZIdS9wWNMCAf8gbRryH6txYoeT17g+sIrAmmLKFYMuQKA9fyXGxTiLHjYE4+f8f5/f
	 qNM6z+wLTQs9St5GZ2YtR2+zeF0100vM3GpUge2dHxkw5d0MMwA/gDMULAaVtkUBvDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kpp6c5BhXJQVlThKwcgm9vGKIKPZI+3f3Bfn/BGE92E=;
	b=osQg6zI6MhXM9kV1wXWP0rYFm9yVGVZNQq5UF00dmcOMX+MyMllJFVhptZAQILVpoSE7
	 x8SeB8x3GchPWhkicX5OYdsfR9nLLGyoNFDd616abmDONxtrEfcrORlmHyXdqReuyhk08
	 FRpLHhrusA5qEvhLUuOUf0DvBJ+cnDia/pxkn1olzukmaR1UAMqtWkIR1mjQY6Kg2lqB6
	 lTeSnW3QAOTeVhVE/d2tE6qiALsNWDN4wnWMtWnsSqz5m9aD/P7B5DrDLkBTPXTH166Xp
	 xuNmBC7QVIrxQkC6S5R01bO6G1ZrHyE/ZVRfr8Dl1/YDp8tsuNle0sGv2Yw+nfqTWdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bpTwM6YM;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE22F606A686
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 10:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE22F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bpTwM6YM
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e62bd929acso900348b3a.1
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 02:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418486; x=1798023286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kpp6c5BhXJQVlThKwcgm9vGKIKPZI+3f3Bfn/BGE92E=;
        b=bpTwM6YMziUd0eT1j4Z1/gpi39UwINl944ADAU1+7vmtXVRR24q27L61PWAbi1Tifk
         16vOWKYyqmEfcjRsj7fnU7ure7PjVjZ4XHew2b/m5yJJskvyIAVXtRZE2k7Bzd+KWtj7
         yGXcMD+/r/h8PvIYy3htbUEbSe7xX7eWFhcCn66z5ZRl5+6VUPosgVNEE6SI5TTrtvYp
         FAT31rFLFgIe6gYYiwpWL2DAFzv9egZmRrMJ4XZgh9qIFl6JiAhmi1WTfqnOcmfRZYNf
         uR4SfOPvsyFNzECMAFzGvk7h0dvTaPG5yX2h1xTA8O7xrOqd43EY6DxFlIDNZ4cjOkC0
         wh+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418486; x=1798023286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kpp6c5BhXJQVlThKwcgm9vGKIKPZI+3f3Bfn/BGE92E=;
        b=RqUrvoXITysIbS7zdJ5EJ3474h4h9qE156AbEqqcWZ+SdERCpFGpUhOD2uMjSOceTM
         9Y1yOUMMl/jW3bFPG3DPNzs8dpznQHEYmCSIa8+MlUj/pT8zoRLngl7+Dvc4kOqJMz8+
         TlGNjvn/x7bdMlx4qCG1ZvZ9q6y/dUiETARCXOtfsLDZwq6vV3h/YLsOuvjJJzQH+sq6
         r5F3JkdP0tXIn4Nrwudzda2uUblWaSO6CubD7dI3/+mFiDEjUrz29V9M14b3WG/u5idl
         JYdR06oEYJMdSoFGSGfMOZE++UC7TzyAIj3yRN+7ypvOFB+D911KmjbB9cAVrJmPM1IX
         Yzgg==
X-Forwarded-Encrypted: i=1; AL+hErGs0U3uHiVVlFKSzfD1axGRVZj2Uv7CmKgC11B/GcV9y1Nb9jAvDNAslv/SZRSno/rMaNvYhvzHWZjg@vger.kernel.org
X-Gm-Message-State: AB4q+uF54fECbiQQ9BtGhMvyzj19Vlz1F8H1PD+U+MHPbAVDMhtYp8Ts
	2vKl0Ve+ajLQLFHf53upRAXp3pyJTwDl2ZRiJ8qJBESQrlv8psbhLNmpqO396msgMg1gRtc2LGb
	THkUg29XZZA==
X-Gm-Gg: AZFdTZcZqCNTPJmq5aE+GpsdUZdQwYE34TiyxZoh7V9qYhIDbm5jCT2dcGKEIBStTb/
	JWDb9d0EJ8GpgYRFNARSfU4AOtcHX/IAEHNlG8WlgwikKrmRtVqtSL6CejiGLFFvF91kSeEl71O
	ndAzL0xbacEmnlaOO5tWpNwmOsWkQUu9GJlF0OQ2sKjSg9x81qcm/OM/3JyEgMxWhJTWwEoDCf1
	udJFS73NSDzYSb2+gWewXyxE+bk4kyIRcLEvDhxgQ4uHqp43HW/pKJX8rK3kgGV3HIa0rUCmyOr
	inILSxsP9FG7M8qi6kY9dYO5A4wMKYfeVjufO7Yxlf117CeKVZ5BdE8nMt24kGJzUvjfoKpB+y7
	vQb+MB0714eKKrFEiaSM03wu2TJt6LA3I1P8LkzVxFiEigNy+I8TbQMBRd2bbV+fjrJmN3eoIJ7
	Y7V8fVCNlZCbPipn5o6fwXUxQi7gF/o8x+tXJuiPMcvQddvlmVexd3dBF5ymeVaagNdlgk32aS4
	9yiDR4XXX2LRZmGDzvBS5Yc0Mz/G1715sKcFCOdn4RvRi1tds4GioDiYUcdP9APVcBN0eye18Xe
	VJQq0FaNmdifNLGg004yOrpMQqPxKM4Cteu80oNq1VZRwbdsQfnPODqHzTw4fye+rhCCLwndbC0
	RXnJR9Bs8wOERiwc=
X-Received: by 2002:a05:6a00:4506:b0:8e4:bdfa:20ef with SMTP id d2e1a72fcca58-8f0a3906493mr1481973b3a.38.1797418486021;
        Wed, 16 Dec 2026 02:54:46 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm4761873b3a.53.2026.12.16.02.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:54:45 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	David Howells <dhowells@redhat.com>
Subject: [PATCH 0/2] add a test for statx() STATX_PROJID
Date: Wed, 16 Dec 2026 03:52:35 -0700
Message-ID: <20261216105434.1376465-1-adilger@dilger.ca>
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

Add a test for the new STATX_PROJID statx() mask bit and the
STATX_ATTR_PROJINHERIT attribute, posted to linux-fsdevel as
"[PATCH 0/5] statx: add STATX_PROJID to return project ID".

The first patch teaches src/stat_test to check stx_projid and the
projinherit attribute.  The second adds generic/812, which sets project
IDs and PROJINHERIT with xfs_io, and checks that statx() reports them,
that new files and directories inherit them, that 32-bit IDs work, and
that the values match FS_IOC_FSGETXATTR before and after a remount.

The test is skipped when the kernel or filesystem does not return
STATX_PROJID.  With the kernel series it passes on ext4, xfs and f2fs;
it fails on all three with a kernel that does not copy stx_projid out,
and is skipped on v6.18.  generic/423, which also uses stat_test,
still passes.


Andreas Dilger (2):
  src/stat_test: check stx_projid and STATX_ATTR_PROJINHERIT
  generic: test statx() project ID reporting

 src/stat_test.c       |  12 +++++
 src/statx.h           |   6 ++-
 tests/generic/812     | 104 ++++++++++++++++++++++++++++++++++++++++++
 tests/generic/812.out |   2 +
 4 files changed, 123 insertions(+), 1 deletion(-)
 create mode 100755 tests/generic/812
 create mode 100644 tests/generic/812.out


base-commit: 71641219a506ac62bfa231592394265ca812670e
-- 
2.43.0

