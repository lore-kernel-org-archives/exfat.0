Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798268526;
	b=kWiv7Z/zULFH3S6XEyWtHlXRwtG4yTWKq2X15wTiJb/tzv4rqwlrsexHQU8bzk4hOMcb
	 G6GFUQ/OHPnXbToNlOmG/AWTlN4bCwMaJKCI8LBM2QlzYSJIN1E7s6NYqjvsy14npRq6H
	 ZalXjadKTL9WVbNVmvFynOYs9OZqQI2hb87WWgEBOoQZHYCzkp45JqIDRkBIlQvYBTE60
	 tn1KB6Mf2Wr7eJpB4Eyw8buBPfLgExo+90hjcrKPzKZgoYDLF5FwiDTFeDn22iZLFI4M/
	 KpiRdhXJHz7VO1rrNtFz+KUVLxfnYLCKskByhYBlEkXHnTbrdEIo8q9WuTT3IWtW86g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798268526;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=daAmyYpCVP1uPQkINSPaaBDojrBL0Lk3BRguReQLAoE=;
	b=Y8FNxQpOi78QUstEDLbu9a8SgD6l0NuTuhvawCjYLD6G7vjaY5qiCHIRAV+WWQWDljz/
	 GMR6ooSoOohL1oeFMwD/BhNuSS9OmsLvu241j9gqqXvxv3RyWdkoED1hDgKZnJRxWX78D
	 Nr9NjXP1Rq3IiN9wNMkDAn7v49F5ontVZ+KmYd0QmjoclmuAlKl4k6sSBh2l7YTrLeIJy
	 /3mYWzu816FtdEmuK3qYQVPMe+BfHhq90oMqtm8HIxenz6WDwBUKq+qJAYdqIdGEyPsYp
	 i9Fkaj0uK4Iju76wtB+whtyEDfGp1gzG6mkWCEyR2U2H59s8FuP1g1LfEf9lQ/HIzfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGLRtJ52;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFFC606A31A
	for <exfat@lists.linux.dev>; Sat, 26 Dec 2026 07:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGLRtJ52
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C282A1F000D9;
	Sat, 26 Dec 2026 07:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798268525;
	bh=daAmyYpCVP1uPQkINSPaaBDojrBL0Lk3BRguReQLAoE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OGLRtJ52BrG0+zUnlbZtQxSlCDkaDpVr7wUdqZ7j4VMMXsiV5wC9N40klmNM8lLxt
	 cWhv5zneS1M7Chw+2qGoSxKlSEn1srBbVCxMqLxRH1/cO92V5eI29tiyoRtuIoZDb4
	 wYrwWrcqfFBC+HuXgy+HEd6GYw8VbnXsmSzi5LRh275ydPbkXrRJsMuDOGFBH7bnsw
	 S3gbqUggJ38vo5tkO9sf0mySPrrXT2EMTi8FowOKOmHaZHCyPXdJ97iBU7fmLrK96V
	 lTs/ml7rrIsJIs69UrtkJbaGAO9j8xPbUWWW4gEoGET1/IstjIYUOkXDmEAAiIUKJw
	 Cz7Duxe/9fEQg==
Message-ID: <sashiko-outbox-288708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] exfat: skip same-block stream lookups in
 exfat_readdir()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qijun Xie" <xqjun0315@gmail.com>
Cc: exfat@lists.linux.dev
In-Reply-To: <20261226065325.379610-1-xqjun0315@gmail.com>
References: <20261226065325.379610-1-xqjun0315@gmail.com>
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
Date: Sat, 26 Dec 2026 07:02:05 +0000

> Commit 6b151eb5df78 ("exfat: code cleanup for exfat_readdir()")
> stopped reading valid_size from the stream entry. After extracting
> the name, exfat_readdir() still looks up the stream entry only to
> drop the buffer without using its contents.
>=20
> When the two entries share a block, the file entry lookup has
> already checked the cluster bitmap and read that block. Skip the
> redundant location lookup and buffer acquisition in this case.
>=20
> Keep the lookup when the stream entry starts a block. This preserves
> the bitmap check when crossing a cluster boundary and the readahead
> at page boundaries. The entry set validation is unchanged.
>=20
> Made with an AI coding assistant, reviewed by the submitter.
>=20
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226065325.3796=
10-1-xqjun0315@gmail.com?part=3D1
