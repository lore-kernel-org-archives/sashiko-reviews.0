Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797120872;
	b=zdDgCSRIZDUBZMUVs5P3pslEJZk2ulQtuOSLKtQLdvfE+pFbswUwk4Otf6/jPkuDG4iV
	 zQT9BfI7totMavMlXkMbBuVNEJAN6/r9l4U1ZStFEYFTbTuogohjqXyryT06eO0P8dFI1
	 6uNwCIfh3s96WLv/As888fntgfCzsSTEALszvak5XnoWlhPqpGhx9p/qFZxGA7pLGQOME
	 WdhKyxGzgEAIqbllc9oxbKRiAHwpiLmbYnk4R0yaThRlQU9AVwrgEJggZhwuYx55EhN0g
	 e4Dajg4cujaPyV5XKLn91gG5QWrRydpqZiNSbRvh7KuhpQOu8WoB8DRDbFkkZN7Dr4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Jg2DXeExyTjxKh2CZvzBfUvDcG+bUlAXqc+mHREnOUg=;
	b=bqOc31kLcaR8fTXRN0XvY/IyzQg3YB0+1K6f850dDw/tupCAfI1yrJbpWPhhO2xd7tWr
	 qNL7hwtoLQYmOP84lM5dSYtRAmjGzCRUj5fn1GaWcErginyA/dHZMmVjxDS/XaD9VM88Z
	 uZfbL85n35DOLxFQGFcLFMUGV05UYK4CHCCOMZSc2cFhEBYB1BeaIUjp0NegwjhcIHdb0
	 VpomWiSf0UfQLhm/D39iiC6VuvWZdZ3vC6inbclRQY0XUxJefFCM3r9IXs0cOQIZre46I
	 hWC5/5bPafeOEX2MwsO3uGoMlliDzRbi6ssu+L6BfRhux0s6j59Jlt6VQ8YYOJcKQUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avvk9Ryw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8539E606A31A
	for <sashiko-reviews@lists.linux.dev>; Sun, 13 Dec 2026 00:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8539E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avvk9Ryw
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so2419078a12.0
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 16:14:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797120870; cv=none;
        d=google.com; s=arc-20260327;
        b=RojK3EXBPuKvlykZJDobEN885jPeM1SWpMLf7WnLV2VhxaFIsYrgRVoBGNRmpjwA/i
         Y1TSDZlh9x8aOESUT1+PtWGsxDR1722KGfX6l23A5sRL4mkR66Ib7ePnF2k5XEF9UW2q
         4VuJSs6g6PD9OUSExxO5eTBteaBL2KxnbRRqLhsH/Rjbo3HrRW1wSZbirza5ALPgvH4Z
         RZBZoQzB3HZSekS8BbtQuoVxoLoYEjgfsAUnUJnfU3fztdkk40Mb06tEdmaGB2ZpKlxd
         95NbhIm0Nl2880fKm60M9QRYJniP54s9lfNVuy9o6r8r4cYa1xNEbpnDZhCsssEv/kJf
         MJ/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jg2DXeExyTjxKh2CZvzBfUvDcG+bUlAXqc+mHREnOUg=;
        fh=zt2hjtFWVrBSbexOnXx/digRN2O0tNSOK4/ceCsrIlE=;
        b=S5UIwKI1yGgQxrkeaSgnY0LFC6hjmwqX1xHDojQRUPnQlcTwl4ZEADKaC7FTPu8BMv
         YUmV6XI8PAJZqqBLJsFJXeXn3J1WVtoQmh4dJ8e+iIDA/jGN4tH42yDE4vYMh98gkXm9
         v0rPw4HnukyrG1h56j82ypdxWETz94KqFNNqId16hz0cQzvZiQEFtsGiexWA6Mrr3BOj
         ZSh4B3RdIMtKdE0RTIQ2V4vcwl8X3tyF7npamXemvBUzmCCZn+aowZFVdoG6dSJLx4MI
         cjMbMPSo6qe1c/R3M+yF1d4PwYMQ/tdanV/K0N72UxXvPnApo3XGhozYgqGDVsKfk+nR
         RoAA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797120870; x=1797725670; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jg2DXeExyTjxKh2CZvzBfUvDcG+bUlAXqc+mHREnOUg=;
        b=avvk9RywwbdXAEm7nx2N19C/xYoXCLj5Yg62Yxrq9DwjISnIXwDgBYlFMP+5v/ELVp
         27qlKUCOo9Pj1/4wW8dj8ThmXWF6fM+119SnVKtd9ssoPMgTP3ygAtjN1vANeM6k5ADo
         DMEJIw9da4QuzkghLfqa3htsYfIzwwG+6+K7ubMLsYTmjIm3bioOYbBsCHOOeVWba1U7
         mtYLtj9EErNU0ua76WSnVYTIMFc4UYEvKY2nZlLfBHdiqZWzrG0u3yBYie4OXgLXmrJ5
         yEhJs+xQk0LyZWMqJ75pW7XXZSvFaeceEcFWjUwCfrJESujAdq6Nr2Q8zKhjjBINkN8J
         80tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120870; x=1797725670;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jg2DXeExyTjxKh2CZvzBfUvDcG+bUlAXqc+mHREnOUg=;
        b=OOVbfgGUcTmW5ept+4Bit07G6zMe5OV/OJaZIqpYXzKJrVbwgQinR3xw7tL5UZqeES
         nvI1r1S/ERsXgFA9hNO2hwO0pHvJ9Eem7ON+aCFNx+5JtIV8F+Jf0ZSZt7rPHDoVjuPn
         apGagS1nYo3SiRV9XeXvQBxyNc3u3HKlQ8O7yuQxLL2zdUwqbMoFOO8QdRv5b7H08qAO
         7tiAhHwcQIUlttNhRjItaqM98BgD0GvLc0VILvuxjCyrYwK+vOCb8I+J7M19c5PX7PmL
         s3ZVHuPCMyYvdRgWPuInLE3Oe3JSDNyCoqeS9lJ08d2PiwQ/2Y0r/YtG6xPyTR4jgDt8
         Cwbw==
X-Gm-Message-State: AB4q+uFxP9nlgC9XcJ5kKG464CybO5/yVAm8LGT2dTY7J4cf3vdHpYCs
	lv39MyLUSLfRwKGj/2EunjPUp1PusJkEpsJDI+0H4wvIUp6xR13b3bvee3IN9qSq29amGIUn0dr
	VeP6yg4JRS8+JKQ9JArWeVTAEcgqt2HyZlg==
X-Gm-Gg: AZFdTZeHNZtiRGF2konv808EdRFAo14xxPAKxzXMmM074q3VuBURa8LsXeSV0kXwgT4
	KRy5nPUqCX2JXB8R7k+E9jAj6GY2hD1TVfG0ERRWaYpJmfWRYVf1BQlEUJ0wvnhp/WYFLaOAVKu
	dF89kHAo2e/q9c0ghs5By7E2kAUnHhqYQkkEnQJ+9srMWkGKX7wMguOvMZqXe+mnN3ZPKK7pKPe
	t6rPY8Yfl6BJFU3SAFqVSoRPvnfGxF5IUTkC1iYkzNdjXJn2Z3VfmhH/tgyPXXJe2IO3KSiGbA+
	uRnh86w/TO9TEuwgQ7ll4GDGp8UDLHSnboKU6vvyrEkYxdvQrv21q0ZkeyRt82lqbVNYf6IStHX
	QBnvpFU2NiC1QK9C8bU+vw8hynL82Sy19yyT4ponBbltWClLMO9w0iUHfn7L91JrruNh1x2efXA
	8xciFW2dpVPVG1vygCiS57W6IjPfBA68s2ojjN+yrv+xwdS89VIsuV37s2FltQ8aTeOCV6L2TW1
	Z1MlIRJC7p+chGyJCSlT3PcnIZ0sfDvOe84VXNC2uaxqZqHjKbGC5NXJdmOZcEbLAUnoy1CwKXt
	w/Pv/QdR3RhYs7V3IHCcXGk/1iKqCZnr
X-Received: by 2002:a05:6402:1d4e:b0:6bb:3e3f:52ec with SMTP id
 4fb4d7f45d1cf-6c3c59f7756mr914444a12.22.1797120869823; Sat, 12 Dec 2026
 16:14:29 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212233710.415874-1-rosenp@gmail.com> <20261212233710.415874-5-rosenp@gmail.com>
 <sashiko-outbox-266125@kernel.org>
In-Reply-To: <sashiko-outbox-266125@kernel.org>
From: Rosen Penev <rosenp@gmail.com>
Date: Sat, 12 Dec 2026 16:14:18 -0800
X-Gm-Features: Aa3M54o1ebFmpxgv1m6rxWytc9d0kS1QVn51tbk9nncUdMnSLE1avx70QR25xfY
Message-ID: <CAKxU2N82QoWn74UN9pzKDZU0efGF9ac4bm2Ncan2hBmBTmb4KA@mail.gmail.com>
Subject: Re: [PATCH v6 4/6] watchdog: booke_wdt: wait for the other CPUs to
 update the watchdog
To: sashiko-reviews@lists.linux.dev
Cc: linux-watchdog@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 3:44=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] watchdog: booke_wdt: missing Fixes trailers for non-waiting
>   on_each_cpu()
> --
>
> commit d592d6800c8d91ed16b99bde557484d4047a48a9
> Author: Rosen Penev <rosenp@gmail.com>
>
> > watchdog: booke_wdt: wait for the other CPUs to update the watchdog
> >
> > The driver sets up, pings and stops the watchdog on all CPUs with
> > on_each_cpu(), but does not wait for the other CPUs. When the module is
> > unloaded, it can be freed while another CPU has yet to run the function
> > that stops the watchdog there, and start, stop and timeout changes can
> > return before every CPU has them.
> >
> > All callers can sleep, so wait for all CPUs.
> >
> > Signed-off-by: Rosen Penev <rosenp@gmail.com>
>
> [Severity: Low]
> This fixes a module-unload use-after-free and incomplete cross-CPU watchd=
og
> updates from non-waiting on_each_cpu() calls.  Should this include Fixes:
> tags for the commits that introduced them?
>
>   Fixes: f172ddc61ad7 ("[WATCHDOG] Fix booke_wdt.c on MPC85xx SMP system'=
s")
>   Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be c=
ompiled as a module")
>   Fixes: 6ae98ed186cb ("watchdog: Propagate Book E WDT period changes to =
all cores")
Should I resend just for this?
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212233710.41=
5874-1-rosenp@gmail.com?part=3D4
