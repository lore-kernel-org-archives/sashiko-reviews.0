Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=42.62.85.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452534;
	b=cRHCl0g3dXXkbljYUKzHXI4TnlAh8a6/dXqzaSPDHWj83LISlX9QBQPx/UBZzBH27lPi
	 rwwhGXjKw3JpSjxUDc2JV6gfjLJbQBw5pSWKf1kcoQcQzEowJ78cLB25gojdsIe/Kyt11
	 cnx1UsKtgtoZThoBX0b3G6uiSARJrYjz3m8mhV09gdPGD4U/DwmxENrICsrnboLuF+D7v
	 tqcCHBHIQ6A2iwHvp7rAtzaB9u5b2x8S6D2FKyvwlQ5dsD0WkUscdKKhaWJP1B304Jx7K
	 OX1i5JjbH3ONqctaoJ6roEGjxFf3joPkpcMd9Xza+fGLYuIWcbMyZteU/6C8VUICh/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452534;
	h=DMARC-Filter:Received:Received:MIME-Version:Subject:Message-ID:From:
	 In-Reply-To:To:CC:X-Original-From:References:Content-Type:Date:
	 Content-Transfer-Encoding:Received:X-Lms-Return-Path:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL:
	 DKIM-Signature;
	bh=3OsY+PGqaw1RzRTU1drBkf16X8buegVFjcpqADkNtCg=;
	b=QNkDU4EYkF87CvUb1xvT7FQWOcqoU8MV8QrVO9pPn5UIoDEyyTkfNhg37cXjpK79FpJL
	 mh4WUpOB8jC0/KckEovO+sKl1ezo4tdTlHTb2hrD0RjYTpMtwNLzrXdN1fOlq61AAgcqv
	 xAQngCV1riV2NQvWMVAwp8qV96+s1LDzcIsRVUBp0X4wlDOPU1OXxYcOEXf7f/3V6u4ES
	 abj+gIaGpz+d2cip7/C8F67mToq/TBzoT3Nh8F7849sQm7cj7Sa51prGfKpZAh48JHqwG
	 SIq6X6lxBzhfZCmYP6N+M591s2ZUc3R7o/scNpPyAaWK4sbMUmePZeJiRsrMrT7VNaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=d-robotics.cc;
	spf=pass smtp.mailfrom=d-robotics.cc;
	dkim=pass header.d=d-robotics.cc header.i=@d-robotics.cc header.a=rsa-sha256 header.s=d-robotics header.b=QZ3SiK3+;
	arc=none smtp.remote-ip=42.62.85.75
Received: from spam01.horizon.auto (spam01.horizon.auto [42.62.85.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5517F606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 10:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5517F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=d-robotics.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-robotics.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-robotics.cc header.i=@d-robotics.cc header.a=rsa-sha256 header.s=d-robotics header.b=QZ3SiK3+
Received: from spam01.horizon.auto ([10.9.15.111])
	by spam01.horizon.auto with ESMTPS id 6BSA7Yf1075722
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NO);
	Mon, 28 Dec 2026 18:07:34 +0800 (+08)
	(envelope-from tao.lan@d-robotics.cc)
Received: from localhost (10.9.0.252) by exchange002.hobot.cc (10.9.15.111)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_RSA_WITH_AES_128_CBC_SHA256) id 15.1.2308.27; Mon, 28 Dec 2026
 18:07:32 +0800
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] mtd: spinand: Avoid encoding the plane select bit twice
Message-ID: <179845244632.3623109.5948255416208487766@d-robotics.cc>
From: Tao Lan <tao.lan@d-robotics.cc>
In-Reply-To: <202612070254.6B72saxv089903@spam01.horizon.auto>
To: <sashiko-reviews@lists.linux.dev>, <miquel.raynal@bootlin.com>,
        <linux-mtd@lists.infradead.org>
CC: <richard@nod.at>, <vigneshr@ti.com>, <broonie@kernel.org>,
        <vikrantyadav4802@gmail.com>
X-Original-From: Tao Lan <tao.lan@d-robotics.cc>
References: <20261204074839.3822300-1-tao.lan@d-robotics.cc> <202612070254.6B72saxv089903@spam01.horizon.auto>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 28 Dec 2026 18:07:26 +0800
Content-Transfer-Encoding: 7bit
Received: from [127.0.0.1] ([183.238.180.139]) by smtp.feishu.cn with ESMTPS; Mon, 28 Dec 2026 18:07:26 +0800
X-Lms-Return-Path: <lba+26b3234df+db6171+bootlin.com+tao.lan@d-robotics.cc>
X-ClientProxiedBy: exchange004.hobot.cc (10.9.15.112) To exchange002.hobot.cc
 (10.9.15.111)
X-DKIM-Results: [10.9.15.111]; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:spam01.horizon.auto 6BSA7Yf1075722
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-robotics.cc;
	s=d-robotics; t=1798452471;
	bh=3OsY+PGqaw1RzRTU1drBkf16X8buegVFjcpqADkNtCg=;
	h=Subject:From:In-Reply-To:To:CC:References:Date;
	b=QZ3SiK3+LjrNlsieDHBp023OgqNeQmI2KNSLtclYmwuW5y0MUnwYy+msGh1Ux5C1M
	 uvCtULqckKikogNTmibZ2dLOba9VWAPNY7LV+yphPVRq1CtrKFlUEgBI8hZMawQHUr
	 X4SOOHzVuDFHZoRLQnOyOS2fTdAhezZQccylAGQaL7NWu1nolTx3vjtlYrLCm57hPm
	 mptWr1qcNSQvqsGXL6w5plZnI5Gy4WJDEt6J2gCRA5a85Dv3GjPxBiw3PuoZJFaLY6
	 iO6qbZgqHm6La3jLL/Wjf8jVnPBD2CdcLH2PQyjlAIvKs0/1CjswBkOXJIHj93zy3d
	 H5UxAJOshUwTg==

Hi Miquel,

> Should SPINAND_HAS_READ_PLANE_SELECT_BIT and SPINAND_HAS_PROG_PLANE_SELECT_BIT
> also be removed from include/linux/mtd/spinand.h and
> drivers/mtd/nand/spi/macronix.c?

Thanks for the review. I checked the remaining references and agree
that this patch leaves both flags unused.

On the MX35UF4G24AD, programming odd eraseblocks appeared to succeed,
but they read back as erased. Removing the duplicate plane encoding
fixed this on our FPGA with the vendor kernel. I could only test the
program path on hardware, as this part does not set the read flag.

To keep the fix small for stable backports, I propose removing the
unused flags and their entries in the Macronix table in a separate
patch in v2.

Miquel, would you prefer that split or a single patch covering both
the fix and the cleanup?

Thanks,
Tao
