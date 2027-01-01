Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806114;
	b=FnDDgIq8XLBlxHrB89rRUvAn5n1VV1SNN/ws7dNuWmv16eSfVQWKjLhdNeLjBJ2+p1fj
	 V8tQMtX3wa6h3sOYTxxL6nDRgcrZoLJGsT6GdsijPkWVr1xaoC1pvBXvUlFlw6kKsfnV8
	 xoGUcejfoq+BRK0qtvRqaSkrU5fm2BMFnw5EMIMr1rbM6lLcCsEjBjnIse2yAA+bfY5G+
	 y3z6BwBxhEH9HLqJy5tms3Wz6zh0Mo14dCLUr2pDE2FNwWbHPx/Q0y16I6djmN+V8/A76
	 Mlx+mO0IIC+TmCRsOAVofRYHyvBL0r4jnb3jTUV0MGVPbqhMFOtG6KlEdPDmfMW5NZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806114;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wrSzhrckIJgmOyXayXkQ27QI9g1PzGKRXH/9KY/lqSM=;
	b=AdxwDKZN2wEhOuxzdzItrK/DlZU5LGbUCHUVY33D96V0MqAE76R4+LBrzXvwxWG1nkKp
	 JMnpJRE74/d3aLe1ofyHUa0RczSmNjdhbq7nAxSVaAooOEOZ2pv+AYDHQ6QimLX9epXe9
	 PdtNG+51kdvkTFDEZecD0rKjYAvq4TAb8enirM6fPM4G5fMcCBgE6rx0pUMFZ20G12ujo
	 Zcu7PiMrzU2Dj1IxyYmJ+PVF7gcwRmDpbUv/1bTVQx3nVonI4aPLF04NKzayB2tUqy+Gx
	 p6z14gegoEN/RIT3TvQtXoBg97qcIM7REwmNEL9yPFXly3scN55ttX93SbOgomuTE9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iyt61d2y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A4B2606A31F
	for <exfat@lists.linux.dev>; Fri,  1 Jan 2027 12:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iyt61d2y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C6591F000C4;
	Fri,  1 Jan 2027 12:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798806114;
	bh=wrSzhrckIJgmOyXayXkQ27QI9g1PzGKRXH/9KY/lqSM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Iyt61d2yzY3mXyWdzYaQoxABo+ZigjltOPbxqeN5uTSNu5IyMEjK7shRKIJspX7KS
	 ry61+rPRxTxCiWtp17W0FX0IcrVsx/qhM4qRz/MisXIuRC8SV8frQwSkubcEKejeWM
	 mINPvVBTk4LqW/A+LayUqmY5kMJzWfJ30//s0rbyQTwJCV8m+Lhyp21Urdfnk8Bf69
	 oMwhug52ks5jJataBfZveL9K35VS7C1RmNObYzLqH8BqeNELHJogaGRH9xIYfEnuYt
	 wJtbVp/85uybZPkVBE5kZiQS4aQ1zPtwH2PYB2C+ihgoWmE/TQ61Q7LxLyzfZ37R6a
	 983/xr2b5A7bg==
Message-ID: <sashiko-outbox-294702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] exfat: show zero allow_utime when the default is
 nonzero
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qijun Xie" <xqjun0315@gmail.com>
Cc: exfat@lists.linux.dev
In-Reply-To: <179880587770.954940.5345083149451052095@gmail.com>
References: <179880587770.954940.5345083149451052095@gmail.com>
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
Date: Fri, 01 Jan 2027 12:21:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] exfat: missing Fixes tag for exfat_show_options() bug fix
--

commit 721115d85214fb67e4ae8af4395f9e7dd07c2c09
Author: Qijun Xie <xqjun0315@gmail.com>

> exfat: show zero allow_utime when the default is nonzero
>
> Mounting with dmask=3D0000,allow_utime=3D0000 leaves allow_utime out of
> /proc/mounts.  Reusing the reported options for a fresh mount then
> sets allow_utime to 0022, since exfat_fill_super() derives the default
> from the inverse of dmask.
>
> Show allow_utime even when it is zero if omitting it would select a
> nonzero default.  Keep the existing output for nonzero values and for
> mounts where both the value and its default are zero.
>
> Made with an AI coding assistant, reviewed by the submitter.
>
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

[Severity: Low]
This looks like a bug fix for exfat_show_options().  Should this include:

  Fixes: 719c1e182916 ("exfat: add super block operations")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179880587770.954940=
.5345083149451052095@gmail.com?part=3D1
