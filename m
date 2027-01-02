Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893572;
	b=XGg8fibz/BHuhLEL9KdEu0pWTrtsZq4xCGtbgxqKf8iCfUmgzaeJWiSAqNmLEOR+N4CU
	 thoOPAGPoSLEvXhpd1Fs3ZfjLbjIm7+jqEOCDhtEct3KKLp/MY8Fo3HECsKK8JDPKX+ug
	 BZBufjJHJaGh8dbmwLyuLVmsFDKoQxHFvFXRv6eCA28ZthjeswCtjCJXkQqw67rQQ8IsL
	 k0BzMUYb0skBMgBmO1JAEi/xS2MmVHLW/DpVHklbJ8RIj0QkLxBzj6VF6uk206VgUSZAt
	 UAvnt8Xbqjg8LAVEmdm/dPv9519zs8/3FDUWn5n2VoX7QstCb+4IHqPF5J2M9TNTjNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893572;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=aNmvt42/3bfFq3vhCdIT4a1qL1MCWOavXm3uGtrfgRU=;
	b=W0lcpsdX/PSWAHP00fuooBM2VH+G1wYQznvI98Abw+e2ToJ6WUAo67yc8WqOlRDk8zWP
	 G2YYhEnYma/9iKSqTTOoebBmQ9jD0vHlJ2lU+82PZ4YwT0wdfBfBC8c68ImxSt7A2/4lY
	 CLVJ/+4wN7r8LO4eXJBpEyjKpSbcJZkT/X8tdvdIgC/as7YjYR2yKnG++2zVE4GNwx2xr
	 qTsLg2UPMmwmh2aVIfoN8zS2DeJOzE30fPowfeksqvUNxn4ki+CLs9um5M/HT7XxpgKD8
	 /MgFts9DHNC4QQ6MTmqFvDSyRq2F8gEF2zUzsetIR0HCfLm8fjLhGoqQYtGhBH3cASw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PiG5kDvK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040B8606A31F;
	Sat,  2 Jan 2027 12:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PiG5kDvK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DB681F000C4;
	Sat,  2 Jan 2027 12:39:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798893571;
	bh=aNmvt42/3bfFq3vhCdIT4a1qL1MCWOavXm3uGtrfgRU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=PiG5kDvKUN62l4+ZnHAvYAJxz4btQYfqHfEQ4HZkWluDZ5AHmorLPxEXMy5b5w510
	 Ta/lwKEZv3VOciAPKFND4MnR9aOdkceoNPo+WFRiO8Uhdm3Gd3P5I3fK9XUBRp5Qu0
	 0o6CpCkNzFag3bR0wv7zdlMhLgzL44UhZwkk83t4Icoosl9g0AZl+6mTbmGRMe5PQz
	 X72ju6SHCxy0wkew5pVMiNDXOZXwGYw4nHnFzJV1FpezLuwpldEpb6jzKIaCeqFB0f
	 wekrxCah2Ot9dKwCYSzAql1oDv1Ij8fkASteQ6qNXdEIVG0kf5aaufxZJEq8sln2sP
	 VQW2AgicPViSw==
Message-ID: <78c834f5-5ccc-4818-ac48-35e4c457e74e@kernel.org>
Date: Sat, 2 Jan 2027 13:39:24 +0100
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/khugepaged: fix bufferless folio left behind on
 collapse rollback
To: Jelasin <captainai@foxmail.com>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Nico Pache <nico.pache@linux.dev>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Jan Kara <jack@suse.cz>, linux-ext4@vger.kernel.org,
 linux-kernel@vger.kernel.org, Pedro Falcato <pfalcato@suse.de>, tytso@mit.edu
References: <tencent_E69EE4DA422DCF54D489253ACCCEB3EE880A@qq.com>
 <sashiko-outbox-293872@kernel.org>
 <tencent_B0B9599744017303A1706652EA3613ED6709@qq.com>
 <sashiko-outbox-295302@kernel.org>
 <tencent_D4342997084A6906B0CE20B17B1692D54405@qq.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <tencent_D4342997084A6906B0CE20B17B1692D54405@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 1/2/27 11:25, Jelasin wrote:
> collapse_file() calls filemap_release_folio() on each folio before
> try_to_unmap() and before checking folio_ref_count().  For buffer-head
> filesystems such as ext4, filemap_release_folio() detaches the
> buffer_heads via try_to_free_buffers() and clears the folio dirty bit.
> 
> If a folio has an unexpected reference, for example a GUP pin acquired
> by process_vm_writev() racing with MADV_COLLAPSE, the refcount check
> fails with SCAN_PAGE_COUNT and collapse_file() rolls back.  The folio
> is put back into the page cache, but its buffer_heads are already gone.
> When the GUP pin is released, unpin_user_pages_dirty_lock() calls
> folio_mark_dirty(), which reaches ext4_dirty_folio() and triggers
> WARN_ON_ONCE(!folio_buffers(folio)).  With panic_on_warn disabled,
> ext4 writeback later drops the dirty folio with a "page ... does not
> have buffers attached" warning, losing the data written through the
> GUP pin.
> 
> Fix this by unmapping the folio and verifying that it has no unexpected
> references while its private data is still attached, then releasing the
> private data.  The expected reference count includes the private data
> reference and the PG_private_2 reference used by fscache.
> 
> Private data can also be detached asynchronously without the folio
> lock, for example by NFS commit completion.  If that happens between
> reading the private-data state and checking folio_ref_count(), the
> private-data reference can disappear and mask an extra reference such
> as a GUP pin.  Re-check after the private data has been released, or
> was detached asynchronously, that no private data, including
> PG_private_2, remains attached and that only the expected base
> references remain.
> 
> A FOLL_PIN holder can also mark the folio dirty without holding the
> folio lock while filemap_release_folio() is running.  Re-check dirty
> and writeback after the post-release reference check before collapsing.
> 
> The folio lock prevents removal from the page array and the xa_lock is
> not needed until the post-release check, so acquire the mapping xa_lock
> once after the private-data release rather than bouncing it around the
> release call.  The post-release re-check still runs unconditionally
> because asynchronous private-data detachment can make
> folio_needs_release() false while invalidating the earlier reference
> count observation.
> 
> Fixes: 1b6444331beb ("mm/khugepaged: enable clean pagecache folio collapse for writable files")
> Signed-off-by: Jelasin <captainai@foxmail.com>
> ---
> Changes in v3:
> - Take mapping xa_lock once after filemap_release_folio() instead of
>   taking it before and dropping/reacquiring it around the release call.
> - Account for the PG_private_2 reference in the pre-release refcount
>   check and check folio_has_private() after release.
> - Re-check dirty and writeback after the post-release refcount check.

Don't send any new versions before you have feedback from maintainers. And as I
said, Pedro is likely working on this.

-- 
Cheers,

David
