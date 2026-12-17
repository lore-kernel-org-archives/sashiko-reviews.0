Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526230;
	b=SwCByFr/Y7SF/l5Q5rNTgly93asPz09vJI1Jbyl0MLALlRo5xnx2auCwr1LNaOWt164w
	 WXTiiedPsSxJu5cGDQsib9lGXjlGnfWLzxF8dPmN+HomJ22Kljl3trOiDprM/eV8SPQ2k
	 O7kB37zZjRVosBnieHQbrxYW6DVtI8LcX4cKBP/vVDp4wm9EZZfSwE/S8bYY9kPwQphpc
	 ObA+7wds+rfv2KLkZb1nsIAu6n365M4wCNWne90LGfH32v8+qbACmPoIDu3+fvb7HV7nc
	 r8Tv8Z5FM5F+of4iz7DIE0HeuFlH/6+mWe1/8jbqaHCVrjnFBFTmSQsI/LctrOj744A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer;
	bh=j14Xxc42rsETSOiLuA53HMSQYl20I9U7dNc8DnsmxlA=;
	b=e2WKv4wMcNKFnoRQctfDzqk9Hh0t0sXPOj/mByogoFADn6O4PnztRky69q69VinoiCyT
	 0xU0SkY3CCfVwuMB2BjvQJCc0z9w9w5Ktj8znI14J/SgwKlM+BkA81geDVQgAD61ofd6f
	 9CgddhqF6YhYCndrzuoIb/xHnTYr5OYrvrWvGtzLsTvxb6HXVOV1XjAgsDun50CF1gNkb
	 yeqe9K3zdUUFp8AVQ2Bsjrz+z49gn34j9VYX6H3AwRaD1tsYvA5vDfQYI0BmIHmq10KFw
	 1P2WHHyUSV6a0MfEmAGrFh9e3uhYiXSrsfip1m/IF0rqPYPPVyOK7IxGkzTaIBUgJ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=bxr243m5;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E938606A699
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 16:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E938606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=bxr243m5
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5361e313e63so10310911cf.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 08:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797526228; x=1798131028; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j14Xxc42rsETSOiLuA53HMSQYl20I9U7dNc8DnsmxlA=;
        b=bxr243m5CTgFaYnz8bNWpVsaUPEPa/Wiw4ouM8EA3CYCDMFqcSf/LtnRBzbq2AKECW
         CcvXZXLOxbG2hxumCn90fyeMIisDejcV5zOFabaI7BG6OrcW/r8Mx1e6Nb/mCa1TsNxh
         LJGic95aEtItqpn9wGcdx51yDCb+0+kBja70XtZzlCJhIZaRvBErz9MVK9VQjzL+pYV7
         JvTL0oMNFj19SDd0kLppN0Owf3sX07ReIrki3Gv41ZKSIk9/MlnYAffwF7F01cFBFTDS
         I4bPPel9d4Jiu3afICigJ9xgBAdBf37OJwRPFMSORvqjsag7uCB2RT+NNqJsoBHUaO8Q
         4Sew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526228; x=1798131028;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j14Xxc42rsETSOiLuA53HMSQYl20I9U7dNc8DnsmxlA=;
        b=CFvogPbsjyO75hyONdTTwt6iK7FeCZw6kL1EzisC1QFp0+WjSu0fORkX5soLHIOv5W
         X4AzordtsQDK06bib2KSTo0vwswygAvNyHsdaigesIHSeN40Zen73W5r0XeS+Gn7wt1C
         lFyAlCx0d58zX1DK+EOcKSybxsz9zillP7aeqV61KsAU4aXlWGAa25mRyzzFy7TCufyh
         hiCaOdWRw8fFU2ejbmQVEdLqg8YsA1CjCNqZ5/9pu9ZwBZrFNXXxgpkxlOhtT7m+uvJX
         XxBlXYdsFb34otgdYzsq8D8VG2hWC26I8uL9PTnpO/t2HRKVwCpRGYGpJavrqkx/usek
         kXEA==
X-Gm-Message-State: AB4q+uGX1K6Ej1hWkArSOIyLDhJYo9jPOQjxotTPh446ua6giBkMNtNC
	1TFXYgpCbOfATc2MGLXEc8ZgwBcjCq6LcRrlkLP1mp5BmW82j8TxgeeVDoi2lXMQNd8=
X-Gm-Gg: AZFdTZfEPOd6Qioti0R93UHykkoVl/Bgs96TQO/B+Sy9bc1aF0SOVKdvfelMU8T+OXp
	UFoJFgyVzEThxbKIU1la7wa0xQbTLskDwPigngb8GZHRPLkgx+Da4cmILnL6EAbh6cUvH7LXgxK
	cNvUZYboPbSw4Cdua4+BIc146bPjfuVeN5zOKdOP9ahFoC+NjcRwE1Mzfs/hnWtA1Rs/1YNHyUJ
	bep4usGf0R4SqroW0RInpJcI4yfFVG9s4koF+LXoEAtErjJZwVi7/JXXGs3zGUjO1xnHXSQY10P
	IEq1K+FBpFFUlKiRNXt4xUEmeeOaJwyUnArY0lLq7zFvLammy4qf2keBbfdCwBYnhoOLpZG8TNG
	7c6nZ7wlw+ysJk5KmUB5zY9EnWRgM0TsnjY1wOz8e4m6/t3wykL9mUycHzwFmipy0AiGI8muNhf
	fx/eNG/Gf1n5CPRL3jnG1oGq+ic3rUlwwcUTYjESb79pLuxELC/0OBgF5fI3Uw/QcyzCE6rvR4o
	QA7lskWSHWstIc9WnE5p5yPCLafr3WMUkLTj5rPYNv0eFmRDlOWl0WvZrvsw4WGZvAIySoJmdcT
	AFvRyX3b6o/VO8KkNyH5a6FhkGQszu0ohYgFvd5a4MPwyZ3WpxNGc/X+nE2omwmGNCSQgVSo8g2
	VQlTAK9M1Zlce4XQrF/TxcL5/jn4=
X-Received: by 2002:ac8:5d11:0:b0:560:4ae7:159f with SMTP id d75a77b69052e-56050a9f5cfmr32327641cf.35.1797526228230;
        Thu, 17 Dec 2026 08:50:28 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm48090901cf.19.2026.12.17.08.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:50:27 -0800 (PST)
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
Subject: Re: [PATCH 6/6] selftests/mm: cover mempolicy nodemask bounds
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: sashiko-reviews@lists.linux.dev
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org
In-Reply-To: <sashiko-outbox-265795@kernel.org>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-6-25d5529aa0d6@gourry.net>
 <sashiko-outbox-265795@kernel.org>
Date: Thu, 17 Dec 2026 11:50:26 -0500
Message-Id: <179752622683.2329398.4904355023341964302.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-12 16:39 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] selftests/mm: mempolicy input_padding() scales quadratically
>   and times out
> - [Medium] selftests/mm: run_vmtests.sh fails mempolicy_32 without IA32
>   emulation
> - [Low] selftests/mm: mempolicy_32 rule omits CPPFLAGS, LDFLAGS, and
>   LOCAL_HDRS

I will clean these up tomorrow before the holiday chunk, but there's no
rush for these commits so please don't prioritize it.

-- 
Gregory Price (Meta) <gourry@gourry.net>
