Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700859;
	b=EJHbn2DM6Lj72uNfrmifeLuuM12U1mjGeG/pAH6sngMtlLrb6WT9SHQENufmp/SKfu6R
	 e+3G50eAOwuns3WPTpKAH8iGTu7lfks+X8+lfdKkucBC6j+yOsjUIhJl2IjBfkxFnpJm7
	 gaQ0nzXs0qGaj6Qr2aBUjC7R2tpneFLl0B7YrdHGSpKEVCpfQoXFGhcZGAVQDyY/rUOZ4
	 SfH3YHCgQPEPNHbSVAjWwpTk2qmoZx7IcVuH1G23NxTO8XSmei0q7FtXkUTZ5GCbUwrW9
	 lLadIUEsDwTCBZPAIPBljY8unUDnGPeOVcab5h4tBvIjPHqJ3CeN2ahjnOLGKbuBcIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700859;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Eari/qR2xLPFO9jMuWPOKBTkrE3ef0F7RQhphj7aDZ0=;
	b=CSOCuB0aclkZt4bjoE7gGrpNL6ZgtPajZPpTYs0jEjdXxx61rmIBe+U4/MtHjYmpDiYH
	 HhSLKMi7RPQrQY6Xvvw11jYTRC7kcelxMzsnytpWFLrgfEmI0fok6QxU7z7zPw8hT14mX
	 wa3wNhKn3IglkMtX6lB/RnLVeUa/JEJE/3UuUUSGQFyGDR/deShRzA0JTGCtbNvb5ucl2
	 jM+DGJ7zsSOi8mxBhVxDD7teJHs/Nkmst+Y93xgT+3WN6atcwFii3bvMUnEXZtadcg1Xn
	 dBvWbxSt1brzX8Kt1e+kH6KI3Pmdgo8EktWXO6NYGJJacNPWnKwiY+k5j5O/fooq9LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ny7650AF;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286C1606A32F
	for <exfat@lists.linux.dev>; Sat, 19 Dec 2026 17:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 286C1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ny7650AF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:From:To:
	Content-Type; bh=Eari/qR2xLPFO9jMuWPOKBTkrE3ef0F7RQhphj7aDZ0=;
	b=ny7650AFTieChUUiMqKdWOizNcN1WlZ6PlfmF4ikgmnWAqhrZ5B5Q3VDAuNKtY
	D2+Jx13xuJ6Qr8/iNArSVGEf16lP5+juwbGrg5Q5iSxs6dol1lczSoaY9psCQiRV
	FrMmG9zF+Cc0kxzJsbjkMQveRz64zUUgGCs2+YyX8hqx0=
Message-ID: <bc9ad44b-d1bb-4665-b3d3-990690c3b726@163.com>
Date: Sun, 20 Dec 2026 01:19:58 +0800
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14] exfat: add EXFAT_IOC_COMBINE to append a file's
 clusters to another
From: Shaopei Zhu <shaopei_1012@163.com>
To: Namjae Jeon <linkinjeon@kernel.org>, Sungjong Seo <sj1557.seo@samsung.com>
Cc: Yuezhang Mo <yuezhang.mo@sony.com>, exfat@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 Matthew Wilcox <willy@infradead.org>, Andy Lutomirski <luto@amacapital.net>,
 David Timber <dxdt@dev.snart.me>
References: <20261201203802.1008792-1-shaopei_1012@163.com>
In-Reply-To: <20261201203802.1008792-1-shaopei_1012@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:PSgvCgDnQhq+vCZrQM0dMA--.15103S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrW8Xw4fZFyUCF4DXryrWFg_yoW5JrWDpF
	WFgw1rKrykJr17Crn2van7GrWFvrs3Ga43Jrn0q34rZ3WYgr1Iv348Kw4jga9rCw4xZr1j
	vr4Fqa4UW3sIgFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UY0PhUUUUU=
X-CM-SenderInfo: pvkd01phlbiiirs6il2tof0z/xtbC6R-CUWsmvL-9qgAA38

Hi Namjae, David and all,

Following up on the exfatprogs discussion [1], here's why we have
two files to begin with and what we save by combining them.

Our mobile app uses timestamps to match gyro and accelerometer samples
to video frames for stabilization after capture. It also needs exposure
timing and rolling shutter readout timing. We want users to be able to
copy just the video and still adjust stabilization and horizon leveling.

Our MP4 muxer writes video independently of the sensor recorder. The
app expects a trailer after the MP4 boxes. We don't know where that
trailer starts until the muxer finishes, so we stream the sensor data
to a temporary file on the same exFAT volume.

   Recording:  video.mp4   [MP4 boxes ...]
               motion.tmp  [timestamped sensor and exposure data]

   Final:      video.mp4   [MP4 boxes][padding][sensor trailer]

The application handles the format and alignment. Once the destination
is fully written up to a cluster boundary, EXFAT_IOC_COMBINE transfers
the source clusters without rewriting the payload. The application
then unlinks the empty source.

I tested v14 in an arm64 Linux VM with 128 KiB clusters and I/O limits
of 90 MiB/s read and 30 MiB/s write. For 128 MiB of simulated video and
a 16 MiB trailer, the medians of three runs were:

                                     copy_file_range    COMBINE
   Append and cleanup                     553.05 ms    19.25 ms
   Device writes during that phase          ~16 MiB       2 KiB
   Extra space before unlink                 16 MiB           0
   Total stop time including writeback      5.256 s     4.720 s

Most of the stop time went to writeback in both cases. With a smaller
trailer (about 152 KiB), copying won: 5.05 ms vs 14.27 ms for append
and cleanup.

A muxer that accepts asynchronous metadata can avoid a merge entirely.
At 60 fps with delayed sensor batches, median frame submission latency
was 25.18 ms when waiting for each frame's metadata, 2.63 ms when
batching it in one file and 2.70 ms with separate files. The ioctl
helps when the two files already exist on disk.

These tests used synthetic data and real filesystem operations, without
a physical SD card or production muxer. All 33 runs passed byte-for-byte
verification after remount.

David, the multipart download case could also fit if the parts meet
the alignment requirements. I haven't tested that workload.

[1] 
https://github.com/exfatprogs/exfatprogs/pull/412#issuecomment-7870916582
[2] Diagram: 
https://github.com/exfatprogs/exfatprogs/pull/412#issuecomment-7870921673

Thanks,
Shaopei

