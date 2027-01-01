Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798785098;
	b=XmsAOlE44G40OHsa1xkJ6zjwxkVYqZlMq9U2fG5Ju7V+J/t82lIuCjLrhCOlNJABn5s5
	 qalc5WCVK10uKiinKcslmWR5dc/rv/rSDFa/sMY3VxexPOaHDte09g+gfLiH0JUPA61vo
	 Jv1ObWVPzbRXUc2t/1LCL7AXqbx58HmASIOF4tBhVEWOVDU9O431bW0BrU6l+GT5PCmMz
	 p0xTDdvZkey99GMD6bmQWP9MVw/VKC/1o+8CfHWYah+OB4LH9URHkUPsoIUyFewJojXDt
	 WsQ/wikwA9Ldp3e+qNXovXYgSBxsIoPJ2A11SQC8ECLte5ZqBgMRaDigPaJcR72paAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798785098;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xPWz0CqUg3ft49qXU+j/P7acWjrSxav+bjDNhGL1m3Y=;
	b=NkC8LiFanL2MDnkHX2ScUtSaetza68RcN/Xo6H32FaO942io7XHKVGO5SQdtTvCtKtt+
	 6TszPhmaQMtsw1TLNj1PWLoRl+D3A+YNsNK0l1wigsEjn1uPUI1MQjliF21L4ShAAWxSl
	 DBnvAy9cQ3PSgSK4lP80QVTzzeNH98OirHREQw8nAO1BctuFAgS7nuZ2bru/DW1WNNTdt
	 hB9ztzw9+foazxee/Kzy2CwHvEN7Y8329ILvVdss310CmXZFHu0HqRM6F0UinbmsdjZW5
	 aCyA/5IRi4PkC4yKrwHmJmB/gZYYBtVuSdWqtkgDG+hseagMUlMLbB74/Mq9UyUMmIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpIdLbKf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF93F606A31F
	for <exfat@lists.linux.dev>; Fri,  1 Jan 2027 06:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpIdLbKf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 311681F000C4;
	Fri,  1 Jan 2027 06:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798785098;
	bh=xPWz0CqUg3ft49qXU+j/P7acWjrSxav+bjDNhGL1m3Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JpIdLbKf8U4UwD5Z4srF10intui33aFSMbrwH5c/oVfK18qiDvTEKgH69pVSaNHdw
	 JE3Llavt8S7GAluuZ7wwaTkPR9mtI70TCK3N5NQ+RtQfhGGLIWJ7aotHzwAOFqkYod
	 tFSiAtmwfZehm+dWgjRXuDArwFyR8CyHR5NG2I+b5IYsr5WzKJ2ouRUuY3iybrPpVg
	 716cOQ0St4YSKKHBSCKt6+TZZNvJWkaKLz51a3U+qHzjH8LJujqe7ezAC6KKakPI6F
	 CIvoYzcyKq5vNqsVKIdzjwbGluy15hdZem0b4uD25sqVR6IfrzTbc9a15e8CKExkv2
	 G5s/8xHUKnl0A==
Message-ID: <sashiko-outbox-294536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] exfat: lock metadata buffers against raw block
 device reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chi Zhiling" <chizhiling@163.com>
Cc: exfat@lists.linux.dev
In-Reply-To: <20270101062027.730998-1-chizhiling@163.com>
References: <20270101062027.730998-1-chizhiling@163.com>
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
Date: Fri, 01 Jan 2027 06:31:37 +0000

> From: Chi Zhiling <chizhiling@kylinos.cn>
>=20
> exfat_zeroed_cluster() and exfat_mirror_bh() write into buffers from
> sb_getblk() without holding the buffer lock.  A concurrent raw read of
> the block device, as exercised by generic/076, shares those buffers, so
> an in-flight read completion can overwrite the cleared or copied
> metadata before the buffer is marked dirty, and the stale data is then
> written back.  Freshly allocated directory clusters showed
>=20
>   ERROR: /p0: other entry(type: 0x58) follows unused entry
>=20
> and fsck.exfat reported a corrupted filesystem; the FAT2 mirror of a
> two-FAT volume could be corrupted the same way.
>=20
> Hold the buffer lock across both updates, marking the buffer uptodate
> and dirty with exfat_update_bh() while locked.  The optional
> synchronous write stays outside the lock because sync_dirty_buffer()
> locks the buffer itself.
>=20
> Fixes: 31023864e67a ("exfat: add fat entry operations")
> Signed-off-by: Chi Zhiling <chizhiling@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101062027.7309=
98-1-chizhiling@163.com?part=3D1
