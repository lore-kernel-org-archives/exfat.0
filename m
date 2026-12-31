Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679301;
	b=kr8eiAWmPZ1ZoLvIlHrBCHxwq6Vrj/Y/Ur35aoWFFNh+Rr/HVBfBF05XUdZvexs6dZqe
	 aIiEhSdLWkVFWdsg+HnHbz1Z+97QwAa5BJ63vyt452dltjbAc9bNl6LL684xUam0JmFC6
	 cVPQaA3AsaAn57DA8yqSQ+BdL81pa4PNIM3FzFhgWKYeUcQhgVHNnwkG2gcWBwDMeb2tH
	 DXcn7uoDs25omQ88vQkLnhKyeZu8tbDMP29Ae3NUedA15w4rozwPGE/m3tD6nruYBUFbb
	 Kubb1wM77ZUpDnR2O3bqeUV1lDQOQKPr6SKECck25pDvnNc/kEosUzWwEz8DYm8JqRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rOg3rraJtaQaRG6Ww/UiITZ4qYIu/w3IwJlgC1zbkhk=;
	b=hMbFiRWSueXW0zLWUdjPUZ9hBkV7QlKuU4fpik+STDPduA0c4FwfT1qhVG527QJe5ElG
	 O9drAXEuRRu21a3Bg9kQmGLecFkyAnjhKkyoeFF0Z8ua8RUVtU1A6tDvVRo+tIzE+UUGQ
	 SZTeCi2p/wG295ceelBTSeofhvQofPllzODbcDra2KReOhPT0Jpan3W84H6rzlGiHG6W6
	 iSvqoi0+mbJbWybAE8aIzC9oXS933idz+htAYP8r9fxacP5RzDpeUVVsk2VT1qOXp/EI6
	 +wmPd54C1I0f7sNlL5nKz2J/T2ALly2MlDTXLDEVojT4mz3PrtPUO28q85+haIlLQuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hmiHNH3s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E40F606A31F
	for <exfat@lists.linux.dev>; Thu, 31 Dec 2026 01:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hmiHNH3s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9F3C1F000DA;
	Thu, 31 Dec 2026 01:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798679301;
	bh=rOg3rraJtaQaRG6Ww/UiITZ4qYIu/w3IwJlgC1zbkhk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hmiHNH3sM+Z1vPGYfmW9hL6L4bmx8IN3ja/6QxQdpH3VpEOq+sBJIBnTMqolfiqkV
	 eYP923c7/uOwMhAhlRLtADIWDrcsTGKZ6hxqE0inofqit4luiH79evDC6azCq3dyS5
	 q5b8g5XHH50DFEvIJeY4Dt877W+dLUP8F8tnjvyMEWU26MoTtqcTHfTga4ow1DhM9g
	 49suQQ6aVnBQmNJi1GpylhkE2sWPQz2h3XLN2hruLhVPnSjGPCaUtpcppYyVmpbRzH
	 KcFSbYtXojGLWSj84kiQIDQxWdTcvi00/HZZC9OJYstFLdstMgpt6iAz0o6IBgLxnb
	 z+N8RuZWUTqqw==
Message-ID: <sashiko-outbox-293444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] exfat: report which option cannot be changed on remount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qijun Xie" <xqjun0315@gmail.com>
Cc: exfat@lists.linux.dev
In-Reply-To: <20261231010213.255074-1-xqjun0315@gmail.com>
References: <20261231010213.255074-1-xqjun0315@gmail.com>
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
Date: Thu, 31 Dec 2026 01:08:20 +0000

> When a remount tries to change a setting cached in inodes or dentries,
> exfat_reconfigure() returns -EINVAL without identifying the setting.
> For example, a caller that passes both errors=3Dcontinue and a different
> uid gets no indication from the fspick() file descriptor that uid is
> the problem.
>=20
> Return the name of the first changed setting from the existing checks
> and report it through invalfc(). Keep the comparison order and report
> the effective mask (fmask or dmask) when umask changes both. The legacy
> mount(2) path gets the same diagnostic in the kernel log.
>=20
> Made with an AI coding assistant, reviewed by the submitter.
>=20
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231010213.2550=
74-1-xqjun0315@gmail.com?part=3D1
