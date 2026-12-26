Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276792;
	b=3nRwGzl7HcqCH/afp4Vn9OpBY03W2C69fq086ap/kiVYj4DSBUN6YtvypWGXSMWwyznS
	 rdHP4FwPj8M3TDgPhi0WGH5/u5wO4Cr8/xACVJObgrSeOJ4KNhDn/DcRXHyjHMXKbZveP
	 BIAFZ44eDZMWm30TVmgGJCF0lpqvzoIUAIOKY0FlXFx/9rTmtSBXOIbQlGcfzbb73DOog
	 rhi7PHvVvHq3UNpnDsDCR70cezqeQxf55NoI25sYhn2zKPb3onDD3d88EO3R3VCnMklf2
	 WsDowAvIaju8iSsJEiVHi/z0HwNIASYSz1wgqgL+ZbkmimvaP1GHWh5xBJX6Nydc7wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276792;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ukkh7F86kDXLdORcRYsQ+32VAc5hGl22MgjJ4UJMuUc=;
	b=YbTloiorCoZkgxdMt/5u5bNfsa6qsx6h/X2uZV9byg6a5wXkBTIat/DmYkSucJJLYtrF
	 dFRHaB7u92t/7VGAUnXtzrKJMlZPeG2+H/VUt7Mpu6nP9Enx5ZKaH7Re1cP7F6H8xrQq1
	 vUmvx4q6fSLHcbgUX8tPzGhNfTsiEdiDEpzhIGnKZfh8uhTPhEdH3Ya91XCa7GO1bbrhC
	 FTiO809xUgeHHQH+jG1f5f9LDhN/wvPcSePxurlwa4Xh7HQ9lpXnEilpkIxNeiWzCd41s
	 RqPdRdCno1E12CnJKp0D6TNCq6ca+Fcqa9OCGEJkZ+putw+xZpuFE8ZotSvRKUVpmBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jFUIATHJ;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534F0606A31A;
	Sat, 26 Dec 2026 09:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 534F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jFUIATHJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798276791; x=1829812791;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=FcKGg4Yo/MSBD0THkN0dTRJ3LVMYg02pNrj/xJUaFrI=;
  b=jFUIATHJa9PbLgWmOSh1PNi7oTKdK1lvjmczeaafoBOk7LaV0PCm5oOS
   4K7KyZnWVJ2lSDT0UxaIsLYgUJD5QxQNB+o7uSA1X1V0te5vRTeoTcZ2j
   SgUadZGSgdsPrBIBp+a2K5cBV/RSbVw6FsnW/TZEmUEQ81RK4bo2CNWwC
   RJzKNhmu88t5NdtBTa3QgsHnKlcymoxMI4nPQplPsgSKlLTVvGHNYXi3U
   enZGcpEa7Zgsg9SINTmkt3ERP+89G2QGwmqsBxhuDe4L0lPN5ACgRiJSh
   g0/np1R1kbOyjZiGChBfzyCv/+w93jD6h02XfiHAdKUGe1lH2Rec9B265
   Q==;
X-CSE-ConnectionGUID: SAW5bk5hREGX85/7iEenuA==
X-CSE-MsgGUID: G1OqkjDgT0KbP4FnIgSzAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="2057446"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="2057446"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 01:19:51 -0800
X-CSE-ConnectionGUID: LHWkYWyRRxKSKZmtzY9Tkw==
X-CSE-MsgGUID: sBJSHN7zRXiusTQWa296ww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="19718892"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 26 Dec 2026 01:19:48 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhNwI-00000000Buh-0wR8;
	Sat, 26 Dec 2026 09:19:46 +0000
Date: Sat, 26 Dec 2026 17:18:57 +0800
From: kernel test robot <lkp@intel.com>
To: Andrey Zakharov <dedemorow@gmail.com>, linkinjeon@kernel.org,
	sj1557.seo@samsung.com
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	yuezhang.mo@sony.com, exfat@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] exfat: add KUnit tests for checksums, timestamps and
 names
Message-ID: <20261226171209.SphGBNEV-lkp@intel.com>
References: <20261225130613.391157-1-dedemorow@gmail.com>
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
In-Reply-To: <20261225130613.391157-1-dedemorow@gmail.com>

Hi Andrey,

kernel test robot noticed the following build warnings:

[auto build test WARNING on next-20261221]
[also build test WARNING on linus/master v7.4]
[cannot apply to brauner-vfs/vfs.all v7.4 v7.4-rc7 v7.4-rc6]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Andrey-Zakharov/exfat-add-KUnit-tests-for-checksums-timestamps-and-names/20261225-160613
base:   next-20261221
patch link:    https://lore.kernel.org/r/20261225130613.391157-1-dedemorow%40gmail.com
patch subject: [PATCH v2] exfat: add KUnit tests for checksums, timestamps and names
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20261226/20261226171209.SphGBNEV-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226171209.SphGBNEV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261226171209.SphGBNEV-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> fs/exfat/exfat_test.c:287:13: warning: stack frame size (1608) exceeds limit (1280) in 'exfat_nls_roundtrip_test' [-Wframe-larger-than]
     287 | static void exfat_nls_roundtrip_test(struct kunit *test)
         |             ^
   1 warning generated.


vim +/exfat_nls_roundtrip_test +287 fs/exfat/exfat_test.c

   286	
 > 287	static void exfat_nls_roundtrip_test(struct kunit *test)
   288	{
   289		struct exfat_test_ctx *ctx = test->priv;
   290		static const char * const names[] = {
   291			"plain.txt", "Mixed Case",
   292			"\xc3\xa9t\xc3\xa9", "\xf0\x9f\x98\x80 smile",
   293			"\xe4\xb8\xad\xe6\x96\x87",
   294		};
   295		struct exfat_uni_name uni;
   296		unsigned char out[4 * MAX_NAME_LENGTH + 4];
   297		int i, lossy, ret;
   298	
   299		for (i = 0; i < ARRAY_SIZE(names); i++) {
   300			ret = exfat_test_to_utf16(ctx, names[i], strlen(names[i]), &uni, &lossy);
   301			KUNIT_ASSERT_GT(test, ret, 0);
   302			KUNIT_EXPECT_EQ_MSG(test, exfat_utf16_to_nls(ctx->sb, &uni, out, sizeof(out)),
   303					    (int)strlen(names[i]), "name %s", names[i]);
   304			KUNIT_EXPECT_STREQ(test, (char *)out, names[i]);
   305		}
   306	}
   307	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
