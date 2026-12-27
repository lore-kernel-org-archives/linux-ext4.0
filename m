Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798362439;
	b=XXhkOKFX05QHX+ElJnNzANUUIjmnCuGAO9IhcoQ9O6jgdX9Gc8GVn5TCqpHHn/eSufI8
	 YbH2zrhazIq2RgQml9XYZTI1o89UP3CMb1V9ju6V+FvbOv4zcgVzE1qiX17uJnNBFggU0
	 q1YUxJ9FFAdnicXiadaGaqw/wtzrgTmtWx57tLfMVuhAHaWAGHiiGrWs6UTfasZpvuJrT
	 qxgs9bC6vH/bADRVeyF65/r+ILTaTf2taLwj2V02MUAZJfq0ULSIAhLwnsFq47fdnYGCw
	 Wr/olvlm6ng/6yIgxvGhWJefr4ljXapMWqT/hh5RoKgkqasZP1X2HY3/CXMPNbOn3Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798362439;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RZ74vdu8Bet9h5BGCd8+VAjbrfKm0CpT66WUqpIz6iU=;
	b=3Az4XYTQCd5Zee0s57KkiQ+3fGKkZ+Ocgmb9Wwp9xJ5KRpGUg1POe277F37vty7cUad5
	 swieTQSzGzu+qGAi8wYKbt9WdBh0LMhOudavBqdvHjAbRORl0cp4DdQsjUBDDNC7XTtxu
	 eXNydLu/MFFjJsKIdZ8KOBRjqU+ghAU6VrzHi2MKJVKiTbb6YqVk6gnG4dKl3bhyYvDr7
	 5e7oRUf4N+j66SlvHo+2xZZnT6Q2aO1NTwmso7fmiZG0vUJosbeEZfw3fuKyEkvjue4Qw
	 qXeFkHIatuwj4q9rfRJZD2gqKElst8o7aOpEBQ/HOo+pFOmjp2o0b9gjD1JXm3ucTew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgJYh4jh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52CF606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 09:07:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgJYh4jh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42FF61F000D9;
	Sun, 27 Dec 2026 09:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798362439;
	bh=RZ74vdu8Bet9h5BGCd8+VAjbrfKm0CpT66WUqpIz6iU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fgJYh4jhQ8hlrqlRC1XybJPWPONhxpNBQN5v4cgl7VU7ko44Kl16csa/LjSLr480J
	 pFbrg34qycdSnDtnjdhJTdr7dJ8NKyJi5UXJMcXWcbGcK1U4MDabp3IDjc7fEnJX1/
	 j7owpKrZax9JzqWiJ/Q9yv/iI3fzMqMTIgmtZ1orYXFj9phO+mepHAWKjGuKNiEw0r
	 ju3EdNKsl28hGbUjf/8+bIQdOaDBdWpoxJEvpC/Kjco+SEoMdjeT9BTumIiALDHhmE
	 QaTrgq/H7YerZq3L5CUK7C5VkgDG22l4ZEGHg/DnwFadyWMaoXE10hVsICQyQFJsuv
	 ma008XoGniCww==
Message-ID: <sashiko-outbox-289504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: respect read-only feature during recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Y.f Chu" <yifeichu24@gmail.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261227085348.3001686-1-yifeichu24@gmail.com>
References: <20261227085348.3001686-1-yifeichu24@gmail.com>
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
Date: Sun, 27 Dec 2026 09:07:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ext4: ext4_feature_set_ok() breaks default mounts of readonly
  images
- [Medium] ext4: skipping journal in __ext4_fill_super() leaves journal
  options set
--

commit 01527a2e4dd99ac5aac429994aa793ce0f34ae88
Author: Y.f Chu <yifeichu24@gmail.com>

ext4: respect read-only feature during recovery

This commit prevents journal loading, orphan cleanup, and superblock error
updates on filesystems with EXT4_FEATURE_RO_COMPAT_READONLY, and reorders
feature checks in ext4_feature_set_ok() while adding
EXT4_FEATURE_RO_COMPAT_READONLY to EXT4_FEATURE_RO_COMPAT_SUPP.

> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c04b..f3f56f1e632b6 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c

[ ... ]

> @@ -3747,12 +3749,6 @@ int ext4_feature_set_ok(struct super_block *sb, in=
t readonly)
>  	if (readonly)
>  		return 1;
> =20
> -	if (ext4_has_feature_readonly(sb)) {
> -		ext4_msg(sb, KERN_INFO, "filesystem is read-only");
> -		sb->s_flags |=3D SB_RDONLY;
> -		return 1;
> -	}
> -
>  	/* Check that feature set is OK for a read-write mount */
>  	if (ext4_has_unknown_ext4_ro_compat_features(sb)) {
>  		ext4_msg(sb, KERN_ERR, "couldn't mount RDWR because of "
> @@ -3774,6 +3770,11 @@ int ext4_feature_set_ok(struct super_block *sb, in=
t readonly)
>  			 "first_data_block\n");
>  		return 0;
>  	}
> +	if (ext4_has_feature_readonly(sb)) {
> +		ext4_msg(sb, KERN_INFO, "filesystem is read-only");
> +		sb->s_flags |=3D SB_RDONLY;
> +		return 1;
> +	}

[Severity: Medium]
Does moving ext4_has_feature_readonly() below the read-write feature checks
break default mounts of read-only images that carry an unknown ro_compat
feature bit?

Mounting an EXT4_FEATURE_RO_COMPAT_READONLY image without -o ro calls
ext4_feature_set_ok(sb, 0), which now hits
ext4_has_unknown_ext4_ro_compat_features() and fails with -EINVAL even thou=
gh
the image would never be mounted read-write, while mount -o ro still succee=
ds
via the early return on readonly.

Default mounts also diverge from -o ro mounts on the bigalloc geometry chec=
ks,
which readonly still bypasses.  Adding EXT4_FEATURE_RO_COMPAT_READONLY to
EXT4_FEATURE_RO_COMPAT_SUPP in fs/ext4/ext4.h also breaks the invariant that
EXT4_FEATURE_RO_COMPAT_SUPP only lists features safe for read-write mounts.

Since ext4_orphan_cleanup() and __ext4_remount() already check
ext4_has_feature_readonly() before calling ext4_feature_set_ok(sb, 0),
keeping the original check order and leaving EXT4_FEATURE_RO_COMPAT_READONLY
out of EXT4_FEATURE_RO_COMPAT_SUPP avoids this regression.

[ ... ]

> @@ -5637,13 +5647,16 @@ static int __ext4_fill_super(struct fs_context *f=
c, struct super_block *sb)
>  	} else {
>  		const char *journal_option;
> =20
> -		/* Nojournal mode, all journal mount options are illegal */
> -		journal_option =3D ext4_has_journal_option(sb);
> -		if (journal_option !=3D NULL) {
> -			ext4_msg(sb, KERN_ERR,
> -				 "can't mount with %s, fs mounted w/o journal",
> -				 journal_option);
> -			goto failed_mount3a;
> +		/* Skip journal option checks if a readonly image skips the journal. */
> +		if (!ext4_has_feature_readonly(sb) ||
> +		    !ext4_has_feature_journal(sb)) {
> +			journal_option =3D ext4_has_journal_option(sb);
> +			if (journal_option) {
> +				ext4_msg(sb, KERN_ERR,
> +					 "can't mount with %s, fs mounted w/o journal",
> +					 journal_option);
> +				goto failed_mount3a;
> +			}
>  		}
> =20
>  		sbi->s_def_mount_opt &=3D ~EXT4_MOUNT_JOURNAL_CHECKSUM;

[Severity: Medium]
When __ext4_fill_super() skips ext4_has_journal_option() for a journaled
read-only image, does this leave stale journal mount options set with
sbi->s_journal set to NULL?

The cleanup below clears JOURNAL_CHECKSUM, DATA_FLAGS, and
JOURNAL_FAST_COMMIT, but leaves EXT4_MOUNT_JOURNAL_ASYNC_COMMIT,
EXT4_MOUNT2_EXPLICIT_JOURNAL_CHECKSUM, EXT4_MOUNT_DATA_ERR_ABORT, and
sbi->s_commit_interval intact.  As a result, _ext4_show_options() still
reports commit=3D and data_err=3Dabort in /proc/mounts even though no journ=
al was
loaded.

The guard also omits !test_opt(sb, NOLOAD), so explicit contradictory mounts
like -o noload,commit=3D10 are silently accepted instead of rejected.  In
addition, ext4_check_journal_data_mode() runs earlier in __ext4_fill_super(=
),
so a read-only image with stored data=3Djournal combined with delalloc or
dax=3Dalways still fails with -EINVAL even though DATA_FLAGS would later be
cleared.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227085348.3001=
686-1-yifeichu24@gmail.com?part=3D1
