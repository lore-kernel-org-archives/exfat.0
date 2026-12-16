Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386440;
	b=V8O0fQicPxyruHxPirz/AGuxOX04c8nQ9P2s7JxFSBeadKsoesZ/LdFVVvfR48JdleVE
	 SNjuddP8qATe0fEHmP3/dWy4IwFMdikjyb6XJZtVoKx6MDrmr7VhNQKQ/fBX1d0aqL5q7
	 8hjsKlOwix3fWPtOA8mX/eGRLR25byhOQbvAZbykYhrMXTqo/1idzevR3m9n4z8SJ2iFW
	 6noqFvSUi0DCHNV8f1LocRUyQM8njnC6nWyXNhjgV3yQ2FLtstTQJN/WWytvl5LBRdNMu
	 2ct1SNkfMmCoNnmEdPFUnraL7o+bUxClLUXUwUTs8Lvu99wkaIn8SnxJ1bFpUMWTBTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=lqPbPB4GV6obKRrPufcsoOOcN4s8lDDpIcXcpTibmxI=;
	b=s96lKbb2yJDIktZOOuKiCUkr437Z8u9y0PeNI1zbZsIMfT6Dy3S4L2VIvDTTSAewHEce
	 aV+7TusaxjiZ1TcRTVKToa0oImFLgTtTx91FBQuEm/nt379yy5WKB/KGa1yVvuRYQSYsQ
	 WODY2xv/jwy6ZjcYvEOm1Do2fTxOAWKyUmeBIoWa9Tq5fPFaqTQ3WHjqXWZXLHZYGR8I8
	 xOEGCidiCRcRFNbPzWhfV53sLX+PR3ed3GM3H6q5uLEQvrxIJS/yj0An1rl7r8SfKdDm4
	 5dntCEC2ksplcTClzwGMTYfWtedMhwE5abW2BNNp38chB9q/LvcEAmkWNGlX/HeEjkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iU8DRMX4;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B336E606A31F
	for <exfat@lists.linux.dev>; Wed, 16 Dec 2026 02:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B336E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iU8DRMX4
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso926746a12.0
        for <exfat@lists.linux.dev>; Tue, 15 Dec 2026 18:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386439; x=1797991239; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lqPbPB4GV6obKRrPufcsoOOcN4s8lDDpIcXcpTibmxI=;
        b=iU8DRMX40Keg5QPfSFzPEntQViCyuGfMIAUbRuPaZg7UURSLxieYAO7IbV1Lm7kJ1R
         q+4E5J9S5C9AI68MjFQTtZNNRuWYJ8R2ZrcmejaSfPi/0Pw4rL7jDnwI9PJ0UFUQQpIW
         MXhglaTOue/2lHhF/HOBfTDKyQ9kZsSER73fySYymgrWui3ngfgj5hIXCl5ZCmu0MFxh
         8PVxVKNfAIs7DJkj5wqm247ciyBkHq92fep5T5BOyNrbIgk4FyrQL7Z0Afm31//ILJAK
         ytiQfah227YTNy6n4ROEZ5/i9DY2UvPPHNqviYKQ5t82SOwtNS5nG6soB+8Koh+nsunC
         eMOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386439; x=1797991239;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqPbPB4GV6obKRrPufcsoOOcN4s8lDDpIcXcpTibmxI=;
        b=rP/hFKYw/GN4jcH9nKTkXyR/3Pdh+MIr8e1Bf7RzUemPJgP/dm/CC3FjX1fqzfyZBi
         kI4+6NGIRGqDkk9HIXdv8mjVxTk5bimPeaOeE/78vQQ2zSHgSD6lttKwmTARPvADajvn
         slO6AdFwkxA2kINKkdbwAMzudXKWkkuxjBfO+/O8jbSEfkrBei9T2TdbQAeI0YeYz28K
         GU2lgi4YY001tR2kTrHzZKtrqC8bW6kGk7vOK7ZdBSBWDg+FbG1COpN3++VRJnnmvtRJ
         wsnGKi4U+g+XjYYZ9vNkl0v97F2en6MsrazmdjnadxO6C3CHhiL5QuUGvPPL5zE5+QbN
         p7KQ==
X-Forwarded-Encrypted: i=1; AL+hErF7OdsSejjmx/0rorqq5+ZNDzc8WVmIpSYd48heNHQG35LTFpyNqCbkvJeW14p1DSFIuUbSVw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGJR6oXYO1TXk44VeQ33cGrcaC+o9YV+YjlGRjtmirmPYJCy/2q
	iHkhiJVDCO0OXpqPbFiQ7P9ytZH41uhJWTGLIUI6ygolOSdpsRwMesYd
X-Gm-Gg: AZFdTZejchES2IIlfBMQxoSQWlFdazWZvogE46nZd0OpUArhjrKf1B8PfyqKx94220j
	1qRu2uGcacXIOtHVawBKCX6L0F8+O0AMPzcJI5fVKyG7ki5IPAueNhZtgR4Gzmf86kgCdNlReXX
	ZG3lp1l8I6ZhW4ZczlObz7J+xNyrAdzaHzC4girw7yRo/AO0PdpQTXVeminRtFy+8dJMa2mXdxT
	ee8z21px0TcU8uBMSrjFOyRg7Ac0/D/t4ZB5hmFjxmwo9iNPea6f5pyUmuK40Z2u7MFvs/0wr7Z
	zdhVGApAyNO3CCd+X1Q0sZMA/SstngSEOHNWwsshKaVYyX0CVyOifMzh8NrqTS8j9CWlWeYmKY7
	JkFSWLsgd9KXtgxlRu3GsP6yBegdlaYdLpxrPu9AFY/quVS4bqTyBDzoj1iVwmfDgV88wWmufkj
	0RYZtP1piuJrK4aFwMIZYYDsZftlqP4Iz34hAh81jiTm2kv9VTfpKkgg+mde3QJ59dlIYPzGEC/
	iRsnmWmBG6c3EusjXCCubNWiW33GRI8HgQ87B4syQmzD6yT4z9MMRyX2g+5B2dKHNXwX4FqM1Vq
	zti8ZW8L6WQrBUhljhn2C6G7mNcPqHWIPdbtJFVr3cJ0MNNEu4o0H2eujZDsAkG8LihkKhxVWG3
	IGSbh
X-Received: by 2002:a17:903:19e7:b0:2f1:7129:3222 with SMTP id d9443c01a7336-2f52129fc8emr6584235ad.62.1797386438825;
        Tue, 15 Dec 2026 18:00:38 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f525716aa9sm2299035ad.40.2026.12.15.18.00.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:00:38 -0800 (PST)
Date: Wed, 16 Dec 2026 11:00:32 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Yang Wen <anmuxixixi@gmail.com>
Cc: linkinjeon@kernel.org, dxdt@dev.snart.me, yuezhang.mo@sony.com,
	exfat@lists.linux.dev
Subject: Re: [PATCH v5 2/2] fsck: preserve original names when renaming
 duplicates
Message-ID: <ayHwwDmqOLm2Xuno@hyunchul-PC01>
References: <20261214154911.3057253-1-anmuxixixi@gmail.com>
 <20261214154911.3057253-3-anmuxixixi@gmail.com>
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214154911.3057253-3-anmuxixixi@gmail.com>

Hi Yang, 

> +static int generate_duplicate_rename(struct exfat_de_iter *iter,
> +		const __le16 *name, __le16 *new_name)
> +{
> +	int name_len = exfat_utf16_len(name, EXFAT_NAME_MAX);
> +	int max_len = MIN(EXFAT_NAME_MAX,
> +			DIV_ROUND_UP(name_len, ENTRY_NAME_MAX) * ENTRY_NAME_MAX);
> +	unsigned int number;
> +	int ret;
> +
> +	if (!name_len)
> +		return -EINVAL;
> +
> +	for (number = 1; number <= INVALID_NAME_NUM_MAX; number++) {
> +		struct exfat_lookup_filter filter;
> +		char suffix[16];
> +		int suffix_len, prefix_len, new_len, i;
> +
> +		suffix_len = snprintf(suffix, sizeof(suffix), "-%u", number);
> +		/* Stay within the existing file name entries, without splitting
> +		 * a surrogate pair when shortening the name.
> +		 */
> +		prefix_len = MIN(name_len, max_len - suffix_len);
> +		if (prefix_len < name_len && prefix_len > 0 &&
> +		    (le16_to_cpu(name[prefix_len - 1]) & 0xfc00) == 0xd800)
> +			prefix_len--;
> +
> +		memcpy(new_name, name, prefix_len * sizeof(*name));
> +		for (i = 0; i < suffix_len; i++)
> +			new_name[prefix_len + i] = cpu_to_le16(suffix[i]);
> +		new_len = prefix_len + suffix_len;
> +		memset(new_name + new_len, 0,
> +		       NAME_BUFFER_SIZE - new_len * sizeof(*name));
> +
> +		ret = exfat_lookup_file_by_utf16name(iter->exfat, iter->parent,
> +						    new_name, &filter);

Could you measure the performance impact of this change and share the
result?

It would be useful to test both a small and a large number of
duplicates in a directory containing 100k files?

--
Thanks,
Hyunchul Lee
