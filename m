Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149784;
	b=UCVMyzd1BOvKnbjveTdlvdyydROLaMzPzOVQAKLToAX9+iVuQMNivlWBUJXuiTntwA2n
	 Ku/vhVRHC49jP6geHjXgqiQbLsaoODXPQWFUj02EZXW4D+NehLY+VqjoA+sHkw/282fLl
	 hC7ZkGc3hFR4tBPXRCjhIHFUxjQ/u1+GZrpYettIdAtU2OR5HVLuYfxYSNQQINPTRG7OC
	 5/p80WCy4VAgLrQjfiMwVBdsKgf6r9CfwtOXh6WPIbm3utDir0RxhYDojsX7uu1+zbGtR
	 Mi/bKZyaQ8R65JG7C5LOFoPulZFavjEIqqcRT/cun7nryuE+8uW06kzuj/M3SRih5OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Content-Type:Mime-Version:Subject:In-Reply-To:
	 Date:Cc:Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=5icSUmAgMhu3BkCzNjFGBtmokz27LGwjqksBYDqK7Yg=;
	b=E7ihtiusOc/k+N9Pg7nll67QG+xrMy7Cs8PGuqMbDAz6JDlMUbGtw4GUpDfiTkfjCvws
	 pcKLMEFw9er9ik6xmxpS7BtG87cxv4i8WOHWOepvwUolnYJnszWx4gP++OsP6WDJXbQ79
	 lYd3Ta5IJPivJe+6WOx54jyUwe++dqS29ceIx79Qxvgr4IK++SrXOYGWHWJQ+9YUd18JB
	 5VW5y3ptldG+SKreylNIHdPvFeg1OEpolNrPu05zq0d81HxE8mE5qs7CJipFEG7S6zIwe
	 1scCB8Z1Ny+oL2LtuQXqxJLxofabQ4MBJ5LWWXXdYslsMgmglYPry33H67eY/0ANx1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRP4fVal;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B1B606A31A
	for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 22:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B1B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bRP4fVal
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso2069060f8f.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 24 Dec 2026 14:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798149783; x=1798754583; darn=lists.linux.dev;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5icSUmAgMhu3BkCzNjFGBtmokz27LGwjqksBYDqK7Yg=;
        b=bRP4fValei63nNWGOTAyuL17/SbyB/IhonkWYs+E1kVSgDPJtCvZKfVtDD6j4WjX34
         9WTWGj1Xf93kwMxabfNZ9p1G4IMe5SPeYYwILuiLbztBYxsvyZv/NPzmxnpPDLGsNQq8
         FKJ4r2fXH+EdzimU/lDzT/u84dF5O1RGfzJHbsSHTzJdz57n2lUib2z9r9NOwTJktObe
         mhPRKsRa5WcBNoTWuBoJ6sk4JSBAeaFaHHYjheS8xpDgIw6WNp0QIcwOBAellnZAehVm
         3+zzpd9Q5ZJOHdOOUxkiRngaAIMI8biSLxmnmkZQ/qXHYs1zSojqigY59oaRCRtzr6SI
         RpDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149783; x=1798754583;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:subject:mime-version:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5icSUmAgMhu3BkCzNjFGBtmokz27LGwjqksBYDqK7Yg=;
        b=xPJay2czqcP6HOhBeCXPqmhGo6pwsUu0CiDZiadq4ENKAwYnKi04KxoUklddfs1aip
         wnCsm8UNsddDEVtVjWpyCYoQ0PLfvKV9+Z4zk92GQo2LidTJQcaRon55svVuRMYxepov
         EH1vcn6YQ11CwP/a55+lWm8DPMfTbM7ZDB5KtWNCqKWY2tVCUEkelESJczdi5H0h7MmJ
         IEyRWbuGVPW4LG8jTiV6ONSjyZ8KyEu2GTy2AgSgZ8Um7FcNtbYbVL7gsfIL3jLKcBdv
         9HxZxtRROx1NuQzRVozJVT9ErphY0tPZAVTTEu5HEhzgPv3oMwV29vMN4dviRHeTqtbw
         FesA==
X-Gm-Message-State: AB4q+uFoMrrcEx5SeXOK8wHsrl26nIWa4lrF+ktJm4v0smjxxkiuirLy
	9Gf+mA7YE528/JYpMAadoggne0Q7y/hCKSMidLwRnuKvIVNG9D9YxkdkOVd/6AE27uU=
X-Gm-Gg: AZFdTZcPqqWDI5gGu6gC30J4ay4qNKzxZ7AEkMCQsD1WpzcCG8mWVo1+R9wHkUtuwA4
	cazUYIVUmWizBt4RKec+RtRFbLtP0U+0AmsEwfR9xhal1pKOy5hpHwOl/ErsF+xF6FBqfxiT5pe
	0ZFB5jDDFamrU2ZUjUiqgz28Sh3HRHgTiriPl5W+qVxRqU5yJAtjmnGW/LuVGM42jvf69CeQEir
	YiL2tiBIUmf8QJ2kKI/tRF+Psbw/Fxdhv9wmt1I7vbYD8xkBziU9RdbaLkKgiGq/ZlwCZho6Oju
	PdY1QeVxTRHvUXlN9b/jUFVdOzAvhZvNCLTa2Myb0owGOw4mnBC3/8bRhqcAYwagjSfgtQ0CPHO
	VQ5xSMLUDQOP7RjxYyFYURNYXyUc1Df7WAwszOPseGOv5AQQ9IX1UqopIRLI0mD89YYc2XLNf/t
	sIA9hEB6QV616sI42TCS7RvuiYHIL6dEircmcBTWwGdvP31gCVbO/6MTAG6TIAgwQA8bB0l+6T/
	e4uDxQsCAAyCbrj0gio+EQnTUl72hMGKGHeQtXxcTOdJV0P9FEiGoj8/ekl+k5ADf50PCFrB/Gg
	+dDNNNhoMyXQ53jOtPi0oWakCoP9Az54iZ/VBRdwBshOGwCZJdy4e51C9w7EGhJ3/sX56m8G/7a
	1NMMvqn6XXviCPmfy8DmDiskRBAcoM0lPCscgZ644
X-Received: by 2002:a5d:59c4:0:b0:4f1:5180:5a04 with SMTP id ffacd0b85a97d-4f151805abdmr4572498f8f.24.1798149782730;
        Thu, 24 Dec 2026 14:03:02 -0800 (PST)
Received: from smtpclient.apple ([2a02:587:9813:6900:7410:d523:29f4:53a5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm14273528f8f.0.2026.12.24.14.03.01
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 24 Dec 2026 14:03:02 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
X-Google-Original-From: Michail Andreas Michalopoulos <Mike.michalo@gmail.com>
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: Re: [PATCH] ksmbd: do not grant access for a deny ACE
In-Reply-To: <sashiko-outbox-287706@kernel.org>
Date: Fri, 25 Dec 2026 00:02:50 +0200
Cc: linux-cifs@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <DE8054BE-5E1B-4FC1-89BE-D52A79BBA794@gmail.com>
References: <20261224212332.66960-1-mike.michalo@gmail.com>
 <sashiko-outbox-287706@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3864.700.51.1.1)

This is quite a big patch so I will work on it further and post a v2 soon. 
Sashiko pointed out an important problem in its review. 

Thanks!
Michalis

Merry Christmas to anyone that might be reading this!
