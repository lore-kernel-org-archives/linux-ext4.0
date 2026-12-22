Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972132;
	b=mzTNjL25T7lVqIEhSl9uI6rh2DPAhqz6TX01YPau5tvZ8j4HIU+03r8a7/f6vF9VuQM/
	 ibMsyzHKZdayFKPr7/0KI4jpa1+ZXLfkRNSN7E1Lb9LUevCcKs9PlRR74HUUBWyrOMWEN
	 WEhiJoriUZ3zLDtbSmvP/xQsMfwg93IPij6LRacezpqXeXgSVkOoIOYHFqQovBoYK5KGB
	 VilOnUT7FvH9B7hKMR3q9czHM1KAanG9O4SI/Q00rUbdp87hEesxOr6YUMnj/4XzCPdUa
	 xpdh4/nfYGAL7jdMUetcEl/omcHbkGNFPkzFrDuqhsn9hQQdv/wUZ/CjCB0Iw75/lFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972132;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gfI7oO0jy65mMhgjQIWXBcJTzYU491O/RWXFHV2lGtg=;
	b=x3o56Pewpy5/1UpD/V7dzvJUtox9sQq4vTdQu6m3QSpa4jkawv6FnY6M0jO5AQthk1EQ
	 LEc04Ms+Qwn7sZXwaAobU0OZ1RQsytiwebkYSCLyu83MEYbFbM4RecVvwzPZve8fy2l3j
	 bTVFBtX8F4eGy6K3LKV0sCTky1fqRfqsm2hhgm02ZqTKatHA3YSsuaat2fubrUIe4UBFf
	 H/MsqxTvX375DyEgqNmKIJ7tGjpf8n6fnsQVSnzVHvzns1Un49MxmQAazwRxkuwQBRlBL
	 4fUT3U2SD0C9H0zWaNarswtOPm9wKlZhNKsiS2nAW+EdXzCTNeHYLaysQDEQKx107uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KE1pFJ89;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBE3606A684;
	Tue, 22 Dec 2026 20:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KE1pFJ89
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4774D1F000D9;
	Tue, 22 Dec 2026 20:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797972132;
	bh=gfI7oO0jy65mMhgjQIWXBcJTzYU491O/RWXFHV2lGtg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KE1pFJ89XsoqbIQOPQ+J9FqvYt7wPZBpd6VTyyeFhr70HN1r/24QOmpwZt7V/ALvs
	 E4rFWHBQ23f8bMoDRUS3jrN04HK9KRbx1z2Cy6zbFcRd5/e6PuReo0zhV17DOgfhKC
	 IPW0U+y8e/z9sH87ZAabzVut5sZFhma0dyznM06mVniIAQe+jlwkqZijeFWPyWjMAC
	 1xlH3xwzNwxdTR3NujTzo+00LBZT0+G7vgddcKqsDVnGAfPUE90jQHukLbQo27Ez0U
	 VkaN9eUk0jHMdDesDC9NugBqwuX7865MlugtqmVmMTtdRu3U1/RM3zcBgsD+6KHVEp
	 b7PTysF1+bTbA==
Date: Tue, 22 Dec 2026 20:42:10 +0000
From: Eric Biggers <ebiggers@kernel.org>
To: shaos <shawnq1@163.com>
Cc: linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	fsverity@lists.linux.dev, linux-ext4@vger.kernel.org,
	Theodore Ts'o <tytso@mit.edu>, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] fs: verify holes in block_read_full_folio
Message-ID: <20261222204210.GA1103432@google.com>
References: <20261222111501.216609-1-shawnq1@163.com>
 <20261222111501.216609-2-shawnq1@163.com>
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
In-Reply-To: <20261222111501.216609-2-shawnq1@163.com>

On Tue, Dec 22, 2026 at 11:15:01AM +0000, shaos wrote:
> +	if (verify_holes) {
> +		struct buffer_head *last_hole = NULL;
> +		unsigned int nr_buffers = folio_size(folio) / blocksize;
> +		unsigned int i;
> +
> +		/*
> +		 * Hole buffers are marked async above so that mapped buffer I/O
> +		 * cannot complete and unlock the folio before hole verification.
> +		 */
> +		for (i = 0, bh = head; i < nr_buffers;) {
> +			struct buffer_head *first;
> +			unsigned int nr_holes = 0, j;
> +			size_t len = 0;
> +			bool valid;
> +
> +			if (!buffer_async_read(bh) || buffer_mapped(bh)) {
> +				bh = bh->b_this_page;
> +				i++;
> +				continue;
> +			}
> +
> +			first = bh;
> +			do {
> +				len += bh->b_size;
> +				nr_holes++;
> +				i++;
> +				bh = bh->b_this_page;
> +			} while (i < nr_buffers && buffer_async_read(bh) &&
> +				 !buffer_mapped(bh));
> +
> +			valid = fsverity_verify_blocks(vi, folio, len,
> +						       bh_offset(first));
> +			for (j = 0; j < nr_holes; j++) {
> +				last_hole = first;
> +				if (valid)
> +					set_buffer_uptodate(first);
> +				first = first->b_this_page;
> +			}
> +		}
> +
> +		/* Complete holes only after every run has been verified. */
> +		for (i = 0, bh = head; i < nr_buffers; i++, bh = bh->b_this_page) {
> +			if (bh != last_hole && buffer_async_read(bh) &&
> +			    !buffer_mapped(bh))
> +				end_buffer_async_read(bh, buffer_uptodate(bh));
> +		}
> +		end_buffer_async_read(last_hole, buffer_uptodate(last_hole));
> +	} else if (!prev) {
>  		folio_end_read(folio, !page_error);
> +	}

v1 was a lot simpler.  Why did it change?

- Eric
