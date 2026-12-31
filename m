Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679717;
	b=Ezu8fgpPAsQ/I2jc8oCzN3IzYocXeI2E2M8+sz3+QPF5J1idhC/CqweqIx6aL1KSyft0
	 /DQNFF3PmSWb1ISL1N0JHHKmPLk2qfh8jNlRHQpiWc2blwALRVpJ48NQBxwbBv7g/ECf8
	 DLdwYcV6e2YtAVS24pzJAHJSgN562FhyacgRfaWZ5YDKmnkOydU8dc6yVehjc2CgJDMaZ
	 +L39kpgMSIEml55C2CSwNg3bux8HxnvL1M+/683CeVja3rZwjpSVUSD2/9J30Wpwo/GLe
	 SYLNjzfcVdJyxHAWQ9ezMTJRPSa6AZEE6v/elZMzdo5TmJbh2TmeXMQmdVIUeiiDIUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679717;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uaT1qzuQIDwunsna50oU/JPc2tXA6ha2GxlJdCn2J0Q=;
	b=DBHmYK9kl32UEM+V4qk0zhe5xTs7gOb2RNDpwCukaj66kSloUGVsDTuRRFDrps6m82K3
	 LydQgbfkqeTVzeW9wjBYhbEaVUtvhuh01DNrLU53p8co8MU/O732RJDJ0Oyico6GzpGkM
	 TMzbNeNoNVx7nreSA/CX9UNCB8G1/KhCK2RXPltWr7NZXhkYIHYJx+92MmKvlnvZPXtn3
	 cpF7RwIVMyUMZE4M/QzwzF0VQ8fBZ4ZIPrL2qyFvR6wTRaykfMQMo4Fd/waN8mtSOFtuB
	 N4KroSsaSvYXd994L1JO8fXO/ax2OszkMDMu9F64/NV2Vds/WKxC0VHOZXz924BfOVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VToatgMN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB37606A31F
	for <exfat@lists.linux.dev>; Thu, 31 Dec 2026 01:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VToatgMN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A0201F000DA;
	Thu, 31 Dec 2026 01:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798679716;
	bh=uaT1qzuQIDwunsna50oU/JPc2tXA6ha2GxlJdCn2J0Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VToatgMNLnfcb2lhOViNLOOIfhp4uEaYNKA1hvu361XeINUdBgHMZqZ+QuTvjJl3/
	 Mcg1SyP/qPC9UWfd7WzjIk4z7FuFzg7gp6sCr2aznfbqdk1/fMeuqNadH56NzcSZ0a
	 0vdmqQo7li14kIni5J6pkMBT40NDE5yugK4CzEwrQvBj11n3i2vCBkY847VwfpAlAD
	 F5HfUL+yak8e2wRvAd28gJh++OEwqEeNlI3LxKhtlbfIO4uO/aFdRf4Kdielj846qO
	 oO2Cazjn0NrpYrBn1KVY/eeIbDG7KetLLqDNy31gg6G1O0Bw87m8wnBLMLLOISkT9D
	 ohLXerUX+SxYw==
Message-ID: <sashiko-outbox-293453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] exfat: support FIEMAP for regular files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qijun Xie" <xqjun0315@gmail.com>
Cc: exfat@lists.linux.dev
In-Reply-To: <20261231010318.257832-1-xqjun0315@gmail.com>
References: <20261231010318.257832-1-xqjun0315@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 01:15:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] exfat: per-iteration locking in exfat_fiemap_begin() allows
  torn FIEMAP
--

commit 7ca1cdc9f4b87684d25b1bad3a60d525a40181d5
Author: Qijun Xie <xqjun0315@gmail.com>

exfat: support FIEMAP for regular files

This commit adds FIEMAP support for regular exFAT files via iomap_fiemap().
It introduces exfat_fiemap_begin() to round lookups to block boundaries and
report allocated blocks beyond valid_size as unwritten, taking the inode lo=
ck
shared per lookup.

Link: https://lore.kernel.org/r/YPao+CL6Cm1ZetBs@infradead.org

> diff --git a/fs/exfat/iomap.c b/fs/exfat/iomap.c
> index 2479840c6c0d6..19176140076de 100644
> --- a/fs/exfat/iomap.c
> +++ b/fs/exfat/iomap.c
> @@ -192,6 +192,35 @@ static int exfat_write_iomap_begin(struct inode *ino=
de, loff_t offset, loff_t le
>  	return ret;
>  }
> =20
> +static int exfat_fiemap_begin(struct inode *inode, loff_t offset,
> +			      loff_t length, unsigned int flags,
> +			      struct iomap *iomap, struct iomap *srcmap)
> +{
> +	unsigned int blocksize =3D i_blocksize(inode);
> +	loff_t start =3D round_down(offset, blocksize);
> +	loff_t end =3D round_up(offset + length, blocksize);
> +	int ret;
> +
> +	/*
> +	 * Unlike SEEK_HOLE, FIEMAP needs whole blocks and must report
> +	 * allocated blocks beyond the valid data length as unwritten.
> +	 */
> +	inode_lock_shared(inode);
> +	ret =3D __exfat_iomap_begin(inode, start, end - start,
> +				  flags & ~IOMAP_REPORT, iomap, false,
> +				  exfat_get_valid_size(EXFAT_I(inode)));
> +	inode_unlock_shared(inode);
> +	return ret;
> +}
> +
> +static DEFINE_IOMAP_ITER_NEXT(exfat_fiemap_next, exfat_fiemap_begin);
> +
> +int exfat_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
> +		 u64 start, u64 len)
> +{
> +	return iomap_fiemap(inode, fieinfo, start, len, exfat_fiemap_next);
> +}

[Severity: Medium]
Can acquiring and dropping inode_lock_shared(inode) on each iomap_iter()
iteration allow a single FS_IOC_FIEMAP call to return a torn extent map?

CPU0                                CPU1
exfat_fiemap() -> iomap_fiemap()
  exfat_fiemap_begin(0, ...)
    inode_lock_shared(inode)
    maps [0, 4K) -> cluster A
    inode_unlock_shared(inode)
                                    ftruncate(fd, 0) + write()
                                      inode_lock(inode)
                                      frees A, B; allocates A at [4K, 8K)
                                      inode_unlock(inode)
  exfat_fiemap_begin(4K, ...)
    inode_lock_shared(inode)
    maps [4K, 8K) -> cluster A      <-- duplicate physical cluster
    inode_unlock_shared(inode)

Userspace then receives both [0, 4K) and [4K, 8K) mapped to cluster A in one
ioctl response without FIEMAP_EXTENT_SHARED.

Re-reading exfat_get_valid_size() on each iteration also lets a concurrent
write() or exfat_page_mkwrite() (which does not hold inode->i_rwsem) advance
valid_size mid-scan, reporting an unwritten extent before a written one.

Because fiemap_prep() runs filemap_write_and_wait() before
inode_lock_shared(inode) is taken, FIEMAP_FLAG_SYNC can also race with
concurrent writes between syncing and the first extent lookup.

Neither exfat_read_folio(), exfat_writeback_range(), nor exfat_page_mkwrite=
()
takes inode->i_rwsem, so exfat_fiemap() can hold inode_lock_shared(inode)
across iomap_fiemap() like exfat_file_read_iter() does, and snapshot
valid_size once at entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231010318.2578=
32-1-xqjun0315@gmail.com?part=3D1
