Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662485;
	b=15C5u+fCOLMxHsXPs3O5bJSAqAJ+lSmTVk/Atn3PQhgILZ4qYHF9st6gGAoeVV9Wc7jS
	 XieY47L3yoIUgS9MufODx5wt9kkVMGsOoxMVX+rq7oMhT5XTZ6CUqxS073ZDngP4XEpjR
	 GTI970NSbY2Ay+4bUX0zRyxtrGJR6iQnkKhU8BhHk9i/YX5RGOeQscmVJc+CXCraEgXDz
	 PjNg5MeONaYEEm2Epp3Vyjn0JwkxP/6w73fU9Dk4xXy/07t3Ang7sKwUqwDTPYa15+deB
	 PupMZRamphAsFlhElOROfrdYmREzpyRBn1/UWd/yC+KeNB84AGWZAd5Svd+7+RGHqEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=npkcT5zFfkIAM9yPiiJZXyeZHrUVKSJwNhFWLMEQcTU=;
	b=WAuydDe8ARkCftmaYb88QMXyIoLStgXfh/+XrOnRFDKaig2aD4oDTxHaMX4yk7Pje4D8
	 VzJ5PFQpQjbr/CLtbWrpUkR21QO/q/BzzYsnQFtXhTJry6frisPPgV8DhSyh4c/81QL+R
	 Rjn75+79bXNUe1Qht67v34lCth87ILs48VlLTojPGti/vQr362kOIN/xTaT6/qNw057fn
	 7nd+P+0w4lDGyWOkEu+TT1ibg4geEl0Twh9LmIaUKGMdGYqN+nWD+kYC+XYj1NiAdLoM8
	 /aS3+DAbC7GpQUDqhZRLa0PFvgSe24JH5YE+mRXvEPT+u7rX/cIed5tfHQ3rmtM6p5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MavTkG2E;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5AD606A332
	for <linux-ext4@vger.kernel.org>; Sat, 19 Dec 2026 06:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB5AD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MavTkG2E
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd84544573so19925815e9.0
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 22:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797662483; x=1798267283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=npkcT5zFfkIAM9yPiiJZXyeZHrUVKSJwNhFWLMEQcTU=;
        b=MavTkG2EWMlCdz92+ZJzxvU/utX8vAgHZ74uvProjlNwaDadIEtRrGC0e2g5JKLTli
         Z5qguaZzQpntXVqpT+T6kJ136/n8Bzne8VpWeT0CzNsmKYB4JUzh5WCu9CbLw651YuHG
         wO23vM5KHU6Nx9zzN9mMuYEqX/y2q6IyG5HLxuGA/twbMk9aAtduNiTtjBfP9c58Q0so
         gpHwq+9k2nP56ypGw8LnrKQ/9rSVJk7W1SymYY5qEjueLcSh54ScczYh6tKQ8VUtAcBy
         PQ5gcCgNX0XJL/hqUnc8k+tOZfH2JKdHZP1Zaa+btPtqlUQXKA5lKOy9WKNDhmnC3WOI
         tkWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662483; x=1798267283;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=npkcT5zFfkIAM9yPiiJZXyeZHrUVKSJwNhFWLMEQcTU=;
        b=ZhyJ3PSYRPhwDp6TCdT9iReVV01aI/20bkAC/qd9mlH9qUqiQGA3Jfqh3CMJGXwNeU
         8QTSPdfUa2EZExOBA3tt2Jzmzocfabhn/tWw4379rNzgvYd3m/Ri2PvC5jdkuL1Ma8OX
         OPYfiMQ+9IVKPnwWrinrN4UNsiT8/Xg1tp8f2IvXfymrpFbq0tJqugDxZstVa/RdCRyl
         6A9RYVSpuCo7suEEFSY4spkAOYQJgf0lz+8SpjSWGh0fVycAJcL/LvwFAVlLp2EMo0+D
         fu6TF/IMAYTiWrMWCAGu4OZfzJRGjiU7jrRxvjw8lVVneZEjmz99qnqdKXU4+raRNwD9
         nujg==
X-Forwarded-Encrypted: i=1; AL+hErHtpHSXcYc74gNqVHUQUF7h9KO8P8RlEjZdp3Di/jNJRJqMBql4uYDS4eskJB98qdptwkekRbAvkqB+@vger.kernel.org
X-Gm-Message-State: AB4q+uGeD6pQmM7qQbmOMG0WcSQuTRpUlduA+yanuUqzt0O2KyxlrqUD
	BEDeuPHReGUQrBcGvDWp1LwNcVMg98cE2FVAMGRjSOkcZc3TdR7W5t/wDUCRmW1nFN2QQLFh5rk
	DyNAe6tTdqg==
X-Gm-Gg: AZFdTZcI/AhFuAuOkIj3sun/4TjCTrSkkoWR2V7RYsCBqY7jLP1n8w+HHA+U7lbMv7Y
	Qm5Rx0UG72880jq1VKaBwo8Pn/MWH+HwWmKrnLmAX6yTlwfPQvrlaJKlrjNRWXvw50IBvnoeYc4
	oonewL715SdDtZecOPJucDotQTdOCcJNq5ySxkMXfWtFSY65cPfU4SRr+B0w4w0LymxjxBMUTJZ
	QqOOl/j3Kzxe28vXy/KjXDHj6FsBdpWS/2dC9airZIs95+CBA7ARL8shjssv0iWAj9vkO+Nh64+
	nz3e8E9bX5bMHR+/6+vONl/3EnEEZ8+5jFdANNF/sLcHoDs4DwQT5raAcxEmtQZYd5U8lIroY8y
	oc9nddvOasJVWUrr706uZ/ZkXXLI6N/OWoZ0U7UkevKIxphs9HyHXajL4LikTab0noUHRzH2D9n
	75MXgDTwZHQSLgBZVsl+hCa5MFOOHEdZzH5uUpcHKfkvtAQeb0L8r7I8xyLwEiGxwfDAPxGNcPa
	WMI4mOcu2gfFTkY+k2Yu6VMA02WHo2UukPuuSSOr+sl1+hw2X4oeR7h5Et6l3rIPX4VMikWslgV
	/xuVvl3/FinJJKwaJVuLOXY7Doe1QgyPwjo1AkLGDvYbWxl33tAKaeQ0CCnQ8hl6PpGjsX307B/
	402vkrgB4z7H6AenGZelBW26/e3QBrL9gedBKtZ+Ed1EhmGbMzmC3rPil8KkYO9EulqWrRgWr65
	MhOrRtln4=
X-Received: by 2002:a05:600c:4689:b0:4bd:97e8:ff39 with SMTP id 5b1f17b1804b1-4bdb256f886mr11333695e9.27.1797662483174;
        Fri, 18 Dec 2026 22:41:23 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060c855sm1431722a91.4.2026.12.18.22.41.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 22:41:22 -0800 (PST)
Message-ID: <b08c8359-0a79-4dae-ace4-34b1de4a9556@clyso.com>
Date: Sat, 19 Dec 2026 07:41:18 +0100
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
Subject: Re: [PATCH 2/2] fscrypt: don't report errors as policy violation in
 permitted context check
To: Chao Yu <chao@kernel.org>, linux-fscrypt@vger.kernel.org,
 Eric Biggers <ebiggers@kernel.org>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-ext4@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-mtd@lists.infradead.org,
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261218120533.2866891-3-chao@kernel.org>
 <20261218120533.2866891-4-chao@kernel.org>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218120533.2866891-4-chao@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 12:05:35PM +0000, Chao Yu wrote:
 > Let's introduce fscrypt_check_permitted_context() which returns 0 if
 > permitted, -EPERM if forbidden, or another -errno code on error, and
 > convert all callers to it, so that they only warn on and report a real
 > policy violation, and propagate the real error otherwise.

I tested this on ceph-client testing (52117d176e39, 7.4.0-rc2, KASAN),
with a full kernel built with and without the series.  The test
injected -ENOMEM with failslab, limited to stacks through
fscrypt_get_encryption_info():

   ceph open, uncached child:  before 1/2: EIO + WARNING
                               1/2 only:   EPERM
                               1/2 + 2/2:  ENOMEM
   ceph rename into subdir:    EXDEV -> ENOMEM
   ext4/f2fs lookup of subdir: EPERM + "Inconsistent encryption
                               contexts" -> ENOMEM, no warning
   ext4/f2fs rename and link:  EXDEV -> ENOMEM

A real policy mismatch (another key, or an unencrypted child) still
gives EPERM on open and EXDEV on link/rename, on ceph.  There was no
KASAN report in any run.  fs/{crypto,ceph,ext4,f2fs,ubifs} also build
with W=1 and no new warnings, with UBIFS enabled and with
CONFIG_FS_ENCRYPTION=n.

Two other changes are not in the table in the commit message:

1) ceph: if the MDS sends an fscrypt_auth that ceph_crypt_get_context()
    cannot parse, it returns -ENOBUFS.  I set such a value from libcephfs:
    1 byte long in one test, an unknown cfa_version in the other.  On the
    first open(), link() and rename(), the error changes:

      open:         EPERM -> ENOBUFS
      link/rename:  EXDEV -> ENOBUFS

    The "Inconsistent encryption context" message is gone; only
    "fscrypt (ceph, inode ...): Error -105 getting encryption context"
    is left.  To be fair, a second open() of the same file already
    failed with ENOBUFS before this patch, through
    fscrypt_file_open() -> fscrypt_require_key().  Is ENOBUFS what we
    want to return to userspace for a broken context?

2) ext4: I removed the encryption xattr of a subdirectory offline with
    "debugfs -w -R 'ea_rm <ino> c'" and kept the encrypt flag. Lookup
    now fails with ENODATA instead of EPERM, and the "Inconsistent
    encryption contexts" warning is gone; only "Error -61 getting
    encryption context" is left.  The kernel-doc says the lookup/open
    check is there for "malicious offline violations".  Eric, should a
    missing context on an inode that has the encrypt flag still be
    treated as a violation?  Either way, the row "error getting
    context/policy, e.g. -ENOMEM" reads as if only transient errors
    change.

 > -EXPORT_SYMBOL(fscrypt_has_permitted_context);
 > +EXPORT_SYMBOL_GPL(fscrypt_check_permitted_context);

The export change is not mentioned in the commit message.

 > Cc: stable@vger.kernel.org

This does not apply to v6.12 or v6.18: fs/crypto/hooks.c and
fs/ext4/namei.c conflict there, even with 1/2 applied.  Together with
the errno changes above, maybe it is better without Cc: stable.  1/2
alone already fixes the ceph WARNING/EIO, and it applies to v6.12 and
v6.18 as is.

Nit: checkpatch --strict reports 6 "Alignment should match open
parenthesis" checks: fs/ceph/file.c:994,998, fs/crypto/hooks.c:118,125,
fs/ext4/namei.c:1801 and fs/f2fs/namei.c:546.

Not caused by this series, but I noticed it while testing:
ceph_atomic_open() is the only place where ceph does this check.
ceph_lookup() does not do it (ext4, f2fs and ubifs do it in lookup).
So for a directory with a mismatched or missing context, only the
first uncached open() fails.  The second open() of the same directory
succeeds, and so does stat() followed by open().  This happens without
the series, with 1/2 alone, and with both.  Regular files are still
refused by fscrypt_file_open().  That is a separate ceph issue.

Thanks,
- Xiubo

