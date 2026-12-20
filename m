Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809500;
	b=PCxoKgLM55q3xelB/FVa977Ff9hJ+o5i3MUu4wvqeZSD30lfFXPaB5xTmVr69ldxKf6F
	 0keYQdXntMxdZPpUs6JxKWjb7LxV03w3LtVseutuJTfS1VEZ0NTAD/I7D1eUEgHuNXyDg
	 QtNFyKnuAKpxcxqjK3dFz2S0TEUi0Z6etTiCF6ZnV9gromX4lbvhG0LX0TO+TmxFmkV42
	 eES4HwlqBkbx0mEiNLeGi3/pRur+CFRI5rftdK1U/KAGXLUDzyPLtIBSbL+YX5c3x2aAa
	 5T5qhcwacRPPqRuhAGKH3ot2Up8WIIDP/M1iE0kqFcYk30HamBINF2k5mYleGz3hbNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XRU76GvPpU7Ex/LOy0pGlxMFY7dBh0ko/zusezwZZAg=;
	b=WwnHXk2T0ZfLQByGlDaomf1LjTLLgrNs95Dz/MouJP2Rd4NDFgF+MMOBiK4MElg943fx
	 pCd6oUlDrA5XiW8FDvQDq64hqVBXUH2SJQkYcmDF2UZq5JMa+QU/ghg1T8TiDpaidifUZ
	 0qEyd6A3oTBJgmmZKgT0Da32BDTkiODOE41YcSjrx+c/SViq3oeJZRiHOOY5P2S/uXMcI
	 SL6i2YqK0ne9Nv00iyye5Tn5JOeTTeWxc9wC2P56X8kanmGGdgexb+Z8Xzb39jbvMz+cH
	 tcH78eierrp30odXcjO/3wP+/ew5AvhG/AzLtSGlxNG/L7QKxzz7EAXDYNHQLtK8H6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRwlKmiV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148BA606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 23:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRwlKmiV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA68A1F000D9;
	Sun, 20 Dec 2026 23:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797809499;
	bh=XRU76GvPpU7Ex/LOy0pGlxMFY7dBh0ko/zusezwZZAg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HRwlKmiVdOWb/kI0rKfAw+NNPiHu2NnZBJHhp6bsdbdSwalyawwy6vso3dUX2UB37
	 jyvegd5rGv6LopkBka7odRSQqVa/2liPeafmacU11FOG0QfE4ORg40GJghL8yZngQ5
	 5LrBraPcZwqxLg+PZbB33tl7Ckhh8sr3I6c5RxCE0QlQnzTfUsDElmm0pPMVGnuP/E
	 4H2J4YdMzyMIh+8Wt4TSXjf8N2Ko/pbW+Tuv2wnPHCa2SyeOlPP1Pyrcl+QbCW7P7S
	 4bPWA0I+zYxcxBkkYAe98aR1gti5LxqUoLqM84AayP8NEq/62nW1q1ORyTHM/q2lrp
	 ko+F9NdXSd9EQ==
Message-ID: <sashiko-outbox-280717@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/2] ext4: add a journal credit declaration context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Dilger" <adilger@dilger.ca>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261220230454.1130621-2-adilger@dilger.ca>
References: <20261220230454.1130621-2-adilger@dilger.ca>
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
Date: Sun, 20 Dec 2026 23:31:38 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] ext4: ext4_tcred_xattr_set() declares wrong quota IDs and op
  for EA inodes
- [Medium] ext4: ext4_tcred_xattr_set() fails ext4_xattr_set_handle()
  check with ENOSPC
- [Medium] ext4: ext4_tcred_groups() loses credits and races on
  s_gdb_count during resize
- [Medium] ext4: unchecked sb->s_root dereference in
  ext4_tcred_xattr_set()
- [Medium] ext4: quota deduplication and TOCTOU races in
  ext4_tcred_quota_ids()
- [Medium] ext4: unlocked root i_projid read in ext4_tcred_xattr_set()
- [Medium] ext4: integer overflows in ext4_tcred_map() and
  ext4_tcred_groups()
- [Medium] ext4: multi-extent credit over-reservation in
  ext4_tcred_map()
- [Low] ext4: ext4_tcred_xattr_set() omits cloned shared xattr block
  EA-inode credits
- [Low] ext4: ext4_tcred_dir_add() omits directory quota and caller
  contract
- [Low] ext4: ext4_tcred_grow() uses raw GFP_NOFS and omits
  sleepable-context docs
- [Low] ext4: O(N^2) scans and redundant lookups in ext4_tcred_obj()
  callers
- [Low] ext4: repeated GFP_NOFS retries without latching in
  ext4_tcred_grow()
--

commit d065ee244955167cab41dbb1d207914028a3bf5c
Author: Andreas Dilger <adilger@dilger.ca>

ext4: add a journal credit declaration context

This commit adds struct ext4_tcred and helper functions in
fs/ext4/ext4_tcred.c to declare per-operation journal credit requirements
before starting a jbd2 handle, deduplicating shared metadata blocks such as
the superblock, inode table blocks, bitmaps, group descriptors, and quota
entries.

> diff --git a/fs/ext4/ext4_tcred.c b/fs/ext4/ext4_tcred.c
> new file mode 100644
> index 0000000000000..5b41b174217b7
> --- /dev/null
> +++ b/fs/ext4/ext4_tcred.c

[ ... ]

> +/* double the object table; on failure the new object is not tracked */
> +static bool ext4_tcred_grow(struct ext4_tcred *tc)
> +{
> +	unsigned int max =3D tc->etc_maxobjs * 2;
> +	struct ext4_tcred_obj *objs;
> +
> +	if (!max || max > EXT4_TCRED_OBJS_MAX)
> +		return false;
> +	objs =3D kmalloc_array(max, sizeof(*objs), GFP_NOFS | __GFP_NOWARN);
> +	if (!objs)
> +		return false;

[Severity: Low]
Should this use memalloc_nofs_save() / memalloc_nofs_restore() with
GFP_KERNEL | __GFP_NOWARN instead of passing raw GFP_NOFS?

Also, because ext4_tcred_grow() can sleep when the object table grows past
EXT4_TCRED_OBJS, the documentation in ext4_jbd2.h and ext4_tcred.c should
note that object-tracking ext4_tcred_*() helpers require a sleepable contex=
t.

[ ... ]

> +static unsigned int ext4_tcred_groups_sum(struct ext4_tcred *tc)
> +{
> +	unsigned int ngroups =3D ext4_get_groups_count(tc->etc_sb);
> +	unsigned int gdb =3D EXT4_SB(tc->etc_sb)->s_gdb_count;
> +
> +	return min(tc->etc_bbitmaps, ngroups) + min(tc->etc_ibitmaps, ngroups) +
> +	       min(tc->etc_gdescs, gdb);
> +}

[ ... ]

> +unsigned int ext4_tcred_groups(struct ext4_tcred *tc, unsigned int bbitm=
aps,
> +			       unsigned int ibitmaps, unsigned int gdescs)
> +{
> +	unsigned int old =3D ext4_tcred_groups_sum(tc);
> +
> +	tc->etc_bbitmaps +=3D bbitmaps;
> +	tc->etc_ibitmaps +=3D ibitmaps;
> +	tc->etc_gdescs +=3D gdescs;
> +
> +	return ext4_tcred_blocks(tc, ext4_tcred_groups_sum(tc) - old);
> +}

[Severity: Medium]
Can ext4_tcred_groups() lose previously clamped credits if online resize
grows the filesystem between two calls?

CPU0                                CPU1 (EXT4_IOC_RESIZE_FS)
ext4_tcred_groups(tc, 10, 0, 10)
  old =3D 0, new =3D 3 (ngroups=3D2, gdb=3D1)
  etc_credits +=3D 3
                                    add_new_gdb(): s_gdb_count =3D 4
                                    ext4_update_super(): s_groups_count =3D=
 64
ext4_tcred_groups(tc, 1, 0, 1)
  old =3D ext4_tcred_groups_sum(tc)   <-- computes 14, not 3 paid
  etc_credits +=3D 15 - 14            <-- total group credits 4 instead of =
15

Recomputing old from the live geometry drops the difference whenever
s_groups_count or s_gdb_count increases, risking jbd2 credit exhaustion and
ext4_abort().  Tracking the previously charged group credits in struct
ext4_tcred instead of recomputing old avoids this.

In addition, ext4_tcred_groups_sum() reads s_gdb_count with a plain load
while add_new_gdb() and add_new_gdb_meta_bg() increment it concurrently;
READ_ONCE() and WRITE_ONCE() would prevent that data race.

[ ... ]

> +	if (tc->etc_nobjs >=3D tc->etc_maxobjs && !ext4_tcred_grow(tc))
> +		return NULL;

[Severity: Low]
Can a failed ext4_tcred_grow() cause repeated direct-reclaim stalls on every
subsequent untracked object lookup?

When kmalloc_array() fails in ext4_tcred_grow(), tc->etc_maxobjs is left
unchanged, so every later ext4_tcred_obj() call for an untracked object
re-enters ext4_tcred_grow() and retries the reclaiming GFP_NOFS allocation
(up to five times in a single ext4_tcred_xattr_set() call).  Since the table
is an optional deduplication cache whose failure is handled safely, using
GFP_NOWAIT | __GFP_NOWARN and latching allocation failure would avoid
repeated stalls under memory pressure.

[ ... ]

> +unsigned int ext4_tcred_inode(struct ext4_tcred *tc, const void *key,
> +			      struct inode *inode)
> +{
> +	struct ext4_tcred_obj *to =3D ext4_tcred_obj(tc, key, inode);
> +	int i;
> +
> +	if (!to)
> +		return ext4_tcred_blocks(tc, 1);
> +	if (to->eto_flags & EXT4_TCO_INODE)
> +		return 0;
> +	to->eto_flags |=3D EXT4_TCO_INODE;
> +
> +	for (i =3D 0; to->eto_itb && i < tc->etc_nobjs; i++) {
> +		struct ext4_tcred_obj *o =3D &tc->etc_objs[i];
> +
> +		if (o !=3D to && o->eto_itb =3D=3D to->eto_itb &&
> +		    (o->eto_flags & EXT4_TCO_INODE))
> +			return 0;
> +	}
> +
> +	return ext4_tcred_blocks(tc, 1);
> +}

[Severity: Low]
Does the linear scanning in ext4_tcred_obj() and ext4_tcred_inode() create
O(N^2) overhead when handles approach EXT4_TCRED_OBJS_MAX (1024)?

ext4_tcred_obj() linearly scans tc->etc_objs on every lookup, and
ext4_tcred_inode() performs a second full scan to deduplicate eto_itb.
Higher-level helpers such as ext4_tcred_orphan(), ext4_tcred_quota_ids(),
and ext4_tcred_xattr_set() also discard the returned struct ext4_tcred_obj
pointer and repeat the lookup (up to six scans per ext4_tcred_xattr_set()
call).  Passing the looked-up object into internal helpers would avoid the
redundant scans.

[ ... ]

> +bool ext4_tcred_quota_held(struct inode *inode, int type, u32 id)
> +{
> +	u32 cur;
> +
> +	switch (type) {
> +	case USRQUOTA:
> +		cur =3D i_uid_read(inode);
> +		break;
> +	case GRPQUOTA:
> +		cur =3D i_gid_read(inode);
> +		break;
> +	case PRJQUOTA:
> +		cur =3D from_kprojid(&init_user_ns, EXT4_I(inode)->i_projid);
> +		break;
> +	default:
> +		return false;
> +	}
> +
> +	return cur =3D=3D id && rcu_access_pointer(EXT4_I(inode)->i_dquot[type]=
);
> +}

[ ... ]

> +	for (type =3D 0; type < ARRAY_SIZE(ids); type++) {
> +		if (ext4_tcred_quota_held(inode, type, ids[type]))
> +			credits +=3D ext4_tcred_quota_obj(tc, key, inode, type);
> +		else
> +			credits +=3D ext4_tcred_quota(tc, type, ids[type], op);
> +	}

[Severity: Medium]
Can concurrent ownership changes or quotaoff/quotaon cause
ext4_tcred_quota_ids() to under-reserve quota credits?

First, ext4_tcred_quota_ids() reads i_uid, i_gid, and i_projid into ids[]
without READ_ONCE(), and ext4_tcred_quota_held() reads them again.  When
i_dquot[type] is NULL or a concurrent chown/setproject changes the id
between the two reads, ext4_tcred_quota_held() returns false and
ext4_tcred_quota_ids() falls back to ext4_tcred_quota(), which deduplicates
by (type, id) in tc->etc_qids.  If two inodes share an id and one is chowned
before the handle runs, only one entry is reserved while two are dirtied.

Second, ext4_tcred_quota_inode() downgrades EXT4_TCRED_QUOTA_INIT to one
rewrite credit whenever i_dquot[type] is non-NULL, but Q_QUOTAOFF and
Q_QUOTAON serialize on sb->s_umount rather than inode->i_rwsem:

CPU0                                CPU1
ext4_tcred_quota_inode(..., INIT)
  ext4_tcred_quota_held() -> true
  ext4_tcred_quota_obj() (1 credit)
                                    Q_QUOTAOFF: drop_dquot_ref()
                                    Q_QUOTAON: dquot_load_quota_sb()
                                      sets DQUOT_USAGE_ENABLED
ext4_journal_start()
  dquot_initialize()
    ext4_acquire_dquot()            <-- reuses handle with 1 credit
                                      add_dquot_ref()

Any caller relying on EXT4_TCRED_QUOTA_INIT that runs dquot_initialize()
inside the handle can exhaust credits and trigger ext4_abort().

[ ... ]

> +	if (inode ? ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS) :
> +		    ext4_has_feature_extents(sb)) {
> +		int depth =3D inode ? ext_depth(inode) : 0;
> +
> +		depth =3D min(max(depth, 1) + 1, EXT4_MAX_EXTENT_DEPTH);
> +		if (nextents =3D=3D 1) {
> +			idx =3D depth * 2;
> +			newblocks =3D depth;
> +		} else {
> +			idx =3D depth * 3 * nextents;
> +			newblocks =3D depth * 2 * nextents;
> +		}
> +	} else {
> +		/*
> +		 * N / addr_per_block + 1 indirect, 2 dindirect, 1 tindirect,
> +		 * for each extent as they may be far apart
> +		 */
> +		newblocks =3D DIV_ROUND_UP(nblocks, EXT4_ADDR_PER_BLOCK(sb)) + 4;
> +		newblocks *=3D nextents;
> +		idx =3D newblocks;
> +	}
> +	credits +=3D ext4_tcred_blocks(tc, idx);
> +	credits +=3D ext4_tcred_groups(tc, nextents + newblocks, 0,
> +				     nextents + newblocks);

[Severity: Medium]
Can the 32-bit unsigned arithmetic in ext4_tcred_map() and
ext4_tcred_groups() overflow and wrap credits to zero or above INT_MAX?

In the indirect-block branch, newblocks *=3D nextents wraps 32-bit unsigned
int on large mappings (for example, on a 4 KiB-block filesystem,
nblocks =3D 4190208 and nextents =3D 1048576 wraps 4096U * 1048576U to 0). =
 In
the extent branch, depth * 3 * nextents, depth * 2 * nextents, and
nextents + newblocks can likewise overflow for large nextents.

In ext4_tcred_groups(), the unclamped counters etc_bbitmaps, etc_ibitmaps,
and etc_gdescs can wrap below ngroups or gdb and underflow
ext4_tcred_groups_sum(tc) - old, and ext4_tcred_groups_sum() itself
overflows 32-bit unsigned int when ngroups >=3D 2^31.  Additionally,
ext4_tcred_total() returns unsigned int without clamping to INT_MAX, so a
value above INT_MAX becomes negative when passed to start_this_handle(),
bypassing its jbd2_max_user_trans_buffers() check.

[Severity: Medium]
Does the nextents > 1 path in ext4_tcred_map() severely over-reserve credits
compared to ext4_ext_index_trans_blocks() and ext4_ind_trans_blocks()?

For extent inodes, ext4_ext_index_trans_blocks() charges
EXT4_MAX_EXTENT_DEPTH * 3 once for the batch plus leaf blocks, whereas
ext4_tcred_map() multiplies depth * 3 and depth * 2 by nextents.  At
depth =3D 4 (promoted to 5) and nextents =3D 64, this reserves up to 2370
credits (over 12x baseline), which can exceed jbd2_max_user_trans_buffers()
on small journals and fail handle start with WARN_ON(1) and -ENOSPC.

For indirect-block inodes, multiplying
(DIV_ROUND_UP(nblocks, EXT4_ADDR_PER_BLOCK(sb)) + 4) by nextents multiplies
the total nblocks quotient by nextents instead of only the 4 indirect-tree
blocks per extent.

[ ... ]

> + * as __ext4_xattr_set_credits() assumes.  The references taken on the
> + * EA inodes of a shared xattr block when it is cloned are not counted.

[Severity: Low]
Doesn't omitting EA-inode refcount credits here contradict the commit
message's guarantee that no handle reserves fewer credits than its changes
can dirty?

When ext4_xattr_block_set() clones a shared external xattr block on an
ea_inode filesystem, it calls ext4_xattr_inode_inc_ref_all(), dirtying one
inode table block per referenced EA inode.  __ext4_xattr_set_credits()
iterates block_bh and adds 1 credit per entry->e_value_inum; any caller
passing an existing inode with a shared xattr block to
ext4_tcred_xattr_set() will under-reserve those credits.

> +unsigned int ext4_tcred_xattr_set(struct ext4_tcred *tc, const void *key,
> +				  struct inode *inode, size_t value_len,
> +				  bool is_create)
> +{
> +	struct super_block *sb =3D tc->etc_sb;
> +	struct ext4_tcred_obj *to =3D ext4_tcred_obj(tc, key, inode);
> +	unsigned int credits =3D ext4_tcred_inode(tc, key, inode);
> +
> +	if (!to || !(to->eto_flags & EXT4_TCO_XATTR_OLD)) {
> +		if (to)
> +			to->eto_flags |=3D EXT4_TCO_XATTR_OLD;
> +		credits +=3D ext4_tcred_blocks(tc, 1) +
> +			   ext4_tcred_groups(tc, 1, 0, 1);
> +	}
> +	credits +=3D ext4_tcred_blocks(tc, 1) + ext4_tcred_groups(tc, 1, 0, 1);

[Severity: Medium]
Will handles sized with ext4_tcred_xattr_set() fail ext4_xattr_set_handle()
with spurious -ENOSPC?

ext4_xattr_set_handle() rejects the handle with -ENOSPC whenever
jbd2_handle_buffer_credits(handle) is less than the un-deduplicated,
unclamped __ext4_xattr_set_credits() total.  Because ext4_tcred_xattr_set()
deduplicates inode, EXT4_TCO_XATTR_OLD, and quota credits and clamps bitmap
and group-descriptor credits to ngroups and s_gdb_count, handles on small or
medium filesystems (such as a 1-group filesystem, or a 1 GiB ea_inode
filesystem with s_gdb_count =3D 1 and a large default ACL) fall below the
__ext4_xattr_set_credits() check and fail permanently with -ENOSPC.

[ ... ]

> +	if (ext4_has_feature_ea_inode(sb)) {
> +		/* value blocks and one extent tree block */
> +		unsigned int blocks =3D DIV_ROUND_UP(value_len,
> +						   sb->s_blocksize) + 1;
> +		struct inode *root =3D d_inode(sb->s_root);

[Severity: Medium]
Can this trigger a NULL pointer dereference if sb->s_root is NULL?

During unmount, shrink_dcache_for_umount() clears sb->s_root before
SB_ACTIVE is cleared, which is why ext4_xattr_inode_create() and
ext4_expand_extra_isize() guard against !sb->s_root.  Here
d_inode(sb->s_root) and EXT4_I(root)->i_projid are evaluated unconditionally
whenever ea_inode is enabled, even when CONFIG_QUOTA is disabled or quotas
are inactive.

> +		/*
> +		 * Until its quota is moved to @inode, the new EA inode is
> +		 * charged to the caller's ids and to the project that it
> +		 * inherits from the root directory.
> +		 */
> +		credits +=3D ext4_tcred_quota(tc, USRQUOTA,
> +				from_kuid(&init_user_ns, current_fsuid()),
> +				EXT4_TCRED_QUOTA_UPDATE) +
> +			   ext4_tcred_quota(tc, GRPQUOTA,
> +				from_kgid(&init_user_ns, current_fsgid()),
> +				EXT4_TCRED_QUOTA_UPDATE) +
> +			   ext4_tcred_quota(tc, PRJQUOTA,
> +				from_kprojid(&init_user_ns,
> +					     EXT4_I(root)->i_projid),
> +				EXT4_TCRED_QUOTA_UPDATE);

[Severity: High]
Does ext4_tcred_xattr_set() declare the wrong quota IDs and operation for
newly created EA inodes, under-reserving jbd2 handle credits?

There are three mismatches with ext4_xattr_inode_create() and
__ext4_new_inode():

- Wrong UID/GID: ext4_xattr_inode_create() passes
  owner =3D { i_uid_read(inode), i_gid_read(inode) } to ext4_new_inode(), so
  the EA inode gets the target inode's uid/gid rather than
  current_fsuid()/current_fsgid() (which differ in setgid/grpid directories
  or on files owned by another user).

- Wrong PROJID: __ext4_new_inode() only inherits root's i_projid when
  ext4_has_feature_project(sb) and EXT4_INODE_PROJINHERIT is set on root,
  and otherwise assigns EXT4_DEF_PROJID (0).  Declaring root->i_projid
  unconditionally can falsely deduplicate to 0 credits against an already
  declared ID.

- Wrong quota op: __ext4_new_inode() calls dquot_initialize(ea_inode) inside
  the active handle.  Because ext4_xattr_inode_create() drops the EA inode's
  dquot afterward, EXT4_DEF_PROJID or root->i_projid may not have an on-disk
  quota entry; ext4_acquire_dquot() then joins the running handle without
  adding EXT4_QUOTA_INIT_BLOCKS(sb), consuming quota tree allocation credits
  from the caller's handle.  Passing EXT4_TCRED_QUOTA_UPDATE instead of
  EXT4_TCRED_QUOTA_INIT can exhaust handle credits and trigger ext4_abort().

[Severity: Medium]
Can reading EXT4_I(root)->i_projid without root->i_rwsem or READ_ONCE() race
with FS_IOC_FSSETXATTR on the root directory?

CPU0 (file create in subdir)        CPU1 (FS_IOC_FSSETXATTR on root)
ext4_tcred_xattr_set()
  reads EXT4_I(root)->i_projid
  deduplicates (PRJQUOTA, old_id)
                                    inode_lock(root)
                                    ext4_ioctl_setproject()
                                      EXT4_I(root)->i_projid =3D new_id
                                    inode_unlock(root)
ext4_xattr_inode_create()
  ext4_new_inode(handle, root, ...) <-- inherits new_id, unreserved entry

Because ext4_ioctl_setproject() writes EXT4_I(root)->i_projid under
root->i_rwsem without WRITE_ONCE(), this is both a data race and a credit
under-reservation when tc already deduplicated old_id (or when
EXT4_INODE_PROJINHERIT is concurrently toggled on root), risking handle
credit exhaustion and ext4_abort().

[ ... ]

> +/**
> + * ext4_tcred_dir_add() - declare adding a directory entry
> + * @tc: declaration context
> + * @key: object identity, or NULL to use @dir
> + * @dir: the directory, or NULL if it is created in this handle
> + *
> + * Counts a new directory block with its mapping and, for an htree
> + * directory, the split of every index level (old and new index block,
> + * bitmap and descriptor, as EXT4_INDEX_EXTRA_TRANS_BLOCKS).
> + *
> + * Return: credits added
> + */
> +unsigned int ext4_tcred_dir_add(struct ext4_tcred *tc, const void *key,
> +				struct inode *dir)
> +{
> +	unsigned int levels =3D ext4_dir_htree_level(tc->etc_sb);
> +
> +	return ext4_tcred_map(tc, key, dir, 1, 1, 1) +
> +	       ext4_tcred_blocks(tc, 2 * levels) +
> +	       ext4_tcred_groups(tc, levels, 0, levels);
> +}

[Severity: Low]
Should ext4_tcred_dir_add() either declare dir's quota or document that
callers must do so?

Adding a directory entry can allocate new leaf and htree index blocks
charged to dir's user, group, and project quotas.  Unlike
ext4_tcred_xattr_set() (which declares the inode's quotas internally) and
ext4_tcred_map() (whose kernel-doc instructs callers to declare the owner's
quota), ext4_tcred_dir_add() neither declares dir's quota nor documents the
caller requirement.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220230454.1130=
621-2-adilger@dilger.ca?part=3D1
