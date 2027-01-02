Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906521;
	b=3AitzuzAp5H4lMUQTeTXDyykafgUHqxJ4skD8a8pYVaQn23/JsolvVOs8gr213q7wFVR
	 c/kJU2fIkPMx9xJBKWx6JLz5Dd7X2Xnkywd/rlsnoV4TMZ/1ggXuW8DRzNaj9vcBxeRWf
	 WVO32S8zDlfBsqD3kQ2rtz73L6n3Q9M1agmkvmS4RpU0lQt8IisS+IY+rV4EAEqMK/ahb
	 Xb7A+n34/LgHBg1OOw++zFbXj3j5uipXqNH/U40BUMaHEQmNfpm6qwu2wrhsfPLiULDdA
	 H/S2zHeOsxqfvwZivnkAzxt7NvrCX3JoA8RqgZCHTyiFqvYY9To3NcJxdqG4LLmf3TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906521;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EQLYW2ZzpBUa6Y6Wr/zDPZw+uHuOQeeiBHaaFpOkOek=;
	b=LYPEZ171GCNiwy6QixPF4XGPsLn+uVPirvIYm6P0m8uM/Ib2ZNibAitY8LceZwT9P0EY
	 +7vypD8RRJF/dxfsH5xVrqKMuZ0knKmOmuq+DfQxg0RBpZooNnn0kzlAeLbr/Z0NL3tG2
	 UrLze+kRh0e3pWCdKU5k1+QH9RA5ZHcotQuVKcBr6DPWOve6JNnQ1rcvsTfT6bgXXr4zU
	 qR9ct946A8zGk269k1ws8b5mkdUe6UHPLMPo+IZiGzBI+I7wzcoo72hG1fty1qcN+Mgg4
	 tK+B8YWNB7YhWMkOeTM73cYKciXbVIgP43LbdvAcgUKCqubT7dd9yfygVxpRZj0xZuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TU4JLmFf;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E135F606A690;
	Sat,  2 Jan 2027 16:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E135F606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TU4JLmFf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=EQLYW2ZzpBUa6Y6Wr/zDPZw+uHuOQeeiBHaaFpOkOek=;
	b=TU4JLmFfQgBZJo00WT4oTWi5FKpt8gcI3MbeH1LKgq/Rf9t/zdy1mGjVd6wDAk
	s363mBcOOS8i4zqf+YKZoTBbVPyV0UjFOKKfAQYMlR+ifnQA5xJtEdvm8KnK9WKh
	AUy8C8mVuEAxVSTX5D2E5QBpWuWfi2CXnCjmZ0ytQOrAY=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3H3p2IjlrBcAtTA--.29911S2;
	Sun, 03 Jan 2027 00:14:47 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: ebiggers@kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev,
	tytso@mit.edu,
	adilger.kernel@dilger.ca
Subject: [PATCH v5 0/2] fs: verify holes in block-backed fs-verity reads
Date: Sat,  2 Jan 2027 16:14:46 +0000
Message-Id: <20261231052805.d7c04929a7ec42ef@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230184921.GB2498@sol>
References: <20261225103854.2552691-1-shawnq1@163.com> <20261230184921.GB2498@sol> <20261230185426.GC2498@sol> <20261230190137.GD2498@sol>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3H3p2IjlrBcAtTA--.29911S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUcT5lUUUUU
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RfO3Gs5IndfhAAA3o

Patch 1 verifies in-file holes in block_read_full_folio(). Patch 2 verifies
the zeroed suffix in ext4_mpage_readpages() and submits pending I/O before
the synchronous Merkle-tree read.

The generic/574 test update is being sent separately to fstests.

Tested: the updated generic/574 test passed on ext4 in x86_64 QEMU. It checks
uncorrupted buffered, direct-I/O, and mmap reads plus corrupted-hole failures
from offset zero for leading-hole and mapped-prefix/tail-hole layouts.

