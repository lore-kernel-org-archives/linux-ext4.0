Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938145;
	b=PLPdYDg0k3F3KDFl07435XznyTYIabE3jOabrYdqOf36qzKuDe6L92ngqXuqkKdlDkp6
	 GNp4CuSMAuLFkfsffN61ge7XUgjqQt0EcnC+cKrTskkeKp5R9LBvqmErIzSzG9melJyzC
	 upLPGgroC0QJ7Hm4eiDvijfd4A/94NA4U2e2OPYANHTGuagPXV5W829xMcUNdkU+tWz2H
	 b3346Rr9tc4SfeyMM52L6t0XqolEAwOKHummwt0HrlYP9app9pvPUkI+V9wwRxSWvR4Vb
	 FJ4BX00XFrM/eNc5I5loJMSA2eFsDR/rhI4CYIQyJKr9G/sStbKQ8NCBM95NqYSx2ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938145;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/XoMO39g0Yk2c0WUCmfrll0ECzD0+7yoaFwhocSPp48=;
	b=vgrBtgnlbqhkN5eLrCyt+oX4ecAAXACCSuVfthcIsC4CXfPFDfoKC19WpvjzV8kt7PfL
	 qcBl8doyU5zC22PikNsUsESxBtedY43NMqMXldsHIoEfgAqX1uopj/yoMJm+nZ3wJ7/zh
	 U8XxWjBy/3SqhaEkaQYKT1j8O7o/Z286kFQZy0IFysTWr2YjFqq5oGB/VZzT4X7H9+kNh
	 nHhB7WaI+uHfFC+sJPUommSkFVA8uFK/Ugwm8i6MEP01ueOQo6+FgGT8Su84sXkbPFg1F
	 XTI7HE241RXlLHy6bgSnETkB+g62TII0El1Curqz2+X0TntYEHRJohHzPh5Q/2ZNp+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gDYcz3Hl;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92C0606A31A;
	Tue, 22 Dec 2026 11:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A92C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gDYcz3Hl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=/X
	oMO39g0Yk2c0WUCmfrll0ECzD0+7yoaFwhocSPp48=; b=gDYcz3HlJA2ih5nv37
	fkD59he38BM11ldDERTGOLFQyKijbNEf4ZlUyFnI9eIx0PwgGdaH2QZWEIW46nb0
	PROLg8JBo6v8g8yxIG110gMlbnh06hKgw6XEy0PRjCZMfeHaiFGu+815mlkU2OQM
	z0uNZ7w5UfspgIqpY3VShWYEA=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnr4S2WyprXtQWQw--.36138S2;
	Tue, 22 Dec 2026 19:15:02 +0800 (CST)
From: shaos <shawnq1@163.com>
To: linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org
Cc: Shawn Shao <shawnq1@163.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Jan Kara <jack@suse.cz>,
	Eric Biggers <ebiggers@kernel.org>,
	fsverity@lists.linux.dev
Subject: [PATCH v2 0/2] fs: verify holes in block-backed fs-verity reads
Date: Tue, 22 Dec 2026 11:15:00 +0000
Message-Id: <20261222111501.216609-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDnr4S2WyprXtQWQw--.36138S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XF48Cw47Jw4fZFy5uw18AFb_yoWkJrcE9r
	9YvrnFgr1rtFWxGw4UGrnxXrWfWFW3Gr13Ja1YqrnFyw18KrWfGanYyrn8ZryrKrs0kF98
	Kw4qqFyruw12gjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRMfOzDUUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0Bdpd2sqW7fGLQAA3f

From: Shawn Shao <shawnq1@163.com>

fs-verity requires filesystems to verify hole blocks. Two read paths can
currently return zero-filled holes without verifying them: the generic
synchronous hole-buffer path in block_read_full_folio(), and ext4's
mapped-prefix fast path in ext4_mpage_readpages().

This series verifies holes before completing the folio. The generic fix
keeps the folio locked until all hole ranges have been checked; the ext4
fast path submits any pending bio before synchronous verification.

Eric, I split the fix by file and added the requested Fixes tags and
stable Cc. I also prepared a generic/574 regression for tail-hole and
interior-hole layouts as a separate xfstests patch.

Tested: Full x86_64 KUnit-enabled bzImage build. Five-image QEMU run:
clean and valid sparse files read successfully; tampered tail-hole and
interior-hole files returned EIO; mapped-data corruption also returned
EIO. The corresponding xfstests script passed bash -n; the xfstests
harness itself was unavailable because this host has no loop device.

