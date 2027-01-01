Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798780452;
	b=4WpDmutZo7jhwhxXOJK3bP6dhHxcLySfj/1FCbV5tSekwUHjo0FdxDZ66C+djDbPuu89
	 Vk5okeKpmBGZBvPfYpV4TImqOPNkly1bf6Ww/SxN+DkjK0sYjUV0ZTg55FWr2FaahIiwY
	 RkfOCJJ/bhLiF2MINr5hDn4Is+Nbd+g2w0cw3r7iy+JxIPoz3HviNP6I+oqt/6W+V7AqO
	 jawXoZ0tPEma837+9o4jE6Xg2buKdPdY+YqbE2Jf/8DQXJL5NgtmBAbyAi83xavaAiQud
	 sGmj+Ultnx1S8T8tVmnJiF84qtsPS+Y7T7f8eZlMjlGQc8xRvffCUZtw697/dnGvyDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798780452;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+3U9vYEosUNu5CSthS56sn3ry/oFaUHjB98cIqFciQE=;
	b=uuUSIeC5XVHQ9aBAEGpkl0XXQ9ayr/6xxFBcyvviErhUBDzCXqelHRHnnFDA6uqS93M5
	 A6zOU4N9XlUpeDK+mfe4KMjcGJou7LFKKgS1Gfy2GoBjFzL0WAAqH/PUt5aqusdA8qG1q
	 +MbVEIXG6IoJRKJnDBuo2XIikNsO/aL1e2SarTtOV9kze3qdh5JU0xZmBFLYhapHPihsN
	 sUCrTxPucTrRcRuVRaNkdMSd6O1CScaRz+n/kyGtW8HC3s7TqgBZP2jE2xTkVed3TT+Xo
	 tLFA0OQXrK97vcBWk8Zr/8J2jmZ7nLRr8vI0wrSsegyeQG9CTh65FAesj/BBdx4449Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3CeXTvR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 007B1606A31F
	for <exfat@lists.linux.dev>; Fri,  1 Jan 2027 05:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e3CeXTvR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6841A1F000C4;
	Fri,  1 Jan 2027 05:14:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798780451;
	bh=+3U9vYEosUNu5CSthS56sn3ry/oFaUHjB98cIqFciQE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e3CeXTvRgU6Y+zWjtUkny+7Lf4Ab6OV+P3NYM3POk/q390wbzZimWgVJOeAiDtCCk
	 6OkLBoZZSAVpYDyMUIhjWXMyWgWCTP6yZq4l5E6bx0vRIG4QZVDkIfST0VimDQdWEj
	 7gHSwiQHUD7Nq7aW1lXlD3CnXwPVJNSsxUNIO/h9vhEPOBOjS4W8HlCJTNjgWgVnQj
	 lRdk4MeZRFicVxf6Pws9+PS64UTFY2jwesj/hXwvKv8eQUwTZo8ecBKU5ySY+K8eHS
	 8mf1iLZPFx9lWv1ODhTfSB7EjDJ3RqXYxb1R0f46pJLSaQJyMSjepM3eGcxJknXhgL
	 inPgoQgQdWg2w==
Message-ID: <sashiko-outbox-294510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] exfat: lock metadata buffers against raw block device
 reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chi Zhiling" <chizhiling@163.com>
Cc: exfat@lists.linux.dev
In-Reply-To: <20270101050359.715646-1-chizhiling@163.com>
References: <20270101050359.715646-1-chizhiling@163.com>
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
Date: Fri, 01 Jan 2027 05:14:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] exfat: exfat_mirror_bh() re-dirties c_bh on
  sync_dirty_buffer() failure
--

commit c34a396dd335f777a7774b83bff7c83b04cd6d94
Author: Chi Zhiling <chizhiling@kylinos.cn>

exfat: lock metadata buffers against raw block device reads

This commit holds the buffer lock while updating metadata buffers in
exfat_mirror_bh() and exfat_zeroed_cluster(), keeping the optional
synchronous write in exfat_mirror_bh() outside the lock.

> diff --git a/fs/exfat/fatent.c b/fs/exfat/fatent.c
> index ebeecbe45e61f..645c966eeb1e5 100644
> --- a/fs/exfat/fatent.c
> +++ b/fs/exfat/fatent.c
> @@ -19,15 +19,25 @@ static int exfat_mirror_bh(struct super_block *sb, st=
ruct buffer_head *bh)
>  	sector_t sec2;
>  	int err =3D 0;
> =20
> -	if (sbi->FAT2_start_sector !=3D sbi->FAT1_start_sector) {
> -		sec2 =3D sec - sbi->FAT1_start_sector + sbi->FAT2_start_sector;
> -		c_bh =3D sb_getblk(sb, sec2);
> -		if (!c_bh)
> -			return -ENOMEM;
> -		memcpy(c_bh->b_data, bh->b_data, sb->s_blocksize);
> -		err =3D exfat_update_bh(c_bh, sb->s_flags & SB_SYNCHRONOUS);
> -		brelse(c_bh);
> +	if (sbi->FAT2_start_sector =3D=3D sbi->FAT1_start_sector)
> +		return 0;
> +
> +	sec2 =3D sec - sbi->FAT1_start_sector + sbi->FAT2_start_sector;
> +	c_bh =3D sb_getblk(sb, sec2);
> +	if (!c_bh)
> +		return -ENOMEM;
> +
> +	lock_buffer(c_bh);
> +	memcpy(c_bh->b_data, bh->b_data, sb->s_blocksize);
> +	exfat_update_bh(c_bh, false);
> +	unlock_buffer(c_bh);
> +
> +	if (sb->s_flags & SB_SYNCHRONOUS) {
> +		err =3D sync_dirty_buffer(c_bh);
> +		if (err)
> +			mark_buffer_dirty(c_bh);
>  	}

[Severity: Medium]
Should exfat_mirror_bh() re-dirty c_bh when sync_dirty_buffer() fails?
Previously exfat_update_bh() returned the error directly without calling
mark_buffer_dirty(), and the commit message does not mention this change.

If the device is hot-removed and discard_buffer() unmaps c_bh between
sb_getblk() and lock_buffer(), __sync_dirty_buffer() clears BH_Dirty and
returns -EIO.  Re-dirtying c_bh then sets BH_Dirty on an unmapped buffer
with folio->mapping =3D=3D NULL, so buffer_busy() blocks freeing the folio.

On persistent write I/O errors, bh_end_write() already records the failure
with mark_buffer_write_io_error() while leaving BH_Dirty clear; re-dirtying
c_bh causes later writeback and unmount to retry the failed write and log
duplicate errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101050359.7156=
46-1-chizhiling@163.com?part=3D1
