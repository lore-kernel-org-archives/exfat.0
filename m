Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216831;
	b=ACND8lLypzTbv/Sep43hLrihs5krRUaypbnT8NOoj+cm2iFYaQnBhl5JnP1Y04CGPBAB
	 X5AlnQVtPqqVljStewu8m/0rIazdiT98L5mYlIeMitozJvkUmmD24qU5A9Cuh38sV4T4j
	 tBBBGrmnCbk0/q3p4X72gPeaUkvmr/LMYNAhy2HrT/OYbMlXYXL9aCIWC7meBUXg9xuW3
	 ABN/4PHVOrSS5qzV3+fk0/h8UwJ8Vho7LqyNQLSAlIhqQlqrj5KmaewK4ofSVMAWv95+D
	 M169uej8nTyh+Z7dhbRBWT2Y/l90QcngslgS9dgaPZ7yteKU7oM+o8Ix6jTlKufjUKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rWvfXAGZQqiGRKHpjDd2zRVJr/p7rLpZSaiGSCQ8340=;
	b=xCI2QWk3U9ScjX5lU2dZ2FJ0MG/UXF0Cl62ABm9VjDdi+4swUO2y6MebNrJX8fwo5QeW
	 YGq1i3Qp0kuFEa21fl4BoQaSzv5JpcM4aao5VWjfTjVlYhcwiCQvoRRCBHIvBsys9DKBv
	 WBWeYDpAUlk7GCihbWhOTUKj8U7GJUATja8ADnZLd5fVueOwEF1qpH6/E3uCDg/BsBiAu
	 TaFQ6Qsa6Wg95u0dz/FtGd1n2IfxKozRzkOz5KwULobqBSVFQjA/0izj3Ru7oeQVOsmYP
	 rl1Es1Lo9j9bUaOBSD7tO/O2qub2yL4mjIh2hcDnm7gDvPKc4wgqTvSCpQ7QzF2yQVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U35VS2mu;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36229606A31D
	for <exfat@lists.linux.dev>; Mon, 14 Dec 2026 02:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36229606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U35VS2mu
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1340917a91.0
        for <exfat@lists.linux.dev>; Sun, 13 Dec 2026 18:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797216831; x=1797821631; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rWvfXAGZQqiGRKHpjDd2zRVJr/p7rLpZSaiGSCQ8340=;
        b=U35VS2muSMVloe4wtFz8eRHYBZQDMncVOEwjRzKrLXSwVpMa7CKobXzE+mK2u7oH6P
         nNXe4mkPC1VnFTxUhMZ5B480TI0VUySqeaANDZH8jrJT1ixXOToRVSIC40gvIVYioSYO
         noQH18ejHGDgbtnIi9ffR2i2oF9RZHkrYn1prQlFlxQig2C8B4z4ZW7Spevy6KqyU/Qq
         b2OrZBKAc84YDSHC1zP9Z6T8dDRaBvPFwoBoaDmF4QKqouaQhwrlII4+Swy8HVyJFf6U
         p9C++eiD83j5t1tKIkfio2UItD/ICzPBood25pY8NU+oo3R9JoY052W7EpM7p5mVp36q
         /eQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797216831; x=1797821631;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rWvfXAGZQqiGRKHpjDd2zRVJr/p7rLpZSaiGSCQ8340=;
        b=Mj+Zhgq3rQ7Idwq2QR0XvBZK8Etz45Eshix5JkrNbvfveT4a6hGcHYetagMj8rmI6m
         /jyAC9nvD9rNoz05o+anRXrV/Wq04mEfczPqboQ8m5FGDGWcakyORAL7TCSEORf16qC4
         cDBJLjRKrpcKeg/SUH7vWiFKMo57679xMMUoL2ub4xy40i0yZUYI3fqaT9GHQi1Z2kLw
         ST3q+8JYnzKnfvaBW7eptA5u4vD4nsJFBMAnlzzi7CVW1KuloO9a+VzCHyWSTNnIDR4G
         m25maj2Ij9ZppPZuUUQA2fFNvm/BCboYVEZaghyUAWoyOUeFsy6KGaOxXy9MX5GPRPOW
         WpTg==
X-Forwarded-Encrypted: i=1; AL+hErFPlQErb3STWDoN+EF2eSmP0z7gSngoyCt81H7bnS0krQFmKzkyHDgiUXXTkoIxT3rbdnQ8rA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFqakPNDGEeghFja2SFox19yx4kHVgGRXS6rGLTGe+CzZYjWvMX
	0SUylxeveJu2SE6o8SRUbTQlYSTZmmsSmJ9jxC2cWrmZCDrY1NfvP7Hr
X-Gm-Gg: AZFdTZcQHla947fV6IYH7NC1V1x3xZuMQnudOZIfBDpJx/3b6VeOEuvwHHdKw4m/1ZR
	HY7m0ysji+md4cfXxlP/RwMGpuoqnhAfeLHyRSO9ILRN5wDlvieMAXQS1ouh+PTedL2MAWEZ6vi
	ur21VoBdPHwM73lHrGvjE3MH3pdUZrSEhjxeZojV/LvCunDtPtrCWLK9w/e+g2unpV3toi7nml5
	1fKnyTYo8t2SNmti9eH9Yw0bYpcbiY3rvbFQGUoJ4jaDIBRGo3dDNsXHyolvBsZRwOVqHdmBdK7
	3zR+uJmJ8PFt1ArJlPuWwmDxFkU9IH6UZLaD3PHjwp5KIE2wb9m/gtrlkz8lUFq4032ajXR+0CL
	IJmIxkIIAaKSv+trmlmSo+q7XZhFYZnpzKnuFZ404XRZxJ/TDOsapbV3KmQCG//lmyQuP5b6jc2
	yZMl5hIiR03hgDWYK4nlVjjiiuBnpnuhLzGlVqJPvBjwU//QR7sOD1G4xY7anrW1U/UBG5kGoEj
	FpKZZ+RdKqLOQMowg1gaPbiR8l0QvAo7+kNx0+DkFVlX2XVBoGNdVjRUBdAgl+A/vVR7IiBfISi
	6BGfILz0IUaq7oAymPfRoYaJXb4lhR1wivi+oMJyeT4lmwnwpxzGjnZ/b2pjFLbvocNmyBJ/qo2
	nihk+
X-Received: by 2002:a17:90b:2e0c:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b8e9fe24c9mr3484717a91.17.1797216830651;
        Sun, 13 Dec 2026 18:53:50 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90e89a9sm8703375a91.0.2026.12.13.18.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:53:49 -0800 (PST)
Date: Mon, 14 Dec 2026 11:53:46 +0900
From: hyunchul <hyc.lee@gmail.com>
To: Yang Wen <anmuxixixi@gmail.com>
Cc: linkinjeon@kernel.org, dxdt@dev.snart.me, yuezhang.mo@sony.com,
	exfat@lists.linux.dev
Subject: Re: [PATCH v4 2/2] fsck: preserve original names when renaming
 duplicates
Message-ID: <ax9aOhy8Ia_HyC1-@hyunchul-PC01>
References: <20261207153448.2980208-1-anmuxixixi@gmail.com>
 <20261207153448.2980208-3-anmuxixixi@gmail.com>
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
In-Reply-To: <20261207153448.2980208-3-anmuxixixi@gmail.com>

> @@ -287,14 +341,18 @@ ask_again:
>  		if (ret < 0)
>  			return -EINVAL;
>  
> -		exfat_de_iter_get_dirty(iter, 2, &dentry);
> -
>  		ret >>= 1;
> -		memcpy(dentry->name_unicode, utf16_name, ENTRY_NAME_MAX * 2);
> +		for (i = 0; i < MAX(1, DIV_ROUND_UP(ret, ENTRY_NAME_MAX)); i++) {
> +			exfat_de_iter_get_dirty(iter, i + 2, &dentry);
> +			memcpy(dentry->name_unicode, utf16_name + i * ENTRY_NAME_MAX,
> +			       sizeof(dentry->name_unicode));
> +		}
>  		hash = exfat_calc_name_hash(iter->exfat, utf16_name, ret);
>  		exfat_de_iter_get_dirty(iter, 1, &dentry);
>  		dentry->stream_name_len = (__u8)ret;
>  		dentry->stream_name_hash = cpu_to_le16(hash);
> +		if (num == 2 && prcode == ER_DE_DUPLICATED_NAME)
> +			memcpy(uname, utf16_name, NAME_BUFFER_SIZE);

When fsck renames a duplicate, the new name's CRC32 is missing from
name_has_tree. A later entry can the skip duplicate detection and leave
the directorty with duplicate names.

The old rename path also missed this. But could you insert the name's
CRC32 after a rename?

>  		return 1;
>  
>  	}
> 
> -- 
> 2.34.1
--
Thanks,
Hyunchul Lee
