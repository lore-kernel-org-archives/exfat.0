Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765042;
	b=qbABLZTgrMYsyYbGAgYFOIyzyDX4SHBjoWejrzW8H0ExqItYl0CIBP1Lsrb3OIJQgdT0
	 9R/R9sQGU+BcH3+x43jPqzqxg19N604YR309/q+rgl+2IzQPZmcDhA+cyZh6kJF82DCCn
	 aajihe2+zAEPChFV0swX+kOyS8gykY43HnQ3Ec0BvSD2O9DqmFyrPGir4+lpt9Pn9QhYT
	 LHKdTxMQDCUBlf53h0EJGS720jdt0xIoHiUzp75PpCeynoa8LzX6W6ENdbVU+icnp6ph4
	 RSnpBtvB10w6ngGXaZgKIwMczfJV8yyS4wA/0XvT/kcUQFDkNCfT0/9R9w87NYZeR3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765042;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=S4EnA6PNlgzdNHK5nQhxaNyeuDT0oun7g6c4pUQhWO0=;
	b=B6FJzKCejlg7qMsYAsaEj29gvM4k1eFHIQdzYIn7Q/q7sFwxB9iVLFcmUbo5iwBjN2eW
	 eG9V/iL3dLwMhjLwN6vJrIihr+kZUTuozpAfDS04WvRxAoVGlM0SqAmIHjwi2hx49XHfN
	 /Bn7icFTuUUrQ/SPIH1hv5RxXGVdiQyaiTLkpLTV2+Yz0WTmvTcqYW8J7xVsJP4M8Ti3U
	 CRVnRq2RGZo95iqJ6YXt/traTmkULq1pps9Dbcqsjgtagv5VwN9ZHBJaQcDqiO9vew0tE
	 uGYHtPnSpjyf6GAP2WG9OvI2XUUZiW6WtEKFO89LjWs9j5aLXnSxAzYZ7ePlNDrnMYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCL3Jb5z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F23606A332
	for <exfat@lists.linux.dev>; Sun, 20 Dec 2026 11:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCL3Jb5z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2922F1F000DC
	for <exfat@lists.linux.dev>; Sun, 20 Dec 2026 11:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797765042;
	bh=S4EnA6PNlgzdNHK5nQhxaNyeuDT0oun7g6c4pUQhWO0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aCL3Jb5zK4aZkz3RBtSNpNnCr/2xDiBuOsVh7RVeXqgXkzC/avplYoxFX7BeP950D
	 hVlN8v54NDuiPSUQmFz4Hb3AQpD2f8tm2V/keQApl4nmPrb7Kg9mzbvoRzdwaaRBtd
	 M/q1pyi+1X49eTUaGxFpsWeivxQcLwXFHGJ3u1MMmFO6ENT9UQ9uvIu6NepxT+qFhD
	 Ut3rNO04k0oDtq4jw9x3fth8OvKOUOpqa7laWvjuJ+SnBL8jIES4ZfIZHumF/kynGm
	 ueFB7dADnCNIQqbBwHGDiXZeq05n3JT841VWmGpFIa8BYnZuefA6IF9+LvOa2Dxbam
	 VIazUofLFc9qQ==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c598afac7ebso230008266b.1
        for <exfat@lists.linux.dev>; Sun, 20 Dec 2026 03:10:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEu99ytrovfMaya2vgUCjnDydTrHPnio7LvS+FS3HL6etL/RfO1ns2GAFxz1yBDeFtyvhl0Yw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFkKvet89HSEn/mlvKixC/HppugXtDNRplAJoSmM443T1QLipEv
	qVxJX5vtbRf8EU60lxDtiAa3twhVNEeU+I/1H8hjjrtKUXvA1QwwgcmdaDycj8hoGnWJc7EIPfO
	jhjVFyEk71FC8IH+39pwu0ijoUKcxJIQ=
X-Received: by 2002:a17:907:1c93:b0:c59:890d:92bb with SMTP id
 a640c23a62f3a-c599c694ed3mr217757366b.27.1797765040821; Sun, 20 Dec 2026
 03:10:40 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130014448.2114125-1-dedemorow@gmail.com> <20261219114659.83985-1-dedemorow@gmail.com>
In-Reply-To: <20261219114659.83985-1-dedemorow@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 20 Dec 2026 20:10:27 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9xD82vda8GYNrjX-=Ah898V7g=JQb_RboV1Qhh=Gr8nA@mail.gmail.com>
X-Gm-Features: Aa3M54pgAJyaTBbmE6im4MsVL1de61nHhM0k3ZHKM6lBvxW-vFwuCqAgG5ZFe-Y
Message-ID: <CAKYAXd9xD82vda8GYNrjX-=Ah898V7g=JQb_RboV1Qhh=Gr8nA@mail.gmail.com>
Subject: Re: [PATCH] exfat: add KUnit tests for checksum and entry count helpers
To: Andrey Zakharov <dedemorow@gmail.com>
Cc: sj1557.seo@samsung.com, yuezhang.mo@sony.com, exfat@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 8:47=E2=80=AFPM Andrey Zakharov <dedemorow@gmail.co=
m> wrote:
>
> Hi Namjae, Sungjong,
>
> > Add a small KUnit suite covering exfat_calc_chksum16(),
> > exfat_calc_chksum32() and exfat_calc_num_entries(), which have no
> > tests so far. The tests check that the skipped byte offsets depend on
> > the checksum type, that a checksum carried over between two calls
> > matches a single call, and the boundary values of the entry count.
> >
> > The three helpers are exported with EXPORT_SYMBOL_IF_KUNIT() so the
> > test can be built as a separate module, as done for hfs and hfsplus.
>
> A gentle ping on this one, in case it got lost in the traffic.
>
> Is there anything you would like me to change or check? I'm happy to
> respin it, split it up, or run it on another configuration if that
> helps.
I'm in favor of adding KUnit tests to exFAT, but I don't think the
current test coverage is sufficient to justify the maintenance cost
of a new test configuration and three additional symbol exports. Could
you send a v2 with more meaningful test cases and a clearer rationale
for introducing KUnit tests here, including what kinds of regressions
these tests are intended to catch?

As for your questions, I'm fine with using EXPORT_SYMBOL_IF_KUNIT(),
keeping the tests in fs/exfat/ as a separate module, and adding a
.kunitconfig file. My main concern is the usefulness of the proposed
test cases.

Thanks.
