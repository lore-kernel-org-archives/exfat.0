Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796628981;
	b=J4ZF3z9dwTd4+tXNOE7jRBPcAkC18h2rGroXseNDDMUiARXQTSrhcLYQ+m+e4PDNJkaA
	 CIq1ty9PXrzFaeTMsR4XYD+bdcc4509kKGSMi4wsPvc8EEo8OWAyAtyBFLEV7ZDTJZ17m
	 COJ0HQlAEThhXCvJjKRhQrQJJOoDc3hRQYuOW5cb0BBjLVaKjssgOeRxv+HBZCwS4UtfG
	 eH0J+wlDgyAQKARMmGUpq7nyCcbbYsDVE1MUI8iNUe0bqjWDSYr7WaGNxmiYfAsx1YU4R
	 bhVUzQ6sGsWUiXoPno4gvyUo7n+b346it6Qy7cX5WMKRopAIj4fWn6zgsWi8FXjtpDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XYBLd6eHAmmAUR5aaJr38zKmiiaDTDycJI4+JTWEzMc=;
	b=ImfrLkIX9OW9xkAnGFBI4bRUoPQe16uPnFt6JqfCqYCsEisNVRINcntoMrzfonIuF/U/
	 0cKsRxclw1on7W+KXd+R8uDFlKZrVeHwcIfL/US25VaCANk6CCLw5JJ831Ry+2sflCAMh
	 QucKg1tAiE5vvaisMGPHdhcgp45SzstxSSaxL4gMNy3HdOUq0y6X8uliWAYGGxs42i7xl
	 3rAs/+T1GJCdHPp1jsDOYY+0VmZk0DLPFhrTrRWWWi/YVNMZpRt0777L9Px8WpnpCYTwk
	 gbwZo2Dx01cAd86XX37zf5KNCu3GTfjoj1MV+LEriCu5i2KvLoimWALesPcFTCwmFMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIbAW08u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA34606A32D
	for <exfat@lists.linux.dev>; Mon,  7 Dec 2026 07:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EA34606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIbAW08u
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c17ef1e18cso2116294e87.0
        for <exfat@lists.linux.dev>; Sun, 06 Dec 2026 23:36:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796628980; cv=none;
        d=google.com; s=arc-20260327;
        b=cJeA7Ub7+33/KhqtyRkJv84eXAX87QunQSYN4v7zKHT/eYvQ+/ts3Q9FEazeIBdl7H
         KmRkIIVdVsz61no97ircc1XdUJDgiTZNmdqFR8C21iwU+MlO4qVPa2YQxy/MCNNn+sYg
         /jlUuwMmAlc9443CZpUtqXXvF8gUxvpSx2gnKbCq8U1peKCrdsOOBDDCDvQSHKIuGW62
         s4WdzUKsrnU8X6OqGqH0tWdLmBfU831iGfPAL+7f7uqCKqpd7UIYN3P1UOwleHSFL380
         +tJfq8b6pJ7Wuh5GihdHablBqvjGESZ8Qv7uQ2A7bK9Pvi0O/ezbu48FMGNqDLRyxZhN
         m0yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XYBLd6eHAmmAUR5aaJr38zKmiiaDTDycJI4+JTWEzMc=;
        fh=mIyGesAEI2rOQeQM/DF7MyaXShy2dv8w4FOFSu7TjV0=;
        b=IyqsBQgVxckFMK6/UAWjI5XzzXG678IAUzeAh5j44wz4KC9Z6Y8sHytJ5D2pvvYn5G
         7+TD5PlUBnmllnq+7UByRdY9phlRhtklTnDteB/D4qNGy+COBLKGVSUH2Qared0EqNFL
         gwO3z5bBwnZosHHpeeStXhc10YYZzSyJy5tNSr6QeZneZloVCESjzQfQg/9K5jXgf+96
         wkFaulsV+pIeJl/gFrO+mKSkvXnfbxMHxW7gVb05WAqnHHSDIUXLmpf+DUJQlHck/ZOr
         RkQmPafXkJdJRFUDvkJeSS7jMiMIIEPWgQIoLK7SniHbQgUq6k7Okd+mqkwuZL2PJ+Qs
         Omng==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796628980; x=1797233780; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XYBLd6eHAmmAUR5aaJr38zKmiiaDTDycJI4+JTWEzMc=;
        b=EIbAW08um5BTYnfcDFKnEVbWOJdrgIbHnHzW6oAFR3qjl0IHa/WH/sMxDw3YO0ogKx
         Gh2qUL10uiVKjmX+J3fHVzVQLGfhPWIziocIfiBVyRoNKUppZvWfBoUM4yvNMm6LXQCJ
         nlBsII0t5+eqNXQApQDNtbk+yamgSX6HcSZawDlIOHwMbUPU83+oph9Uf/pFMt5Eobjn
         73BtQUgqJHwUQw6Lw0KOUBa02R48eIZc5O/jRW94HeQQKPhf+vuYm4hmRyjnTIo2BKyq
         gCELhjY0PkjoBq+PjqZzKQFuWMVvD+eeyzm3+FQhxf3LC81WrF0i6bjjx1ZSz7JCNFEx
         MuUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628980; x=1797233780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XYBLd6eHAmmAUR5aaJr38zKmiiaDTDycJI4+JTWEzMc=;
        b=yc3tl1Qc6X/SWdS6Vuy7P1btNtA5RwFF4QLqZw18G2c/Lkm30YL+IWMmqiWEmezVdM
         eS92PojBYTRyu1p7PY8eIXHjgWGiMDvJSw4AyXm9DLmp4adfo3ooqIaR3qdPyKNNiEcq
         grqcJpfH7IwtSLllPB0lHp4OGEMdgNcRzT+193Rc4Maw6B1OEnP5QAJm1QGeiqm5wI/9
         AaNE1l9JHjGn1sD6ZNNaMS/bFsMiZWmWECBg8htnsn4KwRsMS1DM/QNHNHRWTz4y1kh0
         WTeAOKXwdArBssKSO62HrAfjJzVBaYqRCctriGjk+/wwByCTw9pdCV3v/+kSqDg5Xcwf
         EHnA==
X-Forwarded-Encrypted: i=1; AL+hErFRiGPsywfqZzf09oV3GNZS7Z1bsGSrAN7pKe2rN+pVQ1JxS1sIuZ0wNDsxdagRnN6dObowig==@lists.linux.dev
X-Gm-Message-State: AB4q+uFeerHaedI45fvMSiR7hLxXUdEZrOyhdHGXpnv9sjpbxb3WG5f/
	46sUzRACPAwn5i63qBqr8oeQHHzRxswCGAg0EX1PesaJ1BuZSga7rtFqVOC1ukvG6ZOvTstF8xN
	41PE2hJ1sZWjOeaSJFZKkn8jI+P62BL0=
X-Gm-Gg: AZFdTZcDWRBdSkmh/iD2eYBTQQu/f3c/R4jJxZkvGdF4ZP+seQ3WTEwkQQO+feL/6MF
	M+B9066vmzLdR74NG3NeZ154wSfiZS5NPq9fBrdxH4LlWDQHuzQxql7lKNxQVFsNYGedpINDuX0
	fKfRU9QS1KL5RjxjdZsIsUjlpBybpk2XKBMMk8aqI1h56f/VH6OX7zZaDaWCYzNMVRWHipu/9tN
	dC8zynihDGS3CviK1wVQzlYjSDtu57DwdnwohspcUDF3dc8c7gesUXRELnMdRXjUlEFIUUPW+L6
	uiWsQpe/w0eOTiW19QfAW58eZ75jKwT3BkzU8jKvydxoMp5qwd/UHB1x8siE2DWKXtpmCjDB/zy
	PPzEUOlTGgYFjlbWZTxxpDanijU7HgPJCnwbdMrvuFEtJzjRWqW9zqn/Jpl/RUR+Hr7A1lY6YT3
	Y422mGdf17svEoDrEISg==
X-Received: by 2002:a05:6512:1245:b0:5bf:c619:b088 with SMTP id
 2adb3069b0e04-5c386161b5emr2214366e87.20.1796628979515; Sun, 06 Dec 2026
 23:36:19 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <c08193a0-6488-40af-8bed-ba81e016695f@dev.snart.me>
 <20261204141812.2939068-1-anmuxixixi@gmail.com> <20261204141812.2939068-2-anmuxixixi@gmail.com>
In-Reply-To: <20261204141812.2939068-2-anmuxixixi@gmail.com>
From: Hyunchul Lee <hyc.lee@gmail.com>
Date: Mon, 7 Dec 2026 16:35:41 +0900
X-Gm-Features: Aa3M54rnD8REyFKVcF3nvJAGEUsT1j50826Zqu9Ja84tQxKqJ_Df9cs4NAJROIU
Message-ID: <CANFS6baqF6ix7FukKQhwrxe0GTyAX4+iydK0-RRvArUnmsykQg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] fsck: detect case-insensitive duplicate filenames
To: Yang Wen <anmuxixixi@gmail.com>
Cc: linkinjeon@kernel.org, dxdt@dev.snart.me, yuezhang.mo@sony.com, 
	exfat@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yang,

2026=EB=85=84 12=EC=9B=94 4=EC=9D=BC (=EA=B8=88) =EC=98=A4=ED=9B=84 11:18, =
Yang Wen <anmuxixixi@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> exFAT file names are case-insensitive, but filter_lookup_file() compares
> them with memcmp().  This makes fsck miss duplicate names that differ onl=
y
> in case.
>
> Keep memcmp() as the fast path and fall back to the volume upcase table.
> Add a regression image for case-insensitive duplicate names.
>
> Signed-off-by: Yang Wen <anmuxixixi@gmail.com>
> ---
>  lib/exfat_dir.c                                 |  26 ++++++++++++++++++=
++++--
>  tests/duplicated_name_casefold/exfat.img.tar.xz | Bin 0 -> 3808 bytes
>  2 files changed, 24 insertions(+), 2 deletions(-)
>  create mode 100644 tests/duplicated_name_casefold/exfat.img.tar.xz
>
> diff --git a/lib/exfat_dir.c b/lib/exfat_dir.c
> index 9b63b04bef5a7355e99858ba4bf76907ff170622..bcea7f4c10e778043be8aa01d=
a4d0d596b343740 100644
> --- a/lib/exfat_dir.c
> +++ b/lib/exfat_dir.c
> @@ -551,6 +551,7 @@ static int filter_lookup_file(struct exfat_de_iter *d=
e_iter,
>
>         for (i =3D 2; i <=3D file_de->dentry.file.num_ext && name_len > 0=
; i++) {
>                 int len;
> +               int j;
>
>                 retval =3D exfat_de_iter_get(de_iter, i, &name_de);
>                 if (retval || name_de->type !=3D EXFAT_NAME)
> @@ -558,8 +559,29 @@ static int filter_lookup_file(struct exfat_de_iter *=
de_iter,
>
>                 len =3D MIN(name_len + 1, ENTRY_NAME_MAX);
>                 if (memcmp(name_de->dentry.name.unicode_0_14,
> -                          name, len * 2) !=3D 0)
> -                       return 1;
> +                          name, len * sizeof(*name)) !=3D 0) {
> +                       if (!de_iter->exfat->upcase_table)
> +                               return 1;
> +
> +                       __le16 dentry_name[ENTRY_NAME_MAX];
> +                       memcpy(dentry_name, name_de->dentry.name.unicode_=
0_14,
> +                              sizeof(dentry_name));
> +                       /*
> +                        * exFAT file names are case-insensitive accordin=
g to the
> +                        * volume upcase table. Keep the exact comparison=
 as the fast
> +                        * path, then compare the canonical characters wh=
en the on-disk
> +                        * spelling differs.
> +                        */
> +                       for (j =3D 0; j < len; j++) {
> +                               __u16 dentry_ch =3D de_iter->exfat->upcas=
e_table[
> +                                       le16_to_cpu(dentry_name[j])];
> +                               __u16 name_ch =3D de_iter->exfat->upcase_=
table[
> +                                       le16_to_cpu(name[j])];
> +
> +                               if (dentry_ch !=3D name_ch)
> +                                       return 1;
> +                       }
> +               }
>
>                 name +=3D len;
>                 name_len -=3D len;

With this patch, if root has a regular file "lost+found" but no
"LOST+FOUND" directory,
exfat_create_file() returns -EEXIST. So rescue_orphan_clusters() exits befo=
re
any recovery.

--=20
Thanks,
Hyunchul
