Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798905262;
	b=e6Rpz9kNXoboe6zw9JmaSNXHGgTbCmL8l+aXp90zFvRyfC0d2YuCzXB5L++MXU+xyc/S
	 NPtxdS5mWmX0Jchmlo4jmF2YpOgpLmFCT9F8BpOY6qM6qqM1LKgMWDdIVev9Y5Lsvu3ie
	 JTHzeQqGbxRI0scswdsYZWVuG3ldEjLpPmpc3hmVoELZHuE/Nq4bMv+M23sp0UqhcMsKi
	 0EGSp9e/RyZBwf9l+gLhB7qSCjG/0vJQP6plhH+2n3we3RA7BJxaeYRjvIVgm1OEZBW3i
	 0FADftc8spRVkvOXFkBAqQDPETkxOSHsQkFxs3jzcByQNF5RUndCTT+QAmJYPh/nI/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798905262;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mprne/ShbuN8HXZg5wRISoEh/a7ap3CeJxqanEStuCQ=;
	b=TiUBHSKwVRT6GgIUHBfNJ7ekdBNZ2YcEIDP4IHpPrwaW5HFnGeuE1t71M+5awG67pPSV
	 kNgMJ5UErH7RXQbCk4e56RDqE7Xu+HRzjZoF2jegE75SZ76jgH0pVAcNrW691hUTQVplV
	 v+q7k+KAVlag+yYnYvQW23FixADwRh5GmHp88Uut/8yKpEOR8WxC8bL+lvFDZ1krm0Jox
	 N4EwdGSnwvq8Rv86yc+wDpf6y2fDgs4gw9o7u/jwRT/rGWYpPr2CRxRlYmRw6u4I4F9pP
	 Su5mVJwx7IejD3Q7myGHP2R1GhAiYInrk81+VzPfQq/qNHKzvdHrkCclfpi4JEPgC/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9MngI46;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E30D606A31F;
	Sat,  2 Jan 2027 15:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9MngI46
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5BA91F000CA;
	Sat,  2 Jan 2027 15:54:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798905261;
	bh=Mprne/ShbuN8HXZg5wRISoEh/a7ap3CeJxqanEStuCQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f9MngI464IraG7SHlclpF1/uRxnYjOShNR24bl0Wbwsf4Tw4/acmsoLH3F+Ad+Ium
	 vU4eE4VUdZG9NhWfGmQmKrK6qDneZ8bFb17Mma/XPF1E2AcUxR28bsdhIUCjEjf6Oa
	 LDB+I2aKl6RvJtJyTCe8PD8t48RDEQJzVPwwgJt/6jpHXAC8DMbe1drSt3fmd6vSCJ
	 VXMlDlW+5ENYyn3hXemB8hb6OhN567nDlW+oSwl86miSlUtyqRTnaufD7am+1/wuHI
	 2pcl186TZ3wl5Wivx2hoR6/3POn+JIyzhHSZMYwsnLxwFHrGmeGyTPrwr/C7YIh0Wd
	 rrrwwalanTNPw==
Message-ID: <sashiko-outbox-295603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7.4.y 00/10] exfat: fix data loss in mmap, buffered and
 direct writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Artur Serhieiev" <as211303@gmail.com>
Cc: exfat@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20270102-exfat-data-loss-7-4-y-v1-0-baf50db3c0d7@gmail.com>
References: <20270102-exfat-data-loss-7-4-y-v1-0-baf50db3c0d7@gmail.com>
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
Date: Sat, 02 Jan 2027 15:54:21 +0000

Sashiko has reviewed this 10-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-exfat-data=
-loss-7-4-y-v1-0-baf50db3c0d7@gmail.com
