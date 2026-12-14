Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228441;
	b=eTjPKf5OfZYRsQ+xJ7T06Hq+qUyh6jStuttMTKVOiKgzZf8iie1irulYTaRZqwJJLGuz
	 ADqpXaGaD0+7jtFCJwBe4s8ODyrjZXO600RoOWIZOwsG/KqwRU1YBG1w6Ar4HhJdys0mZ
	 cI2xKjT1tzuYjTkVTIex7EVhOna3V1JoUeCknSOyEKaTMoMx+leAQU2fTHOq9msqCRHsh
	 HU8Byjw1pSHQKtPIiPic+tyqJaRAjY9nGzRTBGj/0SnJuag0qsgCKSFslF8QeU6YRocHg
	 BLQLwJAsOHSy1rq2zFeO/LcaUciV0KVBAwNgBzJuYRXiQOw8YcLDACXlEPaPnATEMMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qoxVNeeG+M6dH2xa1VaOOcert1b4UfHBevPY1s3QEH0=;
	b=pATXJC8OxwRT2p1qZNu4tH+MoAet7zIyXZMKWRZiKULHhZ50X/dnyvamfmAI0s64cxRO
	 tfqWHPq760nKIhK7CHFEZw2J9B8zcjcCNd0hjYSSaC6MOtmyrpE0f7XhQHAaBcTq7CxSW
	 eEuFPqLH2I/Ozx2AE4v4uWGnqifRwfijvEhGO5VJH70AoeNsOwiofhlZjADWo1rAsEWzh
	 cXRypvEhwJB346P3nzrFgBMUiDxP2EAu8FUzJGrWQar+y4mzk1rjztrqjcbv1RJWyD7Sq
	 ePqWPF9UG38w+IsKuo3onLm4mWBYf13ZzzuslLC70hxtJaZ3uJKld/s1tUnCHPfgShw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTFgVrK+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE65606A31D
	for <exfat@lists.linux.dev>; Mon, 14 Dec 2026 06:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTFgVrK+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A82351F00936;
	Mon, 14 Dec 2026 06:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797228440;
	bh=qoxVNeeG+M6dH2xa1VaOOcert1b4UfHBevPY1s3QEH0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MTFgVrK+eCyfaZd1YEfmekYoUCSsS4zrcWmxn9P63BmX16LvrJyZd2rvBD23Kufh6
	 ZHtDIbLPRPIOBfIFJ1WlvZRGq9jkttR2mmsnBtj4NdFjmKh2Hme9x5Reiw9+qhMpKA
	 Qle46OB7exjbkYji8H7pYPRdig4f3oD+1UI+IyisBwRFdqwCvgvMcPEZN8qtnbB29G
	 goe8iaEdoM10YQGNy5t3E1kYFUC62jnsxazPThzs4vDgG9HR/3NjpkahqmPq8YNRRY
	 VxiU0ORP69GemJKZSuG7ZsXG8QvjQE9j2n/16KsZS0xbUmyYpLhMeW/cpYAGByckSD
	 EmNVUvZcDI9jg==
Message-ID: <sashiko-outbox-267882@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] exfat: do not free clusters from vendor extensions
Reply-To: sashiko-reviews@lists.linux.dev
To: shaos <shawnq1@163.com>
Cc: exfat@lists.linux.dev
In-Reply-To: <20261214055757.835197-1-shawnq1@163.com>
References: <20261214055757.835197-1-shawnq1@163.com>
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
Date: Mon, 14 Dec 2026 06:07:20 +0000

> From: Shawn Shao <shawnq1@163.com>
>=20
> Removing a file set that contains a benign Vendor Extension entry can
> free clusters described by bytes in the extension. A Vendor Extension
> entry has no allocation fields; section 7.8.2.1 of the exFAT
> specification requires its AllocationPossible flag to be zero. Treating
> the extension as a generic benign secondary can therefore clear
> unrelated clusters in the allocation bitmap and allow a later allocation
> to overwrite existing file data.
>=20
> Skip Vendor Extension entries when freeing clusters while preserving the
> existing handling of allocation-bearing benign secondary entries.
>=20
> Fixes: 8258ef28001a ("exfat: handle unreconized benign secondary entries")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214055757.8351=
97-1-shawnq1@163.com?part=3D1
