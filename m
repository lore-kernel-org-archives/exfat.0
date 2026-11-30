Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997263;
	b=VCp1hxp5zcU0c3O5Sn+fTm/0lbhuyJfK2zTCDz51eDF4xUKly7VLbK3TfHqBhYumf/N/
	 SEKtnE07ySq2EVb3aD5HFrenxgWwwfpMhJ6g75AoeniMAzvShIC3j2QuT8R8s7mtsoTya
	 Ci5jXKgWuVYQIn7rBc+UnSXJ0rm7OqL77pi7dsuiNeTa4IH5pcnhzEO5DUypOI1RjpRv2
	 VIiI4bzSaxXGh6neqn/WgDR+rSUOFnz7R+HSAstiyxW5Xfpa+CXuFVp9j6yew71dG7KXK
	 VvL5ESvsl1MLxSNFJz4vOjfplXDxlxdPa3uCS9ywR9cPuyRGQ60IhvMwBrTJBNX7BXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997263;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wf/vqO7/aI613Z8ZYVyRG/lbsZWSuiasmgPjxLRYPJQ=;
	b=L3569qYGY83xBZgTCc6WdoZU+sPjI7Y8aIHr8RQYSm/6JOAJCZ/WUc/mrdCOhtyK5t7w
	 ybLcSgCZiXPyPP+xcjOjmpzBPYqY9sJYPPOkFQs/QS5tF7TMWWTZ3tPMBKxb24E3hCUOR
	 xgjp7zvVbDGrgLzim+Uo8iPzGNO34S8U5BUJyd0sv3YS8wysz9+4BjwDfPZ8WB1ONChZp
	 ZuP/sRlc/5E17JGMa1dHwF18kXcFNOkyR7WUbf2hNIxRACcXnqnh/ui+pOQjAaPednN3W
	 Tl8TqpEkHl0DOlPhYFgdneS1b2zL8MDCi713ZIFvL7rtUsvhuyXakPh/ehPw6+c6RcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgVnA2f4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A7E606A31C
	for <exfat@lists.linux.dev>; Mon, 30 Nov 2026 00:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgVnA2f4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1FEC1F0089A
	for <exfat@lists.linux.dev>; Mon, 30 Nov 2026 00:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997262;
	bh=wf/vqO7/aI613Z8ZYVyRG/lbsZWSuiasmgPjxLRYPJQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SgVnA2f4gmufVvt5GWq2xL1/Yc7/SFmnYDMjj9XuGHx9QUGgY19udF8Aji2sisnI4
	 QC5s7kwnNG9quplnML2FMngIFfvT6W/oBJ/JkDr6igTLH7O+mzrJ0uJMzNUXwQRfT9
	 pfsiVLxc6SxOP7/Pg6V9mOX+M8JSICWnsJ5Qcbv6BRUF0jSlSyfY5Pr3MiRKCKIfeM
	 tzYNls6zThavAUyw+4XBytOqpBIe3+2xPTJ1BFFfzDpPzix2gc1hxiN6KN5Pvj4F/9
	 MaBMDy2vpxgel71BBdQSv3Zpz//DF2zVKndepTuVG4sz13CpkkyyOxSOfjw7v3Q99B
	 acCmveXpU4haQ==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c511c0e2826so1133938666b.0
        for <exfat@lists.linux.dev>; Sun, 29 Nov 2026 16:07:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEtoUDzYXBoodf5kDjHSW6vtipUemwgZdoTNNkNs5lD6dUB0BbPGf+cO1vG+QO8purKO4G9oQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/qf/x8NSl8zVKohh8soJW2s09kxS9ZM2d0nKWpy04Ntu7Bn/kT
	dYUZweq1B1ELjCGKgvKdlm+sd8rA2x4t3AJbue6OqfIVWC7+QGXv5ZBR921pSVVsl9l3ZpJgGk+
	CdzGCu9twlqW9/qpXUBz8cawb/zd8idM=
X-Received: by 2002:a17:907:d01:b0:c51:8f06:99c0 with SMTP id
 a640c23a62f3a-c518f06aa3dmr1481152966b.25.1795997261347; Sun, 29 Nov 2026
 16:07:41 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129135309.80871-1-bugs@stellman-greene.com>
In-Reply-To: <20261129135309.80871-1-bugs@stellman-greene.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 30 Nov 2026 09:07:27 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-5+dBHQRUF=k+Uir63Bkb2DE5nukHpSPt8CK48-FKC-Q@mail.gmail.com>
X-Gm-Features: Aa3M54o8dmoiyb6khNize_avU0z-nxIqZcXWR61tF53M_yN9Y8hzxYevdfOLTz8
Message-ID: <CAKYAXd-5+dBHQRUF=k+Uir63Bkb2DE5nukHpSPt8CK48-FKC-Q@mail.gmail.com>
Subject: Re: [PATCH] exfat: reject cluster counts above the exFAT maximum
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, exfat@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 10:53=E2=80=AFPM Andrew Stellman
<bugs@stellman-greene.com> wrote:
>
> From: Andrew Stellman <astellman@stellman-greene.com>
>
> exfat_read_boot_sector() adds the two reserved clusters to the on-disk
> ClusterCount without a range check, so a ClusterCount of 0xffffffff
> wraps num_clusters to 1, and the FAT length check that follows uses the
> wrapped value. With a crafted 64 MiB image, a read-only mount got as
> far as the allocation bitmap size check, which reported a required size
> of 536870912 bytes, before failing.
>
> Reject a ClusterCount above EXFAT_MAX_NUM_CLUSTER before adding the
> reserved clusters. This changes behavior for images with a
> ClusterCount above that limit: the mount is now rejected at boot-sector
> validation.
>
> Tested in an arm64 QEMU guest with KASAN: the crafted image now fails
> with "bogus cluster count", and an ordinary image mounts with and
> without the patch.
>
> The issue was found by Claude running Quality Playbook, an LLM-driven
> code review tool:
> https://github.com/andrewstellman/quality-playbook
> The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
> Claude Opus 5.5, and both were reviewed by me.
>
> Fixes: 719c1e182916 ("exfat: add super block operations")
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
Applied it to #dev.
Thanks!
