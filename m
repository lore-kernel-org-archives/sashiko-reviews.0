Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428311;
	b=xOvNeggWLCWDMamLGc2qrnJB8tWxiIE21c8uCm3n7mebhCB/xV2hNtQI1a9b7VdTRw94
	 MdcaV79YjoRC6kUwZyIdxU7zATlU9LUI1wAIVb8ZN6QbcMUFqRiMAyz0w4yR7lfiMwCcX
	 vZhTX96CLy4CSGghz2woB7FSUcdrNmSeP6dyo4EendxcdQLMbKbdjoO0PJPeBBVpSUxMm
	 UNup9HFNSS20NOFr2FYSGZlySuqUWS32TdyaNYvUfOQSAtQ7rtUygtOzXGp0ZTj8eA7NB
	 Aye/cA3lduHn7MWWLuUBeaTvE9Vx3dBXWs80Nqoah/qBSU3dSauzzHkHd0mtAzb+rmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Qg5g751nEcppyBkFhtm0DZixYxY+goht5cl4ItREgzw=;
	b=L6ZTwkgMZC+id9+Pht9gPqVnCpsgYj69oyCd8N8GZtG8X8N8ebN7kNebH4Tc/WKEh6y+
	 NpTlvBaOKZ8C2GN0xjUgb7IeCPI9AAioqSEcPRXU7/CYiGncO8pKNLKvH1DHeUfR2Wzm6
	 Ysd11GDUY9bELYVajXx3Q4nDFto2qGFoh/0MUIA+bk+O8q905JlXxr1AhV/EasMOoShXT
	 KBhoPMpOeL9d6UXS1XlxXn7k/vz+RTJ5g5rRj0YTiOFJHL7CI606iM1fvbIWcw5P/SxKw
	 qLFJDLSLuqreoDMQBiDGIKUmWgfRJMEpHZZb1fDCDA7eYB7BZBCszmwRwwlqQzSumqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UQhp0wRO;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A70606A338
	for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 13:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A70606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UQhp0wRO
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo347638f8f.3
        for <sashiko-reviews@lists.linux.dev>; Wed, 16 Dec 2026 05:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797428309; x=1798033109; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qg5g751nEcppyBkFhtm0DZixYxY+goht5cl4ItREgzw=;
        b=UQhp0wROh7dAx/SoP4YuP6SPQKidF2mbnZZpEXoGXFQRDqvqnBOVgBTPbj6UrZ8flw
         B3CjBTaeoPmSyzGgTUslQ8cv8M6svlLbqwhvswCAUyF8JVFI5OH5EvvC3pHeygUaTBDz
         x7Jf7aQGhNstV8VrJXFKpkWH+ETjM2oMuzvZdMBY36YGVSNwZYQh5vaehJyoHg9Ofkp4
         28aIHsrW9CFz48GXpP6Fr/dwDwYtcU1sggkLeKH3tNMjxjPQIqd21uct64XXmXSkhmvU
         Pv79sSd+SXVZBMATBH/Iw8w1brK71Oesuy4YDZUBm7Avqugrp627dZFgGOXy7y3IV+rC
         GM5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428309; x=1798033109;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qg5g751nEcppyBkFhtm0DZixYxY+goht5cl4ItREgzw=;
        b=SQ/ijraptQzsT29SIb4/G81tkYxqNsSyu2A01DnlArsof485nIZ/lfDgTUrTU6v7zx
         JTupqCEO0acMs1MUiJViytUt1GP2gEv7860kwpPO3A723iz1/AMmrp82HG89A46yA+Ef
         U1Q8vRi06QJX0wBcDlZjH6r+kx6vpRC/AkWzQEw+/GggTYMeYEey5bHZw/S9wWowbxDx
         YtqSEbED2XSBkeXxcCidzJ4RyXWfaiYIAfl1AgScZlKFoboCMCr/qw3RLPmxUPQE2u2Y
         yA1HJnD+dy8TYaA8953/Wi3XHW9hgMdJurNYmhwA15iHydbImrR3UxlOqANBjfuhpXdx
         eCcQ==
X-Gm-Message-State: AB4q+uGoO0pgtvSqEezSDoL9/deu0Vvdny+E5QjvEnvfK0tK7f6DdJFa
	Dx8Yv5TYvpOxBjNG4R17cq0QXodUxlpYCI95bnSzDOcWY0PHJcmlObABxaSFNgkjWk0=
X-Gm-Gg: AZFdTZfODCWR9gRZzR0MKWW3OLPlk/U5ZuLhTh5ZWSv/B6PCRv/NtQlq3ODMI49s9aM
	1yspPxfz7wLwahTKXDYGNFft6lFlsSlou6tKFeholplKNM6b7Z93qH4wcg4N1QMxjaX9hR63qoI
	D9RSakTopm0KuxFWuTdz5o+fl/lNMKAeUqeCn75MO7QEDdV2R2dPEc2z4Bo5L8T+6yh1pxVdy9t
	lx4MwDmBwC8ctSlVUylrg5LquobyUC8dXWBWASgPr9p5beFNdok972pmdel9/YGhHE8vQ5yELlD
	rtuNt0tBVLyGnxM5NB8iu5NDx/04WsHVLYhNQ6uaoqDF22BOhdfo8m7zJvVAa30OzC23pAgfu6A
	bjq2paPGvlWueEGcG/7DDyjdch9TmzzAXXlIEsRECKZUJbmkgvC1a1SPmEQ+otuVUncyy60OF42
	NuqPoX2OKGWEa8qmRVweZ7ZOVsnawSXOgXigQzHSBga+bGj3eGzqN8kGjCoXgC5P7Gi4scAYVn1
	urI51mJUeGzhbFfgHt24WURgEWvxaf3SZBVKyzJXD5QAAcuFEd0ItqrAGNlq3zKXPQAF1ezt8NA
	S0S+bqdMyCvbPizqRzj2wb5WQmsFIcMs0rTbqr+AzeqYDxQ9FLZ2
X-Received: by 2002:a05:6000:2285:b0:4ad:5e91:8fcb with SMTP id ffacd0b85a97d-4ea7f94d287mr3899716f8f.25.1797428309273;
        Wed, 16 Dec 2026 05:38:29 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm6285933f8f.7.2026.12.16.05.38.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:38:29 -0800 (PST)
Date: Wed, 16 Dec 2026 14:38:26 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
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
Subject: Re: [PATCH v9 07/18] printk: Iterate registered consoles for delay
 suppression decisions
Message-ID: <ayKUUv1gra5to67I@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <1d31d23ffb33cc05170d84dcc2d688233f86b2d4.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253301@kernel.org>
 <axtvsVLQbXgNWUZW@chrisdown.name>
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
In-Reply-To: <axtvsVLQbXgNWUZW@chrisdown.name>

On Thu 2026-12-10 22:36:17, Chris Down wrote:
> sashiko-bot@kernel.org writes:
> >Should this loop skip unusable consoles with console_srcu_read_flags() and
> >console_is_usable()?
> 
> Without this series printk_delay() doesn't look at the consoles at all, so
> a message is already delayed with console=null or while every console is
> suspended. This patch only stops delaying a message which every console's
> loglevel filters out.

Fair enough. This is a pre-existing issue and might be fixed separately.

> I'd like to keep it to that. The plan is to move the delay into the
> console flush paths [0], where it only happens for a console which is
> about to print the record, and that takes care of this case as well.
> 
> [0]: https://lore.kernel.org/r/aTw-nkRkuzQbFiLm@pathway

This sounds like the best solution. Note that we might still need
to add some special handling for ttynull. But it is only nice to have.

Best Regards,
Petr
