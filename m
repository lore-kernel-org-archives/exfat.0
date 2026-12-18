Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600026;
	b=QOndi9i19r8h2UzRYYPYyRDqOJvcC6V7NLINLHnk6dWQMAsTHEalOd9HZ08A6h3E9Mp5
	 xFpr8SZSMQ8X3IQv+VMjgiyhXgyBlTWbv9PNUyoStbKrCZPibJ7E269kwPPVak2aPBGk6
	 c5BbF5j40LoiSM3coxfdudnBu5qz8X2ey3A9GXTjZ4pYBkXzoNAcnubwVLaUo7dCEMAm7
	 LgQW683vH4WngcwqDv88QfcN8RFcfmZWHoaX2nlmouqf/qexN6ubDwSPUhpuGQjxeAKOU
	 K8jsOMGllhEysL+JP5YK5OlUSxLq8MBtovZPglJgIqF8dP/UiDklITZGRnAzC5MbhlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600026;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aIREgJqo+cgi+xtKfH36Y5wUwOm1NWLQbwiCxQDoZ0A=;
	b=U9vi4AEso99k7b5nYaSPfoP+VgWzQoc8TbF9Tzqnh5j3U7jFbKCzecrvYqAhzpzykJWR
	 3KcxhyYC+0ZQoZkuTmol8/mJHPKv4cWxT3Vc3kcoJgZzCrsu1UsKZ1M+Bvlv/iPUDGZtG
	 CYpIF+8VTZAcsuetHcoRFAATIg5UZBdAb8G2TNqeoPMfqi4MWMCVbY6cSqDmh2QnNoIFW
	 07IJxuHr9z94EHgYkcxRyr/DtTxA2ZtdugR5irEqHlU3pVXh18sH9WdmKSH/pk6MfsiFn
	 EOKjjNB7QId8AT5lPNQ2gzFaYlDIfbRu1WttfnBJzAmdIdyZ8RqE3KpEc0sU5jwjS/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T/cPgMF3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4EB606A32D
	for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 13:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/cPgMF3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 186CD1F000DB
	for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 13:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797600026;
	bh=aIREgJqo+cgi+xtKfH36Y5wUwOm1NWLQbwiCxQDoZ0A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=T/cPgMF3m4oiPp0s9fn+hXifVBrkQxGDApsy+thaTu/2y1tNcb0yFtQt1A9htLFMd
	 Uh20lfSlpYfilm+Y7t8C2SjTiYpBlQ7wlapiSG2EVGlE8Z3+qVH3zmZ+R6KCSK3QWD
	 PsUqmd1au8tNSxa9RF77tAb2t2Xf1yg5xsnNeqjWPhB9k2Avok67fq/eQbful/HNlj
	 eBc/qZLyFwbQxzjxvLiEZPJtgmoMrGKspZW5laYJqnXaR0Tk0G5czEhnK0MNqfu9rq
	 AOnPpV37w8xhVJwRy4jJOOqwIciHHCzJcRxG4RZcMAQLSQKEuX2WVS9OFtyyr1Rw9l
	 Af+Rr9vLL1b9Q==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55995a9ca3so262818166b.1
        for <exfat@lists.linux.dev>; Fri, 18 Dec 2026 05:20:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErECi+OnxkM8yyd38ti7IiH813J5TCmgjJ0XmDyM7ko8MkQr0kYh6UFw5SZECWgn6vmICDCI6A==@lists.linux.dev
X-Gm-Message-State: AB4q+uE5pZtGODGtqy+EfIrsbLTCMJeC+iSpgX5gcCla6XZJBIOpcOSp
	d/h63s3/zZNaVW0MF6LVR1mu9YW7TV5aESvSZj8m9Z2N8o8ajk4reRXxmgT+RXFfiqusmoP/wQz
	IouYzJWQmpFJ4phfqLDmY4LHPYJOqFsM=
X-Received: by 2002:a17:906:4fd1:b0:c55:ce7f:e2f7 with SMTP id
 a640c23a62f3a-c56a3532dbfmr397269266b.13.1797600024755; Fri, 18 Dec 2026
 05:20:24 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214055757.835197-1-shawnq1@163.com>
In-Reply-To: <20261214055757.835197-1-shawnq1@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 18 Dec 2026 22:20:11 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_8Utd0o1wehYxLgR1dCfRqc-j3BLAwhPnkmU-u9T7-cA@mail.gmail.com>
X-Gm-Features: Aa3M54pSnPUgkY2-UV_RGBM_k0OO9z2quVF30tDO2tKpcsX_5HW9MaBB_WGrOkU
Message-ID: <CAKYAXd_8Utd0o1wehYxLgR1dCfRqc-j3BLAwhPnkmU-u9T7-cA@mail.gmail.com>
Subject: Re: [PATCH v3] exfat: do not free clusters from vendor extensions
To: shaos <shawnq1@163.com>
Cc: sj1557.seo@samsung.com, yuezhang.mo@sony.com, exfat@lists.linux.dev, 
	Chi Zhiling <chizhiling@163.com>, Chi Zhiling <chizhiling@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 2:58=E2=80=AFPM shaos <shawnq1@163.com> wrote:
>
> From: Shawn Shao <shawnq1@163.com>
>
> Removing a file set that contains a benign Vendor Extension entry can
> free clusters described by bytes in the extension.
Please mention that this only happens when a malformed Vendor
Extension entry has the AllocationPossible bit set. We already check
this bit in exfat_free_benign_secondary_clusters(), so it's not clear
from the changelog why the existing check isn't sufficient.

> @@ -542,12 +542,16 @@ void exfat_remove_entries(struct inode *inode, stru=
ct exfat_entry_set_cache *es,
>                 int order, bool free_benign)
>  {
>         int i;
> +       unsigned int type;
>         struct exfat_dentry *ep;
>
>         for (i =3D order; i < es->num_entries; i++) {
>                 ep =3D exfat_get_dentry_cached(es, i);
> +               type =3D exfat_get_entry_type(ep);
>
> -               if (free_benign && (exfat_get_entry_type(ep) & TYPE_BENIG=
N_SEC))
> +               /* Vendor extensions have no allocation fields. */
> +               if (free_benign && type !=3D TYPE_VENDOR_EXT &&
> +                   (type & TYPE_BENIGN_SEC))
>                         exfat_free_benign_secondary_clusters(inode, ep);
How about checking ep->type in exfat_free_benign_secondary_clusters() inste=
ad?

if (ep->type =3D=3D EXFAT_VENDOR_EXT ||
   !(flags & ALLOC_POSSIBLE) || !start_clu || !size)
        return;

This avoids calling exfat_get_entry_type() when free_benign is false
and makes the fix easier to backport to older kernels where
exfat_init_ext_entry() also calls
exfat_free_benign_secondary_clusters().
>
>                 exfat_set_entry_type(ep, TYPE_DELETED);
> --
> 2.34.1
>
