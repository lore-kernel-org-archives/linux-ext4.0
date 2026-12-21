Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885854;
	b=1vRXYHRRUc+cpfB9hP0QFgS4suVlERGibmvKfEGx1FUH0iW/TeOniHCi0AKSTAysIL93
	 qjX8axpkiGlVYOVhxZtCNgJ3hMxF/RQsst78xZFjFaSPwKGFw5QvJKe0YZyz3R37e2Hy0
	 eeO+lRaksBI8OJoZtOXwN7VlFscDs7xRMN97igMitedidY/c10tEySBpXY2ZmoEdHYREI
	 DlojsBjN5AVsQ2MU98KBIDmB6dCut5hB0JDGDEf4BfUNJUO42B98i5VU6XQLPZ6qKI6R/
	 rFpuebJ1AAQZC2sIPpu739+Wplcn9d/rJh8ZCQ+qO4ztqPWMbk5NrI7QDKoSYLUYb8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=qMUJAa0Ar0C+NJLZAA2jNQvU7bHACB/YXacdYUyzu4k=;
	b=KFf61nj+XJERNkPb+D42Hsc+BuF08Gay2IsqH9rkoGbv3ngNXMpwKkW4G9UqAYXpaiA3
	 OoZSQ/ic4tXMoOJ307zuyucbKzMpyFL+QbxSP9+KyOpj4JAjkzAlp2jq6HUnaVMsDKZ4X
	 dirwxaiJCsaC5I8/z6yQ5F/Y1ctyLPHHnmVUysfrLTQJ956HDKqwWYlZTYEhTlFL+xAqD
	 TMM3WJ9HGkLhpxL8T3P728CwSlJPQk415vf0YbtScIh0p/C9xRwsxYQM3mhozQBGwUQjT
	 s60vVBGCKNeGjPGzGJqL8Fj1mdfnKffSB9/K1mw1ibb8tUy1zVu9m3vWxMRe88FKLyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tNuud95l;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78C6606A334
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 20:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78C6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tNuud95l
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dfd7870927so77962b3a.1
        for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 12:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797885853; x=1798490653; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qMUJAa0Ar0C+NJLZAA2jNQvU7bHACB/YXacdYUyzu4k=;
        b=tNuud95lVjEq8d1Im2KS6hkSf2W0OFYpEqrGfWAfHIaPYJI0IlWslrzaxU6DPhcnqp
         8/eBkQOSWNC//3iket6aqFW5rb3/H9Igi4rLfeu9mNytU1cYnnNRDSyNUi8AfgWYXfbS
         SPWlwiIyJNYtrbcsCgXs1KD8fO+2YbrOk9lef6k3/ONRAPuKi7Wb7ss2KY3BMVHzNvKm
         gN1pOiJw4rAijDt4KZYSf9bwqeihzSIk/goq7K/Nu7gPcbp2aJMJsthcQMYKDHiIIJ4/
         LJ7oAlS/rYPKtos5lRGdwpG+3bTYeaWiUhzcqXuYrIUO0f8YjVRrb4oX3jmVdhm/JuC4
         9Uug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885853; x=1798490653;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qMUJAa0Ar0C+NJLZAA2jNQvU7bHACB/YXacdYUyzu4k=;
        b=B8c0as7gkYNlp8jmw8T+/ey/uuxgA+V7RLzJt1B/fj6yO0zQ0bUHQqER3DhHEGBytG
         /30fv63LYKsLzz6IGwn+hE1KlQ8Aa2/qcLXFA5uv/32kgms8u6P7OL6Ml6mbY2RFfxYT
         AneVsPXVRzJ8VON0HiZuiU6iV+/XxIwYDtBQK9Irl/8fCShRTxgcfZJXmRwieiOxpAwr
         RcypJQ1pL4nRhj14VtAEG6v21Dyr2OSN1u2MNLrrRI8IQmw8c6BdlLaYGldUhGmTcz+x
         QN/Uof9c8dFZz4O8rh/nF1wn6dI/bNM6BebZdt4eERCzyGYflVhtQvBiWLA6PjdstA7t
         QMPQ==
X-Forwarded-Encrypted: i=1; AL+hErH66gxf9LkT8iI/3GzCJO+t8N5WSNlWt4Sz8gedobr6qIij41rsklMGQ2KNeBseoG2I3CWGj3njuRuH@vger.kernel.org
X-Gm-Message-State: AB4q+uEZEuT6chyXcQywChLpOjHNOh7O5yrB/kI0Rh+q2QRTqo4gVWpg
	/ocdI3YK6wqG9OneKr9C/epWA54xC0wea+Ih9bBxrkh+Utvz8nFGuVgJcsPLgBI8XcM=
X-Gm-Gg: AZFdTZc+4uj6pl5o+1uxi/reqTA+024fhr4nzTBWZV9DtuTKcfyf216+WXtS4Rypsxc
	Z2xLEiwtsPChJPxrZVUU5oHLTDaWxk6UBTMCUCZ+WndFofWtLGnqrPS2/f+pb5PK4crgOTRwzXt
	Xi7bJ3Q5p25eTy2QnFWgoV/MPRwhBAXMX7rRX+GDq9AW50gbONyNNUWa8MQUaI5v0F3YqiqFanz
	jcRxpa/Nd1OGPEpFHwiv/AWfmudYxs+GhNGDcByDclfZlOdXxxd5p1REx3+1polwhKQtI7GgOck
	48UJCcvtN4XDi8h6zi/kO1PBDxpWcKw9SdXWjnsMBmeXpTMGxIswCiUBPc06K9i/hhK4MaoWJ6X
	7GsFSHzCzl0gzj2NExFl039NEqU2EoqCjUHtVSVrvpCkMJdmM/xpfR/0MTtYopfhmZlDWlTFi3d
	LI+sAUTekYHyLnfMB0/Wa72Hp8NG9Xdekkf+BYBF0YdjNuv7noVFtk3gpyK6zKYdbwAJIK+MqLh
	5nueC6ykp1BZK9fRG1v/udbnDWbib8HanceFvtNC1tM+t7IjTvm9JHHd4Hs2h9Au3QOBlybZPVk
	PvCWDWXD9Ca5cZjf8EreCtEPJJY4pNrG/NhEIDA1dPG1ggkgqGqdLMUWCG3A1pWA7loqzCOyVBO
	1sYp07NFhEr6Hf/gm4T29N0dK9FLn2A==
X-Received: by 2002:a05:6a00:194d:b0:8e9:395e:9346 with SMTP id d2e1a72fcca58-8f2460c2c6dmr6343161b3a.37.1797885852934;
        Mon, 21 Dec 2026 12:44:12 -0800 (PST)
Received: from smtpclient.apple (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbd3sm6258495b3a.54.2026.12.21.12.44.11
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 12:44:12 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.3\))
Subject: Re: [PATCH AUTOSEL 7.3-6.1] ext4, doc: remove unnecessary bracket
From: Andreas Dilger <adilger@dilger.ca>
In-Reply-To: <20261221171316.1184659-1040-sashal@kernel.org>
Date: Mon, 21 Dec 2026 14:44:00 -0600
Cc: patches@lists.linux.dev,
 stable@vger.kernel.org,
 Manuel Ebner <manuelebnerli@mailbox.org>,
 Jan Kara <jack@suse.cz>,
 Randy Dunlap <rdunlap@infradead.org>,
 Theodore Ts'o <tytso@mit.edu>,
 corbet@lwn.net,
 linux-ext4@vger.kernel.org,
 linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <086B4B51-C3E8-4964-9F30-D358DB6A7A16@dilger.ca>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1040-sashal@kernel.org>
To: Sasha Levin <sashal@kernel.org>
X-Mailer: Apple Mail (2.3864.700.51.1.3)

Backporting a one-character typo fix in a documentation file seems like
a waste of time and effort?

Cheers, Andreas

> On Dec 21, 2026, at 11:05, Sasha Levin <sashal@kernel.org> wrote:
>=20
> From: Manuel Ebner <manuelebnerli@mailbox.org>
>=20
> [ Upstream commit addc6c34e5aec1ee279d820b3468718adda38040 ]
>=20
> Fix sentence structure to improve readability
>=20
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
> Reviewed-by: Jan Kara <jack@suse.cz>
> CC: Randy Dunlap <rdunlap@infradead.org>
> Acked-by: Randy Dunlap <rdunlap@infradead.org>
> Link: =
https://patch.msgid.link/20260916104251.296148-3-manuelebnerli@mailbox.org=

> Signed-off-by: Theodore Ts'o <tytso@mit.edu>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>=20
> LLM Generated explanations, may be completely bogus:
>=20
> Backport `addc6c34e5aec` to the checked-out **v7.3.6** tree under your
> documentation-fix exception. Its ext4 guide contains an unmatched
> opening parenthesis in the sentence about rebuilding a directory index
> with `e2fsck -D`. The patch applies cleanly, and I verified that the
> rendered page changes only at the corrected punctuation. The benefit =
is
> clearer recovery guidance for readers. The edit has no kernel runtime
> effect.
>=20
> ### Phase 1 =E2=80=94 Commit message
>=20
> | Step | Record: |
> |---|---|
> | 1.1 Subject | `ext4, doc` is the subsystem prefix. The verb is
> `remove`. The stated intent is to improve sentence structure. |
> | 1.2 Tags | `Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>` =
=C2=B7
> `Reviewed-by: Jan Kara <jack@suse.cz>` =C2=B7 `CC: Randy Dunlap
> <rdunlap@infradead.org>` =C2=B7 `Acked-by: Randy Dunlap
> <rdunlap@infradead.org>` =C2=B7 `Signed-off-by: Theodore Ts'o
> <tytso@mit.edu>`. The `Link:` trailer identifies the [v2 =
submission](htt
> ps://patch.msgid.link/20260916104251.296148-3-
> manuelebnerli@mailbox.org). There are no `Fixes:`, `Reported-by:`,
> `Tested-by:`, or stable `Cc:` trailers. |
> | 1.3 Body | The author identifies readability as the problem. The =
diff
> shows the cause: an opening parenthesis that never closes. The message
> gives no affected version, runtime symptom, or bug report. |
> | 1.4 Hidden fix | The stated intent accounts for the entire diff. =
There
> is no hidden change to checksum handling or recovery. |
>=20
> ### Phase 2 =E2=80=94 Diff
>=20
> | Step | Record: |
> |---|---|
> | 2.1 Inventory | One file, one hunk, one insertion and one deletion. =
No
> function is modified. [Changed sentence](/home/sasha/linux-
> cve/Documentation/filesystems/ext4/directory.rst:432) |
> | 2.2 Before and after | `directory index (which` becomes `directory
> index, which`. The sentence still gives the same command, condition, =
and
> reason for rebuilding the index. |
> | 2.3 Mechanism | An editorial correction replaces an unmatched =
opening
> parenthesis with a comma before the explanatory clause. |
> | 2.4 Quality | The edit is minimal. Both versions of the complete =
page
> rendered without warnings, and their HTML bodies differed only at the
> intended punctuation. |
>=20
> ### Phase 3 =E2=80=94 Git history
>=20
> | Step | Record: |
> |---|---|
> | 3.1 Blame | `60edae3a0424f` introduced the wording when Darrick J.
> Wong imported the directory-layout chapter in 2018. The commit is =
absent
> from v4.18 and present in v4.19-rc1 and v4.19, making v4.19 the first
> final release containing it. It is an ancestor of local `HEAD`. |
> | 3.2 Introducing commit | There is no `Fixes:` target. The =
introducing
> commit was verified independently from blame and its added text. |
> | 3.3 File history | `3103084afcf23` removed escaping in nearby lines.
> `4b471b736ea1c` revised the hash-tree description. The unmatched
> parenthesis survived both edits. |
> | 3.4 Author | The author-scoped history of `fs/ext4` and its
> documentation returned this candidate as Manuel Ebner=E2=80=99s only =
match on
> `origin/master`, and none on local `HEAD`. The local maintainer entry
> names Theodore Ts=E2=80=99o as maintainer and Jan Kara as reviewer.
> [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:9852) |
> | 3.5 Dependencies | The commit references no prerequisite. Its =
parent=E2=80=99s
> complete file blob matches the local `HEAD` blob, and the patch =
applies
> independently. |
>=20
> ### Phase 4 =E2=80=94 Mailing lists
>=20
> | Step | Record: |
> |---|---|
> | 4.1 Discussion | `b4 dig` matched v2 by patch ID. In v1, Ebner =
deleted
> the parenthesis. Dunlap suggested closing it or using a comma. V2
> adopted the comma, Dunlap acknowledged it, and Kara confirmed his =
review
> still applied. V2 was the latest revision found. Neither thread
> contained a NAK or stable nomination. [v1 =
discussion](https://lore.kerne
> l.org/all/20260902143254.702971-2-manuelebnerli@mailbox.org/) =C2=B7 =
[v2 disc
> ussion](https://lore.kernel.org/all/20260916104251.296148-3-
> manuelebnerli@mailbox.org/) |
> | 4.2 Recipients | `b4 dig -w` confirmed that Ts=E2=80=99o, Kara, =
Dunlap,
> Jonathan Corbet, the other listed ext4 reviewers, and the =
`linux-ext4`,
> `linux-doc`, and `linux-kernel` lists received the submission. |
> | 4.3 Bug report | The commit link leads to the patch. The retrieved
> threads document the punctuation problem. They give no report of a
> failed recovery or a count of affected users. |
> | 4.4 Series | V1 and v2 were revisions of one patch. The =
maintainer=E2=80=99s
> reply identifies it as `[1/1]`. |
> | 4.5 Stable discussion | Stable-archive searches by subject, message
> ID, and date-bounded topic terms returned no matches. An unrestricted
> body search timed out, so the archive-wide absence of discussion is
> unverified. |
>=20
> ### Phase 5 =E2=80=94 Code semantics
>=20
> | Step | Record: |
> |---|---|
> | 5.1 Functions | The sole hunk changes an ordinary reStructuredText
> paragraph. There are no modified or added functions. |
> | 5.2 Callers | No function has a changed call site. |
> | 5.3 Callees | `e2fsck -D` appears as reader-facing text. The =
document
> does not invoke it. |
> | 5.4 Reachability | Readers encounter the defect when reading the
> directory-index checksum section. There is no syscall, mount, or
> recovery execution path through the edit. |
> | 5.5 Similar patterns | A search of the local ext4 documentation =
found
> the exact malformed phrase once. |
>=20
> ### Phase 6 =E2=80=94 Local applicability
>=20
> | Step | Record: |
> |---|---|
> | 6.1 Presence | `git describe HEAD` returned `v7.3.6`, consistent =
with
> the Makefile. The typo is present at [directory.rst line
> 432](/home/sasha/linux-
> cve/Documentation/filesystems/ext4/directory.rst:432). |
> | 6.2 Backport difficulty | Clean apply. `git apply --check` passed.
> Applying the patch to a temporary copy of the local file produced a
> byte-for-byte match with the candidate=E2=80=99s resulting file. |
> | 6.3 Equivalent fix | The old wording is still present, and the local
> file is identical to the candidate=E2=80=99s preimage. No equivalent =
correction
> is in this checkout. |
>=20
> ### Phase 7 =E2=80=94 Subsystem
>=20
> | Step | Record: |
> |---|---|
> | 7.1 Criticality | **IMPORTANT** subsystem, ext4. The affected =
material
> is its on-disk directory-format documentation. |
> | 7.2 Activity | The latest 20 subsystem entries include active fixes =
to
> mapping, encryption, and directory handling. The local history of this
> documentation file shows five entries since its move to the current
> path. |
>=20
> ### Phase 8 =E2=80=94 Impact and risk
>=20
> | Step | Record: |
> |---|---|
> | 8.1 Population | Readers consulting the ext4 directory-index
> documentation. |
> | 8.2 Trigger | Reading the paragraph exposes the typo. No privilege,
> kernel configuration, or timing condition is required. The frequency =
of
> readership is unverified. |
> | 8.3 Severity | **LOW.** The sentence has malformed punctuation. The
> prescribed recovery command and its meaning are intact. |
> | 8.4 Trade-off | The readability benefit is small and verified by
> review. Regression risk is negligible given the identical preimage,
> clean application, and rendered-output comparison. |
>=20
> ### Phase 9 =E2=80=94 Stable criteria and decision
>=20
> | Step | Record: |
> |---|---|
> | 9.1 Evidence | The defect exists locally, the reviewer-requested
> wording resolves it, and the patch applies and renders correctly. The
> case against backporting is its low severity. The in-tree rules =
exclude
> trivial edits without user benefit. Here the demonstrated benefit is
> readability, and your rubric expressly includes documentation fixes.
> [Local stable =
rules](/home/sasha/linux-cve/Documentation/process/stable-
> kernel-rules.rst:30) |
> | 9.2 Criteria | **1 PASS** =E2=80=94 reviewed and render-tested. **2 =
PASS** =E2=80=94
> corrects a visible defect for documentation readers. **3 FAIL** =E2=80=94=

> cosmetic severity, with no operational failure established. **4 PASS** =
=E2=80=94
> one changed line in one file. **5 PASS** =E2=80=94 no feature or API =
change. **6
> PASS** =E2=80=94 applies exactly to v7.3.6. |
> | 9.3 Exception | Documentation fix. |
> | 9.4 Decision | Include the one-line correction in this tree under =
the
> stated exception. |
>=20
> ### Verification
>=20
> - **Phase 1.** A path-limited exact-subject search located
>  `addc6c34e5aec` on `origin/master`. I checked its subject, body, and
>  trailers against the supplied message.
> - **Phase 2.** `git show --numstat`, the full diff, and `git diff
>  --check` confirmed the single punctuation edit and clean whitespace.
> - **Phase 3.** Blame at local `HEAD` and at the candidate=E2=80=99s =
parent
>  identified the same origin. I inspected the introducing diff, checked
>  release and `HEAD` ancestry, and searched path-limited file, author,
>  and topic histories.
> - **Phase 4.** `b4 dig -c`, `-a`, `-w`, and `-m` verified the patch ID
>  match, revisions, recipients, and v2 thread. `lei` retrieved the v1
>  discussion and queried the stable archive. Direct web fetches failed,
>  and the unrestricted body search timed out. The thread findings come
>  from the retrieved mail.
> - **Phase 5.** Manual hunk inspection and `git grep` verified the =
prose-
>  only scope and the single occurrence of the malformed phrase in the
>  ext4 documentation.
> - **Phase 6.** `git describe`, the Makefile, blob comparison, `git =
apply
>  --check`, and an application to a temporary copy verified the target
>  and exact backport. Full-page Docutils HTML comparison verified the
>  rendered result.
> - **Phase 7.** The local `MAINTAINERS` entry and path-limited =
subsystem
>  history verified ownership and activity.
> - **Phases 8=E2=80=939.** I checked the impact assessment against the =
original
>  and rendered paragraphs, the review discussion, the in-tree stable
>  rules, and your documentation exception.
>=20
> **YES**
>=20
> Documentation/filesystems/ext4/directory.rst | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/Documentation/filesystems/ext4/directory.rst =
b/Documentation/filesystems/ext4/directory.rst
> index 9b003a4d453fe..6d8021309ca45 100644
> --- a/Documentation/filesystems/ext4/directory.rst
> +++ b/Documentation/filesystems/ext4/directory.rst
> @@ -429,7 +429,7 @@ block (precisely the length of one dx_entry) are =
used to store a
> ``count`` entries in the dx_root/dx_node structures are adjusted as
> necessary to fit the dx_tail into the block. If there is no space for
> the dx_tail, the user is notified to run e2fsck -D to rebuild the
> -directory index (which will ensure that there's space for the =
checksum.
> +directory index, which will ensure that there's space for the =
checksum.
> The dx_tail structure is 8 bytes long and looks like this:
>=20
> .. list-table::
> --=20
> 2.53.0
>=20


Cheers, Andreas





