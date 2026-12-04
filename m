Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399216;
	b=GKE6e20CeY5gNBqJhWIYXPwqMP48vjjX/4S6nOWYrSDjVBzY08wOysAuXXhm3POX65Vp
	 xnrDSdzv8wiDsMHP0AKh5Q7f4yoqceu9sUEUXCGe4qZVsn+QfLL4TlRNiF/zpbz9BKBp1
	 8b+FvwKhBtSYg9fPBblrJnDygfU1lwkCUvDLnWWzKMKFUenTfXqDmZbjwKHOzHjb8H6qd
	 HZU4CuIpG+agrvm9g+YRWyMzXks4zBZAsyFwvDX2LvKZiw/Hmsp3jiVGvC2KP9gJbtkwE
	 NoxWvr47sQsCHqRwSY+jDXmBmNb1FTiacby8YeARt7kOS58LAFqaEQjF6Y5psemuqvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=o5IrVMATEcec8mvVO11GGsuz823ksJYl+lSHQLT76Cc=;
	b=Obe23lAxPh6RplhfkHKcy/WtnExNyyUYY4xYL0Oh1bbJL8q5eOUjG/fnBhfMbFl2+97V
	 cynR14Jhc+KGZpa6LwNO1EU6y7WUN17fJB8c0BSsnmqaeUi2uYYBC4WV+QoaXE0HWe5z1
	 nQiO6ZK/61XVAdVEZ1I/uk729nmL/ulQYIRX5mv0XGosbXwtX/m+8mCti+56gJXx8KGVS
	 WqXlmZzcZxnIPvJMnFU0lrtLvEjAXosc2UdwJ2ZwbtYghL31LyHYy3pxJGgcXSrPlMAdz
	 GClP92fnggwVhGvT1fJLD5J9VUKV6H5kBN6uDLd5Rwx8hB/V+rJ9LI6iKMIrCLswSVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNi8cNnq;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703A9606A330
	for <sashiko-reviews@lists.linux.dev>; Fri,  4 Dec 2026 15:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703A9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNi8cNnq
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so337063a91.1
        for <sashiko-reviews@lists.linux.dev>; Fri, 04 Dec 2026 07:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399216; x=1797004016; darn=lists.linux.dev;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o5IrVMATEcec8mvVO11GGsuz823ksJYl+lSHQLT76Cc=;
        b=pNi8cNnqekTPkzoDRegc0yClwtGBqJh0muhIu+aj19dZvfPn11JijD9XN7y8g5MFUW
         HQkzmAe061YmEcZ27Xgf3XbV70iDutZQNIMncueHhBFmM3QT1ZEcd/6wVl0cHVCrTZrG
         /tmNeA1IMUgth/pZvBPhX6Fk7eZWRHM7ciiFXVU8GHV+lYW+3cCTMLu4P/DYGHeF9QEE
         GkdRU2jA+jFL4SZuXjEXVyE3v7i1tUC4WKruzds3gh53c9G/sAug0g1/6jpzTKa4VYLO
         6Fbfa1QxqU0BT8IiDhE4N1nnoA1N9icwC6M2Nx8BaXojT1r1ljU6G9jVphxt1n4C+JcJ
         BUjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399216; x=1797004016;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o5IrVMATEcec8mvVO11GGsuz823ksJYl+lSHQLT76Cc=;
        b=ja4InA2d/VeIH3+TWJFmQmHnjePcQkjwbYSSeKvkPTyN+LbiG7yEFZwdZK9l6ScWdH
         PqI5xbGGOmjKrNXW/rraKu6LNT3dbARtgnyMbMqCEdx2sosgBUpwzQt2WlvCWGR+YmfP
         K1cpngV76DHJzyQeYK73hUv7KER9MTrDX1saBxotpVvq5oYHEcD+4M3BeU5H0Wpr9CTA
         VyjdiWVPWq0svacHJWyYtJ7Idsa6trNRfVMfhPcNtNSCb4NPaUvcA1/q45UUfJpZqty8
         PdH4wC4c0UowIC38n4nJV1niaPvut8rSqlADMoVF7fU65V1FtaBDybEVrJel2fQqf98R
         4CBQ==
X-Forwarded-Encrypted: i=1; AL+hErE3DeDVwDsf9mp+EiHhFd4w6vdMaqvzMgdqDZlqAiI7RvXJ5zrLdt4xgeevKs1Onbm257l1P5Eef30oO0gJqFk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFKHSDnk8Hjn7B8QgCd3wsiA54VMgJ+F1GMUMm3bEyZT+sFrK2/
	ivYASeICaC8eMa6cePPEbv5e88vLBf6t2vzRt5OcB2pmKjLcAE2cgCFA
X-Gm-Gg: AZFdTZeFR0f9KNLcMP9NDjIXWApkQQYchtuiIREEnB76AK+X9HIsQ9vwSzh08iGkpP+
	QdfH/rjPZiN+mu3uDjNQmXkaW739QLBpObu/ZwBbG6ZENyrfFem5nwcBr3SSgO6YiSIskSaWHpT
	S0NmF2qPlAH+UthDvvGizKDSHtgFhNC2+UIRdWPci2RgE4IM3yf0JhN2CbBbQ+7i+caZJao0kUk
	mxzvyOLGwysUFnv2sN/YLbtxl3Inlskdt3K8K8uePws5PHy2ddOcaNS5NOErrH3V/l8U1OyzZrR
	gSFrb3ark2c9XZbX/uVVKKxNaxvLmId4EA95IC5na57prmSchQp7WSnkgpejR84YInd685aPdQi
	XLWZZvnUhHfq+JHLTH+5CObBUvvm+pgIdaPoyEetLpEFFuzvOtruGoOZ0uDHaORvFcbHFJlOmr7
	GW6rfMlILsADzeSxLa63RJiJsqO/xdz9DnW0GwUSDXx3C3FWyKi3QanVod+vFUhirVAK948vtZv
	G74Ro4b7mfm18r1iKriEmQIPuJ+m1XzeMF8YKHrO2bSLNa3XSm5Ap/MVUmC/2Uo8ZYmcfPKLaT+
	AnijbsR/TiLpjK55wJlOMmH9pN9x1VK7hJiHqlz9xd3U5YtIs0exWuHVv8mZ807K5pMFR0k+/qV
	6mb4FsyYsvXhvevvtq4Z9WmS/zIOmymm9FpRhwl8T1+LtTPSz/PCoa5llj+zcwmjmVAk6OdfFzv
	vr1MZNbvs=
X-Received: by 2002:a17:90b:48:b0:3a4:b30b:b501 with SMTP id 98e67ed59e1d1-3b5e054cedemr2248672a91.9.1796399215762;
        Fri, 04 Dec 2026 07:46:55 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881b3sm4604815a91.2.2026.12.04.07.46.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:46:55 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/4] mm/damon/paddr: prevent address wrap in pageout
 walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 05 Dec 2026 02:36:53 +1100
Message-Id: <179639861328.2.7469336170758098705.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261204145305.581638-1-sj@kernel.org>
References: <20261204144750.581395-1-sj@kernel.org>
 <20261204145305.581638-1-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Fri, 04 Dec 2026 06:53:04 -0800 SJ Park wrote:

> Also, seems this Fixes: is wrong.  The issue has started before the
> commit, isn't it?

I thought maybe this is the right tag.

Fixes: 57223ac29584 ("mm/damon/paddr: support the pageout scheme")

The original pageout loop already advanced an unsigned long cursor by
PAGE_SIZE. v5.16's debugfs init_regions kept the supplied end address as
is, so the cursor could wrap even before addr_unit support. What do you 
think?

Thanks,
Aveline Noir
