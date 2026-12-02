Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181339;
	b=g7xNGdPWkl99K7iP9aZLJ2ibgf/9ajoLYn1r0x6CKy9nynsxxFMFSeG2Ynchnyw/d867
	 FGd3YouKHoJookdzeF8TCDgZyRJ1zRSbrw+2TdFH0E05QLoOj8Cx7Mx63ixTlrsibXYmA
	 RT/cjMhH285aUBtv8wEO1OAhjOogB9hWEyvP+G4O9XtsFWN+qR+Zu7TRaU99Slhf/hyUq
	 ToOWbQXdrdt6uvXPim5tpZiHuSQq6S3Yb09L16p4Da39A4AZqK+53SX1qezxAm769lc4M
	 tFRErmJPYBnu6FcXrxm4xRs9QZa3YHzB8YY57E1sWyMkfiQWYeAmV+OEGplvMupmdIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
	b=Aefl0F7L7B1/xaCqSkj3rfSjnYIqSaLrSH8kzs2uoehZNx9sc5gh/zXtf1CG7GcFHZAL
	 HfJd3U8MRyN/+9ui9Zu0QoX+VEueqYu1XPZPDiiYMSDaHM36lgoJEadBsBx4ZSLWwdA3v
	 6sH5s1pJ6Py1Cp2tgRHX8glXT7IQqPLfc65C9Kw2AHjecz1vKzApwI8x+rv9tQFQHnrdu
	 dQ2Oamf133kZ6a3nzy0OkfAJN1Z4Ryn6bw/1suhhk4lMTE7ByuLmMsUxpoUpLqQdVlGHa
	 Cgf9U6lKE2rrnkUV3fXUzZ89gFAsgxHByhuYVpdudXHOtsGPNG3ttf8xz4JCs+UY2Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSh4IV9k;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B283606A322
	for <linux-ext4@vger.kernel.org>; Wed,  2 Dec 2026 03:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B283606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSh4IV9k
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso10974469f8f.0
        for <linux-ext4@vger.kernel.org>; Tue, 01 Dec 2026 19:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181337; x=1796786137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
        b=jSh4IV9kw1rQqLhnlXNK+HgI8y6TD7OwBREQqZGHhLF1W3/qH3Y7rqp5gsAyGwm5Qd
         FRJh6IHACbcFkx0XtLVWcOqvNhIuXGuHZ6eRqMm6HmcnFrL6Sjn9RjmSyXHjnhCYXWhQ
         oryWIJXJtNsb+SLff0DUnWZQw8Ozc+NcIr2i50GviYZ08hKbtaYAAmAeX9VPOua0bOui
         9D6Hjux+We0LrZwSDZi5pbbsYFbYwkwWwsfkK87opJnarGlFUcJ2mj54/IF+z+U6QAWL
         LvW8FTsu/2yz7w8Y8tEoU569gL8KD0QOM6rZ/uHL+OFkMuApmfD1tcYHYQS9e2H24oa/
         rmVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181337; x=1796786137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
        b=FFqMuG+YtsgkChWbrJs2KhOSpQojdiFDID0ka+4qIG6xwyhZ60DoFP4eDGe/AtgfFz
         Vw0G7eWaEt5+eN0a4KrX00KCcjIsYwjv08Gpm9ig02Jydom5P41YLeWHa24xNNzFG17Z
         c4TZMwpqxj2vt7ZiXIX+Fd1foBf2EUidN+6KAufR/izg5WZ93Qcs+JFmcTrzL73yQ5w8
         E66rxJf8huAfEp7aC+s0Z01iJTsWzzKJ1b65oW6fkCyr8Un1Zn0BwmUMnIeckd0Zveav
         +KqslkU5RDSbZQ+BursmAnYY9hZnh/T1L9JUDKb8lCzVBNFTePK8dOwamXwolCuftQ8L
         zpCw==
X-Forwarded-Encrypted: i=1; AL+hErGVP9K8Gf26wvX114tBsdou/AwfNAJ4QYmcsraeaXT5speWCuRUFAGUB0kVz+Hq26a6kH7V6S8Vbvpv@vger.kernel.org
X-Gm-Message-State: APuU4Z8xEQxIL7CInyFPXrfPwSmiyc3FXBiCSJmcl23HUN3AweoTIVp5
	0EWF5lVThz/Wr2e4P403DTEH4xq7bcRJQQDiOaNz76H8kDb+uzwdcmCp
X-Gm-Gg: AZFdTZe5LZmt5mHvhtzNNobRXJtIc/1/z4bIc7IjXgvMUqKTHRLICpuJFckw/VUBKu7
	+/91dJjQ4cv3XJE+zFFet9H5W9GNaHPjEP9C/lLEwZb5le3Lg9/XVvzZkGdB3dSxfu7DYNGE4jo
	beIooFFmIAGdJNZsIlcibDVg9As2oZ+eQ5gQDYHFWx9mS9/ar9Oj2jfv9go8ZPF8uFN+UTTbx3A
	A6xOp2LxBCT01HjJl3jPYHhZX9jFWYvXjORbiGVJJ3ukfkViJUeL3XZ/i1HY+tVwt+NfUPQhsm4
	pUnPdBl7ukpsegAL6WtQN9n8ohSkfV/Oc55H6HbwWspmZSqb5Dwwe6YyKyK3R9ljtmyFXTcqqNK
	cQr1J/zbeQ03br44KlnhuHSs84HobAEt/O7obOeC81+KIhVrxYsELjRavC32IpiCCyp51ZwNrdp
	wRHe8xxQyFff7oW9A9nlVig4+eRZGk8Wgg6qI0u665O1f3Brux+691B0ru4+LeV9UBPju2I1uBK
	yFzuyv9RKd1Ok2KKb54xdoSd11x0eyFXo8mNEdlZp9dOTB7sai7AeA7BrtubrejRXRD86nqDcRW
	SNKKui4uA0Qme78tdla24OgdgkQn0qqINmdzIA==
X-Received: by 2002:a5d:5888:0:b0:48e:4300:c70e with SMTP id ffacd0b85a97d-4abb46bc414mr72657462f8f.46.1796181337234;
        Tue, 01 Dec 2026 19:15:37 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:35 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	ceph-devel@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	gfs2@lists.linux.dev,
	linux-afs@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-btrfs@vger.kernel.org,
	linux-erofs@lists.ozlabs.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-nfs@vger.kernel.org
Subject: [RFC PATCH v2 00/22] fs: Prepare for boot-time page size selection on arm64
Date: Wed,  2 Dec 2026 03:15:03 +0000
Message-ID: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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
Content-Transfer-Encoding: 8bit

From: Eric Curtin <eric.curtin@docker.com>

This series is part of the boot-time page size selection work for arm64,
posted as RFC [1]. With CONFIG_ARM64_BOOT_TIME_PAGE_SIZE=y, PAGE_SIZE,
PAGE_SHIFT and PAGE_MASK are variables chosen at boot with arm64.pagesize=,
so code that needs a compile-time constant (array sizes, struct layouts,
static initialisers, BUILD_BUG_ON(), case labels, #if) has to use the new
PAGE_SIZE_MIN/PAGE_SIZE_MAX limits or a run-time value instead. For fixed
page sizes both limits equal PAGE_SIZE, so behaviour should not change.

The patches here convert filesystems. They apply on top of the core series
[1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independent
of each other. Patches authored by Ryan Roberts come from his v1 [2],
updated for v7.4-rc5. The full tree is at:
  https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2

Testing: allmodconfig with the option enabled builds cleanly on arm64
with all of these applied, and the defconfig kernel boots to userspace
with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
this series is not otherwise exercised on hardware.

Tool use: these conversions were prepared with an LLM coding assistant
(opencode with Claude Sonnet), driven by build errors and followed by an
automated review pass. I have not hand-audited every patch, so please
review with that in mind and tell me where you would prefer a different
approach for your subsystem.

[1] https://lore.kernel.org/all/20261201015240.1017259-1-ericcurtin17@gmail.com/
[2] https://lore.kernel.org/all/20241014105514.3206191-1-ryan.roberts@arm.com/

Eric Curtin (17):
  smb: client: Use PAGE_SIZE_MIN in the lock element build checks
  fs/resctrl: Define the kernfs_ops as page-size variables
  ocfs2: Use PAGE_SIZE_MIN/MAX for the page-count limits
  ntfs3: Use MAX_BUF_PER_PAGE_SIZE_MAX for struct ntfs_buffers
  ntfs: Use PAGE_SIZE_MIN in NTFS_WOF_MAX_PAGES
  nilfs2: Test PAGE_SIZE at run time in the rec_len conversions
  jfs: Use PAGE_SIZE_MAX to size the metapage anchor arrays
  isofs: Use PAGE_SIZE_MAX for zisofs_sink_page
  ext4: Use PAGE_SIZE_MAX for the inline KUnit test data buffer
  ext2: Test PAGE_SIZE at run time in the rec_len conversions
  erofs: Make the decompressor bounce buffers flexible arrays
  ecryptfs: Resolve the PAGE_SIZE cache sizes at cache creation time
  dlm: Use PAGE_SIZE_MIN in the lowcomms buffer size build check
  cramfs: Allocate the read buffers at init time
  ceph: Use PAGE_SHIFT_MIN in the ceph_fscrypt_blocks() build check
  btrfs: Use PAGE_SIZE_MAX in a static_assert and min_t() for PAGE_SHIFT
  afs: Use PAGE_SIZE_MAX to size struct afs_xdr_dir_page

Ryan Roberts (5):
  fuse: Check CUSE and ioctl buffer sizes against PAGE_SIZE_MIN
  btrfs: Use PAGE_SIZE_MAX and PAGE_SIZE_MIN for compile-time checks
  NFSv4: Use PAGE_SIZE_MIN to size ACL and xattr page arrays
  coredump: Use PAGE_SIZE_MIN for the zero-fill buffer
  fat: Use MAX_BUF_PER_PAGE_SIZE_MAX to size buffer_head arrays

