Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807630;
	b=GJOTtpqho3xeXDFHWEwlCGgnpEQMN+FsElnaSk7VkMED7pZWoqkmoyeVMb3wm/YjSqDy
	 miY3s2ErvOhNE4woMx2+SyWbk9OEYU4jm1Iu/toubuPW697XOrunVuogTAxb4Kzzxao3c
	 ja1/3NhR/9BKc1JhVSLbZRHNlpv2DM1n9hvYe06/DrhsN/LlGgu1BP2n8CZGXIBHSDQ/x
	 c8emXQrV7OPkF77G+fgLnMuDs1obtmhkYJ2SqQgBEHorOO2oF1ASOVOSoaMtniHJROHRk
	 KM7tA6EvHjviNENWL4HYZwGXsRKgEyagY72W5vGphkoshqnXp8ardD8u0e+FXq+9VHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0/FmEY8OkKXxY+IFjcn82WdcjkP7rQmD+8227X0rI1A=;
	b=OE1bpig6OU7fkIQpxvzmZAqkrzKkBys7Q56CoRhCwTWRnwPqn4myezDZ4nK+7St5smsI
	 AdDBzkDigEsAU0Xsgn/tjcKOJIHy32dAzW3Zw+PgAf20mFeAOxeXgqPhIvXAtvus/lhl4
	 +yntY0SfeVU9BgmiPlNFHAs1ILsUKsIX3weikQuTnqAW99/P1Gq4Ild8qVEIemt4H6M5x
	 48KVe07yDI2s3cxHTrqzRNMF/KTNe+hdeFbj1DPAt34iAQVuJdb+BVP9hH5n0LfHZQUQ0
	 WbpFHlakBM9NDglSG2F4sBBwNCyTwhbjg8P0itqsW9A9IdCdRhFvg3aHGyXH8kUoCIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bM01MSgP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7C3606A31D
	for <exfat@lists.linux.dev>; Wed,  9 Dec 2026 09:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bM01MSgP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB06A1F0092B;
	Wed,  9 Dec 2026 09:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807629;
	bh=0/FmEY8OkKXxY+IFjcn82WdcjkP7rQmD+8227X0rI1A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bM01MSgP/4XPyaORwK1/B+Q0hGzc6vNpd2dm2siiHdhVzJQWWNjJakyxp1/PXBgzY
	 2no4z0Tnchs8dDs2HZKs5CoTYLd0gDLv1erUFhrY21h6QzUY+SosXpPwq2hVj3KdNF
	 8z1B9J1BNY/oICnyug8n9bvA0Bh6SEjDGrpWC/6crQAgyu+uSZOZ7X1mTmpK8cQEsx
	 6pEb8DQ4YcGZ8s0yFFJsL5wuAq0rBQDpk5qNJunQknEOBYwnc6pQU27zZmD6fI6J+Z
	 O75OuA5fXqy60+ltGEGPje+c0lVMa3LThoi10mmNd76Jy/KWmUMlosfDWHnt8B1IYU
	 A9bHRujM7yZxg==
Message-ID: <sashiko-outbox-258359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] mm/truncate: handle large folios in
 pagecache_isize_extended()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Namjae
 Jeon" <linkinjeon@kernel.org>, "Sungjong Seo" <sj1557.seo@samsung.com>, "Yuezhang
 Mo" <yuezhang.mo@sony.com>, "David Howells" <dhowells@redhat.com>, "Paulo
 Alcantara" <pc@manguebit.org>, =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNs?=
 =?utf-8?b?ZSk=?= <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Darrick J. Wong" <djwong@kernel.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Dev
 Jain" <dev.jain@arm.com>
Cc: exfat@lists.linux.dev, linux-mm@kvack.org, "Chris Mason" <mason@kernel.org>
In-Reply-To: <20261208-isize_extended-v1-1-53c546980e16@kernel.org>
References: <20261208-isize_extended-v1-1-53c546980e16@kernel.org>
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
Date: Wed, 09 Dec 2026 09:13:48 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] afs: AB-BA deadlock between io_lock and folio_lock in
  afs_setattr_success()
- [High] mm: pagecache_isize_extended() races with mmap writes to zero
  large folios
- [Medium] mm/truncate: signed loff_t overflow in
  pagecache_isize_extended()
- [Medium] mm: pagecache_isize_extended() locks non-straddling folios
  before size check
- [Low] mm: stale pagecache_isize_extended() docs in netfs_library.rst
  and ntfs
- [Low] mm/truncate: open-coded mapping_max_folio_size() in
  pagecache_isize_extended()
--

commit cae16549a5b3547f994e720e8759c0ae8bd966c4
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/truncate: handle large folios in pagecache_isize_extended()

This commit updates pagecache_isize_extended() to write-protect and zero
the post-EOF range of a large folio straddling the old i_size even when
the filesystem block size is at least PAGE_SIZE, and updates related
comments in exfat and netfs.

[ ... ]

> diff --git a/fs/netfs/misc.c b/fs/netfs/misc.c
> index 5465db834b949..6700d697ff44f 100644
> --- a/fs/netfs/misc.c
> +++ b/fs/netfs/misc.c
> @@ -610,11 +610,11 @@ void netfs_wait_for_put_ra_refs(struct netfs_io_req=
uest *rreq)
>   * and never dirties the folio, so it can't fool this check into skipping
>   * the zeroing the way it could fool the @exclusive false clamp.
>   *
> - * pagecache_isize_extended() can't be reused here: it is keyed on a
> - * sub-page block size (a no-op when the block size is >=3D PAGE_SIZE, a=
s on
> - * network filesystems), runs after i_size is updated, can't honour
> - * @nowait, and doesn't wait for writeback.  Keep the two in sync if eit=
her
> - * is changed.
> + * pagecache_isize_extended() can't be reused here: it is keyed on the
> + * block size (a no-op when no folio can extend beyond the block contain=
ing
> + * the last byte of the old i_size), runs after i_size is updated, can't
> + * honour @nowait, and doesn't wait for writeback.  Keep the two in sync=
 if
> + * either is changed.

[Severity: Low]
Should Documentation/filesystems/netfs_library.rst ("Clearing Stale Post-EOF
Pagecache") and the comment in fs/ntfs/file.c:ntfs_pagecache_extend() be
updated as well?  Both still describe pagecache_isize_extended() as a no-op
when the block size is >=3D PAGE_SIZE.

[ ... ]

> diff --git a/mm/truncate.c b/mm/truncate.c
> index bd571a7f46a19..513e3059bf893 100644
> --- a/mm/truncate.c
> +++ b/mm/truncate.c

[ ... ]

> @@ -896,22 +896,39 @@ EXPORT_SYMBOL(truncate_setsize);
>  void pagecache_isize_extended(struct inode *inode, loff_t from, loff_t t=
o)
>  {
>  	int bsize =3D i_blocksize(inode);
> -	loff_t rounded_from;
> +	loff_t rounded_from, max_folio_size;
>  	struct folio *folio;
> =20
>  	WARN_ON(to > inode->i_size);
> =20
> -	if (from >=3D to || bsize >=3D PAGE_SIZE)
> +	if (!from || from >=3D to)
>  		return;
> -	/* Page straddling @from will not have any hole block created? */
> +
> +	/* Nothing to do if we are staying within the same block. */
>  	rounded_from =3D round_up(from, bsize);
> -	if (to <=3D rounded_from || !(rounded_from & (PAGE_SIZE - 1)))
> +	if (to <=3D rounded_from)
> +		return;
> +
> +	/*
> +	 * Nothing to do if no folio can extend beyond the first block boundary
> +	 * after the old i_size.
> +	 */
> +	max_folio_size =3D PAGE_SIZE << mapping_max_folio_order(inode->i_mappin=
g);

[Severity: Low]
Could this use mapping_max_folio_size(inode->i_mapping) from
include/linux/pagemap.h instead of open-coding the shift?

> +	if (round_up(from, max_folio_size) <=3D rounded_from)
>  		return;

[Severity: Medium]
Can round_up(from, max_folio_size) overflow signed loff_t when extending a
file near MAX_LFS_FILESIZE?

On 64-bit filesystems that set sb->s_maxbytes =3D MAX_LFS_FILESIZE (such as
XFS), any old i_size in the final max_folio_size window below LLONG_MAX mak=
es
round_up(from, max_folio_size) wrap to LLONG_MIN.  The <=3D rounded_from ch=
eck
then succeeds and returns early, skipping folio_mkclean() and
folio_zero_segment().

The same signed overflow occurs in round_up(from, bsize) in the final block
and in folio_next_pos(folio) below when a folio ends at 0x8000000000000000U=
LL.
Using u64 for the rounded values and boundary comparisons avoids the overfl=
ow.

> -	folio =3D filemap_lock_folio(inode->i_mapping, from / PAGE_SIZE);
> -	/* Folio not cached? Nothing to do */
> +	/*
> +	 * Look up the folio containing the last byte of the old i_size.
> +	 * Nothing to do if there is no such folio.
> +	 */
> +	folio =3D filemap_lock_folio(inode->i_mapping, (from - 1) / PAGE_SIZE);
>  	if (IS_ERR(folio))
>  		return;

[Severity: High]
Does removing the bsize >=3D PAGE_SIZE early exit introduce an ABBA deadloc=
k in
AFS between AFS_VNODE_IO_LOCK and folio_lock()?

AFS uses PAGE_SIZE blocks and enables large folios, so
pagecache_isize_extended() now locks the folio instead of returning early.
afs_wait_for_operation() invokes afs_setattr_success() before
afs_end_vnode_operation() drops AFS_VNODE_IO_LOCK, whereas reads acquire the
locks in the opposite order:

CPU0                              CPU1
----                              ----
lock(AFS_VNODE_IO_LOCK)
                                  folio_lock(folio)
folio_lock(folio)
                                  lock(AFS_VNODE_IO_LOCK)

 *** DEADLOCK ***

CPU0: afs_setattr() -> afs_wait_for_operation() -> afs_setattr_success()
      -> pagecache_isize_extended() -> filemap_lock_folio()
CPU1: filemap_fault() -> netfs_read_folio() -> afs_issue_read()
      -> afs_begin_vnode_operation()

Moving pagecache_isize_extended() from afs_setattr_success() to
afs_setattr_edit_file() (after AFS_VNODE_IO_LOCK is released, alongside
truncate_pagecache()) would preserve the lock order.

> +
> +	/* Nothing to do if the folio does not extend beyond that boundary. */
> +	if (folio_next_pos(folio) <=3D rounded_from)
> +		goto unlock;

[Severity: Medium]
Will calling filemap_lock_folio() before checking folio_next_pos() cause a
latency regression on large-folio filesystems?

Because mapping_max_folio_order() is MAX_PAGECACHE_ORDER (2 MiB on 4 KiB
pages), nearly every sparse write past EOF or extending truncate now blocks
on folio_lock() for the folio at (from - 1) / PAGE_SIZE even when it is
order-0 or ends at rounded_from.

In callers such as btrfs_setsize(), this runs while holding an open
transaction handle and root->snapshot_lock, stalling commits and snapshots =
if
the folio is under writeback or reclaim.

Looking up rounded_from / PAGE_SIZE (or pre-checking folio_next_pos() via
filemap_get_folio() before locking) would avoid blocking on non-straddling
folios.

[ ... ]

>  		end =3D min_t(loff_t, to - folio_pos(folio), folio_size(folio));
>  		folio_zero_segment(folio, offset, end);
>  	}
> -
> +unlock:

[Severity: High]
Can folio_zero_segment() here silently zero concurrent MAP_SHARED writes on
large-folio filesystems?

Callers such as iomap_write_iter() (XFS, ext4) and btrfs_buffered_write()
publish the new i_size without the mmap/invalidate lock before calling
pagecache_isize_extended().  With the bsize >=3D PAGE_SIZE guard removed, a
concurrent mmap write into a large folio can be overwritten with zeros:

CPU0                              CPU1
iomap_write_iter()
  i_size_write(inode, new_size)
  __iomap_put_folio(...)
                                  MAP_SHARED write fault at >=3D old_size
                                    page_mkwrite() -> marks folio dirty
                                    stores user data into folio
  pagecache_isize_extended(...)
    folio_lock(folio)
    folio_test_dirty(folio) =3D=3D true
    folio_zero_segment(...)       <-- zeroes CPU1's data

In btrfs_buffered_write(), the window spans the entire write loop because
i_size is updated in the first copy_one_range() while
pagecache_isize_extended() runs only after the loop finishes.

Pages at or beyond round_up(from, PAGE_SIZE) could not have been mapped bef=
ore
i_size_write(), so zeroing past that boundary after i_size is published can
only clobber post-extension writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-isize_exte=
nded-v1-1-53c546980e16@kernel.org?part=3D1
