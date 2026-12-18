Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559062;
	b=KuOx8NxKJuJhOkxXZme6NqLfb6qmyZb2+BgI5CS2eJqS/iVt84bP1B/3cN/ayEegHJ34
	 H6sKjG355TQSCplEllM/qqJ5XASkSpX5syDK9mf7gOUPPdj2vQxfc6AOHYn+er1BAM/Tk
	 ASh4WnnhZqdLj86XAyxKsjsKIBOOCAbqdX82z3FdXncfPJLpahfsDXmjMX+zI61DvZ3XU
	 BA8bJFoICxx+9Ut5mHi51SfmF8F/TK3dTU9J8k5c4X94nBs6mI+Q5t0HEGL7kb29seffT
	 FdHJ99Et04cx8UiXg2ePF3FKf/veORnYs4wt3kXEFSFLWLJPD1v6i60UnsSNOgovmIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HrTmnVn7U4OlMphc99QbxeC2PJUAzXFam72jhNm0qL0=;
	b=a0/pvPhIafdLHAQ3YG+HF3/1UCMu/M0Y09OQ3n9cpU71myO7lLyH2s6H3/7jT/u15WpD
	 Vpzvxhr+Ghw35nLyDi/XmLNtfF7xABOl8ZcSqO89P8KpfeHqVdRQKq4eeO5wnqRyhasYy
	 6TFaGqENKeeNDcx1mbwLP5nO52uA4XH6gWczYOIfSl3yoftTzeIHJSx5Wj4KZZxIZdTHp
	 hKRA1PYR6y0x8jH03RnS+tmaxDYBbjh+AgFd58peoZwQq3t65nIIoWMavIpU347Eooolh
	 HKvsynjNvSJ6XJJd/rtLh0tb4YXLNLcW2p8xe6nHcZw3GgkTs18A49yH/oyhwUNuKxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2xidztO;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479E3606A6A4
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 01:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 479E3606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2xidztO
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so864053a91.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 17:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797559060; x=1798163860; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HrTmnVn7U4OlMphc99QbxeC2PJUAzXFam72jhNm0qL0=;
        b=B2xidztOj3AK+LSg2WJ3QE+FLYzv+d0f96uKkiz6YCsplCPukL2WVbxZtJVKvPvYH1
         kKedxm2zTvxGUfDV4W4tsGaDJB47SUaCT/MrK949TKW3riWFaqlsfQRQYxTU/9GCkKkp
         /hHHpjQSs21UhCbfhBFhcFF1IrMw2RBDoXA4LjlJ1TUpqsU4mXcueGlodOhgPZitqxsH
         PCHvIquHr0ASDV/FE90ERhDZB8axq4A8kKwVayYc0O/JTxzw1v8jty2QQgXmawiPjSsB
         KPJzDccFS69zcSZZzesvIaLjVTIEjhFoDrtqFCoPV68+XAnv7qq40orD5lqqHfyAwFPg
         dhwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559060; x=1798163860;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HrTmnVn7U4OlMphc99QbxeC2PJUAzXFam72jhNm0qL0=;
        b=F8Wpmc0VsM9pqL954eYbEK9DRX40MKeYa2WgEUPR16x+h9KX8USj/esf/xUeRl5XB5
         wlnB6zk/ttH5A5CmHofvdzKf4Gq2a7paJMY6LympKZn/JUQq0HiCFYsKopTYOcJljyoS
         czRCrEBJ0kqnBU+dwBj/YmO31FXjO2HDSFAdvmBSsqcv86EDkJalpZ8+9xtsh8v2bV3y
         6gNhMzw502Aef2ynP4nt9/w7L+1y899/zF1ujUnSC2FxGaBavGUdSc+9Zu6A/ADL+QUL
         uhxFxqb6F05zYuJe/3bVjh6VrY3mbNGVZ3vOHkiJWwGjmuon5yoFv3vjuyVZgSwUu63F
         Giww==
X-Gm-Message-State: AB4q+uGCUWZqiidpyQcgoqRrtW51ym0LOAHhRaCZDGMpeVDWpvOAHvyt
	4uapFTROMgT5GgPDKrwsKkLkqJ6wOA+49A+cCo4DxTGqnty5jJf6jduD
X-Gm-Gg: AZFdTZfgj2KJT4mvu3n2V24GziA3rwbFUyESpHFjMqLxjMKFJh/SFYZR5i2rIgjJPqB
	ewM4LKQk3hbbQ8SMDwbWsZ6xAtfXMsfxHvNsy+H/i+F3+iXTF2lEzPXTWF9BEDQpB9E5556h76r
	tfTNciQY3upqsv765RuKkwYifK1EDqxYRABk3j0m9siKsgJ1wIFJPYqeINgtadEbpNx2hkjEkTg
	Klz+iDUlsXw/NyGRK70Vw5sOsNhr2v2VHD5OE9MQp+lSDXg9IiSKEjVmR4IM1diaLtvr51X3USo
	U06UbjpaSqTjqw2UTkpHeTlhP0KyBID6eBt+q9oFyAdr3+DKYjqchcaWwegSLznZRuj8QUGdFip
	4p4O0oHC3kQo/SgzgNEYaZuxCR5sUME2iMjePlZoUYNXjWcb9wmhy55WjVQdRN95f1sqLn5CONr
	3Utxuq8M2WJ+/QgKde4oYyYqY5/9KC6fmK2QPjBbIUPWfb62UBbyM3GHUQRbQKjOAGYZceIyTXo
	FMcCWf4qcwRf3Ejn/YCnYVadhGN7/tjnds0fBnjWjTysWK4DmJd2lD0b6nuZbMxRx+2gWR2z+PA
	g/A0vLrBCn3dlu+4bzk5Z3y6mDfvlcjt/OYhzdj5aiuYyTYbDzmXEYcpHOnmjGFz3bpBgO7FodW
	e+9V8ayFfoTGTt1zRbionqo1ymFINXcEAoK62ULxyGFNtdQ==
X-Received: by 2002:a17:90b:2604:b0:3b9:4b07:8b2c with SMTP id 98e67ed59e1d1-3b9701cadb3mr2925828a91.17.1797559060420;
        Thu, 17 Dec 2026 17:57:40 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm6076548a91.3.2026.12.17.17.57.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:57:40 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev, linux-hwmon@vger.kernel.org
Subject: Re: [PATCH] hwmon: (xgene) fix teardown race in xgene_hwmon_remove()
Date: Fri, 18 Dec 2026 09:57:37 +0800
Message-ID: <179755905719.2804281.14699519890138512172.2804281@gmail.com>
In-Reply-To: <3535d392-0cfd-4149-949e-4f7730798a9d@roeck-us.net>
References: <20261217142621.2183503-1-shunsheng1218@gmail.com> <sashiko-outbox-275495@kernel.org> <3535d392-0cfd-4149-949e-4f7730798a9d@roeck-us.net>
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

On Thu, Dec 17, 2026 at 07:35:21AM -0800, Guenter Roeck wrote:
> On 12/17/26 06:36, sashiko-bot@kernel.org wrote:
> > The teardown ordering bug has been present since the driver was added, and
> > commit cb090e64cf25 ("hwmon: (xgene) Fix use after free bug in
> > xgene_hwmon_remove due to race condition") left it incomplete.  Should this
> > tag be:
> >
> >    Fixes: ed42cfa881e1 ("hwmon: Add xgene hwmon driver")
> >
> I agree.

Thanks, Guenter.

Agreed. I checked the history again, and the RX callbacks, work
scheduling, and FIFO-before-mailbox teardown order were already present
in the original driver.

The correct tag is:

Fixes: ed42cfa881e1 ("hwmon: Add xgene hwmon driver")

I'll avoid sending a v2 just for this metadata correction. Please feel
free to adjust the tag when applying the patch, or let me know if you
would prefer a v2.

Thanks,
Yaohan
