Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814499;
	b=xj618rTKdO8TgDenzQMG+maN8tL8N4N9qFpl99smDLvPE73qSfch93yZfEIbnlH0pis6
	 p8JT18L0PscIhsVWL8T3fUDAQyUmOcE/MpY5VHBGskfrgU1VFEBpgm+4CP5CSvqssE+A7
	 OdmJkyn76K6P2Gpn6fpVQ5iYqOBMlzPM4L1dn9RauMYakM2tbu3Y/TFMZkqYcb5fMcIc1
	 S3AedPm0F/k/tss/J258KnHvi//6Kgrhkl26rg+1ZJN5GUp2ifWZJI0wRunQVgx0hfUIE
	 L0Dk3X6x3hMvZHbAz02/HDc/MQ6iqzaQuXPF4kYZqBbeYSi4CBdcv9Xj4isp6THsj/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814499;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=P0403AGWklngkiBxn7LWVWJ+HHYwRXVCLLpxtJRV4JQ=;
	b=rT4iDy+herHvD0Sz/CI6pdqxACzsfAHDG4+BHEx0nI3JEN3hpIY7lhInxuD63sbQh47R
	 rJ6WiJv3nRxs13WX2LbieyxjHXZ8cagFDaHvVFTl4CIBGqYwzrgAZrzF9BO/gkw1rGect
	 0iJ2cH0xdOu5l0kAq7xaSYpRLjdRwHdWe18X/3L+hhZFRSMh4+5RTd1yAFuYws9Ne4UM9
	 xxvHqGQ2uQCNqiiziyhnlq0FW487X0pNmG0/wsPBQT/rk61tgHwRaCcWQeEc4kCV/zSUx
	 /SxNHo2b0V1rjJR9389bfZMJdySup89yy1qfELJnNDap8ZsfA6Tj8e8A8nRHaMMF6aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=eYvSEA++;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3407606A31F
	for <sashiko-reviews@lists.linux.dev>; Fri,  1 Jan 2027 14:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3407606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=eYvSEA++
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=eYvSEA++gOSPucVHhHBob82SMIRTpKtT9C26S81ne8AI5cktW6V2nEYryAMsmhIqbuvbCqJEU8ve0
	 c+drgVvC/PgwxvGhdJ17u3Pn8dPZ8PVILfrBvhijfkQFGzCLLtKY3/GfenXP+NiL181G4fbCTbX1fa
	 jXeuvFPx+Oa0iXaA=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b37bb165c9-a1900;
	Fri, 01 Jan 2027 22:41:34 +0800 (CST)
X-RM-TRANSID:2ee96b37bb165c9-a1900
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.60] (unknown[112.23.106.205])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b37bb1dbe0-97a45;
	Fri, 01 Jan 2027 22:41:34 +0800 (CST)
X-RM-TRANSID:2ee46b37bb1dbe0-97a45
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, Quentin Monnet <qmo@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Tianyi Chen <hi@tychen.cc>, yana06070@163.com
Subject: Re: [PATCH bpf-next v2 1/4] bpftool: Reject empty keywords in net attach and detach
In-Reply-To: <sashiko-outbox-294727@kernel.org>
References: <20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com> <20270101124819.822fd55ae1d04112.empty@cmss.chinamobile.com> <sashiko-outbox-294727@kernel.org>
Date: Fri, 01 Jan 2027 22:41:33 +0800
Message-ID: <20270101144133.03a4e2dd84e22c77.sashiko@cmss.chinamobile.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

> Should empty strings be rejected in is_prefix() itself instead of adding
> per-caller guards across net.c?

I tried that and ran into a problem with JSON batch mode.

  printf "%s\n" "prog tracelog ''" | bpftool -j batch file -

On 204d9a62039b this returns a JSON error. With !*pfx in is_prefix(),
do_tracelog_any() calls usage() while the batch object is still
open. jsonw_destroy() then hits its depth assertion and bpftool
aborts.

"prog tracelog unknown" already takes that path. The change would
make an empty argument take it too.

> Leaving is_prefix() unchanged also leaves the same bug active elsewhere:

Yes, v2 still accepts "net ''" and an empty flag in "cgroup attach".
I kept the checks in net.c for this series. I'd fix the batch error
paths separately before changing is_prefix() for all commands.

Thanks,
Xia


