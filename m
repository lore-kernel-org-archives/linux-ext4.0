Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797140373;
	b=qKuG1/BOjQSLfj5VRIBx9D/by2vt3aP/SIBfsiHdUB3mWmdkWXj4AYSB5stUSNdaMSaq
	 5eXpZ5z597Jg1g/iDVrJa15y8GE6Hrhtq7JNr88D9H2VZOkSf2xG9rGFaR+/vZvAhoImv
	 XyDLDyOgeJzgu9zR8tIS9Zwd/25gRn9hGRinGo5p1vKtTb/8/LglG3TSSNk3FVLkm9u1u
	 e+0EtepStLQp0gfytb1I3Z1pd1/siiHdldIadv6vrWY7iFoslnDDh3u7AiU97ZKejJpGA
	 ipxfWiBczAuaG+PBmyqQzuKUvHey856KN60J8Bcr6dED3cbyYHOrY9nDbdXN+9meEhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5CioKTZO2pCNT6v3mo2PCA0N437CIfUWJIEPb07zpKs=;
	b=ZV2taYr2caKpf5tNoxLZ7xnOlnxfH8uCzLHYnDm03JQomOr//NoYtQbkSKWq+ePEFx07
	 2FTNFIzNgOVSkuLS3dsXL+2uYoIPmkBpJ2P0C6+17mcptdWwq9cM//vOIddqYdEpQOciF
	 yAc5tkeM1wZJP0K6N5jtcrb5Pk41JHGDzTM5h4sEhF5J05HOPgLF0KMTCMhO8EQUKyQ6B
	 5+2ZtCD+6JOxT3u9G0CUopxWbCEdV8OFaRvH4tzXjZgsR01jM7iYrYwONsFjceVZ7WFOW
	 ut6wogSsPnxrhISDsJqDQ2AQhaxLt9UU8FwQbtSTOnuEK8/iHm4GHyLttY1p6gEZ0gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9JINWSa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F9B606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9JINWSa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 926111F00936;
	Sun, 13 Dec 2026 05:39:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797140372;
	bh=5CioKTZO2pCNT6v3mo2PCA0N437CIfUWJIEPb07zpKs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=E9JINWSal2TT+67f+8H1Ts/kGHqO1hvGX5sIYyN2ufN6N9DsJiUxvAJsfrAqAmxYB
	 CCknrtuoMoFmMbsot+4G0YpI3WcomNmTPbuOISQ2CgmDKqvAoOpM9/kI7cex5hC5hw
	 6EyOyvfecI+vDYCQxAuWm0sJ4Nb46Pd9bO7ntz5Mqax4ybPzrjZVwlYfiYfM0XBFsR
	 wZfEy2K5zF3T5uyhq0jlJNCwp3VKyHzzET0/UlyxLLevpNk3SBQ9ZKc5ZhRl1TJTfy
	 1a+4HOx21FtYehqFtz+qw3KXpSsOcQ9cPAniFRthaF8RwEjqjr6Iv9bw1pWpZneoHR
	 PtxQAQlOn/5pA==
Message-ID: <sashiko-outbox-266319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/15] jbd2: add comprehensive KUnit tests for
 fs/jbd2/recovery.c
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Ext4 Developers List" <linux-ext4@vger.kernel.org>
In-Reply-To: <20261213052604.3026989-11-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
 <20261213052604.3026989-11-tytso@mit.edu>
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
Date: Sun, 13 Dec 2026 05:39:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] jbd2: misaligned 32-bit stores in jbd2_img_write_descriptor()
  for CSUM_V2
- [Low] jbd2: writeback race bypasses write fault in recovery KUnit test
--

commit ac2dadf147fff7c42ed147b1e5837ac8c34f730a
Author: Theodore Ts'o <tytso@mit.edu>

jbd2: add comprehensive KUnit tests for fs/jbd2/recovery.c

This commit expands the jbd2_recovery_test KUnit suite in
fs/jbd2/recovery-test.c to cover the full journal recovery engine in
fs/jbd2/recovery.c, while keeping the existing async-commit and
fast-commit regression tests.

> diff --git a/fs/jbd2/recovery-test.c b/fs/jbd2/recovery-test.c
> index 7e87241235ac7..0333337b086ea 100644
> --- a/fs/jbd2/recovery-test.c
> +++ b/fs/jbd2/recovery-test.c

[ ... ]

> +static void test_recovery_all_tag_sizes(struct kunit *test)
> +{

[ ... ]

> +	/* Tx 11: 4 tags in one descriptor. */
> +	for (i =3D 0; i < 4; i++)
> +		multi_tags[i] =3D (struct jbd2_img_tag){
> +			.blocknr =3D 11 + i,
> +			.data =3D d[1 + i],
> +		};
> +	jbd2_img_write_descriptor(fx->j_disk, 68, 11, c->incompat, p.uuid,
> +				  multi_tags, 4, false);

[Severity: Medium]
Can calling jbd2_img_write_descriptor() with JBD2_FEATURE_INCOMPAT_CSUM_V2
and multiple tags trigger misaligned 32-bit stores?

With CSUM_V2, jbd2_test_tag_bytes() returns 10 bytes (32-bit) or 14 bytes
(64-bit).  After tag 0 and its 16-byte UUID, p lands at offset 38 or 42
for tag 1, which is only 2-byte aligned.  jbd2_img_write_descriptor()
casts p directly to journal_block_tag_t * (requiring 4-byte alignment):

fs/jbd2/jbd2-test-lib.c:jbd2_img_write_descriptor() {
    ...
		} else {
			journal_block_tag_t *t =3D (journal_block_tag_t *)p;

			t->t_blocknr =3D cpu_to_be32(lower_32_bits(tags[i].blocknr));
			t->t_checksum =3D cpu_to_be16((u16)tcsum);
			t->t_flags =3D cpu_to_be16((u16)tflags);
			if (is_64bit)
				t->t_blocknr_high =3D
					cpu_to_be32(upper_32_bits(tags[i].blocknr));
		}
    ...
}

This triggers deterministic CONFIG_UBSAN_ALIGNMENT splats and unaligned
access faults on strict-alignment architectures in
test_recovery_all_tag_sizes() and test_recovery_csum_v2v3_valid().
Using a local struct and memcpy(), like write_custom_descriptor(), fixes it.

[ ... ]

> +static void test_recovery_post_sync_blockdev_write_error(struct kunit *t=
est)
> +{
> +	struct jbd2_test_fx *fx;
> +
> +	fx =3D jbd2_test_fx_create(test, JBD2_TEST_DEFAULT_BLKSIZE, true, 0, 0);
> +	write_sep_single_tx(test, fx, 0xaa);
> +
> +	KUNIT_ASSERT_EQ(test, jbd2_test_open(fx), 0);
> +	KUNIT_ASSERT_GE(test,
> +			jbd2_test_fault_add_write(fx->fs_disk, JBD2_IO_WRITE,
> +						  true, 10, 10, 0,
> +						  BLK_STS_IOERR),
> +			0);
> +
> +	KUNIT_EXPECT_EQ(test, jbd2_test_load(fx), -EIO);
> +}

[Severity: Low]
Can background writeback race with this test and bypass the injected
JBD2_IO_WRITE fault on block 10?

During PASS_REPLAY, jbd2_do_replay() dirties block 10 via
mark_buffer_dirty() and leaves writeout to sync_blockdev().  Because
fault_add() sets match_any_task only for JBD2_IO_READ, an untracked bdi
flusher kworker can flush block 10 first and skip the fault rule:

CPU0 (test thread)                CPU1 (bdi flusher)
jbd2_test_load()
  jbd2_do_replay()
    mark_buffer_dirty(nbh)
                                  wb_workfn()
                                    ...
                                      check_faults_locked()
                                        !match_any_task && !is_tracked
                                      writes block 10 cleanly
  sync_blockdev() -> 0
  jbd2_check_fs_dev_write_error()
    returns 0  <-- expected -EIO

When this happens, jbd2_test_load() returns 0 instead of -EIO and the
test fails spuriously.  Allowing write fault rules on fx->fs_disk to
match untracked writeback threads would prevent this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213052604.3026=
989-1-tytso@mit.edu?part=3D10
