Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866167;
	b=CcciZo7l5jCWytEcy58e4EB26hu3PvZzPHUyWuqyRdDdi/84BuYEkgD5G8lPzQIYeWQx
	 66PAU5jIOIDoEj7sk/H4nAQz9ethm1EUmqYHviVaqqd6WXqN2HwFWU+UCBW03ZK8UuSsI
	 E/RZHeNV9rcZHnrkUlpg5B04vV7DcADfkou8KIL1Yt6VTc/G2eWDMEF6gyns9cymPkUGP
	 iELBiosxrRJeBAdzIzT+ruTUO/7xBnakTKU8+hTgrFlfqG2GBmBcuTAIwP/DjdCElm4ET
	 2CyJDyUfl+9fz/Btm9Q6yPHXb38F6pJDTwrDVBok+REo+Hud6T7CZ9EdRwok0GwNyfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=b72CnJ+kI0WRP9EZ/02Hq+HATqg6t6s4z42fArTdP+E=;
	b=iSdAnoOmbmEO6t8OMOcQ3Hk8nl7R5QOk4qvG3BPBHQZXlqXFNdLjgneiM7ZIk+AAi52s
	 U3WsbeyBBbBWPy7HQtW+2yxpFmEHUNlXIoakKefjVFPr13GghYY/cXSZBLY8I4hnW1MoV
	 o7lPmCOm0CDMfeogMNTzcsgrs7Lg/MbW26JsyzTy4Accpt1iYTa3TfuF5ypX6liySbZbg
	 /oz+u2JXldWvH+LdY5mpCki5l52jaugXxOmyRy/xH5dcJSr0N2pBlJjfkpCrS+5sW29ye
	 8PifKMu6ya0hhdNGidc287m1q/bzEpKWn8jr7tgZbuQXpbG60E3rPx09qJu+Rx5mpdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fnoT+neT;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647FC606A335
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 15:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 647FC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fnoT+neT
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so1405818f8f.3
        for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 07:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866166; x=1798470966; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=b72CnJ+kI0WRP9EZ/02Hq+HATqg6t6s4z42fArTdP+E=;
        b=fnoT+neT/DmfFaNs3Ncna0SHSFP9U6/1EQbvPVDOxYsgcvRjf5InmP6zkBAkHPggQi
         BxaDNwuA9oJcDg8bI6xZbFQENa6TB0exCjDFtG2HbOMZkGqtfKXIBm6+bIrTgFnoCEoG
         IY6p8l8rCUN/hqz8KOjKEcRSIYnfI9s/uXdyU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866166; x=1798470966;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b72CnJ+kI0WRP9EZ/02Hq+HATqg6t6s4z42fArTdP+E=;
        b=nnUhVL9PZp3SKziCYQ+x8lAG3Q9Y1cRvOtP4CnEATBascLGD015gJM4s1npvWqxL9c
         Al8+aTo6pjCgIix+rln52HXMdd+2RkHu+j6hjabQSQfHpgsnnJW8o4JREnm1bMlOs9GP
         yaD+2KZg49QFRVaR5DpvhdXB4HRfv5p2fVkWNy1GHCGPL803KAHeU9V65KwnpjkD302B
         iBImu/R1FF9/0Y6FnZX0/wn+G+bCGm/XA+4OuVyzwJ6bXTtQVtGIsLDYNP5kJ/mkuKQb
         E0dq/Om0PSZyVtc8yoE69QoiPsfmWXvJTStGpgyf/HuaJUwCvo4g3uD7V5uP3w6xBF0V
         zvlQ==
X-Gm-Message-State: AB4q+uHziS7H+ykjSLcaULdWCLiB2mrKKo8G0adQwzASei+GvKnfFFX/
	9c2alMH/P2K3OqYrsNiM+bMbF2WipWjxFYOTFsPMjP7HcWpRKRg+ERe7V0G9NeknlLk=
X-Gm-Gg: AZFdTZcWgPi5//765G1F8O/ffo20CWlGeypBX/qiqnwq4D+pYv0uHbUhH66myQULEOy
	5CETyHvMURaSvlaR8DG6tUglhAbaSD+5gVfApNZN1OpJlus9QbVOXZ5YJ9l3RmDXJGbbBYPACIU
	wmWjj38rEgWIDHM6KpAWSaGQLPUFLyKRWJqzNfjboS7AjUmCkUWNkq5ziEQ40uX71VSLeZN8OES
	T9gtRRhEQShDZiWJWVIgT69RGmF3alpUEs/ANlpeYFyQsAGkKYK0WCtcKtnKQsgAewZlFgVJ+qK
	9/0IGmQQf4oYjY5uMqEk8hlZPfhiRU7PdMLIO0eDhYIS04FRkO006Q8T4373MeDNuvr4X5HcfV3
	zw1amGE2DwusJIBV76LvX+NrLZfyvNyh8gOCZkWtqxDDQx3xLUCpJTFQkZJodSOwXQagFbkRMkT
	Dd/EfwxNHvEmqfdZUl/ZhZJ/zgRgn0Ix7Lz51MNlE9G3p51251CfAY4qoQFa4OeCIId7E9x2GD6
	nwHl3jwHuZDbGckG80zKTx0gWF0RDwavsfrcpy68cjPVib/i+an7iqDuRljXwHtO0OawaSeprfw
	V2FHqoQQmmur2vjvX8Lzppq3csVopUcjwuzOoLVkkGwsiCt3mc4dbZ6nAtR8y8W5pmeHLISbvCS
	1NhRMK9KUI10Ry7EZDIKh43mHz/lbixG7o+q5VAbnVGDGp5nW3IOXj68crz0OTSBgnm75hdwzUf
	4oGK/wV8W90WNrucC7JhKpH+AaknrRcbz00uNHbit4/dAwWd2wpBR5eP3kPIjAC/BmJdGo1D41a
	TZ3/JQ5GKk=
X-Received: by 2002:a05:6000:26ca:b0:4ef:1733:990 with SMTP id ffacd0b85a97d-4ef17330af1mr13062345f8f.33.1797866165830;
        Mon, 21 Dec 2026 07:16:05 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460ecsm17872416f8f.14.2026.12.21.07.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:04 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:02 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
Cc: sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 04/18] printk: Pass the effective loglevel to
 printk_get_next_message()
Message-ID: <aylCssBubaE0nMnp@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <4e07ff0540a4d2ba36549cfd619ec77ba0a44102.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253276@kernel.org>
 <axtvrdTnNAbibY6V@chrisdown.name>
 <axwm0OuMqe9xqXSc@pathway>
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
In-Reply-To: <axwm0OuMqe9xqXSc@pathway>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>Honestly, I would ignore this race. The setting of global
>console_loglevel and flushing consoles is asynchronous
>and this racy by definition.

Fair enough.

>IMHO, the solution with passing struct console *con (maybe NULL)
>might be cleaner after all.

I like that better than a special value for devkmsg_read() as well, and
that way force_minimum_loglevel can't get in the way of it. I'll do that
in v10, with the console only handed on to suppress_message_printing() as
John asks. (That also means the loglevel is read after the record again,
as it was before this patch.)

Thanks!

Chris
