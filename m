Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740635;
	b=YPV2JW3BrnFEcHHQjlLt+tGBObA7Uo5KohV14M0tkhTsynwnECcSLquQ+4ZiVMhzElOT
	 3GhXBvLo0C8xbHBIqDylg1BzxB+hYvnJy0wn0JVeZou89dFkrskA8iYV6K6WEL+aJxTdu
	 pkZU+l9q57gzz5PJw01rlwSxByswNaNO+3BitALtaXELPtkiKOZewy1BE9OjECc0A2Y/V
	 fx/Ju+EFkIE+jUdmvUWmudFDjB7r/o6WBB3JIZ0PLu34odWnLp2ABPvl+Sv5zOkQxFL03
	 46QPLJFoP2a9hCA7nWiR8L4Vy/H31s7WOp9KG5gAdq6r5nur2r2oI7GbR2jy/MqnomA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740635;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=p5S++1SbrUKKggX09ST/NyRW1LUm6TzwwHEWxJBeR10=;
	b=WaeEU7mk5eNqiOOEAHm5RObNC5EP+iSyY5OcKRhXad7ke8oyhewtJ5Sj4ZdPdI1Rh3yJ
	 hgK4/R9Qi7MkcFPvE5qUgZmDFZFEwY6rWD+7UmkeaPoQPKIMVcLneH5+Xi3BXpIZYsiGc
	 rpppaWR1uU3CFIIcrjIzWSMK7M8gMt2wNxRrCYw/oFLKDKsSHE9A7e84AO2sdboYJIHTD
	 omp7hjNkO3Vb471xiM2jl17c6kk4Zcu1mL1zAZuWklWNOja4EbnHcvCdFVV+Cy6Uw8tHA
	 WQXh+c6wOjwLMaznJ88hvIbMwBg1zvur9/29MLXfgTaKm3rnbFi1UsGocXIs8fenbjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1c579ag;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C28606A683;
	Thu, 31 Dec 2026 18:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1c579ag
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 428791F000CA;
	Thu, 31 Dec 2026 18:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798740635;
	bh=p5S++1SbrUKKggX09ST/NyRW1LUm6TzwwHEWxJBeR10=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=C1c579agGalarFnhsQiJxuq1ucjQegZJdQ0dfK6KgBNuFNaZXZz8tK7dQyjXVS0Xv
	 wVsgZJRGXJ65PoZ7bhAxw1QEWlmMqp6gbDYnqSSmT95CPiiErs0C+LI7eU/CduG4jm
	 U+X+GkNXT2sNu4ETEasidPhknU2RO6LkZOEn/E+TXyrdUwzEWvpjeN8PyTbeDBVRO2
	 uSsjO2vMoMBFaOgWNPRpjws2lJj9jPoulGpPK25u78yJTgb1GrKxSLOgCFGq1kgtd0
	 YP0l7TThyQuXaVsWaID2a8TsqmefPYFlTrYB7IgP5YiY0O1txOYO2bIAYp7ktzPEOC
	 kVMyRQrMlj/fQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CCE6380820F;
	Thu, 31 Dec 2026 18:10:35 +0000 (UTC)
Subject: Re: [GIT PULL] exfat update for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAKYAXd9djZsgs2fGXqjkaUfpWsLe68OhkuVKcJE3h28x9SHckQ@mail.gmail.com>
References: <CAKYAXd9djZsgs2fGXqjkaUfpWsLe68OhkuVKcJE3h28x9SHckQ@mail.gmail.com>
X-PR-Tracked-List-Id: <exfat.lists.linux.dev>
X-PR-Tracked-Message-Id: <CAKYAXd9djZsgs2fGXqjkaUfpWsLe68OhkuVKcJE3h28x9SHckQ@mail.gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/exfat.git tags/exfat-for-7.5-rc1
X-PR-Tracked-Commit-Id: 5dc3ce679ee3f4328953a3c9cb9ecdb6220adddb
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 98540d5e5c12be07ea1ea735db8e9f76a9eb5b51
Message-Id: <179874063408.4125937.855685265673875032.pr-tracker-bot@kernel.org>
Date: Thu, 31 Dec 2026 18:10:34 +0000
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Sungjong Seo <sj1557.seo@samsung.com>, "Yuezhang.Mo" <Yuezhang.Mo@sony.com>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, exfat@lists.linux.dev, Chi Zhiling <chizhiling@163.com>, Chi Zhiling <chizhiling@kylinos.cn>
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Thu, 31 Dec 2026 14:00:01 +0900:

> git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/exfat.git tags/exfat-for-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/98540d5e5c12be07ea1ea735db8e9f76a9eb5b51

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
