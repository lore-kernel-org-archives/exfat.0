Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262836;
	b=GQCz6VEpiq8slVSD2j+ENKrgVy7beXBKfxy3OyT3jnmz+LqNflnah4LK88wkWlVKPlxY
	 WCpl1tja/67xkctKOw7rx7khy5S6rUllImSOd8LfPQNrqo1Na3rR+p5VdZ2DjVX2pfXbu
	 umHvFebP0eOiewZNFkhB5gXP5NAIlGwQ2gM75nv5MSugHhbd16yAiLtTyn6LKnunvlXND
	 fIjkrtGdaGL1C3xktaUYrQD1O6z5a0PP0pKGixFUFOxtD2LaVPc5ZcuUm++gZM8LXVcsV
	 HcIyRFHJwuP8Ythcb5y0Ra29g3a1fwmppLZ4Cm5QbPzaAmd4sC0LuSOmnO48hsoTG0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1glLMC3Aza3u3c7GB0VKrRG3PMgFFUHWoPw125Eo9js=;
	b=tEGqXPM8M2u30EPFyoJZj/niSZKUl4tWcSKTC/TmRcS/youTfZkXIuxQRJzZd+18zCjm
	 iqPpTrdHpYI0qCTum/5YJAVt7RangdPtPUhWwg4nZOfftEwBZocfrSNbyZJb/nIOqjbX0
	 XiNjayt1muMRsVIeDkGurZuOFEP33fQkE0pQHWZHv5f9SI3AzuRGAtZDUEX5x1zRtkixp
	 9/XlrPPVHpanhbl6tBImgkXk4YHaDgTFWy/+48oEcc1thUaHhbX9jUcOLlcfqEP23m3j1
	 ZagvN138A3DcLYzdUIv/RcWuJbPAG5K1zSZj+dHftXOqNL2DNKA1btnu/cTyGReUk7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7PjScGM;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C57606A31D
	for <exfat@lists.linux.dev>; Mon, 14 Dec 2026 15:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7PjScGM
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so2368536b3a.3
        for <exfat@lists.linux.dev>; Mon, 14 Dec 2026 07:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262835; x=1797867635; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1glLMC3Aza3u3c7GB0VKrRG3PMgFFUHWoPw125Eo9js=;
        b=p7PjScGMw/nLfisnfyeo0rOpXfhBQ1CE27AvkT0pYAQEI95l8AQyLGitFTS405UE+y
         H6uVEHA+8FA8WOxppCRIqYJwEUVBX1UKQEL+FTXqqZyGH+Sl7OLm0JcbEDiE8SbgGps2
         fIXQJMfmUxrUBclj30GcTiPSSdhJcB/5tqHuP8gMcU2mq4KUqEprsdn6lVYSS4OSRG1M
         PT1Efxn6pSau22dhMFKC65GT/cXe9N1T55FErXi+5JA/+Zq/pSRVkRolIlR7pwE8q7Fj
         xXshCJcdhxc0obpQeOAIZ8F6Dh7XeFe8xI+jY7uhY/cC6QjgYTVWCS7i7cse3hL24Fcp
         /6cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262835; x=1797867635;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1glLMC3Aza3u3c7GB0VKrRG3PMgFFUHWoPw125Eo9js=;
        b=ytH+MTDoHCHKU+LLg5lg40+JJdvepHMNWbPBYbfTfTS2YIP7CfP2KqnSc8QYrth7qC
         i2Z/Uf+iOwiVbk6tBPpPbC8NyfSiTN6ms7Gq4tK7zhhYDyU8UdKWD4daxQUzdEkXBRBG
         v0mN0Bc70GekVOqR7G//4jFjc559zvJPwWtUZTAKrjYUcmz0SiPTCkfi2XMRXVVLxsSn
         j3ID5ZQ6J4ozcnsmjWZfZhnYiQXgv+Fis69tt8jyhOqXN8iYlO3FDMcLWDU8VKl0ojfK
         Tlh7tCUfN7uNGbDJx4pRDOxvWrPikrfTQCLEFEl3Xepqm9RMoOMgyoXKTi7Wv9ElatqW
         MuDg==
X-Forwarded-Encrypted: i=1; AL+hErGXjUNi1EIi3LpfG/6bK1hY7wPoSYrPS9krUVu1/R+9y45O8zaV9v3MvK2t5HWkoCGb/H7wMw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHr0P1pPoW1/zrWIaiKY14mVJs0st7gcsokrsokTylUtV4D1q3i
	uGcHPCQILAtRu1bl8PykBTmbNK7/smHxAuQ/cPAABKCFvvSbbQYpfCBr
X-Gm-Gg: AZFdTZf6I95Wf7HfGwddzq15Woc2jjqQrlNHbwBSPyUx/nW3MxfESoyV1Mi8FoHS//7
	rHdeG5F8mK7WQw0wXZfBmr0bW8DZlmx/+qAWuf9UgMFdONH+X2y6Y9CheCw5vu2HPTQxz0S2Yol
	wJbLDKnAMJ60OLrj+f73K/O1blDmmGU4VII3N48l2Fhl85gmFiZPILnukogKnAllBwewJzGWRp2
	KX4b/cYizTgBbi7o6v0VYBh2GbkWqjtAQWO/23Ma/4jQDyZlVFyBA3UGwsNoRQCXOfBWt4pGEaQ
	ZtHi1+8rjaG0c7f/miyA1Elu82nn7nEVgsUywbufGra9yDCdA+KKiaPOw+XL6/S2EKX8Qlog5nX
	wacHsBXS19f/uYVJOfMef5QiPmdhI+KxLp39jMC/c+Da4NE8fKomEkqv8kMlMZIDLo0UcIWTjYi
	Y/zmgdsg8pTb4Y+ORGAAARWlA35woNnIchVmgbWn7ifteUyxcIX+Krjbrh5eXScnUDQU9MM+rqp
	jgjgupmExbwPx59EJ8MmjQlzq/qxaXPPX1GF8Y7JlLs2GIlSn3A7OJxGUt7vNa3M6ApEpWeAPTH
	0f8bEXJkiB+PSTRIXf1dl+j7zhlzod2EaWrm5e2T4vE=
X-Received: by 2002:a17:90b:5544:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3b8e9ff570fmr5306429a91.35.1797262835466;
        Mon, 14 Dec 2026 07:40:35 -0800 (PST)
Received: from localhost.localdomain ([47.100.192.162])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5e527fsm510812a91.5.2026.12.14.07.40.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:40:35 -0800 (PST)
From: Yang Wen <anmuxixixi@gmail.com>
To: hyc.lee@gmail.com
Cc: anmuxixixi@gmail.com,
	dxdt@dev.snart.me,
	exfat@lists.linux.dev,
	linkinjeon@kernel.org,
	yuezhang.mo@sony.com
Subject: Re: [PATCH v4 0/2] fsck: detect and repair duplicate filenames
Date: Mon, 14 Dec 2026 23:40:17 +0800
Message-Id: <20261214154017.3056910-1-anmuxixixi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ax9aOhy8Ia_HyC1-@hyunchul-PC01>
References: <ax9aOhy8Ia_HyC1-@hyunchul-PC01>
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Hyunchul,

On Mon, Dec 14, 2026 at 10:53 AM hyunchul <hyc.lee@gmail.com> wrote:
> > @@ -287,14 +341,18 @@ ask_again:
> >               if (ret < 0)
> >                       return -EINVAL;
> > 
> > -             exfat_de_iter_get_dirty(iter, 2, &dentry);
> > -
> >               ret >>= 1;
> > -             memcpy(dentry->name_unicode, utf16_name, ENTRY_NAME_MAX * 2);
> > +             for (i = 0; i < MAX(1, DIV_ROUND_UP(ret, ENTRY_NAME_MAX)); i++) {
> > +                     exfat_de_iter_get_dirty(iter, i + 2, &dentry);
> > +                     memcpy(dentry->name_unicode, utf16_name + i * ENTRY_NAME_MAX,
> > +                            sizeof(dentry->name_unicode));
> > +             }
> >               hash = exfat_calc_name_hash(iter->exfat, utf16_name, ret);
> >               exfat_de_iter_get_dirty(iter, 1, &dentry);
> >               dentry->stream_name_len = (__u8)ret;
> >               dentry->stream_name_hash = cpu_to_le16(hash);
> > +             if (num == 2 && prcode == ER_DE_DUPLICATED_NAME)
> > +                     memcpy(uname, utf16_name, NAME_BUFFER_SIZE);
> 
> When fsck renames a duplicate, the new name's CRC32 is missing from
> name_has_tree. A later entry can the skip duplicate detection and leave
> the directorty with duplicate names.
> 
> The old rename path also missed this. But could you insert the name's
> CRC32 after a rename?

Thanks for the careful review and for catching both issues.

I've removed the early exit so fsck still calls write_bitmap() if
orphan recovery fails.

After each rename, fsck now adds the new name's CRC32 to the directory's
name_hash_tree. It also flushes pending directory changes before checking
for duplicates so the lookup sees earlier renames.

I'll send v5 shortly.

Thanks.
