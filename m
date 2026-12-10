Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877868;
	b=vUrIflUo2udLdRuznPUsZAbAuug8sqJh2KriXyxTFeFqtnfP3dAlocvnIJGkYZfa3t1O
	 DiqrrDUb7ad9IfRa/osgE4IgN31OHL5iyOYoL2UNvz3/Vhi7V3aIEKAByim9dK3uoXdR9
	 d+fp1YhAVaiV4ZoMd4Eg22fw7UFSwJUBzhVoesgkJjMtDvzatnZCvg3iEvDr1lH6wG2IA
	 yoZf0mOcM0Mn9uHwuIQ/7sF+Dyg5JGX9iyiHrked/9sSudZ4XCJ7G+hB+y19wq3nS6JuO
	 V2P0oxPTcw/93K1w36+A1bMyCK+SBlFC79pLrmcwqWDyPatOYnpxqZTVZQmXdpQiV7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877868;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NsTcs6wIJTidcuxe8rsBKBI+YftfwBeJoRbsVtJQN0o=;
	b=Vgmtfv3Yg5+f+e9+X+W6qIcvkauV/6XyUk+B7G5As/VJWy7n3RGlxpnh4sRDRTUH8LFX
	 HyyCFZVOeagByrYZ38z3UWr8o55WVA3H4FwrdxL04qJyr7WWfCeIInoX/XqPV6reZEaxG
	 0Xwzry5jrboP3j1tER9WpGxFA6FSp/+GvxINWB4Krmdzf7ULT3NpF/mNPfpZiFdLFpcKX
	 JTH8X+ZaAWT4XgabwJDeQvpSNyvKfvWcklq9BAVTxBTKkm0ON5hYsdTs9QWQ6c4g5wMzL
	 10LHoQ6PXATg6LkczErcMhDnZWIXn4uURuSbMYtMoqfRFkZtguvBFjIN9MunGse1ZVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/WbFceF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90030606A31A;
	Thu, 10 Dec 2026 04:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/WbFceF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E70611F0092B;
	Thu, 10 Dec 2026 04:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796877868;
	bh=NsTcs6wIJTidcuxe8rsBKBI+YftfwBeJoRbsVtJQN0o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i/WbFceFSEDcDfKMf+VQO8nZPC7nEFijxFyRt7o9tXJ+rrGsqUHhOzXGb1M7OO90C
	 wWtqrw7brFhqoEpsfuiWgNXYExjo2xQ/D6J01lI5bzMsf3cjh0ZZenakY4ATCj8hPt
	 mBkBm+pv1dhwY7AuPGp5j1cgm45KRhI6X/nnr9xaXk5PUF1OI1nbPp+JTiC313jK9E
	 KoN8B1hhzvRg19pJK/nf+2aX74jn1HR4tXG6DrQNTgV23dq56Anj+C1eNV5ryjcDRi
	 MxiohnperUGkVKKIJH1fDn90iZGX6jaRcXB4v9cM8rV6EP8gadmMKWZ/Abb5whi4zE
	 V1OVk0HMUMtkQ==
Date: Wed, 9 Dec 2026 20:44:26 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: fsverity@lists.linux.dev, linux-ext4@vger.kernel.org,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Christoph Hellwig <hch@lst.de>, dsterba@suse.cz, tytso@mit.edu
Subject: Re: [PATCH] fsverity: Hold inode lock while building the Merkle tree
Message-ID: <20261210044426.GA2228@sol>
References: <20261209231745.53819-1-ebiggers@kernel.org>
 <sashiko-outbox-259867@kernel.org>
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
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-259867@kernel.org>

On Wed, Dec 09, 2026 at 11:40:31PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can an unprivileged user hold i_rwsem here long enough to pin
> sb->s_vfs_rename_mutex across the entire filesystem?
> 
> build_merkle_tree() hashes every block up to inode->i_size without
> skipping holes.  With PAGE_SIZE blocks and SHA-256, a sparse file only
> writes about 1/128th of its logical size as Merkle tree blocks, so a user
> with minimal disk usage can hold inode->i_rwsem for minutes to hours.
> 
> A concurrent cross-directory rename() on that file acquires
> sb->s_vfs_rename_mutex in lock_rename() and then blocks uninterruptibly
> on inode_lock() in vfs_rename() -> lock_two_nondirectories().
> 
> This stalls all cross-directory renames on the filesystem for all users
> and triggers hung-task warnings (or panics with kernel.hung_task_panic=1).
> A concurrent unlink() similarly pins the parent directory's i_rwsem in
> vfs_unlink().

I think we just have to accept this for now.  Being able to hold i_rwsem
for a long time is still better than the status quo.  And other
unprivileged operations like truncate(), fallocate(), and write() can
hold i_rwsem for long periods, so this isn't unique to fsverity.

FS_IOC_ENABLE_VERITY is also killable, of course.

The fact that sparse contents are not treated any differently does make
it quite a bit easier to issue a super long operation, though, which
isn't great.

I think that ideally the Merkle tree building would have an optimization
for sparse files.  And in addition to that, the Merkle tree should be
able to be sparse itself like what XFS is doing.  (For ext4, f2fs, and
btrfs it would be a non-forward-compatible on-disk format change.)

> [Severity: Medium]
> Will calling fsverity_create_info() with i_rwsem held deadlock against
> request_module() when IMA is active?
> 
> With builtin signatures enabled and a non-empty .fs-verity keyring,
> fsverity_create_info() -> fsverity_verify_signature() calls
> crypto_alloc_shash() in pkcs7_digest() and crypto_alloc_sig() in
> public_key_verify_signature() without CRYPTO_NOLOAD.
> 
> If the algorithm is not yet loaded, crypto_larval_lookup() calls
> request_module() and waits for /sbin/modprobe to exit.  If modprobe mmaps
> the target file (such as libc.so) with PROT_EXEC, IMA's
> process_measurement() blocks on uninterruptible inode_lock():
> 
> FS_IOC_ENABLE_VERITY                /sbin/modprobe
> --------------------                --------------
> enable_verity()
>   inode_lock_killable(inode)
>   fsverity_create_info()
>     fsverity_verify_signature()
>       ...
>         crypto_larval_lookup()
>           request_module()
>             call_usermodehelper_exec()
>             (waits for modprobe)
>                                     ima_file_mmap()
>                                       process_measurement()
>                                         inode_lock(inode)  <-- deadlock
> 
> Both modprobe and the kworker waiting on it hang in uninterruptible sleep
> until the FS_IOC_ENABLE_VERITY caller receives SIGKILL, stalling other
> operations on that inode across the system.

Well, this is just yet another example of how the dynamic algorithm
loading that the traditional crypto API does is so problematic (and why
lib/crypto/ does not support it and just uses direct linking).  The
policy cannot be that no crypto algorithms can be executed while holding
the inode lock.

In this case, I don't think this is blocking, as the scenario is quite
contrived.  For the deadlock to actually occur you'd need to be enabling
fsverity on /sbin/modprobe or one of its shared libraries.  And it would
require actually using the fsverity PKCS#7 misfeature (which the
documentation discourages using), not having the needed crypto algorithm
built-in, *and* also using IMA to measure the same file on mmap.

- Eric
