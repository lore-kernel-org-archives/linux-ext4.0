Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917105;
	b=MyZtdwVRUefrrLxWki/xEf0Qb4kr7oWf8H9ZYET1aj2rLxALkdmjk4TjywNHIK5O4oAA
	 kxhZH9BsIVVfuUl44vkNGq3QB7VcFdm17z5mcJd8gFWljDfzd4usZ0BJ/V8IYK5d5pH3Y
	 isdnvwbdJdo+8hJ5qzOJj0QlFVkJQUluz3fqcc/V3I53gIXa05I2W4UZuaS0O5u5ydMZN
	 g+Xr4h1G1bMgHRouR8O/m66hdhaZeXW45jlMhauJlrjaOifD9/BwqelZvlrNv2pOs9kCx
	 rGfT5CXCV4YbSr9orfg/Icu9zWMfO8BiSdpqTDYd2mAH+fQrZFHrkles6CcaefCQRrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=M79s8guWzcTkfyWIgFTdrQgoT0HAiem+k+MCu+FqInM=;
	b=oFeL+9ZUgZHNeV9M2SRwdJEGsGgNyPGk6mQ240uN7zEyJ73VETc61RzsgVQ0/F/MNPzJ
	 rcM+EtuZ2UiHup5p8Pu+jMYcrNXr4xRdGYCBqYMveemdt4cI7Hlykxvyeq1Elb/giHyI1
	 f5yob2awA0G8vGMHSQWN4OeLUUEqzdEdzwjpiwLsaR41ddm7zGPBqVgCtXfZ8/FMbPjHi
	 iQA0qNdIabJevi9MtBj/VBoeWsg3/U29/Hqbin06R4wv53we37xYiWVnncCSKxFiFwVhk
	 xtPqDXcBIMIhyPl4sN0rdxbL8AcWGztPtYy8cJg2535PNIeT4yCCoHovxvcMYWsbMGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b="m5/a8cTa";
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C562606A31A
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 05:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C562606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=m5/a8cTa
Received: from macsyma.thunk.org (pool-173-48-113-227.bstnma.fios.verizon.net [173.48.113.227])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BM5N7pC028219
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 00:23:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797916991; bh=M79s8guWzcTkfyWIgFTdrQgoT0HAiem+k+MCu+FqInM=;
	h=Date:From:Subject:Message-ID:MIME-Version:Content-Type;
	b=m5/a8cTanY6N3NLS6PvqaIW2MUmPGUTTAZDVE3kkoUEv4zLvp+aUjM3zS0T48eVN0
	 7DWwBiZ9SpOLxhjJsDnAjLJGAtkKBYKvjkZrLPADFc2rP/Qm5udj5aGkRalglqRp1s
	 jJhVMAWUiLHBv1Cx5O1Fm+6WcOs4Lhu48gk/sS6YAgRke2y600C9Tt8HP4Asq1YhE9
	 ClBHeZ/uhTVtU+6pFCvoJrs96UljomSd+9SHmYEkfT8Y5FYIRHJduq6Z32Kwyo8Dvf
	 k9M6aLpvdDmM9FGdqJSZ4Kv4lbbbUhVBtyhyF+LbKWGxmOVc1JWtY2e1zUUhMaVFN1
	 Y/qb84y4Ssjmg==
Received: by macsyma.thunk.org (Postfix, from userid 15806)
	id 2D50A2EB422A; Tue, 22 Dec 2026 00:23:07 -0500 (EST)
Date: Tue, 22 Dec 2026 00:23:07 -0500
From: "Theodore Tso" <tytso@mit.edu>
To: Jan Kara <jack@suse.cz>
Cc: Lingxing Guo <lingxing.guo@linux.dev>,
        Andreas Dilger <adilger.kernel@dilger.ca>,
        Baokun Li <libaokun@linux.alibaba.com>,
        Ojaswin Mujoo <ojaswin@linux.ibm.com>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Zhang Yi <yi.zhang@huawei.com>, Steven Rostedt <rostedt@goodmis.org>,
        Masami Hiramatsu <mhiramat@kernel.org>,
        Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
        Harshad Shirwadkar <harshadshirwadkar@gmail.com>,
        linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-trace-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5] ext4: reject fast commits for non-extent inodes
Message-ID: <ayoIIkWvsNV89fEt@mit.edu>
References: <20261209070814.4177524-1-lingxing.guo@linux.dev>
 <20261210085302.1836366-1-lingxing.guo@linux.dev>
 <zkfiit5inyyizso5pxrqalxzwb5r6nzjtmbgn7fg2jxizm7sia@ksidh4dnzpkn>
 <ayIt9YfJQh8igazl@mit.edu>
 <kc56qvbeywk3o36co6yvggfk4337ivhzhckxrccc7ekgoivwlq@5hcekv3qzvac>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="emqy5ky27ehbnahb"
Content-Disposition: inline
In-Reply-To: <kc56qvbeywk3o36co6yvggfk4337ivhzhckxrccc7ekgoivwlq@5hcekv3qzvac>


--emqy5ky27ehbnahb
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 05:25:51PM -0500, Jan Kara wrote:
> I'm not convinced doubling the number of patches is really a problem (at
> least it's less annoying for me than having to filter patches through a
> complex script ;) and the separation of tests also has the advantage that
> one can just quickly skim through test patches whereas I pay much more
> attention to kernel code changes. But I guess preferences can differ.

As I promised, here are some mutt macros to make life a bit easier.

    Add ~/.mutt/filterdiff.rc (sourced from ~/.muttrc) and the helper
    ~/.mutt/filterdiff-editor.py to make reviewing and replying to patches
    with large unit-test diffs easier using ~/bin/mbox_filterdiff.py:
    
      ,f  (pager, index)  Display the current patch with unit-test diffs
                          filtered out (one-shot).
      ,t  (pager)         Display only the omitted unit-test diffs for a
                          second-pass review (one-shot).
      ,F  (pager)         Toggle unit-test diff filtering on/off across
                          messages while stepping through a patch series.
      ,l  (pager)         View the current patch with unit-test diffs
                          filtered out in less.
      ,r  (pager, index)  Reply with unit-test diffs stripped from the
                          quoted message text.
      ,G  (pager, index)  Group-reply with unit-test diffs stripped from
                          the quoted message text.

Save the attached file in ~/.mutt. and then add to your ~/.muttrc:

source ~/.mutt/filterdiff.rc

Hope this is helpful....

						- Ted
						

--emqy5ky27ehbnahb
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="filterdiff.rc"

#
# Macros for reviewing patches with mbox_filterdiff.py (hiding unit-test diffs)
#

# One-shot: re-display current patch without unit tests (defaults to -P all:
# e2fsprogs tests/* + lib/ext2fs/tst_* and kernel fs/{ext4,jbd2}/*-test.c).
macro pager ,f '\
<enter-command> set my_df="$display_filter" my_weed=$weed weed=yes display_filter="~/bin/mbox_filterdiff.py"<enter>\
<exit><display-message>\
<enter-command> set display_filter="$my_df" weed=$my_weed<enter>\
<enter-command> unset my_df my_weed<enter>' \
"Review current patch without unit tests"

macro index ,f '\
<enter-command> set my_df="$display_filter" my_weed=$weed weed=yes display_filter="~/bin/mbox_filterdiff.py"<enter>\
<display-message>\
<enter-command> set display_filter="$my_df" weed=$my_weed<enter>\
<enter-command> unset my_df my_weed<enter>' \
"Open patch without unit tests"

# One-shot: re-display ONLY the omitted unit-test diffs (second-pass review).
macro pager ,t '\
<enter-command> set my_df="$display_filter" my_weed=$weed weed=yes display_filter="~/bin/mbox_filterdiff.py -v"<enter>\
<exit><display-message>\
<enter-command> set display_filter="$my_df" weed=$my_weed<enter>\
<enter-command> unset my_df my_weed<enter>' \
"Review only unit tests in current patch"

# Toggle mode: keep unit-test filtering enabled while stepping through a series.
macro pager \e\ef0 '\
<enter-command> unset display_filter<enter>\
<enter-command> macro pager ,F "\e\ef1" "Enable unit-test diff filtering"<enter>\
<exit><display-message>\
<enter-command> echo "mbox_filterdiff: OFF"<enter>' \
"Disable unit-test diff filtering"

macro pager \e\ef1 '\
<enter-command> set display_filter="~/bin/mbox_filterdiff.py"<enter>\
<enter-command> macro pager ,F "\e\ef0" "Disable unit-test diff filtering"<enter>\
<exit><display-message>\
<enter-command> echo "mbox_filterdiff: ON"<enter>' \
"Enable unit-test diff filtering"

macro pager ,F "\e\ef1" "Toggle unit-test diff filtering"

# External pager: view filtered patch in less and return to exact scroll offset.
macro pager ,l '\
<enter-command> set my_pd=$pipe_decode my_wk=$wait_key pipe_decode=yes wait_key=no<enter>\
<pipe-message>~/bin/mbox_filterdiff.py | less -c<enter>\
<enter-command> set pipe_decode=$my_pd wait_key=$my_wk<enter>\
<enter-command> unset my_pd my_wk<enter>' \
"View current patch without unit tests in less"

# Reply / group-reply with unit-test diffs stripped from the quoted text.
# Sets fast_reply=yes transiently (headers remain editable via edit_headers)
# so $editor and $fast_reply are always restored upon leaving the editor.
macro pager ,r '\
<enter-command> set my_ed="$editor" my_fr=$fast_reply fast_reply=yes editor="~/.mutt/filterdiff-editor.py %s -- $editor"<enter>\
<reply>\
<enter-command> set editor="$my_ed" fast_reply=$my_fr<enter>\
<enter-command> unset my_ed my_fr<enter>' \
"Reply without unit-test diffs in quote"

macro index ,r '\
<enter-command> set my_ed="$editor" my_fr=$fast_reply fast_reply=yes editor="~/.mutt/filterdiff-editor.py %s -- $editor"<enter>\
<reply>\
<enter-command> set editor="$my_ed" fast_reply=$my_fr<enter>\
<enter-command> unset my_ed my_fr<enter>' \
"Reply without unit-test diffs in quote"

macro pager ,G '\
<enter-command> set my_ed="$editor" my_fr=$fast_reply fast_reply=yes editor="~/.mutt/filterdiff-editor.py %s -- $editor"<enter>\
<group-reply>\
<enter-command> set editor="$my_ed" fast_reply=$my_fr<enter>\
<enter-command> unset my_ed my_fr<enter>' \
"Group-reply without unit-test diffs in quote"

macro index ,G '\
<enter-command> set my_ed="$editor" my_fr=$fast_reply fast_reply=yes editor="~/.mutt/filterdiff-editor.py %s -- $editor"<enter>\
<group-reply>\
<enter-command> set editor="$my_ed" fast_reply=$my_fr<enter>\
<enter-command> unset my_ed my_fr<enter>' \
"Group-reply without unit-test diffs in quote"

--emqy5ky27ehbnahb
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="filterdiff-editor.py"

#!/usr/bin/env python3
"""Mutt $editor wrapper that strips unit-test diffs from quoted reply text.

Usage (from muttrc):
    set editor="~/.mutt/filterdiff-editor.py [filterdiff_args...] %s -- $editor"

Preserves Mutt's abort_unmodified behavior: if the user exits the editor
without saving changes, the original file contents and mtime are restored.
"""

from __future__ import annotations

import os
import re
import shlex
import shutil
import subprocess
import sys

_HEADER_RE = re.compile(r"^[A-Za-z][A-Za-z0-9-]*:(?:[ \t]|\r?\n|$)")
_CORE_HEADERS = frozenset(
    {"from", "to", "cc", "bcc", "subject", "in-reply-to", "references", "reply-to"}
)


def _split_lines_lf(text: str) -> list[str]:
    if not text:
        return []
    parts = text.split("\n")
    lines = [p + "\n" for p in parts[:-1]]
    if parts[-1]:
        lines.append(parts[-1])
    return lines


def _find_header_end(lines: list[str]) -> int:
    """Return index of first body line after edit_headers block, or 0 if none."""
    if not lines or not _HEADER_RE.match(lines[0]):
        return 0
    saw_core = lines[0].split(":", 1)[0].lower() in _CORE_HEADERS
    for i, ln in enumerate(lines):
        if ln in ("\n", "\r\n", ""):
            return i + 1 if saw_core else 0
        if _HEADER_RE.match(ln):
            if ln.split(":", 1)[0].lower() in _CORE_HEADERS:
                saw_core = True
        elif i > 0 and ln.startswith((" ", "\t")):
            continue
        else:
            return 0
    return 0


def _unquote_line(line: str) -> tuple[str, bool]:
    """Strip one level of '>' quote prefix. Returns (unquoted_line, had_space)."""
    if line.startswith("> "):
        return line[2:], True
    if line.startswith(">"):
        return line[1:], False
    return line, False


def _filter_quoted_block(
    quoted_block: list[str], filterdiff_path: str, extra_args: list[str]
) -> list[str]:
    unquoted: list[str] = []
    blank_with_space = 0
    blank_bare = 0
    for ln in quoted_block:
        uq, had_space = _unquote_line(ln)
        if uq in ("\n", "\r\n", ""):
            if had_space:
                blank_with_space += 1
            else:
                blank_bare += 1
        unquoted.append(uq)

    # Prepend a synthetic email header so mbox_filterdiff.py enables email
    # `---` separator handling (protecting quoted snippets in commit messages).
    dummy_header = "From: mutt@localhost\n\n"
    payload = (dummy_header + "".join(unquoted)).encode("utf-8", "surrogateescape")

    cmd = [filterdiff_path, "--no-filter-stat", "--no-notes", *extra_args]
    try:
        res = subprocess.run(cmd, input=payload, capture_output=True, check=False)
    except OSError:
        return quoted_block

    if res.returncode != 0 or not res.stdout:
        return quoted_block

    out_text = res.stdout.decode("utf-8", "surrogateescape")
    if not out_text.startswith(dummy_header):
        return quoted_block
    filtered_unquoted = _split_lines_lf(out_text[len(dummy_header) :])
    if filtered_unquoted == unquoted:
        return quoted_block

    blank_prefix = "> " if blank_with_space >= blank_bare else ">"
    requoted: list[str] = []
    for ln in filtered_unquoted:
        if ln in ("\n", "\r\n", ""):
            requoted.append(blank_prefix + ln)
        else:
            requoted.append("> " + ln)
    return requoted


def _filter_quoted_reply(
    draft_bytes: bytes, filterdiff_path: str, extra_args: list[str]
) -> bytes:
    text = draft_bytes.decode("utf-8", "surrogateescape")
    lines = _split_lines_lf(text)
    body_start = _find_header_end(lines)

    out_lines: list[str] = list(lines[:body_start])
    changed = False
    i = body_start
    n = len(lines)
    while i < n:
        if lines[i].startswith(">"):
            j = i
            while j < n and lines[j].startswith(">"):
                j += 1
            block = lines[i:j]
            filtered = _filter_quoted_block(block, filterdiff_path, extra_args)
            if filtered != block:
                changed = True
            out_lines.extend(filtered)
            i = j
        else:
            out_lines.append(lines[i])
            i += 1

    if not changed:
        return draft_bytes
    return "".join(out_lines).encode("utf-8", "surrogateescape")


def _find_filterdiff() -> str | None:
    for candidate in ("~/.mutt/mbox_filterdiff.py", "~/bin/mbox_filterdiff.py"):
        path = os.path.expanduser(candidate)
        if os.path.isfile(path) and os.access(path, os.X_OK):
            return path
    return shutil.which("mbox_filterdiff.py")


def _parse_argv(argv: list[str]) -> tuple[str, list[str], list[str]]:
    """Parse: [filterdiff_args...] <draft_file> -- [editor_cmd...]"""
    if "--" in argv:
        sep = argv.index("--")
        before = argv[:sep]
        editor_cmd = argv[sep + 1 :]
    else:
        before = argv
        editor_cmd = []

    if not before:
        raise SystemExit(
            "Usage: filterdiff-editor.py [filterdiff_args...] <draft_file> -- [editor...]"
        )

    draft_path = before[-1]
    extra_args = before[:-1]

    if not editor_cmd:
        fallback = os.environ.get("VISUAL") or os.environ.get("EDITOR") or "vi"
        editor_cmd = shlex.split(fallback)

    # Support %s in original $editor, or append draft_path if not already present.
    if "%s" in editor_cmd:
        editor_cmd = [draft_path if tok == "%s" else tok for tok in editor_cmd]
    elif draft_path not in editor_cmd:
        editor_cmd = [*editor_cmd, draft_path]

    return draft_path, extra_args, editor_cmd


def main(argv: list[str]) -> int:
    draft_path, extra_args, editor_cmd = _parse_argv(argv)

    orig_stat = None
    orig_bytes = None
    filtered_bytes = None

    filterdiff_path = _find_filterdiff()
    if filterdiff_path and os.path.isfile(draft_path):
        try:
            orig_stat = os.stat(draft_path)
            with open(draft_path, "rb") as f:
                orig_bytes = f.read()
            filtered_bytes = _filter_quoted_reply(
                orig_bytes, filterdiff_path, extra_args
            )
            if filtered_bytes != orig_bytes:
                with open(draft_path, "wb") as f:
                    f.write(filtered_bytes)
                os.utime(
                    draft_path, ns=(orig_stat.st_atime_ns, orig_stat.st_mtime_ns)
                )
        except OSError:
            filtered_bytes = None

    rc = subprocess.call(editor_cmd)

    if (
        orig_stat is not None
        and orig_bytes is not None
        and filtered_bytes is not None
        and filtered_bytes != orig_bytes
    ):
        try:
            with open(draft_path, "rb") as f:
                after_bytes = f.read()
            if after_bytes == filtered_bytes:
                # User exited editor without saving changes: restore original
                # draft and mtime so Mutt's abort_unmodified=yes triggers.
                with open(draft_path, "wb") as f:
                    f.write(orig_bytes)
                os.utime(
                    draft_path, ns=(orig_stat.st_atime_ns, orig_stat.st_mtime_ns)
                )
            else:
                # User saved changes: ensure mtime strictly advances in case
                # edit happened within the same filesystem timestamp second.
                after_stat = os.stat(draft_path)
                if after_stat.st_mtime <= orig_stat.st_mtime:
                    new_mtime = orig_stat.st_mtime + 1
                    os.utime(draft_path, (after_stat.st_atime, new_mtime))
        except OSError:
            pass

    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

--emqy5ky27ehbnahb
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="mbox_filterdiff.py"

#!/usr/bin/env python3
"""Filter file diffs out of Unix mbox files (e.g. `git format-patch --stdout`).

Designed for first-pass code review of patch series (such as agentically
generated patches) where you want to hide test diffs or other noisy files
while preserving email headers, commit messages, diffstats, and mbox framing.
"""

from __future__ import annotations

import argparse
import base64
import dataclasses
import os
import quopri
import re
import stat
import sys
import tempfile
from typing import Optional, Sequence

# Built-in exclude presets.
PRESETS: dict[str, tuple[str, list[str]]] = {
    "e2fsprogs": (
        "e2fsprogs regression and unit tests",
        ["tests/*", "lib/ext2fs/tst_*"],
    ),
    "kernel": (
        "Linux kernel ext4/jbd2 KUnit test files",
        ["fs/{ext4,jbd2}/*-test.c"],
    ),
    "kunit": (
        "General Linux kernel KUnit test files",
        ["*-test.c", "*_kunit.c", "*_test.c", "*-kunit.c"],
    ),
    "all": (
        "Combined e2fsprogs + kernel (ext4/jbd2) test patterns",
        ["tests/*", "lib/ext2fs/tst_*", "fs/{ext4,jbd2}/*-test.c"],
    ),
}

PRESET_ALIASES: dict[str, str] = {
    "linux": "kernel",
    "ext4": "kernel",
}

GIT_PREFIX_PAIRS = {
    ("a/", "b/"),
    ("i/", "w/"),
    ("c/", "w/"),
    ("c/", "i/"),
    ("o/", "w/"),
}

GIT_OLD_PREFIXES = ("a/", "i/", "c/", "o/")
GIT_NEW_PREFIXES = ("b/", "w/", "i/")

# Mbox envelope separator: "From <sender-or-sha> <ctime-date>"
_MBOX_FROM_RE = re.compile(
    r'^From (?:(?:"[^"\r\n]*"|\S+)[ \t]+|[ \t]+)'
    r"(?:Mon|Tue|Wed|Thu|Fri|Sat|Sun)[ \t]+"
    r"(?:Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)[ \t]+"
    r"\d{1,2}[ \t]+\d{1,2}:\d{2}(?::\d{2})?"
    r"(?:[ \t]+[A-Za-z0-9_+-]+)?[ \t]+\d{4}"
    r"(?:[ \t]+(?:[A-Za-z0-9_+-]+|remote from \S+))?[ \t]*\r?\n?$"
)
_RFC2822_HEADER_RE = re.compile(r"^([A-Za-z][A-Za-z0-9-]*):(?:[ \t]|\r?\n|$)")
# Core email headers distinguishing genuine RFC 2822 header blocks from kernel
# trailers like `Fixes:`, `Signed-off-by:`, `Link:`, or `Cc:`.
_CORE_EMAIL_HEADERS = frozenset(
    {
        "from",
        "subject",
        "date",
        "message-id",
        "received",
        "return-path",
        "delivered-to",
        "to",
        "sender",
        "mime-version",
        "content-type",
        "in-reply-to",
        "references",
        "resent-from",
        "list-id",
    }
)

# `git log -p` / `git show` commit boundary and headers.
_GIT_LOG_COMMIT_RE = re.compile(r"^commit [0-9a-f]{40,64}(?: \(.*\))?\r?\n?$")
_GIT_LOG_HEADER_RE = re.compile(
    r"^(?:(?:Merge|Author|AuthorDate|Commit|CommitDate|Date|Reflog|Reflog message|gpg):"
    r"|(?:tree |parent |author |committer |gpgsig |encoding | ))"
)
_GIT_LOG_CORE_HEADER_RE = re.compile(
    r"^(?:(?:Author|Merge|Commit|Date):|(?:tree |author ))"
)

# Unified diff hunk header: @@ -old_start[,old_count] +new_start[,new_count] @@
_UNIFIED_HUNK_RE = re.compile(
    r"^@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@"
)

# Combined diff hunk header: @@@ -a[,b] -c[,d] +e[,f] @@@ (3 or more '@')
_COMBINED_HUNK_RE = re.compile(
    r"^(@{3,}) ((?:-\d+(?:,\d+)? )+)\+(\d+)(?:,(\d+))? \1"
)

# Classic context diff hunk headers.
_CTX_STARS_RE = re.compile(r"^\*{15}(?: .*)?\r?\n?$")
_CTX_OLD_RANGE_RE = re.compile(r"^\*\*\* (\d+)(?:,(\d+))? \*\*\*\*\r?\n?$")
_CTX_NEW_RANGE_RE = re.compile(r"^--- (\d+)(?:,(\d+))? ----\r?\n?$")

# Git extended headers inside `diff --git` / `diff --cc` / `diff --combined`.
_GIT_EXT_SIMPLE_RE = re.compile(
    r"^(?:old mode \d+|new mode \d+|deleted file mode \d+(?:,\d+)*|new file mode \d+"
    r"|similarity index \d+%|dissimilarity index \d+%"
    r"|index [0-9a-fA-F]+\.\.[0-9a-fA-F]+(?: \d+)?"
    r"|index [0-9a-fA-F]+(?:,[0-9a-fA-F]+)+\.\.[0-9a-fA-F]+"
    r"|mode \d+(?:,\d+)+\.\.\d+)\r?\n?$"
)
_GIT_BINARY_DIFF_RE = re.compile(
    r"^(?:Binary files|Files) .+ and .+ differ\r?\n?$"
)
_GIT_BINARY_PATCH_HEADER_RE = re.compile(r"^(?:literal|delta) \d+\r?\n?$")

# Diffstat line patterns (git format-patch / git log --stat).
_STAT_FILE_RE = re.compile(
    r"^ (.+?)\s+\|\s+(?:\d+(?:\s+[+-]+)?|Bin\b.*|Unmerged\b.*)\r?\n?$"
)
_STAT_SUMMARY_RE = re.compile(
    r"^ (\d+) files? changed"
    r"(?:, \d+ insertions?\(\+\))?"
    r"(?:, \d+ deletions?\(-\))?"
    r"\r?\n?$"
)
_STAT_MODE_RE = re.compile(
    r"^ (?:(?:create|delete) mode \d+|mode change \d+ => \d+) (.+?)\r?\n?$"
)
_STAT_MODE_BARE_RE = re.compile(r"^ mode change \d+ => \d+\r?\n?$")
_STAT_RENAME_COPY_RE = re.compile(
    r"^ (?:rename|copy|rewrite) (.+) \(\d+%\)\r?\n?$"
)

MAX_BRACE_EXPANSIONS = 10000


def _split_lines_lf(text: str) -> list[str]:
    """Split text strictly on '\\n', preserving '\\r\\n', bare '\\r', '\\x0c', etc."""
    if not text:
        return []
    parts = text.split("\n")
    lines = [p + "\n" for p in parts[:-1]]
    if parts[-1]:
        lines.append(parts[-1])
    return lines


def _strip_eol(line: str) -> str:
    """Strip a single trailing '\\r\\n' or '\\n' without touching bare '\\r'."""
    if line.endswith("\r\n"):
        return line[:-2]
    if line.endswith("\n"):
        return line[:-1]
    return line


# ---------------------------------------------------------------------------
# Pattern expansion & matching
# ---------------------------------------------------------------------------


def expand_braces(pattern: str, max_results: int = MAX_BRACE_EXPANSIONS) -> list[str]:
    """Expand bash-style {a,b} brace expressions (including nested braces).

    Braces without a top-level comma (e.g. `{foo}`) or unmatched braces are
    left literal. Backslash escapes `\\{`, `\\}`, `\\,` are respected.
    """
    results = _expand_braces_inner(pattern, max_results)
    # Unescape brace-specific escapes while leaving other backslashes intact.
    return results


def _find_matching_brace(s: str, start: int) -> tuple[int, list[str]]:
    """Given s[start] == '{', find matching '}' and top-level comma parts.

    Returns (-1, []) if unmatched or if there is no top-level comma.
    """
    depth = 0
    parts: list[str] = []
    cur: list[str] = []
    i = start + 1
    n = len(s)
    while i < n:
        ch = s[i]
        if ch == "\\" and i + 1 < n:
            cur.append(ch)
            cur.append(s[i + 1])
            i += 2
            continue
        if ch == "{":
            depth += 1
            cur.append(ch)
        elif ch == "}":
            if depth == 0:
                parts.append("".join(cur))
                if len(parts) < 2:
                    return -1, []
                return i, parts
            depth -= 1
            cur.append(ch)
        elif ch == "," and depth == 0:
            parts.append("".join(cur))
            cur = []
        else:
            cur.append(ch)
        i += 1
    return -1, []


def _expand_braces_inner(s: str, max_results: int) -> list[str]:
    i = 0
    n = len(s)
    prefix: list[str] = []
    while i < n:
        ch = s[i]
        if ch == "\\" and i + 1 < n:
            if s[i + 1] in "{},":
                prefix.append(s[i + 1])
            else:
                prefix.append(ch)
                prefix.append(s[i + 1])
            i += 2
            continue
        if ch == "{":
            end, parts = _find_matching_brace(s, i)
            if end != -1:
                pre = "".join(prefix)
                suffixes = _expand_braces_inner(s[end + 1 :], max_results)
                out: list[str] = []
                for part in parts:
                    expanded_parts = _expand_braces_inner(part, max_results)
                    for ep in expanded_parts:
                        for suf in suffixes:
                            out.append(pre + ep + suf)
                            if len(out) > max_results:
                                raise ValueError(
                                    f"Brace expansion exceeded {max_results} "
                                    f"patterns for: {s!r}"
                                )
                return out
        prefix.append(ch)
        i += 1
    return ["".join(prefix)]


def glob_to_regex(pattern: str, ignore_case: bool = False) -> re.Pattern[str]:
    """Compile a shell/git-style glob pattern to a full-string regex.

    Semantics:
    - `*` matches any sequence of characters including `/` (matching `fnmatch`
      and git pathspec behavior, so `tests/*` matches `tests/f_foo/script`).
    - `**/` matches zero or more directory segments (`(?:.*/)?`).
    - Trailing `/` (e.g. `tests/`) is treated as `tests/*`.
    - `?` matches any single character.
    - `[...]` character classes support leading `!` or `^` for negation.
    """
    pat = pattern
    while pat.startswith("./"):
        pat = pat[2:]
    if pat.endswith("/") and pat != "/":
        pat = pat + "*"

    out: list[str] = [r"\A"]
    i = 0
    n = len(pat)
    while i < n:
        ch = pat[i]
        if ch == "\\" and i + 1 < n:
            out.append(re.escape(pat[i + 1]))
            i += 2
            continue
        if ch == "*":
            if i + 1 < n and pat[i + 1] == "*":
                # Collapse consecutive '*'
                j = i + 2
                while j < n and pat[j] == "*":
                    j += 1
                at_seg_start = i == 0 or pat[i - 1] == "/"
                if at_seg_start and j < n and pat[j] == "/":
                    out.append("(?:.*/)?")
                    i = j + 1
                else:
                    out.append(".*")
                    i = j
            else:
                out.append(".*")
                i += 1
        elif ch == "?":
            out.append(".")
            i += 1
        elif ch == "[":
            j = i + 1
            if j < n and pat[j] in ("!", "^"):
                j += 1
            if j < n and pat[j] == "]":
                j += 1
            while j < n and pat[j] != "]":
                j += 1
            if j >= n:
                out.append(r"\[")
                i += 1
            else:
                stuff = pat[i + 1 : j]
                neg = False
                if stuff and stuff[0] in ("!", "^"):
                    neg = True
                    stuff = stuff[1:]
                # Escape backslashes, '[', and set-op chars inside character class
                stuff = stuff.replace("\\", r"\\")
                stuff = re.sub(r"([\[&~|])", r"\\\1", stuff)
                if neg:
                    out.append(f"[^{stuff}]")
                else:
                    out.append(f"[{stuff}]")
                i = j + 1
        else:
            out.append(re.escape(ch))
            i += 1

    out.append(r"\Z")
    flags = re.DOTALL | (re.IGNORECASE if ignore_case else 0)
    return re.compile("".join(out), flags)


class PathMatcher:
    """Evaluates include/exclude/keep/invert rules against file diff paths."""

    def __init__(
        self,
        excludes: Sequence[str] = (),
        includes: Sequence[str] = (),
        keeps: Sequence[str] = (),
        *,
        use_regex: bool = False,
        ignore_case: bool = False,
        invert: bool = False,
    ) -> None:
        self.invert = invert
        self.exclude_res = self._compile_list(excludes, use_regex, ignore_case)
        self.include_res = self._compile_list(includes, use_regex, ignore_case)
        self.keep_res = self._compile_list(keeps, use_regex, ignore_case)

    @staticmethod
    def _compile_list(
        patterns: Sequence[str], use_regex: bool, ignore_case: bool
    ) -> list[re.Pattern[str]]:
        compiled: list[re.Pattern[str]] = []
        flags = re.IGNORECASE if ignore_case else 0
        for pat in patterns:
            if use_regex:
                compiled.append(re.compile(pat, flags))
            else:
                for expanded in expand_braces(pat):
                    compiled.append(glob_to_regex(expanded, ignore_case=ignore_case))
        return compiled

    def _matches_any(self, path: str, regexes: Sequence[re.Pattern[str]]) -> bool:
        return any(rx.search(path) is not None for rx in regexes)

    def path_kept(self, path: str) -> bool:
        """Whether a single normalized path passes the base (uninverted) filter."""
        if self.keep_res and self._matches_any(path, self.keep_res):
            return True
        if self.include_res and not self._matches_any(path, self.include_res):
            return False
        if self.exclude_res and self._matches_any(path, self.exclude_res):
            return False
        return True

    def diff_kept(self, paths: Sequence[str]) -> bool:
        """Whether a file diff touching `paths` should be kept.

        A diff touching multiple non-null paths (e.g. a rename from a non-test
        file to a test file) is kept by the base filter if ANY of its paths is
        kept, so non-test changes are never silently hidden. `--invert` flips
        the final per-diff decision so normal and inverted passes form an exact
        partition of all file diffs.
        """
        if not paths:
            base = True
        else:
            base = any(self.path_kept(p) for p in paths)
        return (not base) if self.invert else base


# ---------------------------------------------------------------------------
# Path unquoting & prefix normalization
# ---------------------------------------------------------------------------


_C_ESCAPES = {
    "a": b"\a",
    "b": b"\b",
    "f": b"\f",
    "n": b"\n",
    "r": b"\r",
    "t": b"\t",
    "v": b"\v",
    "\\": b"\\",
    '"': b'"',
}


def unquote_git_path(raw: str) -> str:
    """Unquote a C-style quoted git path, or return `raw` unchanged."""
    if len(raw) < 2 or not (raw.startswith('"') and raw.endswith('"')):
        return raw
    inner = raw[1:-1]
    buf = bytearray()
    i = 0
    n = len(inner)
    while i < n:
        ch = inner[i]
        if ch == "\\" and i + 1 < n:
            nxt = inner[i + 1]
            if nxt in _C_ESCAPES:
                buf.extend(_C_ESCAPES[nxt])
                i += 2
                continue
            if "0" <= nxt <= "7":
                oct_digits = nxt
                j = i + 2
                while j < n and len(oct_digits) < 3 and "0" <= inner[j] <= "7":
                    oct_digits += inner[j]
                    j += 1
                buf.append(int(oct_digits, 8) & 0xFF)
                i = j
                continue
        buf.extend(ch.encode("utf-8", "surrogateescape"))
        i += 1
    return buf.decode("utf-8", "surrogateescape")


def _extract_c_quoted(s: str, start: int) -> tuple[str, int]:
    """Read a C-quoted token starting at s[start] == '"'. Returns (token, next_idx)."""
    i = start + 1
    n = len(s)
    while i < n:
        if s[i] == "\\" and i + 1 < n:
            i += 2
            continue
        if s[i] == '"':
            return s[start : i + 1], i + 1
        i += 1
    return s[start:], n


def parse_diff_git_paths(line: str) -> tuple[str, str]:
    """Extract raw (old_path, new_path) from a `diff --git ...` header line."""
    rest = line[len("diff --git ") :].rstrip("\r\n")
    if not rest:
        return "", ""

    if rest.startswith('"'):
        tok_a, pos = _extract_c_quoted(rest, 0)
        rem = rest[pos:].lstrip(" ")
        if rem.startswith('"'):
            tok_b, _ = _extract_c_quoted(rem, 0)
        else:
            tok_b = rem
        return unquote_git_path(tok_a), unquote_git_path(tok_b)

    if rest.endswith('"'):
        # Unquoted first path cannot contain '"', so ' "' begins second path.
        idx = rest.find(' "')
        if idx != -1:
            return rest[:idx], unquote_git_path(rest[idx + 1 :])

    # Neither path is quoted. First check the common case where both halves
    # have equal length (same path with a/b, mnemonic prefixes, or noprefix).
    if len(rest) % 2 == 1:
        mid = len(rest) // 2
        if rest[mid] == " ":
            left = rest[:mid]
            right = rest[mid + 1 :]
            if left == right or (
                (left[:2], right[:2]) in GIT_PREFIX_PAIRS and left[2:] == right[2:]
            ):
                return left, right

    # Look for a known prefix transition for renames with spaces.
    for old_pfx, new_pfx in GIT_PREFIX_PAIRS:
        if rest.startswith(old_pfx):
            needle = " " + new_pfx
            idx = rest.find(needle)
            if idx != -1 and rest.find(needle, idx + 1) == -1:
                return rest[:idx], rest[idx + 1 :]

    parts = rest.split(" ", 1)
    if len(parts) == 2:
        return parts[0], parts[1]
    return rest, rest


def parse_header_path(line: str, prefix: str) -> str:
    """Extract path from `--- `, `+++ `, or `*** ` diff header line."""
    rest = line[len(prefix) :].rstrip("\r\n")
    if not rest:
        return ""
    if rest.startswith('"'):
        tok, _ = _extract_c_quoted(rest, 0)
        return unquote_git_path(tok)
    # Diff timestamps (and git's space-in-filename marker) follow a tab.
    if "\t" in rest:
        rest = rest.split("\t", 1)[0]
    return rest


def _strip_components(path: str, count: int) -> str:
    if count <= 0:
        return path
    parts = path.split("/")
    if len(parts) > count:
        return "/".join(parts[count:])
    return parts[-1]


def normalize_diff_paths(
    old_path: Optional[str],
    new_path: Optional[str],
    *,
    already_stripped: bool = False,
    auto_strip_git_prefix: Optional[bool] = None,
    strip_level: Optional[int] = None,
) -> list[str]:
    """Normalize (old_path, new_path) into deduplicated repo-relative path(s)."""
    old_p = None if (not old_path or old_path == "/dev/null") else old_path
    new_p = None if (not new_path or new_path == "/dev/null") else new_path
    auto_strip = (
        (not already_stripped)
        if auto_strip_git_prefix is None
        else auto_strip_git_prefix
    )

    if strip_level is not None:
        eff_strip = max(0, strip_level - 1) if already_stripped else strip_level
        if old_p is not None:
            old_p = _strip_components(old_p, eff_strip)
        if new_p is not None:
            new_p = _strip_components(new_p, eff_strip)
    elif auto_strip:
        if old_p is not None and new_p is not None:
            if (old_p[:2], new_p[:2]) in GIT_PREFIX_PAIRS:
                old_p = old_p[2:]
                new_p = new_p[2:]
        elif old_p is not None and old_p.startswith(GIT_OLD_PREFIXES):
            old_p = old_p[2:]
        elif new_p is not None and new_p.startswith(GIT_NEW_PREFIXES):
            new_p = new_p[2:]

    result: list[str] = []
    for p in (old_p, new_p):
        if p is None:
            continue
        while p.startswith("./"):
            p = p[2:]
        if p and p not in result:
            result.append(p)
    return result


# ---------------------------------------------------------------------------
# Diff parser (git extended, combined, plain unified, classic context)
# ---------------------------------------------------------------------------


@dataclasses.dataclass
class TextSegment:
    lines: list[str]


@dataclasses.dataclass
class FileDiff:
    lines: list[str]
    old_path: Optional[str]
    new_path: Optional[str]
    already_stripped: bool = False
    auto_strip_git_prefix: bool = True
    repo_old_path: Optional[str] = None
    repo_new_path: Optional[str] = None
    adds: int = 0
    dels: int = 0
    kind: str = "git"

    def normalized_paths(self, strip_level: Optional[int] = None) -> list[str]:
        if strip_level is None and (
            self.repo_old_path is not None or self.repo_new_path is not None
        ):
            return normalize_diff_paths(
                self.repo_old_path,
                self.repo_new_path,
                auto_strip_git_prefix=False,
                strip_level=None,
            )
        return normalize_diff_paths(
            self.old_path,
            self.new_path,
            already_stripped=self.already_stripped,
            auto_strip_git_prefix=self.auto_strip_git_prefix,
            strip_level=strip_level,
        )

    def display_name(self, strip_level: Optional[int] = None) -> str:
        paths = self.normalized_paths(strip_level)
        if len(paths) == 2:
            return f"{paths[0]} -> {paths[1]}"
        if paths:
            return paths[0]
        return "<unknown>"


Segment = TextSegment | FileDiff


def _consume_unified_hunks(lines: Sequence[str], start: int) -> tuple[int, int, int]:
    """Consume consecutive unified diff hunks starting at `start`.

    Returns (end_index, added_lines, deleted_lines).
    """
    j = start
    n = len(lines)
    adds = 0
    dels = 0
    while j < n:
        m = _UNIFIED_HUNK_RE.match(lines[j])
        if not m:
            break
        old_rem = int(m.group(2)) if m.group(2) is not None else 1
        new_rem = int(m.group(4)) if m.group(4) is not None else 1
        j += 1
        while j < n and (old_rem > 0 or new_rem > 0):
            ln = lines[j]
            if ln.startswith(" "):
                old_rem -= 1
                new_rem -= 1
                j += 1
            elif ln.startswith("-"):
                old_rem -= 1
                dels += 1
                j += 1
            elif ln.startswith("+"):
                new_rem -= 1
                adds += 1
                j += 1
            elif ln.startswith("\\"):
                j += 1
            elif ln in ("\n", "\r\n", ""):
                # Mailers sometimes strip trailing space on blank context lines.
                if old_rem > 0 and new_rem > 0:
                    old_rem -= 1
                    new_rem -= 1
                    j += 1
                else:
                    break
            else:
                # Truncated or malformed hunk: stop cleanly.
                break
        # Consume trailing "\ No newline at end of file" after final hunk line.
        while j < n and lines[j].startswith("\\"):
            j += 1
    return j, adds, dels


def _consume_combined_hunks(lines: Sequence[str], start: int) -> tuple[int, int, int]:
    """Consume consecutive git combined diff hunks (`@@@ ... @@@`).

    Returns (end_index, added_lines, deleted_lines).
    """
    j = start
    n = len(lines)
    adds = 0
    dels = 0
    while j < n:
        m = _COMBINED_HUNK_RE.match(lines[j])
        if not m:
            break
        num_parents = len(m.group(1)) - 1
        parent_rems: list[int] = []
        for tok in m.group(2).strip().split():
            if "," in tok:
                parent_rems.append(int(tok.split(",", 1)[1]))
            else:
                parent_rems.append(1)
        if len(parent_rems) != num_parents:
            break
        new_rem = int(m.group(4)) if m.group(4) is not None else 1
        j += 1
        while j < n and (new_rem > 0 or any(r > 0 for r in parent_rems)):
            ln = lines[j]
            body = _strip_eol(ln)
            if body.startswith("\\"):
                j += 1
                continue
            if body == "" or (len(body) < num_parents and body.strip(" ") == ""):
                if new_rem > 0 and all(r > 0 for r in parent_rems):
                    new_rem -= 1
                    parent_rems = [r - 1 for r in parent_rems]
                    j += 1
                    continue
                break
            if len(body) < num_parents:
                # Mailers sometimes strip trailing spaces from blank combined-diff lines
                # (e.g. "+ \n" -> "+\n" or "- \n" -> "-\n").
                if any(c not in " +-" for c in body):
                    break
                pfx = body.ljust(num_parents)
            else:
                pfx = body[:num_parents]
                if any(c not in " +-" for c in pfx):
                    break
            if "-" in pfx and "+" in pfx:
                break
            if "-" in pfx:
                dels += 1
                for idx, c in enumerate(pfx):
                    if c == "-":
                        parent_rems[idx] -= 1
            elif "+" in pfx:
                adds += 1
                new_rem -= 1
                for idx, c in enumerate(pfx):
                    if c == " ":
                        parent_rems[idx] -= 1
            else:
                new_rem -= 1
                parent_rems = [r - 1 for r in parent_rems]
            j += 1
        while j < n and lines[j].startswith("\\"):
            j += 1
    return j, adds, dels


def _consume_context_hunks(lines: Sequence[str], start: int) -> tuple[int, int, int]:
    """Consume consecutive classic context diff hunks (`***************`).

    Returns (end_index, added_lines, deleted_lines).
    """
    j = start
    n = len(lines)
    adds = 0
    dels = 0
    while j < n and _CTX_STARS_RE.match(lines[j]):
        j += 1
        # Old section: *** start[,end] ****
        if j >= n:
            break
        m_old = _CTX_OLD_RANGE_RE.match(lines[j])
        if not m_old:
            break
        old_start = int(m_old.group(1))
        old_end = int(m_old.group(2)) if m_old.group(2) is not None else old_start
        old_count = 0 if (old_end == 0 and old_start == 0) else max(0, old_end - old_start + 1)
        j += 1

        old_omitted = j < n and bool(_CTX_NEW_RANGE_RE.match(lines[j]))
        old_had_change = False
        # Old lines may be omitted completely when the hunk only inserts lines.
        if not old_omitted:
            consumed = 0
            while j < n and consumed < old_count:
                body = _strip_eol(lines[j])
                if body.startswith("\\"):
                    j += 1
                elif body.startswith(("  ", "- ", "! ")) or body in ("", " ", "-", "!"):
                    if body.startswith("- ") or body == "-":
                        dels += 1
                    elif body.startswith("! ") or body == "!":
                        dels += 1
                        old_had_change = True
                    consumed += 1
                    j += 1
                else:
                    break
            while j < n and lines[j].startswith("\\"):
                j += 1

        # New section: --- start[,end] ----
        if j < n:
            m_new = _CTX_NEW_RANGE_RE.match(lines[j])
            if m_new:
                new_start = int(m_new.group(1))
                new_end = (
                    int(m_new.group(2)) if m_new.group(2) is not None else new_start
                )
                new_count = (
                    0
                    if (new_end == 0 and new_start == 0)
                    else max(0, new_end - new_start + 1)
                )
                j += 1
                scan_j = j
                consumed = 0
                saw_new_change = False
                new_adds = 0
                while scan_j < n and consumed < new_count:
                    body = _strip_eol(lines[scan_j])
                    if body.startswith("\\"):
                        scan_j += 1
                    elif body.startswith(("  ", "+ ", "! ")) or body in ("", " ", "+", "!"):
                        if body.startswith(("+ ", "! ")) or body in ("+", "!"):
                            saw_new_change = True
                            new_adds += 1
                        consumed += 1
                        scan_j += 1
                    else:
                        break
                while scan_j < n and lines[scan_j].startswith("\\"):
                    scan_j += 1
                # In a pure-deletion hunk, `diff -c` omits the new-section body
                # lines even though `new_count > 0`. Commit the scan only when
                # the new section must exist (pure insertion / change hunk) or
                # actually contained a `+`/`!` line; otherwise leave trailing
                # blank separator lines untouched.
                if old_omitted or old_had_change or saw_new_change:
                    j = scan_j
                    adds += new_adds
    return j, adds, dels


def _recover_rename_raw_paths(
    diff_git_line: str,
    repo_old: str,
    repo_new: str,
    fallback_old: str,
    fallback_new: str,
) -> tuple[str, str]:
    """Recover prefixed raw (old, new) paths from `diff --git` using exact rename paths."""
    rest = _strip_eol(diff_git_line[len("diff --git ") :])
    if rest.startswith('"') or rest.endswith('"'):
        if fallback_old.endswith(repo_old) and fallback_new.endswith(repo_new):
            return fallback_old, fallback_new
    else:
        needle = repo_old + " "
        search_from = 0
        while True:
            idx = rest.find(needle, search_from)
            if idx == -1:
                break
            src_pfx = rest[:idx]
            after_space = rest[idx + len(needle) :]
            if after_space.endswith(repo_new):
                dst_pfx = after_space[: len(after_space) - len(repo_new)]
                if (src_pfx == "" or src_pfx.endswith("/")) and (
                    dst_pfx == "" or dst_pfx.endswith("/")
                ):
                    return src_pfx + repo_old, dst_pfx + repo_new
            search_from = idx + 1
    return fallback_old, fallback_new


def _parse_git_file_diff(
    lines: Sequence[str], start: int
) -> Optional[tuple[FileDiff, int]]:
    """Parse a single `diff --git` file block starting at `start`."""
    n = len(lines)
    raw_git_old, raw_git_new = parse_diff_git_paths(lines[start])
    git_hdr_has_prefix = (raw_git_old[:2], raw_git_new[:2]) in GIT_PREFIX_PAIRS
    old_path: Optional[str] = raw_git_old
    new_path: Optional[str] = raw_git_new
    repo_old: Optional[str] = None
    repo_new: Optional[str] = None
    saw_hdr_paths = False
    has_ext_header = False
    has_body = False
    is_new = False
    is_deleted = False
    adds = 0
    dels = 0
    j = start + 1

    while j < n:
        ln = lines[j]
        if ln.startswith("new file mode "):
            is_new = True
            has_ext_header = True
            j += 1
        elif ln.startswith("deleted file mode "):
            is_deleted = True
            has_ext_header = True
            j += 1
        elif ln.startswith("rename from "):
            repo_old = unquote_git_path(_strip_eol(ln[len("rename from ") :]))
            has_ext_header = True
            j += 1
        elif ln.startswith("rename to "):
            repo_new = unquote_git_path(_strip_eol(ln[len("rename to ") :]))
            has_ext_header = True
            j += 1
        elif ln.startswith("copy from "):
            repo_old = unquote_git_path(_strip_eol(ln[len("copy from ") :]))
            has_ext_header = True
            j += 1
        elif ln.startswith("copy to "):
            repo_new = unquote_git_path(_strip_eol(ln[len("copy to ") :]))
            has_ext_header = True
            j += 1
        elif _GIT_EXT_SIMPLE_RE.match(ln):
            has_ext_header = True
            j += 1
        elif _GIT_BINARY_DIFF_RE.match(ln):
            has_body = True
            j += 1
            break
        elif _strip_eol(ln) == "GIT binary patch":
            scan_j = j + 1
            saw_patch_block = False
            while scan_j < n and _GIT_BINARY_PATCH_HEADER_RE.match(lines[scan_j]):
                saw_patch_block = True
                scan_j += 1
                while scan_j < n and _strip_eol(lines[scan_j]) != "":
                    scan_j += 1
                if scan_j < n and _strip_eol(lines[scan_j]) == "":
                    scan_j += 1
            if saw_patch_block or has_ext_header:
                j = scan_j
                has_body = True
            break
        elif ln.startswith("--- ") and j + 1 < n and lines[j + 1].startswith("+++ "):
            hunk_end, h_adds, h_dels = _consume_unified_hunks(lines, j + 2)
            if hunk_end == j + 2 and not has_ext_header:
                break
            hdr_old = parse_header_path(ln, "--- ")
            hdr_new = parse_header_path(lines[j + 1], "+++ ")
            old_path = hdr_old
            new_path = hdr_new
            saw_hdr_paths = True
            if hdr_old == "/dev/null":
                repo_old = None
            if hdr_new == "/dev/null":
                repo_new = None
            adds = h_adds
            dels = h_dels
            j = hunk_end
            has_body = True
            break
        else:
            break

    if not (has_ext_header or has_body):
        return None

    if (repo_old is not None or repo_new is not None) and not saw_hdr_paths:
        old_path, new_path = _recover_rename_raw_paths(
            lines[start],
            repo_old if repo_old is not None else raw_git_old,
            repo_new if repo_new is not None else raw_git_new,
            raw_git_old,
            raw_git_new,
        )

    if is_new:
        old_path = None
        repo_old = None
    if is_deleted:
        new_path = None
        repo_new = None

    return (
        FileDiff(
            lines=list(lines[start:j]),
            old_path=old_path,
            new_path=new_path,
            already_stripped=False,
            auto_strip_git_prefix=git_hdr_has_prefix,
            repo_old_path=repo_old,
            repo_new_path=repo_new,
            adds=adds,
            dels=dels,
            kind="git",
        ),
        j,
    )


def _parse_git_combined_diff(
    lines: Sequence[str], start: int
) -> Optional[tuple[FileDiff, int]]:
    """Parse a `diff --cc` or `diff --combined` block starting at `start`."""
    n = len(lines)
    ln0 = lines[start]
    if ln0.startswith("diff --cc "):
        raw_path = _strip_eol(ln0[len("diff --cc ") :])
    else:
        raw_path = _strip_eol(ln0[len("diff --combined ") :])
    path = unquote_git_path(raw_path)
    has_ext_header = False
    has_body = False
    raw_old: Optional[str] = None
    raw_new: Optional[str] = None
    adds = 0
    dels = 0
    j = start + 1
    while j < n:
        ln = lines[j]
        if _GIT_EXT_SIMPLE_RE.match(ln):
            has_ext_header = True
            j += 1
        elif _GIT_BINARY_DIFF_RE.match(ln):
            has_body = True
            j += 1
            break
        elif ln.startswith("--- ") and j + 1 < n and lines[j + 1].startswith("+++ "):
            hunk_end, h_adds, h_dels = _consume_combined_hunks(lines, j + 2)
            if hunk_end == j + 2 and not has_ext_header:
                break
            raw_old = parse_header_path(ln, "--- ")
            raw_new = parse_header_path(lines[j + 1], "+++ ")
            adds = h_adds
            dels = h_dels
            j = hunk_end
            has_body = True
            break
        else:
            break

    if not (has_ext_header or has_body):
        return None

    has_raw_hdr = raw_old is not None or raw_new is not None
    return (
        FileDiff(
            lines=list(lines[start:j]),
            old_path=raw_old if has_raw_hdr else path,
            new_path=raw_new if has_raw_hdr else path,
            already_stripped=not has_raw_hdr,
            auto_strip_git_prefix=False,
            repo_old_path=path,
            repo_new_path=path,
            adds=adds,
            dels=dels,
            kind="git-combined",
        ),
        j,
    )


def _try_parse_plain_diff(lines: Sequence[str], start: int) -> Optional[tuple[FileDiff, int]]:
    """Try to parse a non-git unified/context diff or `Index:`-prefixed diff at `start`."""
    n = len(lines)
    j = start

    # Optional `Index: <path>` + `====...` preamble (quilt/svn/cvs)
    if lines[j].startswith("Index: "):
        if j + 1 < n and lines[j + 1].startswith("=========="):
            j += 2
        else:
            return None

    # Handle `Index:` + `====` immediately preceding `diff --git` / `--cc` / `--combined`.
    if j > start and j < n:
        if lines[j].startswith("diff --git "):
            parsed = _parse_git_file_diff(lines, j)
            if parsed is not None:
                fdiff, end = parsed
                fdiff.lines = list(lines[start:j]) + fdiff.lines
                return fdiff, end
            return None
        if lines[j].startswith(("diff --cc ", "diff --combined ")):
            parsed = _parse_git_combined_diff(lines, j)
            if parsed is not None:
                fdiff, end = parsed
                fdiff.lines = list(lines[start:j]) + fdiff.lines
                return fdiff, end
            return None

    # Optional plain `diff ...` command line (not `diff --git`/`--cc`/`--combined`)
    if j < n and lines[j].startswith("diff ") and not lines[j].startswith(
        ("diff --git ", "diff --cc ", "diff --combined ")
    ):
        # Peek ahead to ensure it actually introduces a diff.
        if j + 1 < n and (
            lines[j + 1].startswith(("--- ", "*** "))
            or _GIT_BINARY_DIFF_RE.match(lines[j + 1])
        ):
            j += 1
            if _GIT_BINARY_DIFF_RE.match(lines[j]):
                # Binary diff under plain `diff` header
                m = re.match(
                    r"^(?:Binary files|Files) (.+) and (.+) differ\r?\n?$",
                    lines[j],
                )
                old_p = m.group(1) if m else ""
                new_p = m.group(2) if m else ""
                return (
                    FileDiff(
                        lines=list(lines[start : j + 1]),
                        old_path=old_p,
                        new_path=new_p,
                        kind="binary",
                    ),
                    j + 1,
                )
        elif j > start:
            # Had Index: ====, keep checking below
            pass
        else:
            return None

    # Plain unified diff: --- <old>\n+++ <new>\n@@ ... @@
    if (
        j + 2 < n
        and lines[j].startswith("--- ")
        and lines[j + 1].startswith("+++ ")
        and _UNIFIED_HUNK_RE.match(lines[j + 2])
    ):
        old_p = parse_header_path(lines[j], "--- ")
        new_p = parse_header_path(lines[j + 1], "+++ ")
        end, adds, dels = _consume_unified_hunks(lines, j + 2)
        return (
            FileDiff(
                lines=list(lines[start:end]),
                old_path=old_p,
                new_path=new_p,
                adds=adds,
                dels=dels,
                kind="unified",
            ),
            end,
        )

    # Classic context diff: *** <old>\n--- <new>\n***************
    if (
        j + 2 < n
        and lines[j].startswith("*** ")
        and lines[j + 1].startswith("--- ")
        and _CTX_STARS_RE.match(lines[j + 2])
    ):
        old_p = parse_header_path(lines[j], "*** ")
        new_p = parse_header_path(lines[j + 1], "--- ")
        end, adds, dels = _consume_context_hunks(lines, j + 2)
        return (
            FileDiff(
                lines=list(lines[start:end]),
                old_path=old_p,
                new_path=new_p,
                adds=adds,
                dels=dels,
                kind="context",
            ),
            end,
        )

    return None


def parse_body_segments(lines: Sequence[str]) -> list[Segment]:
    """Split a message body into alternating TextSegment and FileDiff blocks."""
    segments: list[Segment] = []
    text_buf: list[str] = []
    i = 0
    n = len(lines)

    def flush_text() -> None:
        if text_buf:
            segments.append(TextSegment(list(text_buf)))
            text_buf.clear()

    while i < n:
        ln = lines[i]
        if ln.startswith("diff --git "):
            parsed = _parse_git_file_diff(lines, i)
            if parsed is not None:
                flush_text()
                fdiff, i = parsed
                segments.append(fdiff)
                continue
        elif ln.startswith(("diff --cc ", "diff --combined ")):
            parsed = _parse_git_combined_diff(lines, i)
            if parsed is not None:
                flush_text()
                fdiff, i = parsed
                segments.append(fdiff)
                continue
        elif ln.startswith(("Index: ", "diff ", "--- ", "*** ")):
            parsed = _try_parse_plain_diff(lines, i)
            if parsed is not None:
                flush_text()
                fdiff, i = parsed
                segments.append(fdiff)
                continue
        text_buf.append(ln)
        i += 1

    flush_text()
    return segments


# ---------------------------------------------------------------------------
# Diffstat filtering & omission notes
# ---------------------------------------------------------------------------


def _expand_stat_rename(expr: str) -> list[str]:
    """Expand git diffstat rename expressions like `a/{old => new}/b` or `old => new`."""
    if " => " not in expr:
        return [expr]
    m = re.match(r"^(.*)\{([^{}]*?) => ([^{}]*?)\}(.*)$", expr)
    if m:
        pre, old_mid, new_mid, suf = m.groups()
        p1 = (pre + old_mid + suf).replace("//", "/").strip("/")
        p2 = (pre + new_mid + suf).replace("//", "/").strip("/")
        return [p for p in (p1, p2) if p]
    parts = expr.split(" => ", 1)
    return [p.strip() for p in parts if p.strip()]


def _stat_candidate_matches_paths(candidate: str, paths: Sequence[str]) -> bool:
    """Return True if a single (possibly `...`-truncated) diffstat path matches `paths`."""
    if candidate.startswith(".../"):
        suffix = candidate[3:]  # keep leading '/'
        bare = suffix[1:]
        return any(p.endswith(suffix) or p == bare for p in paths)
    if candidate.startswith("..."):
        suffix = candidate[3:]
        return bool(suffix) and any(p.endswith(suffix) for p in paths)
    return candidate in paths


def _stat_expr_matches_paths(expr: str, paths: Sequence[str]) -> bool:
    """Return True if a diffstat file expression corresponds to a FileDiff's paths."""
    stripped = expr.strip()
    expanded = [unquote_git_path(c) for c in _expand_stat_rename(stripped)]
    if not expanded:
        return False
    if all(_stat_candidate_matches_paths(c, paths) for c in expanded):
        return True
    # Git can truncate a `{old => new}` rename mid-brace (`...old => new}/tail`),
    # leaving an unmatched `}`. Accept when the untruncated suffix matches.
    if stripped.startswith("...") and " => " in stripped and "{" not in stripped and "}" in stripped:
        rhs = stripped.split(" => ", 1)[1].replace("}", "")
        if rhs and any(p.endswith(rhs) for p in paths):
            return True
    return False


def _stat_expr_is_omitted(
    expr: str,
    removed_paths: set[str],
    kept_paths: set[str],
    matcher: PathMatcher,
) -> bool:
    """Decide if a diffstat file expression corresponds to an omitted file."""
    expanded = [unquote_git_path(c) for c in _expand_stat_rename(expr.strip())]
    if not expanded:
        return False

    # First try exact or suffix match against actual removed/kept diff paths.
    matched_removed = False
    matched_kept = False
    for candidate in expanded:
        if _stat_candidate_matches_paths(candidate, kept_paths):
            matched_kept = True
        if _stat_candidate_matches_paths(candidate, removed_paths):
            matched_removed = True

    if matched_kept:
        return False
    if matched_removed:
        return True

    # Fallback: evaluate matcher directly if not truncated.
    if all(not c.startswith("...") for c in expanded):
        return not matcher.diff_kept(expanded)
    return False


def _format_stat_summary(files: int, adds: int, dels: int) -> str:
    """Format a git-style diffstat summary line for the remaining files."""
    fnoun = "file" if files == 1 else "files"
    s = f" {files} {fnoun} changed"
    if files == 0:
        return s
    if adds or not dels:
        inoun = "insertion" if adds == 1 else "insertions"
        s += f", {adds} {inoun}(+)"
    if dels or not adds:
        dnoun = "deletion" if dels == 1 else "deletions"
        s += f", {dels} {dnoun}(-)"
    return s


def _filter_diffstat_in_preamble(
    preamble: list[str],
    removed_paths: set[str],
    kept_paths: set[str],
    removed_count: int,
    total_count: int,
    matcher: PathMatcher,
    *,
    file_diffs: Sequence[FileDiff] = (),
    kept_flags: Sequence[bool] = (),
) -> list[str]:
    """Filter omitted files out of the git diffstat block in a preamble."""
    if not preamble or removed_count == 0:
        return preamble

    # Find the last `---` separator line in the preamble (if any).
    sep_idx = -1
    for idx in range(len(preamble) - 1, -1, -1):
        if _strip_eol(preamble[idx]).rstrip(" \t") == "---":
            sep_idx = idx
            break

    start_idx = sep_idx + 1 if sep_idx != -1 else 0
    tail = preamble[start_idx:]

    # Collect diffstat file lines and check for 1-to-1 positional alignment with
    # `file_diffs` (which handles mid-component truncation and colliding suffixes).
    stat_file_entries: list[tuple[int, str]] = []
    for rel_idx, ln in enumerate(tail):
        m_file = _STAT_FILE_RE.match(ln)
        if m_file:
            stat_file_entries.append((rel_idx, m_file.group(1)))

    positional_drop: Optional[set[int]] = None
    if (
        file_diffs
        and len(stat_file_entries) == len(file_diffs)
        and len(kept_flags) == len(file_diffs)
    ):
        if all(
            _stat_expr_matches_paths(expr, fdiff.normalized_paths(strip_level=None))
            for (_, expr), fdiff in zip(stat_file_entries, file_diffs)
        ):
            positional_drop = {
                rel_idx
                for (rel_idx, _), keep in zip(stat_file_entries, kept_flags)
                if not keep
            }

    kept_diffs = [fd for fd, keep in zip(file_diffs, kept_flags) if keep]
    can_recompute_totals = bool(file_diffs) and len(kept_flags) == len(file_diffs)

    out = list(preamble[:start_idx])
    in_summary_tail = False
    last_summary_item_omitted = False
    for rel_idx, ln in enumerate(tail):
        m_file = _STAT_FILE_RE.match(ln)
        if m_file:
            in_summary_tail = False
            last_summary_item_omitted = False
            if positional_drop is not None:
                if rel_idx in positional_drop:
                    continue
            elif _stat_expr_is_omitted(
                m_file.group(1), removed_paths, kept_paths, matcher
            ):
                continue
            out.append(ln)
            continue

        m_summary = _STAT_SUMMARY_RE.match(ln)
        if m_summary:
            in_summary_tail = True
            last_summary_item_omitted = False
            nl = "\r\n" if ln.endswith("\r\n") else ("\n" if ln.endswith("\n") else "")
            orig_files = int(m_summary.group(1))
            if can_recompute_totals and (
                positional_drop is not None or orig_files == total_count
            ):
                body = _format_stat_summary(
                    len(kept_diffs),
                    sum(fd.adds for fd in kept_diffs),
                    sum(fd.dels for fd in kept_diffs),
                )
            else:
                body = ln[: len(ln) - len(nl)]
            noun = "file" if total_count == 1 else "files"
            out.append(f"{body} [filtered: {removed_count} of {total_count} {noun} omitted]{nl}")
            continue

        if in_summary_tail:
            m_mode = _STAT_MODE_RE.match(ln)
            if m_mode:
                last_summary_item_omitted = _stat_expr_is_omitted(
                    m_mode.group(1), removed_paths, kept_paths, matcher
                )
                if last_summary_item_omitted:
                    continue
                out.append(ln)
                continue
            if _STAT_MODE_BARE_RE.match(ln):
                # Continuation line attached to a preceding `rename`/`copy`/`rewrite`
                # line (e.g. ` mode change 100644 => 100755` without repeating the path).
                if last_summary_item_omitted:
                    continue
                out.append(ln)
                continue
            m_ren = _STAT_RENAME_COPY_RE.match(ln)
            if m_ren:
                last_summary_item_omitted = _stat_expr_is_omitted(
                    m_ren.group(1), removed_paths, kept_paths, matcher
                )
                if last_summary_item_omitted:
                    continue
                out.append(ln)
                continue
            if _strip_eol(ln) == "":
                in_summary_tail = False
                last_summary_item_omitted = False

        out.append(ln)
    return out


def _format_omitted_note(removed_names: Sequence[str], newline: str) -> list[str]:
    """Format a compact summary note of filtered-out file diffs."""
    count = len(removed_names)
    noun = "file diff" if count == 1 else "file diffs"
    max_inline = 5
    if count <= max_inline:
        listed = ", ".join(removed_names)
    else:
        listed = ", ".join(removed_names[:max_inline]) + f", ... (+{count - max_inline} more)"
    return [f"[Filtered out {count} {noun}: {listed}]{newline}"]


def _insert_note_in_preamble(
    preamble: list[str],
    note_lines: list[str],
    has_following_diff: bool,
    *,
    next_starts_blank: bool = False,
) -> list[str]:
    """Insert omission note right after diffstat (before first diff or `-- `)."""
    nl = "\r\n" if (preamble and preamble[-1].endswith("\r\n")) else "\n"
    out = list(preamble)
    # Trim trailing blank lines, insert note, then restore a separating blank line.
    trailing_blanks: list[str] = []
    while out and _strip_eol(out[-1]) == "":
        trailing_blanks.append(out.pop())
    if out:
        out.append(nl)
    out.extend(note_lines)
    if has_following_diff or (trailing_blanks and not next_starts_blank):
        out.append(nl)
    return out


# ---------------------------------------------------------------------------
# Mbox & git log splitting, email message handling
# ---------------------------------------------------------------------------


@dataclasses.dataclass
class RawMessage:
    envelope: Optional[str]  # Optional leading "From ..." line
    headers: list[str]       # RFC 2822 header lines (excluding blank separator)
    header_sep: str          # Blank line separating headers and body ("" if no headers)
    body_lines: list[str]    # Raw body lines
    is_git_log_commit: bool = False


def _has_valid_header_block(
    lines: Sequence[str], start: int, *, require_sep: bool = False
) -> bool:
    """Return True if lines[start:] starts with a genuine RFC 2822 header block."""
    n = len(lines)
    if start >= n:
        return False
    m0 = _RFC2822_HEADER_RE.match(lines[start])
    if m0 is None:
        return False

    saw_core = m0.group(1).lower() in _CORE_EMAIL_HEADERS
    scan = start + 1
    found_sep = False
    while scan < n:
        ln = lines[scan]
        if _strip_eol(ln) == "":
            found_sep = True
            break
        m = _RFC2822_HEADER_RE.match(ln)
        if m is not None:
            if m.group(1).lower() in _CORE_EMAIL_HEADERS:
                saw_core = True
            scan += 1
        elif ln.startswith((" ", "\t")):
            scan += 1
        else:
            return False

    if require_sep and not found_sep:
        return False
    return saw_core


def _is_git_log_commit_at(lines: Sequence[str], start: int) -> bool:
    """Return True if lines[start:] begins a `git log -p` / `git show` commit."""
    n = len(lines)
    if start >= n or _GIT_LOG_COMMIT_RE.match(lines[start]) is None:
        return False
    scan = start + 1
    saw_core = False
    while scan < n:
        ln = lines[scan]
        if _strip_eol(ln) == "":
            break
        if _GIT_LOG_CORE_HEADER_RE.match(ln):
            saw_core = True
            scan += 1
        elif _GIT_LOG_HEADER_RE.match(ln):
            scan += 1
        else:
            return False
    return saw_core


def split_mbox(lines: Sequence[str]) -> list[RawMessage]:
    """Split a stream of lines into mbox messages, `git log -p` commits, or a raw diff."""
    if not lines:
        return []

    msg_starts: list[int] = [0]
    in_unified_old = 0
    in_unified_new = 0

    for idx, ln in enumerate(lines):
        if idx == 0:
            continue
        # Track unified hunk state lightly so `From ` inside a hunk never splits
        # (valid unified hunks prefix lines with ' ', '+', '-', so this is belt
        # and suspenders).
        if in_unified_old > 0 or in_unified_new > 0:
            if ln.startswith(" "):
                in_unified_old -= 1
                in_unified_new -= 1
                continue
            if ln.startswith("-"):
                in_unified_old -= 1
                continue
            if ln.startswith("+"):
                in_unified_new -= 1
                continue
            if ln.startswith("\\"):
                continue
            in_unified_old = 0
            in_unified_new = 0

        m_hunk = _UNIFIED_HUNK_RE.match(ln)
        if m_hunk:
            in_unified_old = int(m_hunk.group(2)) if m_hunk.group(2) is not None else 1
            in_unified_new = int(m_hunk.group(4)) if m_hunk.group(4) is not None else 1
            continue

        if ln.startswith("From ") and _MBOX_FROM_RE.match(ln):
            # Require the next lines to form a genuine RFC 2822 header block
            # (or another mbox From_ envelope).
            if idx + 1 < len(lines) and (
                _MBOX_FROM_RE.match(lines[idx + 1])
                or _has_valid_header_block(lines, idx + 1)
            ):
                msg_starts.append(idx)

    is_mbox = len(msg_starts) > 1 or (
        lines[0].startswith("From ") and _MBOX_FROM_RE.match(lines[0]) is not None
    )
    if is_mbox:
        messages: list[RawMessage] = []
        for k, start in enumerate(msg_starts):
            end = msg_starts[k + 1] if k + 1 < len(msg_starts) else len(lines)
            messages.append(_parse_raw_message(lines[start:end]))
        return messages

    # Single RFC 2822 email (`.eml` without mbox `From ` envelope): do not split
    # on `commit <sha>` lines that may appear in prose.
    if _has_valid_header_block(lines, 0, require_sep=True):
        return [_parse_raw_message(lines)]

    # Check for `git log -p` / `git show` commit stream.
    commit_starts: list[int] = []
    in_unified_old = 0
    in_unified_new = 0
    for idx, ln in enumerate(lines):
        if in_unified_old > 0 or in_unified_new > 0:
            if ln.startswith(" "):
                in_unified_old -= 1
                in_unified_new -= 1
                continue
            if ln.startswith("-"):
                in_unified_old -= 1
                continue
            if ln.startswith("+"):
                in_unified_new -= 1
                continue
            if ln.startswith("\\"):
                continue
            in_unified_old = 0
            in_unified_new = 0

        m_hunk = _UNIFIED_HUNK_RE.match(ln)
        if m_hunk:
            in_unified_old = int(m_hunk.group(2)) if m_hunk.group(2) is not None else 1
            in_unified_new = int(m_hunk.group(4)) if m_hunk.group(4) is not None else 1
            continue

        if ln.startswith("commit ") and _is_git_log_commit_at(lines, idx):
            commit_starts.append(idx)

    if commit_starts:
        messages = []
        if commit_starts[0] != 0:
            messages.append(RawMessage(None, [], "", list(lines[: commit_starts[0]])))
        for k, start in enumerate(commit_starts):
            end = commit_starts[k + 1] if k + 1 < len(commit_starts) else len(lines)
            messages.append(
                RawMessage(
                    None,
                    [],
                    "",
                    list(lines[start:end]),
                    is_git_log_commit=True,
                )
            )
        return messages

    return [_parse_raw_message(lines)]


def _parse_raw_message(lines: Sequence[str]) -> RawMessage:
    if not lines:
        return RawMessage(None, [], "", [])

    idx = 0
    envelope: Optional[str] = None
    if lines[0].startswith("From ") and _MBOX_FROM_RE.match(lines[0]):
        envelope = lines[0]
        idx = 1

    # Verify that what follows is genuinely an RFC 2822 header block rather
    # than a raw patch starting with e.g. `Index: foo\n====...`.
    if idx >= len(lines) or not _has_valid_header_block(
        lines, idx, require_sep=(envelope is None)
    ):
        return RawMessage(envelope, [], "", list(lines[idx:]))

    if envelope is None and lines[idx].startswith("Index: "):
        return RawMessage(None, [], "", list(lines))

    scan = idx
    found_sep = False
    while scan < len(lines):
        ln = lines[scan]
        if _strip_eol(ln) == "":
            found_sep = True
            break
        if _RFC2822_HEADER_RE.match(ln) or (scan > idx and ln.startswith((" ", "\t"))):
            scan += 1
        else:
            # Encountered a non-header line before any blank separator:
            # this is not an RFC 2822 header block.
            return RawMessage(envelope, [], "", list(lines[idx:]))

    if envelope is None and not found_sep:
        return RawMessage(None, [], "", list(lines))

    headers = list(lines[idx:scan])
    if found_sep:
        return RawMessage(envelope, headers, lines[scan], list(lines[scan + 1 :]))
    return RawMessage(envelope, headers, "", [])


def _get_header_value(headers: Sequence[str], name: str) -> Optional[str]:
    """Return unfolded value of the first matching RFC 2822 header."""
    target = name.lower() + ":"
    collecting = False
    parts: list[str] = []
    for ln in headers:
        if collecting:
            if ln.startswith((" ", "\t")):
                parts.append(ln.strip())
                continue
            break
        if ln.lower().startswith(target):
            collecting = True
            parts.append(ln[len(target) :].strip())
    return " ".join(parts) if collecting else None


def _rewrite_headers_after_body_change(
    headers: Sequence[str],
    new_body_lines: Sequence[str],
    *,
    force_8bit_cte: bool = False,
) -> list[str]:
    """Update Content-Length / Lines and optionally Content-Transfer-Encoding."""
    new_body_bytes = "".join(new_body_lines).encode("utf-8", "surrogateescape")
    new_len = len(new_body_bytes)
    new_line_count = len(new_body_lines)

    out: list[str] = []
    skip_continuation = False
    for ln in headers:
        if skip_continuation:
            if ln.startswith((" ", "\t")):
                continue
            skip_continuation = False

        lower = ln.lower()
        nl = "\r\n" if ln.endswith("\r\n") else "\n"
        if lower.startswith("content-length:"):
            out.append(f"Content-Length: {new_len}{nl}")
            skip_continuation = True
        elif lower.startswith("lines:"):
            out.append(f"Lines: {new_line_count}{nl}")
            skip_continuation = True
        elif force_8bit_cte and lower.startswith("content-transfer-encoding:"):
            out.append(f"Content-Transfer-Encoding: 8bit{nl}")
            skip_continuation = True
        else:
            out.append(ln)
    return out


def _maybe_decode_body(
    headers: Sequence[str], body_lines: list[str]
) -> tuple[list[str], bool]:
    """Decode single-part text/* quoted-printable or base64 bodies if needed.

    Returns (decoded_lines, was_decoded).
    """
    if not headers:
        return body_lines, False

    ctype = (_get_header_value(headers, "Content-Type") or "text/plain").lower()
    if ctype.startswith("multipart/"):
        return body_lines, False
    if not (ctype.startswith("text/") or ctype == ""):
        return body_lines, False

    cte = (_get_header_value(headers, "Content-Transfer-Encoding") or "").strip().lower()
    if cte not in ("quoted-printable", "base64"):
        return body_lines, False

    raw_bytes = "".join(body_lines).encode("utf-8", "surrogateescape")
    try:
        if cte == "quoted-printable":
            decoded = quopri.decodestring(raw_bytes)
        else:
            decoded = base64.b64decode(raw_bytes)
    except Exception:
        return body_lines, False

    text = decoded.decode("utf-8", "surrogateescape")
    return _split_lines_lf(text), True


# ---------------------------------------------------------------------------
# Message filtering pipeline
# ---------------------------------------------------------------------------


def _apply_email_separator(segments: list[Segment]) -> tuple[list[Segment], bool]:
    """Demote quoted diffs appearing before an email's `---` separator.

    Returns (adjusted_segments, has_patch_sep).
    """
    last_diff_idx = -1
    for idx, seg in enumerate(segments):
        if isinstance(seg, FileDiff):
            last_diff_idx = idx
    if last_diff_idx == -1:
        return segments, False

    # Find the last TextSegment containing a standalone `---` line that has at
    # least one FileDiff after it (ignoring mailing-list footer `---` lines
    # after the final diff).
    sep_seg_idx = -1
    for idx in range(last_diff_idx - 1, -1, -1):
        seg = segments[idx]
        if isinstance(seg, TextSegment) and any(
            _strip_eol(ln).rstrip(" \t") == "---" for ln in seg.lines
        ):
            sep_seg_idx = idx
            break

    if sep_seg_idx != -1:
        if sep_seg_idx == 0:
            return segments, True
        merged: list[str] = []
        for seg in segments[: sep_seg_idx + 1]:
            merged.extend(seg.lines)
        return [TextSegment(merged)] + segments[sep_seg_idx + 1 :], True

    # Cover-letter fallback: if no `---` preceded a FileDiff, check whether a
    # `---` after the last FileDiff is followed by a git diffstat summary.
    for idx in range(last_diff_idx + 1, len(segments)):
        seg = segments[idx]
        if not isinstance(seg, TextSegment):
            continue
        saw_sep = False
        for ln in seg.lines:
            if _strip_eol(ln).rstrip(" \t") == "---":
                saw_sep = True
            elif saw_sep and _STAT_SUMMARY_RE.match(ln):
                merged_all: list[str] = []
                for s in segments:
                    merged_all.extend(s.lines)
                return [TextSegment(merged_all)], False

    return segments, False


@dataclasses.dataclass
class FilterStats:
    messages_in: int = 0
    messages_out: int = 0
    messages_dropped_empty: int = 0
    messages_dropped_no_diff: int = 0
    diffs_kept: int = 0
    diffs_removed: int = 0
    messages_all_filtered: int = 0


def filter_message(
    msg: RawMessage,
    matcher: PathMatcher,
    *,
    strip_level: Optional[int] = None,
    drop_empty: bool = False,
    drop_no_diff: bool = False,
    filter_stat: bool = True,
    add_notes: bool = True,
    stats: Optional[FilterStats] = None,
) -> Optional[list[str]]:
    """Filter a single message. Returns output lines, or None if dropped."""
    if stats is not None:
        stats.messages_in += 1

    body_lines, was_decoded = _maybe_decode_body(msg.headers, msg.body_lines)
    segments = parse_body_segments(body_lines)

    is_email = bool(msg.envelope or msg.headers)
    has_patch_sep = False
    if is_email:
        segments, has_patch_sep = _apply_email_separator(segments)

    file_diffs = [seg for seg in segments if isinstance(seg, FileDiff)]
    total_diffs = len(file_diffs)

    if total_diffs == 0:
        if drop_no_diff:
            if stats is not None:
                stats.messages_dropped_no_diff += 1
            return None
        if stats is not None:
            stats.messages_out += 1
        return _serialize_message(msg.envelope, msg.headers, msg.header_sep, msg.body_lines)

    kept_flags: list[bool] = []
    kept_stat_paths: set[str] = set()
    removed_stat_paths: set[str] = set()
    removed_names: list[str] = []

    for fdiff in file_diffs:
        norm_paths = fdiff.normalized_paths(strip_level)
        stat_paths = fdiff.normalized_paths(strip_level=None)
        keep = matcher.diff_kept(norm_paths)
        kept_flags.append(keep)
        if keep:
            kept_stat_paths.update(stat_paths)
        else:
            removed_stat_paths.update(stat_paths)
            removed_names.append(fdiff.display_name(strip_level))

    kept_count = sum(1 for k in kept_flags if k)
    removed_count = total_diffs - kept_count

    if stats is not None:
        stats.diffs_kept += kept_count
        stats.diffs_removed += removed_count
        if removed_count == total_diffs:
            stats.messages_all_filtered += 1

    # No diffs removed: preserve original message verbatim (even if QP/base64).
    if removed_count == 0:
        if stats is not None:
            stats.messages_out += 1
        return _serialize_message(msg.envelope, msg.headers, msg.header_sep, msg.body_lines)

    # All diffs removed and --drop-empty requested.
    if kept_count == 0 and drop_empty:
        if stats is not None:
            stats.messages_dropped_empty += 1
        return None

    # Reassemble body from kept segments.
    # For email messages, only inject notes when a `---` patch separator exists
    # so commit messages are never polluted. `git log -p` commits are for review
    # rather than `git am`, so notes are always allowed there.
    can_add_notes = add_notes and ((is_email and has_patch_sep) or msg.is_git_log_commit)
    first_diff_seg_idx = next(
        idx for idx, seg in enumerate(segments) if isinstance(seg, FileDiff)
    )

    new_body: list[str] = []
    diff_cursor = 0
    note_inserted = False

    # Prepare preamble (text segment immediately before the first diff, if any).
    has_preamble = first_diff_seg_idx > 0 and isinstance(
        segments[first_diff_seg_idx - 1], TextSegment
    )

    # Check whether the first kept segment after the preamble starts with a blank
    # line (e.g. commit separator blank line in `git log -p` when all diffs drop).
    next_starts_blank = False
    if kept_count == 0:
        for seg in segments[first_diff_seg_idx + 1 :]:
            if isinstance(seg, TextSegment) and seg.lines:
                next_starts_blank = _strip_eol(seg.lines[0]) == ""
                break

    for idx, seg in enumerate(segments):
        if isinstance(seg, TextSegment):
            seg_lines = list(seg.lines)
            if has_preamble and idx == first_diff_seg_idx - 1:
                if filter_stat:
                    seg_lines = _filter_diffstat_in_preamble(
                        seg_lines,
                        removed_stat_paths,
                        kept_stat_paths,
                        removed_count,
                        total_diffs,
                        matcher,
                        file_diffs=file_diffs,
                        kept_flags=kept_flags,
                    )
                if can_add_notes:
                    nl = "\r\n" if (seg_lines and seg_lines[-1].endswith("\r\n")) else "\n"
                    note = _format_omitted_note(removed_names, nl)
                    seg_lines = _insert_note_in_preamble(
                        seg_lines,
                        note,
                        has_following_diff=(kept_count > 0),
                        next_starts_blank=next_starts_blank,
                    )
                    note_inserted = True
            new_body.extend(seg_lines)
        else:
            if kept_flags[diff_cursor]:
                new_body.extend(seg.lines)
            diff_cursor += 1

    if can_add_notes and not note_inserted:
        nl = "\r\n" if (new_body and new_body[0].endswith("\r\n")) else "\n"
        note = _format_omitted_note(removed_names, nl)
        new_body = note + [nl] + new_body

    if was_decoded and msg.envelope is not None:
        # Prevent decoded QP/base64 body lines starting with "From " from
        # breaking mbox framing when rewritten as 8bit.
        new_body = [
            (">" + ln) if ln.startswith("From ") else ln for ln in new_body
        ]

    # Ensure modified mbox messages end with a newline so a subsequent `From `
    # envelope is never concatenated onto the last body line.
    if msg.envelope is not None and new_body and not new_body[-1].endswith("\n"):
        nl = "\r\n" if msg.envelope.endswith("\r\n") else "\n"
        new_body[-1] = new_body[-1] + nl

    new_headers = _rewrite_headers_after_body_change(
        msg.headers, new_body, force_8bit_cte=was_decoded
    )
    if stats is not None:
        stats.messages_out += 1
    return _serialize_message(msg.envelope, new_headers, msg.header_sep, new_body)


def _serialize_message(
    envelope: Optional[str],
    headers: Sequence[str],
    header_sep: str,
    body_lines: Sequence[str],
) -> list[str]:
    out: list[str] = []
    if envelope is not None:
        out.append(envelope)
    out.extend(headers)
    if header_sep:
        out.append(header_sep)
    out.extend(body_lines)
    return out


def filter_stream(
    lines: Sequence[str],
    matcher: PathMatcher,
    *,
    strip_level: Optional[int] = None,
    drop_empty: bool = False,
    drop_no_diff: bool = False,
    filter_stat: bool = True,
    add_notes: bool = True,
) -> tuple[list[str], FilterStats]:
    """Filter an entire mbox, `git log -p`, or diff stream. Returns (output_lines, stats)."""
    stats = FilterStats()
    messages = split_mbox(lines)
    out_lines: list[str] = []
    for msg in messages:
        res = filter_message(
            msg,
            matcher,
            strip_level=strip_level,
            drop_empty=drop_empty,
            drop_no_diff=drop_no_diff,
            filter_stat=filter_stat,
            add_notes=add_notes,
            stats=stats,
        )
        if res:
            if out_lines and not out_lines[-1].endswith("\n"):
                nl = "\r\n" if res[0].endswith("\r\n") else "\n"
                out_lines[-1] = out_lines[-1] + nl
            out_lines.extend(res)
    return out_lines, stats


# ---------------------------------------------------------------------------
# CLI
# ---------------------------------------------------------------------------


def _load_patterns_file(path: str) -> list[str]:
    patterns: list[str] = []
    with open(path, "r", encoding="utf-8") as f:
        for raw in f:
            line = raw.strip()
            if not line or line.startswith("#"):
                continue
            patterns.append(line)
    return patterns


def _resolve_preset(name: str) -> list[str]:
    key = name.lower()
    key = PRESET_ALIASES.get(key, key)
    if key not in PRESETS:
        valid = ", ".join(sorted(list(PRESETS.keys()) + list(PRESET_ALIASES.keys())))
        raise ValueError(f"Unknown preset {name!r}. Available presets: {valid}")
    return list(PRESETS[key][1])


def build_arg_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog=os.path.basename(sys.argv[0]) or "mbox_filterdiff.py",
        description=(
            "Remove file diffs matching glob or regex patterns from a Unix mbox "
            "file (such as `git format-patch --stdout`), `git log -p`, or raw diff stream."
        ),
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog=(
            "Examples:\n"
            "  # Default first-pass review (defaults to -P all: e2fsprogs + ext4/jbd2 tests):\n"
            "  git format-patch --stdout origin/dev..HEAD | %(prog)s > code.mbox\n\n"
            "  # First-pass review of e2fsprogs patches (hide tests/* and lib/ext2fs/tst_*):\n"
            "  %(prog)s -P e2fsprogs patches.mbox > code.mbox\n\n"
            "  # Second-pass review showing ONLY the excluded test diffs:\n"
            "  %(prog)s --invert -D patches.mbox > tests.mbox\n\n"
            "  # Custom patterns (quote shell globs/braces):\n"
            "  %(prog)s -x 'tests/*' -x 'lib/ext2fs/tst_*' patches.mbox\n"
        ),
    )
    parser.add_argument(
        "inputs",
        nargs="*",
        metavar="INPUT",
        help="Input mbox or patch file(s) (default: stdin; use '-' for stdin).",
    )

    pat_group = parser.add_argument_group("Pattern selection")
    pat_group.add_argument(
        "-P",
        "--preset",
        action="append",
        default=[],
        metavar="NAME",
        help=(
            "Apply a built-in exclude preset (repeatable): "
            "e2fsprogs, kernel (aliases: linux, ext4), kunit, all. "
            "Defaults to 'all' if none of -P, -x, -X, or -i is specified."
        ),
    )
    pat_group.add_argument(
        "-x",
        "--exclude",
        action="append",
        default=[],
        metavar="PATTERN",
        help=(
            "Exclude diffs for files matching PATTERN (repeatable). "
            "Supports {a,b} brace expansion, *, **, ?, and [...]."
        ),
    )
    pat_group.add_argument(
        "-X",
        "--exclude-from",
        action="append",
        default=[],
        metavar="FILE",
        help="Read exclude patterns from FILE (one per line; '#' comments ignored).",
    )
    pat_group.add_argument(
        "-i",
        "--include",
        action="append",
        default=[],
        metavar="PATTERN",
        help="Keep ONLY diffs matching PATTERN (repeatable; evaluated before -x).",
    )
    pat_group.add_argument(
        "-k",
        "--keep",
        action="append",
        default=[],
        metavar="PATTERN",
        help="Always keep diffs matching PATTERN, overriding -P/-x (repeatable).",
    )
    pat_group.add_argument(
        "-E",
        "--regex",
        action="store_true",
        help="Interpret -x/-X/-i/-k patterns as Python regular expressions.",
    )
    pat_group.add_argument(
        "-v",
        "--invert",
        action="store_true",
        help="Invert selection: keep ONLY the diffs that would have been removed.",
    )
    pat_group.add_argument(
        "-p",
        "--strip",
        type=int,
        default=None,
        metavar="N",
        help=(
            "Strip N leading path components before matching "
            "(default: auto-strip git a/b and mnemonic prefixes)."
        ),
    )
    pat_group.add_argument(
        "--ignore-case",
        action="store_true",
        help="Match patterns case-insensitively.",
    )
    pat_group.add_argument(
        "--list-presets",
        action="store_true",
        help="Print built-in presets and their patterns, then exit.",
    )

    out_group = parser.add_argument_group("Output and mbox options")
    out_group.add_argument(
        "-o",
        "--output",
        metavar="FILE",
        help="Write filtered output to FILE instead of stdout.",
    )
    out_group.add_argument(
        "-D",
        "--drop-empty",
        action="store_true",
        help=(
            "Drop messages where every file diff was filtered out "
            "(cover letters and messages without diffs are kept)."
        ),
    )
    out_group.add_argument(
        "--drop-no-diff",
        action="store_true",
        help="Also drop messages that originally contained no diffs (e.g. cover letters).",
    )
    out_group.add_argument(
        "--no-filter-stat",
        action="store_true",
        help=(
            "Do not modify each patch's git diffstat "
            "(by default omitted files are removed and totals recomputed)."
        ),
    )
    out_group.add_argument(
        "--no-notes",
        action="store_true",
        help="Do not insert '[Filtered out ...]' summary lines into patch preambles.",
    )
    out_group.add_argument(
        "-s",
        "--stats",
        action="store_true",
        help="Print filtering summary statistics to stderr.",
    )
    return parser


def _print_presets() -> None:
    aliases_by_target: dict[str, list[str]] = {}
    for alias, target in PRESET_ALIASES.items():
        aliases_by_target.setdefault(target, []).append(alias)
    for name, (desc, pats) in PRESETS.items():
        alias_list = aliases_by_target.get(name, [])
        alias_str = f" (aliases: {', '.join(alias_list)})" if alias_list else ""
        print(f"{name}{alias_str}: {desc}")
        for pat in pats:
            print(f"    {pat}")


def _read_input_lines(inputs: Sequence[str]) -> list[str]:
    all_lines: list[str] = []
    if not inputs:
        inputs = ["-"]
    for src in inputs:
        if src == "-":
            raw = sys.stdin.buffer.read().decode("utf-8", "surrogateescape")
        else:
            with open(src, "rb") as f:
                raw = f.read().decode("utf-8", "surrogateescape")
        src_lines = _split_lines_lf(raw)
        if not src_lines:
            continue
        if all_lines and not all_lines[-1].endswith("\n"):
            nl = "\r\n" if src_lines[0].endswith("\r\n") else "\n"
            all_lines[-1] = all_lines[-1] + nl
        all_lines.extend(src_lines)
    return all_lines


def _write_output_lines(lines: Sequence[str], output_path: Optional[str]) -> None:
    payload = "".join(lines).encode("utf-8", "surrogateescape")
    if output_path is None or output_path == "-":
        sys.stdout.buffer.write(payload)
        sys.stdout.buffer.flush()
        return

    # Write directly to non-regular files such as `/dev/null` or FIFOs.
    existing_st: Optional[os.stat_result] = None
    try:
        existing_st = os.stat(output_path)
    except FileNotFoundError:
        existing_st = None

    if existing_st is not None and not stat.S_ISREG(existing_st.st_mode):
        with open(output_path, "wb") as f:
            f.write(payload)
        return

    # Preserve symlinks by atomically replacing the symlink target instead of
    # overwriting the symlink itself.
    dest_path = os.path.realpath(output_path) if os.path.islink(output_path) else output_path
    dest_dir = os.path.dirname(os.path.abspath(dest_path)) or "."
    fd, tmp_path = tempfile.mkstemp(prefix=".mbox_filterdiff.", dir=dest_dir)
    try:
        with os.fdopen(fd, "wb") as f:
            f.write(payload)
        if existing_st is not None:
            mode = stat.S_IMODE(existing_st.st_mode)
        else:
            cur_umask = os.umask(0o077)
            os.umask(cur_umask)
            mode = 0o666 & ~cur_umask
        os.chmod(tmp_path, mode)
        os.replace(tmp_path, dest_path)
    except BaseException:
        try:
            os.unlink(tmp_path)
        except OSError:
            pass
        raise


_PATTERN_FLAG_MAP = {
    "-x": "--exclude",
    "--exclude": "--exclude",
    "-i": "--include",
    "--include": "--include",
    "-k": "--keep",
    "--keep": "--keep",
}


def _normalize_pattern_argv(
    argv: Sequence[str], parser: Optional[argparse.ArgumentParser] = None
) -> list[str]:
    """Allow `-x/-i/-k` pattern values starting with '-' (e.g. `-x '-test\\.c$'`).

    Known CLI flags (e.g. `-D`, `-v`, `--invert`, `-Dv`, `--`) are NOT rewritten
    so forgetting a pattern argument still produces an argparse usage error.
    """
    if parser is None:
        parser = build_arg_parser()

    actions = parser._option_string_actions
    long_opts = {opt for opt in actions if opt.startswith("--")}
    short_chars = {opt[1] for opt in actions if len(opt) == 2 and opt.startswith("-")}
    bool_short_chars = {
        opt[1]
        for opt, act in actions.items()
        if len(opt) == 2 and opt.startswith("-") and act.nargs == 0
    }
    non_pattern_value_opts = {
        opt
        for opt, act in actions.items()
        if act.nargs != 0 and opt not in _PATTERN_FLAG_MAP
    }

    def is_known_option(tok: str) -> bool:
        if tok == "--":
            return True
        if tok.startswith("--"):
            opt_name = tok.split("=", 1)[0]
            if opt_name in long_opts:
                return True
            if len(opt_name) >= 3 and any(o.startswith(opt_name) for o in long_opts):
                return True
            return False
        if len(tok) == 2 and tok[1] in short_chars:
            return True
        if len(tok) > 2 and all(ch in bool_short_chars for ch in tok[1:]):
            return True
        return False

    out: list[str] = []
    i = 0
    n = len(argv)
    while i < n:
        tok = argv[i]
        if tok == "--":
            out.extend(argv[i:])
            break
        if tok in non_pattern_value_opts and i + 1 < n and not argv[i + 1].startswith("-"):
            out.append(tok)
            out.append(argv[i + 1])
            i += 2
            continue
        long_opt = _PATTERN_FLAG_MAP.get(tok)
        if (
            long_opt is not None
            and i + 1 < n
            and argv[i + 1].startswith("-")
            and not is_known_option(argv[i + 1])
        ):
            out.append(f"{long_opt}={argv[i + 1]}")
            i += 2
            continue
        out.append(tok)
        i += 1
    return out


def main(argv: Optional[Sequence[str]] = None) -> int:
    parser = build_arg_parser()
    raw_argv = list(sys.argv[1:] if argv is None else argv)
    args = parser.parse_args(_normalize_pattern_argv(raw_argv, parser))

    if args.list_presets:
        _print_presets()
        return 0

    if args.strip is not None and args.strip < 0:
        parser.error("--strip must be >= 0")

    excludes: list[str] = []
    # Presets are always glob-based even if -E is passed for custom patterns.
    preset_globs: list[str] = []
    for preset_name in args.preset:
        try:
            preset_globs.extend(_resolve_preset(preset_name))
        except ValueError as e:
            parser.error(str(e))

    for pat_file in args.exclude_from:
        try:
            excludes.extend(_load_patterns_file(pat_file))
        except OSError as e:
            parser.error(f"Cannot read --exclude-from file {pat_file!r}: {e}")

    excludes.extend(args.exclude)
    includes: list[str] = list(args.include)
    keeps: list[str] = list(args.keep)

    if not (args.preset or args.exclude or args.exclude_from or args.include):
        preset_globs.extend(_resolve_preset("all"))

    try:
        matcher = PathMatcher(
            excludes=excludes,
            includes=includes,
            keeps=keeps,
            use_regex=args.regex,
            ignore_case=args.ignore_case,
            invert=args.invert,
        )
        # Always compile preset patterns as globs so `-P ... -E -x ...` works cleanly.
        if preset_globs:
            preset_res = PathMatcher._compile_list(
                preset_globs, use_regex=False, ignore_case=args.ignore_case
            )
            matcher.exclude_res = preset_res + matcher.exclude_res
    except (re.error, ValueError) as e:
        parser.error(f"Invalid pattern: {e}")

    try:
        input_lines = _read_input_lines(args.inputs)
    except OSError as e:
        print(f"Error reading input: {e}", file=sys.stderr)
        return 1

    out_lines, stats = filter_stream(
        input_lines,
        matcher,
        strip_level=args.strip,
        drop_empty=args.drop_empty,
        drop_no_diff=args.drop_no_diff,
        filter_stat=not args.no_filter_stat,
        add_notes=not args.no_notes,
    )

    try:
        _write_output_lines(out_lines, args.output)
    except BrokenPipeError:
        try:
            devnull = os.open(os.devnull, os.O_WRONLY)
            os.dup2(devnull, sys.stdout.fileno())
            os.close(devnull)
        except OSError:
            pass
        return 1
    except OSError as e:
        print(f"Error writing output: {e}", file=sys.stderr)
        return 1

    if args.stats:
        dropped_total = stats.messages_dropped_empty + stats.messages_dropped_no_diff
        print(
            f"Messages: {stats.messages_in} read, {stats.messages_out} written"
            f" ({dropped_total} dropped, {stats.messages_all_filtered} had all diffs removed)\n"
            f"File diffs: {stats.diffs_kept} kept, {stats.diffs_removed} removed",
            file=sys.stderr,
        )

    return 0


if __name__ == "__main__":
    sys.exit(main())

--emqy5ky27ehbnahb--
