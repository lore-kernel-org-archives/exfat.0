Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457360;
	b=uFhCloe61R0mw4seuvBdmLSHuKdvn86vvGWuUaa8fzEcTipv4sg3GXUPja/06N2cfqq6
	 kCHUsF08ZRDmad4K/Gh6ve6b3EdefpKJ/GU5WnNDzZUkcIUl6i4CNqvoFLZPsnD/9ewVQ
	 Kxr85r+LDCHLN9utsX424JMb6rV9RkhJfbDN8fmTS2UBjO7BXdHY5d0XCA/7YqQa7YeK1
	 ND0YBTaNDKLGoL4/vAe1/8woen/F9vCGx7C+/NqvaJU8PD2gn76lvnkdVe/lJJZ8LOM/y
	 M+A3ZwxdTHdY6tFhcgEe5ULpLSJzwg3TM9JxKIQOiX7bq7kcd8mQEDzzbeouGOIggqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457360;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=MXX4mOW6D8lDqMvyB0qS821cfHkzq8rBt8EB4QGjSKs=;
	b=WYJlDjTF1sjenNwiNRsnFmrxJ9Wie8+UucNvFXyj8VOINrQ5zE3g0wEYCUIFAT6rD0k6
	 V86EzwLMNFsiBc+7ei8LGapFT7Zjmr6TxzG+taxAkbrR8RMszPW9kUoItrKsANFq4eKvR
	 9T362VWGKl6JsXWRjaTmbWWqVRDOtP7E6ANwnkTQi3sW3BHhJXpogE//ea54gOkpxeGgV
	 IpREIfYqxQn9oWuT+ZPeX+aQSSXNAj1n7p1hxLQEAWWVjwM4VlxT8fbWvyykxso90dIbV
	 LkujC0+f4AhruOnenMUZPY/0gtDzH4YskfYvvoYmsu0o8snRag4ACDoSHvAnavXDEow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezeRWv6X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEB9606A686
	for <exfat@lists.linux.dev>; Wed, 16 Dec 2026 21:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ezeRWv6X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF5DE1F01562
	for <exfat@lists.linux.dev>; Wed, 16 Dec 2026 21:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457359;
	bh=MXX4mOW6D8lDqMvyB0qS821cfHkzq8rBt8EB4QGjSKs=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ezeRWv6Xnx6GZE3msk2mzL3sdjfbcGjR74RPQfUW9bUHQjehXO4wvck7rjhmqzDZS
	 Z63zhRGiNsztoKBW0zkH90Om7t2rG7l7NG9A5299EU5Z+08IOtKmwY44yJbVlBNR/3
	 vBxsyeaVcWCeikYk08Li8Q9Vr0fmVeknebLL27mtFhPeO9GKu1mwuoMJGqXrG2CaOu
	 qVANrWViNl+UH7r0vQlDYJeIWUHwv31F9Fn7d0oABl7XMRkeDUlMX4+9RKIj5VyhpY
	 xQX+NDSGFvfEOJgjXQeODcM/s22mBowIz/XMgZgdVIK9+soV5vhKRkS8rk8Wv1DD7V
	 EL2GxiY7LmVSA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 2A298780043;
	Wed, 16 Dec 2026 16:42:39 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 16:42:39 -0500
X-ME-Sender: <xms:zgUja-yuoDvxb2qs1CLB6EZYg75NSRUyqVXv4qidI14ZkocEkuVLFQ>
    <xme:zgUja1FWsYUz8FWKx5bNPBLxKfYIuB4wLLcPVsBb9xHHotGNexpITKSUi8PnPnjKJ
    Su9dyBjt7X1y1BpLCc0kZEWwp5rrQ6upx1nlxzCI1TtcnP57XYcl08>
X-ME-Proxy-Cause: dmFkZTFud2Fe2FHOqIE/RXDeC/HqbDuA5yyV38205rKF2TT8WlTSJIGYOV52gOBpKhkea/
    GcWIyOmW8wZjJmgiId7Tz2cz5TFgAC932ZTuqOGE6VAYT2C3Yj4Q5O0P3cw0bYr/zjba74
    eCJdOfTQfnEqDqIdEs+i4Cwc/NrDQiffuIDfMZsL/Llw+E+hwxXzpCLog7bhzjQ7mmXHB/
    Y+i4yD9cvnEvgPIKxWqPcwd0fb7vnDAhJUOzcXppHYgAGFgndt2ykU3/LhCoeoIgsp/BCM
    8mPGwQ3MPMdv8O8T0p81DCh2RjQYPm6Xn9PbIYY/EJSrro+tmnVcZOF3/cjRqNipchgkUw
    UEfG9saB7pHxtcQ6MgIeG8GZraLvwpqsE3ADm+W6JtIM65eOwp0zGCOPArgpuds9qZjsh8
    zxT5rok8Y9P8tmUwmwQnuRgwnjpJNBcVh4B5F2YCYebfM4tOOJdMr/t5282blU4fkyUWr8
    S93a6E5lotQWsyyTZwMXBwfaISs1fo+eibZEpTe/9gOWv3Tm0+5dwLWR3yUksYjCvDt82f
    +cQP69zWCzVkNTqDAPOMLhwo0EbSI9jVh6IdrRC4hRWTD9dyOzr9G+aqdiZ7DR0krZ2SLK
    bjgWxZnrPt/jo7udSh7Ty1BWhNLFx2QwSQ7Oo58sjc2EdhI21J9yV1Tpv0NQ
X-ME-Proxy: <xmx:zwUja0WvZ0iBcoIjakWuCzlqSibryt6WKwmn67vV_fr5zSbgS5G9iQ>
    <xmx:zwUja_leaMj-sN0YQZIiqJBkbM-47y-J8O3Daw2gPDwKTSbnxYPoNQ>
    <xmx:zwUja9YzOgPjsKdyoMv1KGq5H-FWLI81I2euQtBfX0gFoNGQ56KKhw>
    <xmx:zwUjayNkwuAX0r_ssAr5ZHnGVtMNj-Ic6eUsyfSu4kvs7jEp046ioQ>
    <xmx:zwUja6ZKQbA6LwNLz4AsPzYqpbj4iv9LooB-JEqO9ZwnGw9CATDoe_GG>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id C65E3F6008E; Wed, 16 Dec 2026 16:42:38 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AeQfIwlc7SuZ
Date: Wed, 16 Dec 2026 16:42:18 -0500
From: "Chris Mason" <mason@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-xfs@vger.kernel.org, exfat@lists.linux.dev
Message-Id: <1797455263.1.2.0@kernel.org>
In-Reply-To: <sashiko-outbox-273874@kernel.org>
References: <20261216185153.1450-1-mason@kernel.org>
 <20261216185153.1450-3-mason@kernel.org> <sashiko-outbox-273874@kernel.org>
Subject: Re: [PATCH v2 2/2] iomap, xfs: don't retry unaligned direct writes on -EAGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, at 4:00 PM, sashiko-bot@kernel.org wrote:
> This fixes a data-corruption and livelock bug on blocking unaligned direct
> writes.  Should it include:
>
>   Fixes: ed1128c2d0c8 ("xfs: reduce exclusive locking on unaligned dio")
>   Fixes: 213f627104da ("iomap: add a IOMAP_DIO_OVERWRITE_ONLY flag")

v1 had the first one, but Christoph said the real issue is b2a72dff85fa,
so the Fixes tag is on the gup patch instead.

> Should the IOMAP_OVERWRITE_ONLY entry under fsdax Writes later in this file
> also be updated?  It still states that a rejected mapping must fail with
> -EAGAIN, which contradicts the Direct Writes section above and
> xfs_direct_write_iomap_begin() (also used by xfs_dax_write_iomap_next()),
> which now returns -ENOTBLK when IOMAP_NOWAIT is not set.

fsdax never sets IOMAP_OVERWRITE_ONLY, so it can't get the new -ENOTBLK.

-chris
