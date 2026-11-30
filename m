Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069340;
	b=sX5vZ6pu21kENkE1vFbPhXb0wB1Utpfv0LpMXNqQ4vaz0V7VAlBhoV0vqDYv2kqUfn+r
	 XngNuOO0nB+1Z5blt6amYaeb0ZQ3N86ioiY1FfbaYB7J0huHfq8VSTweg9DSbtH1P3xpo
	 NsKs/sh6ylyYm7bg+RIHQdWOG/e9RFKZ3nJ8XHFSGbuC12VhlpbT2aAwjhpt94x1wcN+m
	 +MeukrqKu1ndCStOUPcs71uAcGVlFObT6X+JpvkVlNhiRJag/9DQxu4wAfXSWQem8EPjD
	 1Y6SVbge8xhXCNBoICr/Bt1MTbbKiIp2GV17BGDXrf8OaZapzdPU/8wbCbQuhaplq2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069340;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jE3NyC6X8zipQvwPLaYVUZoc97GVS1+5zUO/oe9aWHg=;
	b=GdD92wjL4nm3neHsKK2A52JKLdf5m/OMAHTg6r7WOkQk2I8pqstEoJoVv21VTngQyjkg
	 BwjM+2341J0822OXCVO1B2eH9hA36UNgcwRRrjBNxCz1ipjE5PWdrcmdde74+kaidEeQ9
	 4Rr10eU6ADuDXZwIbe3TLUm+DSUVMwjZtME2iMuRfHeNGHEGNtuMrD57eaBs/LD9zD3CX
	 IiwFeiZIUhF9tv5g3IDsSZaF6nTSx+0KKaRxjq66xXnWyovzfidkkNJsEf3hNPILCjf4Z
	 BG/HPue4tsegwp/Y4q22kzHLdf71wZIx3TLgJOSPwd69xt4r2dIFCHOxNtgqvno2Mug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FlMGUhZK;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247A8606A680
	for <sashiko-reviews@lists.linux.dev>; Mon, 30 Nov 2026 20:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 247A8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FlMGUhZK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796069340; x=1827605340;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=jE3NyC6X8zipQvwPLaYVUZoc97GVS1+5zUO/oe9aWHg=;
  b=FlMGUhZKSnp+OHevbBak2+/VxUQHAA46xSQggN1Fci4W9gQDoO9lYdiD
   OnHhEbnvYtygGYEu8sAcFBBym41h+S5XUEUgzekuuOMf43GQ6QYfnzxnx
   q502SujWTp+6Zil8QxvCA3GQO4eq0HMExEKI6yIOKm+FR9zJNOCttEIvm
   AgE0fxo/r1QDw2NV59uleC7Hw+E8LAAHjEJqKvGPr6jgVbiA1ymG9YeWR
   NWeqm7E8ErWSI7ANjfoPIpSE4+6ZOvD6/sfxV3DU2dbVrwEntz0iYsfqg
   BzjTnXZqSYsUUCcZIajw7FtjTvNxhHxvSvQVWCKcFrDowrP3Cg2AxKqAY
   g==;
X-CSE-ConnectionGUID: 2NVYICTWR+uT5Y1lEw1jyw==
X-CSE-MsgGUID: VVTK/e0ZTqWOyWJxIu9wLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4824808"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4824808"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 12:08:59 -0800
X-CSE-ConnectionGUID: 8PBlYKgsSfO/35b9cYmLAw==
X-CSE-MsgGUID: V/SwAKwcR+GIsnzKDOpwEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13402873"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by orviesa009.jf.intel.com with ESMTP; 30 Nov 2026 12:09:00 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Daniel Byrne <daniel1.byrne@intel.com>,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	sashiko-reviews@lists.linux.dev,
	dmaengine@vger.kernel.org,
	vkoul@kernel.org
Subject: Re: [PATCH 09/17] dmaengine: idxd: quarantine terminate_all's descriptor slots until the device has drained
Date: Mon, 30 Nov 2026 12:02:42 -0800
Message-ID: <20261130200242.1903330-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <auDLOAyQefl_DdwS@lizhi-Precision-Tower-5810>
References: <sashiko-outbox-178035@kernel.org> <auDLOAyQefl_DdwS@lizhi-Precision-Tower-5810>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, 27 Oct 2026 16:03:04 +0000, Frank Li wrote:
> Please fix all sashiko issues or provide explain.
>
> Frank

Hi Frank,

Both are addressed in v2 of this patch.

v2 of the series is split into three. The first two are posted:

https://lore.kernel.org/r/20261130194721.1900266-1-daniel1.byrne@intel.com
https://lore.kernel.org/r/20261130195203.1901143-1-daniel1.byrne@intel.com

This patch is in the third, which is not posted yet. It overlaps
patches 7 and 8 of Vinicius' "dmaengine: idxd: More error handling
fixes" v2, which fix terminate_all as well:

https://lore.kernel.org/r/20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com

I'll post it once that overlap is sorted out. The rest of the sashiko
findings on v1 are answered per patch, under the --- line of the v2
patches.

Thanks,
Daniel
