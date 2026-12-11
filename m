Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960174;
	b=qP2x7WjG/2E1JO21DOBQ8KERdKdRDxXev7DWnNjitZKdnCC2l7/pfQDbtQ16fH13ZfPX
	 FqK5Q3w6i39UbnuVYiWh2sIMGaxJg8FU2SCTFD2cQEoBmDEXeTzclVsYQY737Imu/2X3l
	 c5k9rhfY9KNqq7QOozhX/483jkwGwe7zI296lXx4/OX2UCAEpDpc+tUGCx+V9bXX7JGnA
	 b/NFaaMZcscBhaBI/0AAbsofQEQCxvkSX09ks/noWeGRT3J47FnZ1DhhvrzHCaaKseyW+
	 Oz8FyOIibMsjmglRUMW7g6QGqTcaREbIrgM0n15nEq/a+CG49sf9T3IodZwOxkICAGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=xmmQPhbO9aGVWhYqEF4bOsOOGJdb8j7xXbhZECx44ck=;
	b=PUx15a99zONiGryoVssK2grIK/sfP85oBhaoihQOQ9VtHScINkaZN6qrp/+ZK5fvmUhS
	 ZlBR/9QQkDw1Vqkytpmt4bnbkxzLP0awKKHsknnHafw8yK80RwHeKHbtGaOrFFp0nye2Y
	 iSf/9p1DGCgQjH51kNI8JYw4ifDL2NK2MQU6km+U6olcmL9liyEB7zeHQWuLjqjMXTa9o
	 05bu0LtiIeLXOPf53Jsw1RPpiHlGuFHyncisav9B5VcOPXC/o5kljdkK88dTMIwaemNYE
	 iNHBJBCC2SRgSpnXMDZG40LGl0n0Hwhx7UICwf97RVHBVmEuexigXwNFbqLr9eUN9rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Lp9TbJks;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AE3606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 03:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01AE3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Lp9TbJks
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b502b9b702so4875457b3.3
        for <sashiko-reviews@lists.linux.dev>; Thu, 10 Dec 2026 19:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960173; x=1797564973; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xmmQPhbO9aGVWhYqEF4bOsOOGJdb8j7xXbhZECx44ck=;
        b=Lp9TbJksVUN7JafLZb8AIp2Vpe7Gr99swLEcrZfTtWZhYGg2ecCXNnHFN/WWIEVLYn
         L+CKJQWo+z13BMae9GenUPvwARpz7cSL9IhvogCGthn7DoDHPc0XicH51a1G1K4mzsho
         0QKnKuRzrlF9qCJ9S64npBClVs/E9u0EpPjD0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960173; x=1797564973;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xmmQPhbO9aGVWhYqEF4bOsOOGJdb8j7xXbhZECx44ck=;
        b=iDCkOPl3EoROF6nJGsJ4DiGbuNGUYsKa+u44gJ5+QtoNUhHqkQyn26pyL8TXuepfoO
         A3J6yziTV0+mV1SYjX5VhG+a7guPt6Ld+qk7mU7M9xMhmNVDPDk7yd//lD3RtZArmpyF
         CaXwIFDPb+QBp3tslqZ+CvVKIzUng+QG3J4dDXPtcNmKh0rPr7oJWaBhUoN9wXF31MM5
         NNfHpgJ/lP3rs/BKHGjrmcW901czyh1e6AWjystaU5zn0Zglv7TN7YVcddgP4LbDcjoZ
         zlA7RHh3JspGt12h+yFyDjlVQ3dBmWX2lDeKlK3iM2pydJSCM/JOXz5F4QhelXxPPd3F
         SmYA==
X-Gm-Message-State: APuU4Z+popV81xZOM7/BlXRXy/5bpFs7ErDCG9GWmGuJRh1sYogtuvET
	2JfwDlVddMAdKAFqMtRrR5wxNfwh71IMFqGesc6LYuwwKDfQscQf6EJ1ZcbNJnt42iw=
X-Gm-Gg: AZFdTZcCym9w+H+Ou4H6zwd8c0p559RECg+fc7FN6G4SuG64IbU1G9RKRSZ6Sa+mC65
	NiHPZkwf0wklypkQIYZKbO7DYTpQtuA5VnNEftrLMX/5l8eF0Tcy/KeSFUaqZKTkOvs6in0rDHA
	3TlLt/ku0XWBzPbBNO7PJsCjPxb2pCQ+EsDovCkwHIsxd48CE3pqMGHaOZaDgcHCS5rOVSvmg+r
	G2TCqjjSctDRiFwTmm+9vz8OjqnjbIWdqPPE6LYMRruboazrEzjiAvVAvPxNZD6FQvQDwnGAI9V
	wvJHwumy+WQn3FYG0IsYl9sQJNfxoiTBX8qZ4XvDKIFO8u0CRptCXe6TPBf/yuEVgdHW2FEmrQG
	cdNh9fOxaphhmdkMsJgIVFZPar3mGrIQhLb9dhSMaOmrIwCEIuNUTfJJ186Bpi38Yqhku4StEQY
	ekoZ5Bmf1i5IWNfvBvTMsgghCCy7Pzy8G71oUPMnAZE1CAzZGvk7pkOZgfeFYU7iJ0hPbwITS9s
	dMIcgIl/qEo8GQlI+UmCO7PhH8Sl0ScHd67x1oUIHBfDAz6YtD8EA6RqEFKWy8stfsPT5U7ikvY
	2KNkkCNOjYCTPuqg5B1/54+zItDs+GZhrAqRXTp8puok/d4nlYNw94X5dNrg9pnSBNBQWVy2s1q
	W86BGffwpQHmWfLaIlcHpLeHhwDVuDSMxNWtI3utpYjVFpjrMYGQ4+Gv1AMm6BWY5cWB/crcGNI
	3/ACb/C3mqYD84lLunaYl1eaSLfBbwHqyvxdShTn9LTRVJKgsRuSWdU0m3wpVeF6rAfjyzCQ69n
	Vsu9gjmrKvHNSK3xRY=
X-Received: by 2002:a05:690c:38a:b0:8b4:ce97:ad5f with SMTP id 00721157ae682-8b75eab0f14mr6641097b3.31.1796960172759;
        Thu, 10 Dec 2026 19:36:12 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea60483sm5258807b3.6.2026.12.10.19.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:12 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:09 -0500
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
 Breno Leitao <leitao@debian.org>, Xuanqiang Luo <xuanqiang.luo@linux.dev>,
 kernel-team@meta.com
Subject: Re: [PATCH v9 01/18] printk: console: Add a sysfs class device for
 each console
In-Reply-To: <axrdlRWteFEe_aDw@pathway>
References: <cover.1796617059.git.chris@chrisdown.name>
 <51e3446f4d697c455d311aecf3aebd456db621fe.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253291@kernel.org> <axrdlRWteFEe_aDw@pathway>
Message-ID: <axtvqROYYdIx1fvQ@chrisdown.name>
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

Hi Petr,

Petr Mladek writes:
>I do not have strong opinion about it but it looks like a good idea.
>There are people working on reducing includes to speed the build.

Will do.

>This would make sense as well. It would make it symmetric with
>console_register_device(). But I could like without it.

It's cheap, so I'll add the helper as well.

>Good question. I believe that it should not be a real problem because
>the boot consoles usually have another name. For example, the uartlite
>console:
>
>    + early console is called "uartlite"
>    + normal console is called "ttyUL"

That one is fine, but the report is about liteuart (the LiteX one), where
the earlycon and the console are both called "liteuart", so both end up as
liteuart0. I haven't found any other driver which does that, but.

>I am not sure if this would help. Some parts of the sysfs removal
>are asynchronous. But I might be too pessimistic.

From what I can see device_del() removes the directory before it returns,
and only the release of the device can happen later. I also tried it with
CONFIG_DEBUG_KOBJECT_RELEASE=y, which delays the release by a few seconds,
and a console registered right after another one with the same name was
unregistered gets its directory.

>Well, we might solve this when anyone sees the problem in reality.
>It should not be a critical failure.

Agreed that it's not critical. That said moving the call below the loop is
a one line change though, so I'll do that in v10 unless you'd rather I left
it alone. It doesn't help with keep_bootcon, where both consoles stay
registered, but then the warning below covers it.

>We should rather update the drm_log driver to use different names.

Agreed, I'll send a patch for that now.

>We should warn about it. It will help to prevent introducing conflicting
>names in the future.

sysfs already prints "cannot create duplicate filename" with a backtrace
when this happens, but that doesn't mean much to someone who doesn't know
where the directory comes from. I can add a warning which names the console
in v10?

>I agree. It would be great to add the assert.

Will do.

>I agree. We could use "for_each_console(con)" under console_list_lock().

Sounds good.

Thanks so much for looking through these!

Chris
