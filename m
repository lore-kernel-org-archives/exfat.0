Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938648;
	b=Jfx/Xj+9n2tpa3wY5QyG9OfRxxHi5l7qsWXNVBXRbzLXxz/nXM6I8qSNR2ldH5wl9/ls
	 479+3EHZ0Cs49XXMN6bRy12QCe8peL/XSph/C/FEH99m69eUQqlM3q8WgHYBcFlcgSUm0
	 Tg7Gooe0uaCGJ5HD8Gpg3g41IH3o/MlxftSoOsrPLereEA6XOILysoZVbjaS9efKp+L+X
	 jAfPs8d94AS2mORdHHMrEJGggBOI8FuIWGOuMX+XLI6RZtSy1C24C8sc98t4KvKY1aKp0
	 ZvmP/gko1u5RpbHF9nbKD8LZHsbXZHisrwWVzC2/1o3i1fgLU/GTDM1tB9jOkdWHb0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938648;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CnRutEQqMd6JENRSBGoyavhXaOFCHDCzNOC+3qLfixg=;
	b=YQiXXmikOIWTfTRTLnCnOW+ONQd+Nx2OU9eWqvLksfdQTpTWXnA1osigB4Bs489b4rSv
	 AT0C4OIbPKs5BXI1T6+DoE8dVqGYXB6819dtt40tB9dY7Sc4c5FMXSMPf3LU7BIAHl8Ew
	 ShFGiF0zw9f22B2BmBFXMBpftQ0/vfgopoJnYf47CHF9alV8MlY7yMfCMtOBCh+RhbPUf
	 Hv7699ggEHqMfRkQdhWbP9YhOEhGCagUAf0cUxZgRvMK+3VgvC9yv323VmF/MoP1RIq5K
	 loBD3XpXUkcXbbjQy6PmEoS8FuzQu32WCdcJ/C3oSjL+7bCJDOuhQDR9/dpUMdWNN1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg3PiS7K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCBC606A31A
	for <exfat@lists.linux.dev>; Tue, 22 Dec 2026 11:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg3PiS7K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3D051F000D9;
	Tue, 22 Dec 2026 11:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938647;
	bh=CnRutEQqMd6JENRSBGoyavhXaOFCHDCzNOC+3qLfixg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fg3PiS7K704K2ZCXHOGxyCFW6cl2F0W150AIQ0fuDTmJc6PWUjn4QnPviOesolWcS
	 SENzQ4Wtgk1CdiAQr28mWF43zpbodFnS6w5cjStgHJPyeMaWfZzBJdEmO1R1mKutPw
	 cOP+fbrzUy0/52KzwBcS/Cy9Ha3a0RCbVTQ7eKEUyrJlI/WMfv4gvjSZ4RB32dHIHa
	 lrALkP/eRfXb9q1otBsLczlR5U8THEZBtBF9Dzo4IE4NOB9BoEKHdEVVNn2aty528h
	 Rye4dYvKGHbiZ9Bx8fQX3+hKPVSDbW1mC952VQg1KAGSPYPCCQiCn/k6eTrBdAGxKT
	 h+hgRNbmyHD8w==
Message-ID: <sashiko-outbox-284191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] exfat: skip vendor extensions when freeing clusters
Reply-To: sashiko-reviews@lists.linux.dev
To: shaos <shawnq1@163.com>
Cc: exfat@lists.linux.dev
In-Reply-To: <20261222111626.216745-1-shawnq1@163.com>
References: <20261222111626.216745-1-shawnq1@163.com>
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
Date: Tue, 22 Dec 2026 11:24:07 +0000

> From: Shawn Shao <shawnq1@163.com>
>=20
> exfat_free_benign_secondary_clusters() interprets fields in a benign
> secondary entry as a cluster number and size when AllocationPossible is
> set. A malformed Vendor Extension with AllocationPossible set is also
> classified as a benign secondary. The AllocationPossible check alone
> cannot establish that the entry contains allocation fields: a Vendor
> Extension payload does not describe a cluster allocation, but its fields
> can be interpreted as a cluster and size and clear unrelated bitmap bits
> when the entry set is removed.
>=20
> Return early for Vendor Extension entries in the cluster-freeing helper.
> This keeps the protection at the point that interprets the allocation
> fields and preserves the existing handling of other benign secondary
> entries.
>=20
> Fixes: 8258ef28001a ("exfat: handle unreconized benign secondary entries")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222111626.2167=
45-1-shawnq1@163.com?part=3D1
