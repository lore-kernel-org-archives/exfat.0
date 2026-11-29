Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924036;
	b=zX/dfHfZ3Mq0V1bZJM9sjCbIH7j2Npt+qQ5s+mKfI7cjcIjKtTSAXZ1vHNDoOC9mUvuv
	 8sPMWeLI9Ge3wCJ7v3l2XLXcsPWj5FIoKdrmlbjC64RY0nEPnNmxDunxDpgUFI835WClh
	 vM2wm7iQEANzHxibvxnq9yjW2XVH86n/9ZlAaJjY9CUnEDBktNE6uMs+7fRb3a1cD+fap
	 p/KgC4Gicrs3ApEsVsKUeoRlKhCBLy3tD5uWNj5IqNnJJND/SkchFRWhV/3pLeFQsGJVR
	 5xQOz8ck91bxbdY2OuzgptChNV4NGc2/i23WlkNOJjI8jeWs6DpRadNTso3/emE2Y7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=Ca1X6VywfCvk1li3V6ke6Pf0RbPTkwrTfdZkMZ7+bSM=;
	b=UyowVF3DPFbEkkvuDa7I84X+Y4/p+UGvdg5wksfZq7Bi4WgVLorYm9jz/bpnnd5X6BxY
	 v4S4XQSqyisYSc05FcGoh42q8UHCXtBdeCB4fbY/89sVgqXviboP3PWs7SKUYv/kpOzcX
	 oQmb/fhafnKxWLWupKpaM3uR8ks/uCWKb9xwMY8fzk4+HO6htOaKsSf1WOib3YxSnGBzM
	 QxsBkikyz9Q319jO3JTfL602v2auobtcgbGzQiAq6zMjAyfo5gdl7108PtMkYPkFbHfso
	 WvWzyX5uUyRk8KKUoOyMqsH7ZTy7kAdMXz1vft197JUM7d4kzlR8Q2K/JrjboZanF0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=M7sm3LVz;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D278460A3826
	for <exfat@lists.linux.dev>; Sun, 29 Nov 2026 03:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D278460A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=M7sm3LVz
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c336eab8so6027730eec.0
        for <exfat@lists.linux.dev>; Sat, 28 Nov 2026 19:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1795924035; x=1796528835; darn=lists.linux.dev;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ca1X6VywfCvk1li3V6ke6Pf0RbPTkwrTfdZkMZ7+bSM=;
        b=M7sm3LVzHdLGhqeXGB/a+4VCy6KCZj1x9y8E/XHhd4aOvVepcf+wLhY1FNqE/rOqN9
         R0R5+vZ7ZF4/pNNiIkYL2vNOCgDbdMjUapJHczqMTtsqm9jURHap3W+nkG1IA5Mo5rG6
         CqEHqgEQT3KyF6WpsNhkmy+9TwqDfvvJKYi4yIuP8S7mFFiLD08fjb2q+9bIs/9/IYtD
         3NYSCJUnKJQTcayVWIN/Hbl7KvW9xu+FjpA6txQdwCf9XIJQm5HLDPsJL5g/SP7qquun
         4bxcG33bfiU0s0hT09TQS8TibECyN/Fq7Ox3CbaEhWbhtX7tZZKng853gln2pVLkcXg5
         ipvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924035; x=1796528835;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ca1X6VywfCvk1li3V6ke6Pf0RbPTkwrTfdZkMZ7+bSM=;
        b=bDswiQacQPdbDtIrv4YAC/m6dI8SHL8AICoy2DCtvo/dz3lx3aObzyW6XEtlj6k8EG
         zRZBxMw8E3HC/DCK9CSGBaihsYIPhULXu4iQwE6Ip/Np1Tv1xP+5gpyrBmo9ALPDLus+
         fnvTxqVwXH0qQciirWSN3MNKROBtW1K7IkQm9rwtQqpwVe/sYTcuFyRuUizgxDACnhq1
         AoeIXOl58LEXXRBu1FJXWoNySKluMvuecExsVIEiVafcFS+A8fgmuYrX3G7es4b7VdFP
         pPPvR90xMCFRpSd0pZ2I+fSKEOKA7HpK5gUj8UhUIdcETuIzWjfNV1M3MdKOQIQ3XZ+y
         msBA==
X-Forwarded-Encrypted: i=1; AL+hErEH+bMOHwz+b77K3bHMWn0r3n3nXwT+CGL1i0CEhjxsyZukbrHVZa3qBveoCc/jU1jRnjxhzQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/MXGjyYE32yZjadjbEjWeHgAu+vj5cLrKD3KJzl+pM80j09ui9
	Dzbu3WY2JbdI+qCCPrYBc5n0vDrlOSoGjAEYMOuoqpZIa3uVy9j7OECXJpvlGnpzBQ==
X-Gm-Gg: AZFdTZdu7BzBAanU90NEe0FSpmDBSmHPIp1dwry6Om5E3qcT5JKW0aFN86WJHxZUQsY
	iaBmQOpAnqPb+zG1GtZtlUfcQgHL7uX2YTdzQKOUUc0C9quPbAzsMjvxgUgWcWqa6G80SOXhH4R
	zQtABXcMZmd/B32qt9GqBn1ZUZAohGrk+PmP1XzDsE1NoDw4jZP5wHaI0COD41LbOYMVSjgLTow
	8YOrp9UowkLu7IiydkvOsX2r+po8lpVzIm6RO9hrCnCAW6c8DLEj1VdGXEABZBda/TO4DEHnbWk
	qfHy/sAJmQC+N25Xsm1piTw+U2l7vpeT7EVAj4+7XF+EZFz53dmUAOz+z+FrVA025s0Ola9pIfw
	5sTr3M/XCI2ORdDziZYNb1pJULQG0pA+iLGaCPDEnNtr5mAt/wp/KhQmQWy1Wixv8opHZGhbMNN
	SNqxAIcRfeezQ41OJAqKn3RSgShAgViM+ahsgGKE+ips8L8/PXxD9TfT38O75bAMY7vGXKBq+jx
	wg3uvFiPjS/nAx0yMt3VKyxam/butUFZRUvuXgL+AqjVp380BlhGvbvTySlsNuPiD4PydLDe0KW
	AgsNHfRZ1XLViyRtI3fPtBNjINcdikFeXR8sS73KU0Z0Dso=
X-Received: by 2002:a05:7300:1911:b0:386:ea18:7868 with SMTP id 5a478bee46e88-386ea187930mr10680511eec.2.1795924034991;
        Sat, 28 Nov 2026 19:47:14 -0800 (PST)
Received: from smtpclient.apple ([76.14.8.147])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm91276018eec.6.2026.11.28.19.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:47:14 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v12] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another
Date: Sat, 28 Nov 2026 19:47:02 -0800
Message-Id: <6D1D35CB-7F92-4C56-A691-3D2F67B2597F@amacapital.net>
References: <20261127183351.952174-1-shaopei_1012@163.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>,
 exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Matthew Wilcox <willy@infradead.org>
In-Reply-To: <20261127183351.952174-1-shaopei_1012@163.com>
To: Shaopei Zhu <shaopei_1012@163.com>
X-Mailer: iPhone Mail (24A446)



> On Nov 27, 2026, at 10:35=E2=80=AFAM, Shaopei Zhu <shaopei_1012@163.com> w=
rote:
>=20

>=20
> exFAT has a single size and valid_size per file, so clusters can only
> be appended at a cluster boundary of a fully initialized file.  The
> destination is therefore first zero-filled up to the end of its last
> cluster with exfat_extend_valid_size(), leaving a zero-filled gap
> between the original and the appended data when its size is not
> cluster aligned.  This keeps stale on-disk data out of the file and is
> documented in the uapi header. =20

This is weird behavior from an otherwise fairly reasonable API. How about re=
jecting a request that would require inserting zeros into the middle of the r=
esulting file instead of automatically inserting zeros?

=E2=80=94Andy=
