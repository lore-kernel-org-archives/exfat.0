Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679220;
	b=wYCOyNpFIqk9REKYM9Mbth9PJg9HvxgzptB63lLXJq3vm73V11hFrJNdpapRmWJHYsLn
	 tnXU7L+ry/kAdt2DyNkSqzKrpfpsl8s7JZmbYcGFN6cbgylFbn4SZSwmFu58o2ZRsnPOz
	 AEHpej3mwKcrLpFiRGtzw1j3/DOkrpCbESnni27UPZrs6h2NazPQMRG8vJTul6hcVkNhM
	 JcNI+ycisXi3qx3CHkHxDB8QCJNRwJYOBka7SQ5aOK1Hwrs2kK7ZErxrKqTOGWYYy3QN7
	 0KJnzAZgx8VsljYvF6XIeNqK4aB99o160bt/9YOZOWjdXAVfxL2W7GDDR7oi4IP59Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679220;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RA9Y45Zz6UObQsmULvKRUFfIQ/Eh38h/vb3cU8XocKA=;
	b=xT8U485rV43PDjRnFa2sTOwq2/PovSEZ4QU47FjMJOqac1zIfUjm09UrZ4DelcA4at/Q
	 uFVyHCBDORE3zhfaK8Nus0R2eRT7XcmGuHEcrk0BbN4cuIEEpL9tSK6vAhuR2gdU2JQdH
	 8Bd/8fjxje16AxKx8gM6aB2wut9B8wWCDoUMlhiOATMHM/o2fu28JzZJbH94Oijj4xNZT
	 2AH66aJRfwEQP3c3e7SR4sRj100aCj0e8Okt4PSL71enGuIqv/2wz2hJ6nDCem5nYHDmu
	 le901phQ84C9CEntG4EMhHmsJrruTK4shNrU7/iUffN1zL63D3JR/e932+aIYuU6nNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYhOt3UX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91960606A31F
	for <exfat@lists.linux.dev>; Thu, 31 Dec 2026 01:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYhOt3UX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17CF51F000DA;
	Thu, 31 Dec 2026 01:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798679220;
	bh=RA9Y45Zz6UObQsmULvKRUFfIQ/Eh38h/vb3cU8XocKA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WYhOt3UXtpIsU588LUL37FhojsFgJ+WrG3Ns/7YXdwxLR16gqWgrl+cdA9TJECnkY
	 Nyobo1VMudbYv1FFobJpaIDOTO8yVGh4S7W5yf4aVtGPSJw8ZMkurc42NK3fCgBkib
	 ATBS3jIZZSUDK2vpRRJWZHDjcZ0HfKiSfPI2OJTmAzSXYWZRnuW5+se02TzrPLTnbj
	 t65PT5qklD4I8besBmRuZuYBp9orSpdX6eXNDHDu/wOy2sKVdJJQSBEBN8ZNN+j/6J
	 kXqFd5Thdj2hZJ5U2FqO9sXsjxt7k8/jDeFONvlPstTXN2B11P3rospHFjRUn9HcKC
	 vz1fsYmti3TCA==
Message-ID: <sashiko-outbox-293440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] exfat: support FS_IOC_GETFSUUID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qijun Xie" <xqjun0315@gmail.com>
Cc: exfat@lists.linux.dev
In-Reply-To: <20261231010216.255199-1-xqjun0315@gmail.com>
References: <20261231010216.255199-1-xqjun0315@gmail.com>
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
Date: Thu, 31 Dec 2026 01:06:59 +0000

> FS_IOC_GETFSUUID returns ENOTTY on exFAT because the superblock UUID
> is not set. Use the volume serial number from the boot sector, which
> is also the identifier that libblkid reports as the filesystem UUID.
>=20
> As on FAT, register the four bytes in on-disk order so the generic
> ioctl returns the same identifier regardless of host endianness.
>=20
> Made with an AI coding assistant, reviewed by the submitter.
>=20
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231010216.2551=
99-1-xqjun0315@gmail.com?part=3D1
