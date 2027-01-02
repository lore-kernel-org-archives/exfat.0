Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798904843;
	b=0WhfH1H8kvEgMedO4R3KDFZP0jjy4cNsRCrhuMkwKfo4ODiLwSfwgzV6eOP/fahmMkdH
	 smxq/8g95TNKBTCdDUatjssoKdMXvM+itchWimVZgBNE6+GL8Kj1FpGwFehy+qCPLRabl
	 jj9+A3otTm+d0SzJ1H7lFl2BIwCL/B6OqnLU5SF3AMGlIh2AzwttlnnQ2O6OJ9w8aZPBO
	 1IiU8DsI5zKurFmhROlx8CX9nfmBshmq93rrZWJrQZiM1kxw6/2eOosFc+VGPMx/ibx/G
	 rUuI5Sig0C3tuhldUUM6yHRG292vFAkCgxPWpJDSuDIHdTC7RxMerW5JHqxW8t9NscQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798904843;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gtj3RWJmFb3PjaH8o1e6hnVesX/kmUua6SlVfsxmEm8=;
	b=vXWMYN5sK7hCvfnRgNg2kehGXorcGH3628Sn4bXqJ8qquo1Fbiz6KFHaLaNNJmmaQMy5
	 bUODBthRKgnjiDROCwfi+xmOd4erBz5E4HbuUa8PruUD5tYRwSlY9biWtYUrWBSN/FUvt
	 mlKnNqnNTgD+5i7uo97dfWVzPezjXAD/vEs+Ci75/kdhdgcqMqY9P0HHXmUBn/h3DMlgT
	 yisFlLJnDNetgXadyT2LX6TPqYjGNt9ucrggl+qiC9pWM2l3Stf9TiaFOXVhVHEGWqqP4
	 tMGAJMCTuQvtYsXtUXo5sckUWY4pvPopCOQLIorJr6uqT0o2AH74tX6/okfF99bap8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLV+fPgY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3305606A683;
	Sat,  2 Jan 2027 15:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLV+fPgY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 632391F000CA;
	Sat,  2 Jan 2027 15:47:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798904843;
	bh=Gtj3RWJmFb3PjaH8o1e6hnVesX/kmUua6SlVfsxmEm8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eLV+fPgY+rKAbxj+O9QrZLJrsu2Mu3mk6C31VHNOCG6uzmLNup49W/FVyvAWvnv+l
	 EiBHCmLb6QblLL+9yw14Ii/skb5M9H+8+dhbNMDcnXzA7SHbvEgPerRtlUKBItmFth
	 V51kpk4XbrtHpwMSpOb4e5YGM19pGTPfYjbGoppyp7H/e0O3AP05Z4SeQqxi/XIua5
	 M4A5Ozz+hm0xmPbf7BQ5lgCtQVcupfjFN8/YbCIPp7xCkFjo2yp5n+e63Ds0V5oEDG
	 wM4zfNHmOUJcJmbcROHq7T/azKqhW2V3+KckbqpO1Pl4XJn8Dp/jrMiGktmCGzIgi+
	 8z4BsRzffBtrw==
Message-ID: <sashiko-outbox-295597@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7.3.y 00/11] exfat: fix data loss in mmap, buffered and
 direct writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Artur Serhieiev" <as211303@gmail.com>
Cc: exfat@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20270102-exfat-data-loss-7-3-y-v1-0-8acfe1496b50@gmail.com>
References: <20270102-exfat-data-loss-7-3-y-v1-0-8acfe1496b50@gmail.com>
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
Date: Sat, 02 Jan 2027 15:47:22 +0000

Sashiko has reviewed this 11-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-exfat-data=
-loss-7-3-y-v1-0-8acfe1496b50@gmail.com
