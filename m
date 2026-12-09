Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820032;
	b=u3NPNAeiXp4+z/q9BTxgbwBPgbKSr38A37JnShc3TKFV9YnLMNPGETDMirStesE4cREV
	 SUaRcH5T8LMSEp1ynIA4iPEpJDigIDve3cNP6/GZkwkJscauJxko007G6WH9DyTKjKngF
	 4jy4il5zBFDrfZ+7B37A9g43fN/3CXHy86Wri70QD1euDoKDDjaJKxKqpFNtDZkxgWW3v
	 6OwUARbhWAlpH84XeRs50GJsEpyu8IuclKjpi9uj0Rn85NubXSpAjTKglcQeAOZa1rTBG
	 vXexKSkb4gl6vMwmB3YwTK/QB6AczW5CFKeFUUYcokFzZbgNQLZdAy5G3JEOZEF+yNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820032;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Level:X-Spam-Flag;
	bh=/yRRQxZGEwTQ72DSBl5zZmoZgUYizzYIVU48JJfyNXw=;
	b=Nai/rOOIy0GaQIcQsmvqHA3cE+rKUDdPXAcXl5ilDQr9btiMuIyZP8qUxyDYNJRcVKp4
	 lMMweGb9WF21nhm0egMkUyTCOLEUoCRuccn1bX/OYlbd1lNDBtK0u8FuKbucZH50VACmZ
	 RPpvOWbytQQbXat/02na1NIei3F3FaIqaaXS6smM8jXNWOYawGhu6xguVYOr5qf2lgtxy
	 J62I4KZ+pYC77Q4+w3SS4FiF0RRL82TtaggrzXBJZiZ4o9Kt0ZrUsgB9tjSfXP5A5N3L0
	 PH0td9IsIEd8w517PKToOPMV5/vEVbQnlPg5Dn3DuJmXhb5OKkKOQSkBrPvsaizzJ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rGg11uNo;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UOAFXWKo;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Gt3ZFf1p;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kr6Vw3Xl;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F85606A31D;
	Wed,  9 Dec 2026 12:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=rGg11uNo;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UOAFXWKo;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Gt3ZFf1p;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kr6Vw3Xl
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id C8C6B1FB38;
	Wed,  9 Dec 2026 12:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796820029; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/yRRQxZGEwTQ72DSBl5zZmoZgUYizzYIVU48JJfyNXw=;
	b=rGg11uNoWBGmNltHOWVOl/3owcjbRSO4XTE4jcTT2JctYfj4X1eXSisGP91yzieO5pHVxa
	RY2qXJdSvyY1rTusu3JOiMCMIxvk4wRDyVUpU842aN32G5Y8bTyTzmCIeBCPfcoTE+T2cv
	wZCFjR5puOzzjtr22n/vClnWyPEFWCo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796820029;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/yRRQxZGEwTQ72DSBl5zZmoZgUYizzYIVU48JJfyNXw=;
	b=UOAFXWKoWTJOcSYD6h50wV7ezdVIChc5yFTzW3N2oQZRbYmuxGQptdZxQzFKaxMm+qRhOq
	mxtt/DZiIxxELxBA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796820027; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/yRRQxZGEwTQ72DSBl5zZmoZgUYizzYIVU48JJfyNXw=;
	b=Gt3ZFf1pP2BFDJVSZ/qdirP1PjQsij06a13xQzYKGWdoVhd8rOnGviTBYRiiOg7re2hZgM
	u78J/5HhMIcB3HFW8kn5/MckexQH8mWEYN4mJ7mDHm1nQfRIxG05hPx/FIgrCbESg3cibW
	d2R4fdJjN3l5dGVMhC7flDo5OzR8ytI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796820027;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/yRRQxZGEwTQ72DSBl5zZmoZgUYizzYIVU48JJfyNXw=;
	b=kr6Vw3XlJqfj2it5TLrpMTxeM4GvuK6T27djdqbaAg4AYOOr3hNbMVi5tOV5gwTHXQsubF
	TGxLTgM9fFLcVTAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9A313134AB;
	Wed,  9 Dec 2026 12:40:27 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id L7jsHDtMGWsqSgAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 09 Dec 2026 12:40:27 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 28369C9FCE; Wed, 09 Dec 2026 13:40:27 +0100 (CET)
Date: Wed, 9 Dec 2026 13:40:27 +0100
From: Jan Kara <jack@suse.cz>
To: sashiko-reviews@lists.linux.dev
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Namjae Jeon <linkinjeon@kernel.org>, Sungjong Seo <sj1557.seo@samsung.com>, 
	Yuezhang Mo <yuezhang.mo@sony.com>, David Howells <dhowells@redhat.com>, 
	Paulo Alcantara <pc@manguebit.org>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Jan Kara <jack@suse.cz>, Andrew Morton <akpm@linux-foundation.org>, 
	"Darrick J. Wong" <djwong@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>, exfat@lists.linux.dev, 
	linux-mm@kvack.org, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH RFC] mm/truncate: handle large folios in
 pagecache_isize_extended()
Message-ID: <cnofr2t73j2gcqvxy6xdr6kxntveor6gskrp6o3wfglmapvwd3@b4srihynhybn>
References: <20261208-isize_extended-v1-1-53c546980e16@kernel.org>
 <sashiko-outbox-258359@kernel.org>
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-258359@kernel.org>
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	URIBL_BLOCKED(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,sashiko.dev:url];
	RCVD_COUNT_THREE(0.00)[3];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[20];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,sashiko.dev:url,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.80
X-Spam-Level: 
X-Spam-Flag: NO

On Wed 09-12-26 09:13:48, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] afs: AB-BA deadlock between io_lock and folio_lock in
>   afs_setattr_success()

Might need addressing in AFS, didn't look much into it.

> - [High] mm: pagecache_isize_extended() races with mmap writes to zero
>   large folios

This is preexisting and known issue. Basically the argument is that the
syscall extending i_size didn't finish yet and so userspace should not be
relying on file being fully extended (although it is true that some effects
of the syscall such as i_size change can be already observed through e.g.
statx(2)). It is a bit ugly but so far we got away with it...

> - [Medium] mm/truncate: signed loff_t overflow in
>   pagecache_isize_extended()

Yeah, I hate how these overflows complicate the code.

> - [Medium] mm: pagecache_isize_extended() locks non-straddling folios
>   before size check

Nice to fix - this is basically one of the comments I had as well.

> - [Low] mm: stale pagecache_isize_extended() docs in netfs_library.rst
>   and ntfs
> - [Low] mm/truncate: open-coded mapping_max_folio_size() in
>   pagecache_isize_extended()

Yes.

								Honza
> --
> 
> commit cae16549a5b3547f994e720e8759c0ae8bd966c4
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
> mm/truncate: handle large folios in pagecache_isize_extended()
> 
> This commit updates pagecache_isize_extended() to write-protect and zero
> the post-EOF range of a large folio straddling the old i_size even when
> the filesystem block size is at least PAGE_SIZE, and updates related
> comments in exfat and netfs.
> 
> [ ... ]
> 
> > diff --git a/fs/netfs/misc.c b/fs/netfs/misc.c
> > index 5465db834b949..6700d697ff44f 100644
> > --- a/fs/netfs/misc.c
> > +++ b/fs/netfs/misc.c
> > @@ -610,11 +610,11 @@ void netfs_wait_for_put_ra_refs(struct netfs_io_request *rreq)
> >   * and never dirties the folio, so it can't fool this check into skipping
> >   * the zeroing the way it could fool the @exclusive false clamp.
> >   *
> > - * pagecache_isize_extended() can't be reused here: it is keyed on a
> > - * sub-page block size (a no-op when the block size is >= PAGE_SIZE, as on
> > - * network filesystems), runs after i_size is updated, can't honour
> > - * @nowait, and doesn't wait for writeback.  Keep the two in sync if either
> > - * is changed.
> > + * pagecache_isize_extended() can't be reused here: it is keyed on the
> > + * block size (a no-op when no folio can extend beyond the block containing
> > + * the last byte of the old i_size), runs after i_size is updated, can't
> > + * honour @nowait, and doesn't wait for writeback.  Keep the two in sync if
> > + * either is changed.
> 
> [Severity: Low]
> Should Documentation/filesystems/netfs_library.rst ("Clearing Stale Post-EOF
> Pagecache") and the comment in fs/ntfs/file.c:ntfs_pagecache_extend() be
> updated as well?  Both still describe pagecache_isize_extended() as a no-op
> when the block size is >= PAGE_SIZE.
> 
> [ ... ]
> 
> > diff --git a/mm/truncate.c b/mm/truncate.c
> > index bd571a7f46a19..513e3059bf893 100644
> > --- a/mm/truncate.c
> > +++ b/mm/truncate.c
> 
> [ ... ]
> 
> > @@ -896,22 +896,39 @@ EXPORT_SYMBOL(truncate_setsize);
> >  void pagecache_isize_extended(struct inode *inode, loff_t from, loff_t to)
> >  {
> >  	int bsize = i_blocksize(inode);
> > -	loff_t rounded_from;
> > +	loff_t rounded_from, max_folio_size;
> >  	struct folio *folio;
> >  
> >  	WARN_ON(to > inode->i_size);
> >  
> > -	if (from >= to || bsize >= PAGE_SIZE)
> > +	if (!from || from >= to)
> >  		return;
> > -	/* Page straddling @from will not have any hole block created? */
> > +
> > +	/* Nothing to do if we are staying within the same block. */
> >  	rounded_from = round_up(from, bsize);
> > -	if (to <= rounded_from || !(rounded_from & (PAGE_SIZE - 1)))
> > +	if (to <= rounded_from)
> > +		return;
> > +
> > +	/*
> > +	 * Nothing to do if no folio can extend beyond the first block boundary
> > +	 * after the old i_size.
> > +	 */
> > +	max_folio_size = PAGE_SIZE << mapping_max_folio_order(inode->i_mapping);
> 
> [Severity: Low]
> Could this use mapping_max_folio_size(inode->i_mapping) from
> include/linux/pagemap.h instead of open-coding the shift?
> 
> > +	if (round_up(from, max_folio_size) <= rounded_from)
> >  		return;
> 
> [Severity: Medium]
> Can round_up(from, max_folio_size) overflow signed loff_t when extending a
> file near MAX_LFS_FILESIZE?
> 
> On 64-bit filesystems that set sb->s_maxbytes = MAX_LFS_FILESIZE (such as
> XFS), any old i_size in the final max_folio_size window below LLONG_MAX makes
> round_up(from, max_folio_size) wrap to LLONG_MIN.  The <= rounded_from check
> then succeeds and returns early, skipping folio_mkclean() and
> folio_zero_segment().
> 
> The same signed overflow occurs in round_up(from, bsize) in the final block
> and in folio_next_pos(folio) below when a folio ends at 0x8000000000000000ULL.
> Using u64 for the rounded values and boundary comparisons avoids the overflow.
> 
> > -	folio = filemap_lock_folio(inode->i_mapping, from / PAGE_SIZE);
> > -	/* Folio not cached? Nothing to do */
> > +	/*
> > +	 * Look up the folio containing the last byte of the old i_size.
> > +	 * Nothing to do if there is no such folio.
> > +	 */
> > +	folio = filemap_lock_folio(inode->i_mapping, (from - 1) / PAGE_SIZE);
> >  	if (IS_ERR(folio))
> >  		return;
> 
> [Severity: High]
> Does removing the bsize >= PAGE_SIZE early exit introduce an ABBA deadlock in
> AFS between AFS_VNODE_IO_LOCK and folio_lock()?
> 
> AFS uses PAGE_SIZE blocks and enables large folios, so
> pagecache_isize_extended() now locks the folio instead of returning early.
> afs_wait_for_operation() invokes afs_setattr_success() before
> afs_end_vnode_operation() drops AFS_VNODE_IO_LOCK, whereas reads acquire the
> locks in the opposite order:
> 
> CPU0                              CPU1
> ----                              ----
> lock(AFS_VNODE_IO_LOCK)
>                                   folio_lock(folio)
> folio_lock(folio)
>                                   lock(AFS_VNODE_IO_LOCK)
> 
>  *** DEADLOCK ***
> 
> CPU0: afs_setattr() -> afs_wait_for_operation() -> afs_setattr_success()
>       -> pagecache_isize_extended() -> filemap_lock_folio()
> CPU1: filemap_fault() -> netfs_read_folio() -> afs_issue_read()
>       -> afs_begin_vnode_operation()
> 
> Moving pagecache_isize_extended() from afs_setattr_success() to
> afs_setattr_edit_file() (after AFS_VNODE_IO_LOCK is released, alongside
> truncate_pagecache()) would preserve the lock order.
> 
> > +
> > +	/* Nothing to do if the folio does not extend beyond that boundary. */
> > +	if (folio_next_pos(folio) <= rounded_from)
> > +		goto unlock;
> 
> [Severity: Medium]
> Will calling filemap_lock_folio() before checking folio_next_pos() cause a
> latency regression on large-folio filesystems?
> 
> Because mapping_max_folio_order() is MAX_PAGECACHE_ORDER (2 MiB on 4 KiB
> pages), nearly every sparse write past EOF or extending truncate now blocks
> on folio_lock() for the folio at (from - 1) / PAGE_SIZE even when it is
> order-0 or ends at rounded_from.
> 
> In callers such as btrfs_setsize(), this runs while holding an open
> transaction handle and root->snapshot_lock, stalling commits and snapshots if
> the folio is under writeback or reclaim.
> 
> Looking up rounded_from / PAGE_SIZE (or pre-checking folio_next_pos() via
> filemap_get_folio() before locking) would avoid blocking on non-straddling
> folios.
> 
> [ ... ]
> 
> >  		end = min_t(loff_t, to - folio_pos(folio), folio_size(folio));
> >  		folio_zero_segment(folio, offset, end);
> >  	}
> > -
> > +unlock:
> 
> [Severity: High]
> Can folio_zero_segment() here silently zero concurrent MAP_SHARED writes on
> large-folio filesystems?
> 
> Callers such as iomap_write_iter() (XFS, ext4) and btrfs_buffered_write()
> publish the new i_size without the mmap/invalidate lock before calling
> pagecache_isize_extended().  With the bsize >= PAGE_SIZE guard removed, a
> concurrent mmap write into a large folio can be overwritten with zeros:
> 
> CPU0                              CPU1
> iomap_write_iter()
>   i_size_write(inode, new_size)
>   __iomap_put_folio(...)
>                                   MAP_SHARED write fault at >= old_size
>                                     page_mkwrite() -> marks folio dirty
>                                     stores user data into folio
>   pagecache_isize_extended(...)
>     folio_lock(folio)
>     folio_test_dirty(folio) == true
>     folio_zero_segment(...)       <-- zeroes CPU1's data
> 
> In btrfs_buffered_write(), the window spans the entire write loop because
> i_size is updated in the first copy_one_range() while
> pagecache_isize_extended() runs only after the loop finishes.
> 
> Pages at or beyond round_up(from, PAGE_SIZE) could not have been mapped before
> i_size_write(), so zeroing past that boundary after i_size is published can
> only clobber post-extension writes.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261208-isize_extended-v1-1-53c546980e16@kernel.org?part=1
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
