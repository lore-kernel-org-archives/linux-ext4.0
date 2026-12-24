Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155480;
	b=zxGEpwsbWeN91Ax0FdzyoDneBma+TlJFa0FjlfEwt2t7Gn69ULzSVArjBYbPaaH0ew03
	 rS/qZA0nsIvXgQQ7bI9Jdni4ScaAUBcq8CRHkqnuYoOCOvgI+t+tHRi8S/03rXFGediM4
	 fSo1FveWAmASj0lxxG+r2rxh7Ar3jQXImGoZyCYTTZptqA5cyHWQOrdqMP5s3mnC/pWv+
	 oaUalzpTw8PjxBZKoFvonrbYuRSuD2/nl75rNRzrjzOJH9w2OLPCdhViR87tOIdxlQSeS
	 lcp63DZ1wXNJSXaFUsuehMPBrgZqJgM0xMTRBdANLoBbFXtiTprdrQ9NIvkrnH2h4PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9Gj5IZ/yc0SqOoeJ5af6DUSE9tqEyIafmwuC1KVHARQ=;
	b=dass8udRRWwxJedUkNw+Zdb2NKDUJxxbo1yVTgrSX+LzJFLWox8CQr8nOqlFo4OOm1GJ
	 1z+LRu1iN0Y06UekfOcmE9SeXEC4DK7HHd3ueZnnVSZOuRr5VUBHfrbN+nMHD3xKSZoXK
	 6wygJuYM0Q1+giIyHdLV4oyjlTbZI5QlozQbui1YraDMXU2szh87YBZrjaUR8B0XyuZp4
	 8M/etE1NlVImPHkpwyM92O3YlTN0krEz3GgK8kmrv2WaWLsQJ8LOWomdQhzAa1zhMj8dx
	 HP9wu/lAtNcr72YiElTOQ5LiZ2MoNQzaxmb57HsZAdiwZQ7KVU4P61BrvyUdnGSX0pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0yj8rqs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCEE606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 23:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0yj8rqs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A8861F000D9;
	Thu, 24 Dec 2026 23:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155480;
	bh=9Gj5IZ/yc0SqOoeJ5af6DUSE9tqEyIafmwuC1KVHARQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H0yj8rqspK8t3MUeq9zoFDCdCzZRK2T33WMdmQnnW6wiiupKOgrZ638XXNIqDCMbp
	 de2Fol74jPTYgsX4P8I9Bpwshijczj+bh2k8l4Ok0N/lAm43nETA7xZsWHdW1yB1Kk
	 MW47HGUmQHkQWGXEO1fEGxzKhPM5X3R+0CoHJUcyAeBdLYHP1GoK1s4JwMIKIaaUTg
	 Cj09yoNZ08qVNkDfWkppalUNVWzAEDvlrE/myaxBDBx0FMypNHFSXUzyLxhUlsR/6n
	 XwIE3lKgLduabULzrRq//uuFbctMM3+Xby8REUHcEJnXjV4lg8dwYJ35JuyovqT9YD
	 QrJdWjeHoTwHQ==
Message-ID: <sashiko-outbox-287749@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: fix setting the corrupted flags of a block group
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261225-mb-corrupt-bit-v1-1-f725725e9fa1@samsung.com>
References: <20261225-mb-corrupt-bit-v1-1-f725725e9fa1@samsung.com>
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
Date: Thu, 24 Dec 2026 23:38:00 +0000

> From: Daejun Park <daejun7.park@samsung.com>
>=20
> ext4_mark_group_bitmap_corrupted() sets its flags in bb_state with
> ext4_test_and_set_bit(), which is meant for on-disk bitmaps. All other
> users of bb_state use the native helpers, such as test_bit().
>=20
> On big-endian it sets a bit that no check reads. For example, ext4 keeps
> allocating from a group in which it has found a double free.
>=20
> On most architectures ext4_test_and_set_bit() is not atomic either. Two
> tasks can both subtract the free count of the same group. Commit
> 9af0b3d12577 ("ext4: fix race when setting the bitmap corrupted flag")
> was meant to prevent this. The helper can also undo a concurrent change
> of another flag, such as EXT4_GROUP_INFO_NEED_INIT_BIT.
>=20
> Use test_and_set_bit().
>=20
> Fixes: 9af0b3d12577 ("ext4: fix race when setting the bitmap corrupted fl=
ag")
> Cc: stable@vger.kernel.org
> Suggested-by: Zhang Yi <yi.zhang@huawei.com>
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-mb-corrupt=
-bit-v1-1-f725725e9fa1@samsung.com?part=3D1
