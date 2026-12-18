Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582875;
	b=K7/XydnAzq+q1KeG9GexKiB1G7t9Kn63N3MD2lEIu82LTe0A4tIzMWrbm1xMkpnMe9tj
	 ahqycFDqWHu8cGntvUPGW68YHqla5Vvvs4CJFw97Eq50BQVd4z6+z6JyZ4gIAfX2W0TY0
	 KgyLI6/AjUJHUinoWa2oWKQETHA3ULH/tNQSgBnmg4gFqPTCXFHwP1JoxjUIxHlH1UeP4
	 OPttlfPWn4xE/XwpHwDblRoY+z8PmNjnsp05QVcE8iqcyi5sc1PgwJEMpFCzbqo+uwrOi
	 rPuh5n3LUOaT+Nt+0xHNunq7yoHIY7tLwzExIHv0IORvGCu5PQprbpPhO+4zjAgfS7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582875;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ySSuDtb4395bw0RNHBvdzAQWFIVauHTfdI4b6VlG6hk=;
	b=4+SHk9ouF5mzymHfuuToyFPsra+dgg7uSsh6jpJOkFwfoR2I62NOdUb+aEa6D2jQr0U4
	 22SdSdsDnYUEskB1N5GERqnsxbd28xh/h8OkHyot6X+cuMOvw8QstVejuSzwCRs7iOl/6
	 71DfdETCsmyMbY0TA6cXxIoLK30EoAC36/091jkFBXJgELoXKo1qHYe5kzYKgRTbSO1Hr
	 ysrLmPqGhXZo5I2oTi/z126HgAioTXxEcgL4s6TKeq2F35xE/cJHFtSVZS01cNYe2/OXY
	 9RvZOvFgWfIHVQraGIr1pJ4Yr/zkG4PG6QFFXWUC5uDSL1VHZcb0BtoCaIyz6lzXFZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975AA606A331
	for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 08:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 975AA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5040568D1C; Fri, 18 Dec 2026 09:34:30 +0100 (CET)
Date: Fri, 18 Dec 2026 09:34:30 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>, Christoph Hellwig <hch@lst.de>,
	linux-xfs@vger.kernel.org, Christian Brauner <brauner@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	John Hubbard <jhubbard@nvidia.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>, exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] xfs: don't retry aligned direct writes on
 -EAGAIN
Message-ID: <20261218083430.GB12640@lst.de>
References: <20261216185153.1450-1-mason@kernel.org> <20261216185153.1450-2-mason@kernel.org>
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216185153.1450-2-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 16, 2026 at 03:49:51PM -0500, Chris Mason wrote:
> The fix used here is to ask for the retry by returning 0 bytes written,
> so that -EAGAIN goes back to the caller like any other error. Unlike an
> errno, 0 also means that the iov_iter hasn't advanced. IOCB_NOWAIT
> writes still get -EAGAIN.

I guess you're trying to model old behavior, but I don't think this is
actually a good idea.  xfs_file_dio_write_unaligned can still be done
without blocking if we're lucky, so we should do that if we can.

>  	/*
>  	 * O_APPEND moves the position and the file size limits shorten the
>  	 * write, so only now is the range final.  If it is not block aligned,
> -	 * this is the wrong path for it.  Return -EAGAIN to
> +	 * this is the wrong path for it.  For a blocking write, return 0 to
>  	 * xfs_file_dio_write(), which picks the path.
>  	 */
>  	if ((iocb->ki_pos | iov_iter_count(from)) & ip->i_mount->m_blockmask) {
> -		ret = -EAGAIN;
> +		ret = (iocb->ki_flags & IOCB_NOWAIT) ? -EAGAIN : 0;

So I think this should just unconditionally return 0.

> @@ -969,8 +969,8 @@ xfs_file_dio_write(
>  	/*
>  	 * O_APPEND and the file size limits can still change the range, in
>  	 * xfs_file_write_checks().  So a range that is block aligned here may
> -	 * not stay so, and the write then comes back with -EAGAIN.  If we are
> -	 * doing nonblocking user I/O, propagate the error.
> +	 * not stay so, and the write then comes back with nothing written.
> +	 * Nonblocking user I/O fails with -EAGAIN instead.
>  	 */
>  	if (!((iocb->ki_pos | count) & ip->i_mount->m_blockmask)) {
>  		if (xfs_is_zoned_inode(ip))
> @@ -979,7 +979,7 @@ xfs_file_dio_write(
>  			ret = xfs_file_dio_write_aligned(ip, iocb, from,
>  					&xfs_direct_write_iomap_next,
>  					&xfs_dio_write_ops, NULL);
> -		if (ret != -EAGAIN || (iocb->ki_flags & IOCB_NOWAIT))
> +		if (ret)
>  			return ret;

and modulo a comment update this would do the right thing even for
NOWAIT writes.

