Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960184;
	b=n5WblpmYUc16SikR3/iwG8IKuy8Q2elFSMA9DtT8swuntH9Cj4iMJEEcEtZvZpOjd4uK
	 gxEKu6IF1hT6z2rPVpoZJ2jrj3+RSy8n4wiQdEZlg1rdkZF0s0J7CBiO+y3MPn6h4EUcf
	 QSwbdzlQuJ7vBQYykRmS7+q9Pexs5Kpy/0MlfJw/Th4fL7BdVXEA3BqXbOKwWQhQ8BKZd
	 5U+hJhFhdmb4wAE+6klGTh5EPCnHILU5A2RM1yM6Js8rDUeueIHnruc8GISI01UrrAnAq
	 qYL5vdTTOfToW8b9ghKasmtz86mNk46qwpolbVTqMMZZ6ZH20E+AUc6coso0oOa0C2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=Q6GO73SdmhlTwvcQPUUJWHSdXSIYlUGULhze9aWsdYs=;
	b=sDCHWPkJQH12Fv7GqcIailUAFNdJBouX8CTsXYWq66bkXQIr+WBjf+HmHDa2W9qHkF8e
	 PCBWKeWt4S7KWkYL49CJJRfYGNX3uNOCR9L2Yzf6HRMwo+jBr44JrvoJAnYX51Bkgtmn9
	 X5MS1zqbQWHQfLxO9UtllwEn01SQgbZzuLeKlfoMyGdo3q1KDXfl5fkMODCUk3P49esY7
	 QbHkOeJbFB4hlzLyiIhdZ7joEgfzpG2f182spr6aoJcvYtf2YrJ/YK/tRTEs0JAgsgIqc
	 j7ZTPnS4kcgHLJYEs8LIh5Q8l/mPSBXtKnbqSQjgnippVTQ6ggi8Fvlz/FimxvlQEjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UjTlF+Q3;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5725F606A31D
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5725F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UjTlF+Q3
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-677bc4704cbso550072d50.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:36:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960183; x=1797564983; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q6GO73SdmhlTwvcQPUUJWHSdXSIYlUGULhze9aWsdYs=;
        b=UjTlF+Q3SKaW5GLA+7ow6Q3FWwg5xvvtB6HcBlw+r1Uh403mmh93fjDxuQAAlVxsDe
         saSAhFARZfdtuygbMGOya4jlnYIBE+y0sFlO3+ua3nVblIYioy32QFjXk+dTdjCle12c
         HryAIc8thrU9xOPxN3H9yijj41CD50v8JRELE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960183; x=1797564983;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6GO73SdmhlTwvcQPUUJWHSdXSIYlUGULhze9aWsdYs=;
        b=o77aWRNm6azdVSdqW0b6KZEuZ6fCexs1lqt/5rgLVz/cTKYFSks2+vXkw6woO4dg/k
         IeBy1HaynZ4SMYEvRFbc+ygoCazVq0rdRLMjUZAWJN3ktmIocMscE6kkXdmOqDzcZBjr
         /fGsBPPBWGx1wsbPrUgIVZxYWPkn57/tfZOhn95c1IzRE3yhMcsgiQVJPnQANnBYhj5P
         H0FgFRB7ZMhH6ZrOG3nlFuY+9EQHv/hoh9Qjra98WtM3OvX2hLeWlA5zU0uIljzx0IJE
         iyo6O2+b/gKBG/GiTYon6zAzHqUxJ4ZdPD+T3TH3sBMYLUyWioCqq3CtZtdDTtnFvByf
         IvMg==
X-Gm-Message-State: APuU4Z8TVfvvCjXllCkne2cwqcSld1+eNZ7UfmAnjrL/boGNd9M4j4Ps
	Q18qBAKiPn8vMXzKcE+Hg59lV7tF65qC/8IGI5TdsNSchaNsHCKn45lnMVwE1blE8FW2B+FdfZf
	Hj5nO4DaZXnbO
X-Gm-Gg: AZFdTZf0+sdNun8aw7rxEAZpM/s95Svi8/nTxAAwocUUW/muI44+dmsJ6I3eMQDjo11
	5KZ3iUEycV9/y7ra8qWBrRgMYFVd5Dk0bFWoarK4c/j4Fd+BIiWDpq2/qqNZyLBQ3vbHBAPeB/6
	si0ezFSW54WSVcmxxABikTg8u4fgZSr0YfU71ZBwTrCQ/ugwMMWhTJUdHK6dm1Vx2id3LWaF3Qf
	ZXfna8m67yLsr54wDgbqpQWd6mdIVbGgb9GBFFNzEBmry2D1pF1eLjeg0LBTBz8jRetvEBo6ox+
	LBergkyzbIHbSBeuW82Ge5TwAi2bmzDwh9isxbKr71dPnQkEBL0pGb99yQyQdywBsuGvYA4xRI+
	tOYOWqvxUOXWhHqW/GrJPBHbs32yCiVzbpl5A3P/TWKyP6JFjlqDO98/JcZUxnHB2FVoTd3Vle4
	6tNP+vVKJqa0olyM6ILTujfAAL/jqKBdIsJF+eyLV1lKAVdlFK7B1qrw4SAMfyES96GTRMW9tPV
	+0/6kG7jfnr9TaXGkOxBTHCl0fY9/beFvdbC2HvP0SvlV9a6AvFIkwyBuG7Kb7iUOKm2ilXC+mb
	umw0Y3An/vM6n6EzfhR5UxXUgI2OSCJi0FxtDW81XcBgbC33mmbnanhPJ9zHUPYpLJ0VW9hIcSF
	te6L3mt47nQgJGFw80xQD8wNSnQHLJW31Fv4RKZqaDpWVZReZ8l58p1y1xS5J1hJgUB8mthmxCN
	H8KlyZZy5KnZaakkfsnvRKy0Yr6czqEmYigWpS/1YcsBXBwsbCHUMM+lFXrBVUifAPGGHQ3F0FT
	uQJJTpMzVJAEIkauBlJVy5VdJRzgN4Q/a58rBwr
X-Received: by 2002:a05:690e:408f:b0:67d:b870:a324 with SMTP id 956f58d0204a3-6804fe95dafmr922925d50.7.1796960183085;
        Thu, 10 Dec 2026 19:36:23 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b9ae0bsm635033d50.23.2026.12.10.19.36.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:22 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:20 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Petr Mladek <pmladek@suse.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Steven Rostedt <rostedt@goodmis.org>,
 John Ogness <john.ogness@linutronix.de>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
 Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
 Breno Leitao <leitao@debian.org>, Xuanqiang Luo <xuanqiang.luo@linux.dev>,
 kernel-team@meta.com
Subject: Re: [PATCH v9 10/18] printk: Don't filter sysrq output below the
 global loglevel
In-Reply-To: <sashiko-outbox-253289@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <2a96c255bb6d8f7faf326e03f4c258dc829bde45.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253289@kernel.org>
Message-ID: <axtvtO-0BtVRlwSM@chrisdown.name>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sashiko-bot@kernel.org writes:
>Do deferred sysrq workqueue handlers miss LOG_IGNORE_PER_CON tagging?

Yes. Only records stored while the handler runs are tagged, so workqueue
handler ones are filtered like any other message.

In v10 I'll tag sysrq's own work items as well.

>Should printk_delay() and suppress_message_printing_everywhere() also
>account for is_printk_ignore_con_level()?

Yes, I'll apply the same floor there in v10.
