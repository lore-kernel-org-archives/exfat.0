Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045097;
	b=xYa9+JwlZF6lRkDjQOL3ZbJrJTkh6V059Q6BNt4dbUejdgoCKgukpEuGmZmDJmQv2Z0h
	 tEHPcyiwxnxUSISVAZUmLsWhyjqhTAdZRbJ9fP3zGj2sFS7sOE0q04bs4LgtVfX10ppR3
	 vBsiIgS5uKm7TD6DPmN01/kd03w/7tVDHKzi5peXAoBIkonYnMDL7HvXcq2QsOQqbBKga
	 CjHI+ypxvbjSxYwY62YfI5i0QSkD/kteLtPsX91KPZB3YrxQmWj+2rL7DxVJBfRs8OROl
	 X77Q3wHKra6v3mT1PQRcS9MLol/bPe3JDW7w4Bn8iW60QLw9M4NgopiT6IpcTBqNe1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WyIZ/W/HI+G0l3aNY053e6QDKf4eANvsT3PoIpCuyq4=;
	b=CCwaY9F8c3p1OrIYz5YRpuDMqxJvKoJ9BHD+UkEt52IcpPf1WfQ/BdQTMjQQOYDptqKJ
	 EbFeAPfTmfV7vD3MgwYGUNdWTgwHBHuK2eAODEH24tKb8aYj55M1rCgzKtVH/8BvejzmH
	 hQ+SMqeBv14MwlWQxn9O8H1jwb7nY/E4FVQ0SANsz/8DdeDaVo613HPPAkRoOdiD8+JMq
	 rvocSrw9Fn/5edpoJKr5reIvhvk3Xdd6POZFbB28hbZf1ERp61ptLPhdxfr+9i7/k0ciB
	 Sq6kD5U9Y9yubTbeRsl5FPaF+mmjTbeHNEC8vuopHaH1hTAIqxh8+QcR2acGGqjwCZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGeeYUOQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35209606A31A
	for <exfat@lists.linux.dev>; Sat, 12 Dec 2026 03:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGeeYUOQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A16CF1F00936;
	Sat, 12 Dec 2026 03:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797045096;
	bh=WyIZ/W/HI+G0l3aNY053e6QDKf4eANvsT3PoIpCuyq4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BGeeYUOQLPEoxDp5C93ySDiHITW2LGWaFSsVhqSNf7bxI7CdSIArrenyK8MMk4aez
	 8L37dJIwkgwLbh5tqbJVhIJaVpoKhqtFoDE7O1NMdJ8S8NAruLHwXMe1gFFPAJPu4A
	 u7ufWZvsYENAR79LxTaE/mWNmY4AfVxA8ol81k51OUy/vKzSxRgcadDpwTEd0A3Vrq
	 JcB2y67DY2jch79bV3PA0MwjoUxvlepHIktmlGjR7c+4SkzXqzgiBI56wh7GaMDjU7
	 kY5V1AUhFvCSQ0XWCwVFUDfQp4DrqttAnEgVEU9/LIuoWgFLjsVQctv1K5LrhApbqY
	 JDZePMEBqyeuw==
Message-ID: <sashiko-outbox-264926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] exfat: hash the full i_pos in the inode hash
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chi Zhiling" <chizhiling@163.com>, exfat@lists.linux.dev
In-Reply-To: <20261212030653.176419-1-chizhiling@163.com>
References: <20261212030653.176419-1-chizhiling@163.com>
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
Date: Sat, 12 Dec 2026 03:11:36 +0000

> From: Chi Zhiling <chizhiling@kylinos.cn>
>=20
> exfat_hash() passes the 64-bit i_pos to hash_32(), which takes a u32
> and therefore drops the cluster number.  i_pos is built as
> (cluster << 32) | entry, where entry is the in-cluster directory entry
> index, so 512-byte clusters only produce 16 distinct hash values and
> 4 KiB clusters 128, leaving most of the 256 buckets unused.
>=20
> Use hash_64() so that both the cluster number and the in-cluster
> entry index contribute to bucket selection. On a 512-byte-cluster
> volume with 16,000 files and a cold inode cache, du -sh drops from
> 338 ms to 68 ms.
>=20
> Fixes: 5f2aa075070c ("exfat: add inode operations")
> Signed-off-by: Chi Zhiling <chizhiling@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212030653.1764=
19-1-chizhiling@163.com?part=3D1
