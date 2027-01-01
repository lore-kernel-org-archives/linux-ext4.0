Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798837103;
	b=SJOaGnWhNXrYVnyhhhaq888tfhiqN6QlhLrMQk7eXNN1M8kPCRpyjhNUOe6ZUOtWcLZB
	 3jUxYeSLhP2mUqf099ZrqH8LvCK7x7n1U2oKkedymUYfCPw53fwS9dtBsG3b/AGKw1ppw
	 sGhxTlkPBZ0tnCZ2UEebDYJJqtUW6mgr5ar65P1E8v24ReFgBB5GR4BxtW8jGhzHcB/+1
	 JO3f6AzDEQIwNp/IpN6n/MmWW8DKJTlKS++79sGbNnpDC4gJbNZftTg4NVoE3JoAIYSWD
	 yoD8zkOAdJHrAsFA3eJtX2MPwL3lwo1Z5HqkBj4Y/QQIuOuqxikjwCnVgfvEge5+zZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798837103;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sSyV/6XejcqKOVpfSvk8Tp4DdM9b/iOuz+Yygpy2Drc=;
	b=4ieu8lVy4xKWAL3Izd52FLj154d0X+8r46pHziSqiS1OpeM/dQDZzRweaem/9qwi5k2f
	 skfhhgoSPe/Ynu/Tz48RndrcEuoeqr/JsY/W4L2au71fYQZQf6+YH9uU2eWfygZpmWfZQ
	 6FIYKXGq9Bi5KF6vVGmWegYngJ+K4av4CypRoy2YngfVWcsh0zpYOEh0S45hbOqS9TJXt
	 e31lqxoAu8wsaG/2t2eLNlDm4/mNWj3pubtyjYU+uzwep0DrOAOhgJmU+e32DEkXzGcQq
	 Xbw2m4UAT0qSXQmEd7xmqfLNrzxdWgpjSLTqT7bVNhHxsUoN6dqLVFHCTLylZBB0Iaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRjJeUjh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7600F606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 20:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRjJeUjh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEFBB1F000C4;
	Fri,  1 Jan 2027 20:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798837103;
	bh=sSyV/6XejcqKOVpfSvk8Tp4DdM9b/iOuz+Yygpy2Drc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kRjJeUjhjVEkFR3/PnoWzlKZeP/CV/NbTEyJ4fP8hAz6jf2RGbZV3x4vuG1WeC/h4
	 H2b4dmEN5w5hst6H40qvyGhVBNAhnjoxOkAOXBa+mLDDHcKT0EFmFibr5fry7ho2XI
	 2UAAxypzD8jVcSVpQuBE/fHVPkvwUaFK12gIeey0JrrrJ3+tioBuMiNeqcvrH8wdb3
	 l8ULEI//rJh+lfYHqGsG+hWIcVplH/gQBM/yENr+FSOXSDlGItIHeBuFE1VdSlb1zb
	 UX0Kcwo++9X8Nwrzfqa2Yr+b1iY8KyQW3igRGbEe0bwxhF0qQfjSP6T+Kw050zEWRn
	 9P3d5Zrmq/Z1g==
Message-ID: <sashiko-outbox-295025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: honor write streams of direct writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abolfazl Abbasi" <abbasiabolfazlit@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20270101205009.1428532-1-abbasiabolfazlit@gmail.com>
References: <20270101205009.1428532-1-abbasiabolfazlit@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 20:58:22 +0000

> Commit 02040353f4fe ("io_uring: enable per-io write streams") lets
> applications pass a write stream for a single write in sqe->write_stream.
> File operations without support for write streams ignore it, and ext4 is
> one of them.  Block devices and f2fs support it for direct I/O, and return
> -EINVAL if the device does not have that stream.
>=20
> Do the same in ext4: pass the stream on to the bios of direct writes, and
> refuse streams that the device does not have.  Buffered writes still igno=
re
> the stream, because it is a property of the request and not of the data in
> the page cache.
>=20
> Signed-off-by: Abolfazl Abbasi <abbasiabolfazlit@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101205009.1428=
532-1-abbasiabolfazlit@gmail.com?part=3D1
