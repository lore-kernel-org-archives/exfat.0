Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204564;
	b=cv8jPcj4WMdHXZK4WiRO7ua3rV3OYmW78/SvNNz8AY1LUVmXtMGEuM4xq/vE3xwAHjFq
	 bMQU4V22R5NSXR4bM1Puz0Y3AwbAZIkEJcHEzzgPanEnPbmEJnyB+pWpzm8MLwXTdJQis
	 RUDCRe8Hp4oAvQNszbTdAQOLmBk6epGyIjk6IMgVMXWcbV+OoRZxbZV54WhFYhR0iPVCx
	 XIhJUcakbZpw6cytrM8c3x+ttg8ALf8XS8PIBzPg3XubflNFakrfmSgd7W+Zn6BsKGRPs
	 3MHgvrCZSTNgHFaCYqKMrHQpklTKBzbIoHuhoY2jU6Lj+nvfdzMpE4pPV9bXKOIufTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LbaDrnkDkqEhTHpMqehqvLxN2Txj3M8S+YibRbDk0Zw=;
	b=ej+K1Nzz2gTAAzSxvDDARVzm5Tg8fyvvu1USPgEm0dVTpHV80LPLan79zBt59buzDUtk
	 Zw8jhaJQvYGQn+I5hSrVZ3gikXvWalwS6lvJ2E7T58DWuJNF/6Ksi/4hMzbj1gToQ+91L
	 GKEUbXDUtS33o89VotaNaxEDKpoRVOUkTICV2ldn5TSp6uSo0PF2HFtfmfro7aJMneNEV
	 BO8WROcPGYbz8IYKwKo7RDswGcMMKH93bY8wtQ4v3NS+i2YTJ/NepN3vHM2ABkMlMjhrb
	 zWLrguPY4hM/UfCqnuvoyz8XIDEg+nc4E7y/VqKnG4AX8dNaIu1vftTbiS0yifzooOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuNEwXZi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD3F606A31A
	for <exfat@lists.linux.dev>; Fri, 25 Dec 2026 13:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuNEwXZi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF8871F000DA;
	Fri, 25 Dec 2026 13:16:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798204564;
	bh=LbaDrnkDkqEhTHpMqehqvLxN2Txj3M8S+YibRbDk0Zw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FuNEwXZiRNgly+9vDPgMH2S8vsxspCz8Yqlbwuc2aZLft24+LrvPvHjLk57j/5iZQ
	 13mrkkfS8tLoFaU7M1n+eW3kLNDv0rFokwHZaSyQjTke7QpRGAlqZ9KqNEOUGUZuKx
	 8kwPvIUp0PxgmeYB8pn6E+ij1jCDkHLfUR5HlgNRCURjgAkk/hhtJUvZguwWsC3RgA
	 3eKu+9T4An+ZV19RIMaHY6901cy4G4h4PR6jGvzJnAjRId/mbL5ooWqH4ErIZ7PoWF
	 X8ctNUjVhMeNz3AhnlN30x0ApAhoSa24ngZ7AeMpWkKr+M9wdSySSl9OtVXAwmlfnJ
	 qfmWfeAuKAzzQ==
Message-ID: <sashiko-outbox-288266@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] exfat: add KUnit tests for checksums, timestamps and
 names
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Zakharov" <dedemorow@gmail.com>
Cc: exfat@lists.linux.dev
In-Reply-To: <20261225130613.391157-1-dedemorow@gmail.com>
References: <20261225130613.391157-1-dedemorow@gmail.com>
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
Date: Fri, 25 Dec 2026 13:16:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] exfat: excessive stack frame in exfat_nls_roundtrip_test()
- [Low] exfat: repeated order-5 contiguous allocation in
  exfat_test_init()
--

commit b495d498e706d27f0370dbb76cf42852ba40b4bd
Author: Andrey Zakharov <dedemorow@gmail.com>

exfat: add KUnit tests for checksums, timestamps and names

This commit adds a KUnit test suite for exFAT checksum, directory entry
count, timestamp, and UTF-8/UTF-16 name conversion helpers, exporting
those helpers with EXPORT_SYMBOL_IF_KUNIT().

> diff --git a/fs/exfat/exfat_test.c b/fs/exfat/exfat_test.c
> new file mode 100644
> index 0000000000000..e82684acdac16
> --- /dev/null
> +++ b/fs/exfat/exfat_test.c
> @@ -0,0 +1,332 @@

[ ... ]

> +static int exfat_test_init(struct kunit *test)
> +{
> +	struct exfat_test_ctx *ctx;
> +	unsigned short *utbl;
> +	int c;
> +
> +	ctx =3D kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, ctx);
> +	ctx->sb =3D kunit_kzalloc(test, sizeof(*ctx->sb), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, ctx->sb);
> +	ctx->sbi =3D kunit_kzalloc(test, sizeof(*ctx->sbi), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, ctx->sbi);
> +	/* The upcase table is indexed by a 16-bit code unit. */
> +	utbl =3D kunit_kcalloc(test, 0x10000, sizeof(*utbl), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, utbl);

[Severity: Low]
Could this 128 KiB allocation for utbl fail under memory fragmentation?
kunit_kcalloc() wraps kmalloc_array() with no vmalloc fallback, requesting
an order-5 contiguous allocation on 4 KiB pages (above
PAGE_ALLOC_COSTLY_ORDER), unlike exfat_load_upcase_table()'s kvzalloc_objs(=
).

Since exfat_test_init() runs as the per-case .init hook, this allocation
repeats for all 10 test cases even though vol_utbl is read-only and unused
by 6 of them.  Allocating it with kvcalloc() and kunit_add_action_or_reset()
(or once in .suite_init/.suite_exit) would avoid this.

[ ... ]

> +static void exfat_nls_roundtrip_test(struct kunit *test)
> +{
> +	struct exfat_test_ctx *ctx =3D test->priv;
> +	static const char * const names[] =3D {
> +		"plain.txt", "Mixed Case",
> +		"\xc3\xa9t\xc3\xa9", "\xf0\x9f\x98\x80 smile",
> +		"\xe4\xb8\xad\xe6\x96\x87",
> +	};
> +	struct exfat_uni_name uni;
> +	unsigned char out[4 * MAX_NAME_LENGTH + 4];
> +	int i, lossy, ret;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(names); i++) {
> +		ret =3D exfat_test_to_utf16(ctx, names[i], strlen(names[i]), &uni, &lo=
ssy);
> +		KUNIT_ASSERT_GT(test, ret, 0);
> +		KUNIT_EXPECT_EQ_MSG(test, exfat_utf16_to_nls(ctx->sb, &uni, out, sizeo=
f(out)),
> +				    (int)strlen(names[i]), "name %s", names[i]);
> +		KUNIT_EXPECT_STREQ(test, (char *)out, names[i]);
> +	}
> +}

[Severity: Medium]
Does placing both uni (520 bytes) and out (1024 bytes) on the stack exceed
the 32-bit CONFIG_FRAME_WARN limit?  Both are passed together to
exfat_utf16_to_nls(), needing at least 1544 bytes against the 1280-byte
32-bit default (1536 on Xtensa), which breaks CONFIG_WERROR=3Dy builds.

exfat_nls_name_limit_test() similarly puts uni (520 bytes) and buf (514
bytes) on the stack.  Allocating these scratch buffers with kunit_kzalloc()
or embedding them in struct exfat_test_ctx would avoid oversized stack
frames.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225130613.3911=
57-1-dedemorow@gmail.com?part=3D1
