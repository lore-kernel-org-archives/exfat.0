Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979605;
	b=ncq7wewIA/U/dmHhubx/+cxgzz8vG+Oz2txOuCjjH7kZfQrFYvc/mwMLNq+iSCDVWbfa
	 X8L1UHPrAvyIDxo+lgIGBQOT8Pe1GABn4wwI1kgCm9/zTa9B2/pvk0Gf0zlPEWDvG/37q
	 SS8eURp/VnDkwxIVrV8MHMJOgLcHwjMUXmqQXBo64Doib2D9oTtTALFaxLbdJSLE0188k
	 p+jPGlaZoSrmX0lYXzhpe9auhGEbfT3+vayZMI0xrR6SNq3ofta4dgO5KV4x+JingVrYO
	 YoRupBOLEQ9BxWNk5MkfsIFephIahY8zKw4oiHhll2HIVTQpmOWhJXrN1cW9HoxOOxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979605;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=N7Y3HnGQaVKBzXpkzxX380scXPc8uC9681vmEX/7v6Y=;
	b=GiRqyz3EFDB1b54ps2uhIxY0HVY900mUgdeekVJS0719rvLt8UvDrwGiL4aeKnRsLT7w
	 ZhZiPmzhX+4ZxWaCfPpFqiwtNxT4EAoocAdSW04Q2flOZL7KjAe4OqyjoXUFOf59CYxVv
	 FV8RADzhS5h9MeyP3LinBIza2FOAUNVRJGDlnUdIUqRGY7ckfBrEpEYReeoziB+0CmpcV
	 R0Nts39yqQdQkvENkSV7vlbMsGuJaNGVqkCZdBOwm8YzFsJGzRklz91z0Ow9s1VSlQ1Fj
	 qxcQo/z0Ye6K8YajU5hjbNJsmDsmvvlDni4EcGKuE0ZqbpSv4U4iCJZpZwCFMPSqncg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouSocV9b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DB5606A33C
	for <exfat@lists.linux.dev>; Tue, 22 Dec 2026 22:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouSocV9b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA77E1F000DA
	for <exfat@lists.linux.dev>; Tue, 22 Dec 2026 22:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797979604;
	bh=N7Y3HnGQaVKBzXpkzxX380scXPc8uC9681vmEX/7v6Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ouSocV9bcXC5K8Pch031Jvv//FcGHrHNQkNTPh3asx1sza3GYbHYIdbQPEMs/8Ef7
	 fXov1RDuxgFh6gw7tWfgQ1aQ/fSQHvq29NqflC4PycthNVaUI4nDMpCydJCpa/TeeL
	 oqVOjRqTI9K+cjeNQEnbP50HdMcgv9gzhNNykf8ymT6bA136vg4i00eD+sAPis83MI
	 COCfk9GHPzMvf2AYtGxbz+q53yspcrOf0xth5bbMyO89lDbWcNraYr9seZ0GQ5imip
	 OaxxVYhYAmvC6Khpij76zSST8BSlpp1l4Vn9nZt9InsXOxJxL8YF+cTIyqp+UyDLlo
	 DpSJZcmBQ9weQ==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55abbe80d3so201016066b.3
        for <exfat@lists.linux.dev>; Tue, 22 Dec 2026 14:46:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFsT34E7AY1G8w+3848IyJPBQS4pbHT5/VbEq/NRA3o2UQxRpMhtb+6tQRVDdBScjwOg4jslQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGCaGj9XfyG8AAsF5JQ2mZ5wSt8y0MSuGpvr6Ov4xnD4T0mlS/S
	ppk1MTdRmLtLrU3RgZxXbNnYbjrAa12wO13jIaVWXcsRxX9VmeXlUloHOUIC2m2Rqbazv40k73Q
	qc1NFn/cH8kdSbyHZloqaJywKksaeREc=
X-Received: by 2002:a17:907:daa:b0:c51:f492:3396 with SMTP id
 a640c23a62f3a-c59ea8193c2mr254547866b.19.1797979603459; Tue, 22 Dec 2026
 14:46:43 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222111626.216745-1-shawnq1@163.com>
In-Reply-To: <20261222111626.216745-1-shawnq1@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 23 Dec 2026 07:46:31 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8JSQkRfMNPjgD7H4oovA+z-LgJfUAGScvviULZB6yFiw@mail.gmail.com>
X-Gm-Features: Aa3M54qLCfZTQI14-wZ8fduPuiTpzp8GaBUxc27oAcp6o_8ZsWf_Jdb2-T_UTfk
Message-ID: <CAKYAXd8JSQkRfMNPjgD7H4oovA+z-LgJfUAGScvviULZB6yFiw@mail.gmail.com>
Subject: Re: [PATCH v4] exfat: skip vendor extensions when freeing clusters
To: shaos <shawnq1@163.com>
Cc: Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, exfat@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 8:16=E2=80=AFPM shaos <shawnq1@163.com> wrote:
>
> From: Shawn Shao <shawnq1@163.com>
>
> exfat_free_benign_secondary_clusters() interprets fields in a benign
> secondary entry as a cluster number and size when AllocationPossible is
> set. A malformed Vendor Extension with AllocationPossible set is also
> classified as a benign secondary. The AllocationPossible check alone
> cannot establish that the entry contains allocation fields: a Vendor
> Extension payload does not describe a cluster allocation, but its fields
> can be interpreted as a cluster and size and clear unrelated bitmap bits
> when the entry set is removed.
>
> Return early for Vendor Extension entries in the cluster-freeing helper.
> This keeps the protection at the point that interprets the allocation
> fields and preserves the existing handling of other benign secondary
> entries.
>
> Fixes: 8258ef28001a ("exfat: handle unreconized benign secondary entries"=
)
> Signed-off-by: Shawn Shao <shawnq1@163.com>
Applied it to #dev.
Thanks!
