Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985643;
	b=u3/jRKarOD9MuiyNEnD695x4ZnRNACbvnrr2BzURAPHE6TXrHVXYtboaw6pJcBndESAE
	 xliXf7kE/gzecnjUcr9wYRcnHKMU03SKWycXWxGIVXqoF79nmeHWLrOhz7S1g1ymDwn40
	 tQvvDlnK9pHnPRfLGUK4Rhb/aILd7Ykvy3YGUa0acOOvc3fkXudqEQRzNWzhfc515Zsmp
	 qokLGTRPkqOP6jbbrl6d/mA3+/NfL7fQ+r32dXZMnskQsI3IT7xhaTn1fq+DxX9k3qCni
	 sdvkUtjArSuRO2n+AHg9LR35e3fDIwzHaN4Z6PRFIF/aDN7BY6wdK3f1cHNzWdrw1/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Qzq0Ss1fwyMBWRg2tSOvQXp0IdYKAGUCd2A9u0ni49I=;
	b=5LN4M/yZ7UJ8lbzAmjCmtGeLtL5Ztul/Q5DNdw8TrNtc2V0LAnJAqKmiN3pA/Z34CoQ3
	 h9mC2oKOOOwfHqfbIaDqVAK2baWIorLVWgN2+NkmKg21O4fJZOWVZCEdCxY2VE5E24Nbc
	 JeWsdW5oZjN2+t+SsefoZgXUQLjCKRgmXPLqYYakvDVS5nLBbIByFV+/1qlLCjoGuhQC7
	 hJ1tcblrHY1RU2oYX2vSifsXq+c4dqwN+hUna7f4yQ/ibdLg4XUBCFIVqei3ix1hvM60c
	 cy54i01Jge7+nGPhQzSiEJFV8rxy/9kihCautqMETd4g4dXAoWN3qRFW9MM4sGWSFxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=MnOEYhbn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E421606A325
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 10:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E421606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=MnOEYhbn
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1037368a12.2
        for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 02:40:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985641; cv=none;
        d=google.com; s=arc-20260327;
        b=snOHREjvqLDt/o9TCCx7meby5V84J5XesDm9dJaVL/6gN/hPvv00QK/ZQ0K3tBdvTL
         ybAC8rpw+SNP5Ue2sErOd7CpjQYRb7k62lcYHJyFYFRtgy8ppm8y/rEjUkETHckxe5Tk
         Mj2zJXz+WUBWvN0ZEKwX2IuO1mejc5UVu/2UWCNB0nIt2eIN+yX7gu1rZp2v+rG44CAS
         QYwyHkdk4M50CNw1Fy0b5MwGhn+kWT/OgOqut6jdTpLEW74NzJDYRjS3LtMOtZHOtI25
         qfzuYAJHW8O52AI0yrAbUNZHHl3WVMctZzU8LgUU3XWkGCzuxbxqzdXEdJ8JWLjfnu2l
         0kNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qzq0Ss1fwyMBWRg2tSOvQXp0IdYKAGUCd2A9u0ni49I=;
        fh=8s/m3WFbgYWSrFq8O6qnuwJh8MouRhxqinKYkPkfiw0=;
        b=B0RX8DthINVjaWG9OXlmf6ejOhbVZ3ZxXgeg4qispUDHjEB+OPqz+E5XUvJPedH6eD
         batkAu7u4B7mNqGL4E3kFk8hthoykTWYrsGeVRFglv2gbP9NiS9+C+xTuMe9kFLhuW/G
         QRFs8kaHGGNWoearwwbqBL08HsMd/Y1dO/CfdMyvFtte33Vq2V2BR1Fxpe1ofj1W/Mmz
         1ozzg/Q2R+rK9q3lzf7WphN/nNPZpNlERzmhiALEUwlaxEatwwPGVPYjMM0Gs+VozL/I
         elyEUJGKj1EJ2W5NiZj9+hwlp9Kn+duDGCrL8krNLSRjR+R0LpuRm+O5wM7bYfBUKIyq
         WQ8Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796985641; x=1797590441; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qzq0Ss1fwyMBWRg2tSOvQXp0IdYKAGUCd2A9u0ni49I=;
        b=MnOEYhbn49Wb0s+0uB9hycl+uXykJqWZBiSJqTgPEyV9Qy5J7t33fdrojK7t+pCENp
         tn+GFwTqtpg0ecs5pWsOsHLYj/01pev6RR6BvFCDnhIQIytF21nCfDOE2UD1gcIEV01s
         chfYcJ990EpQFqDAkczgEcKO/1uD3/z8sw+YKWb8de4uiNnVVOgxYrJBPvU8Cesj8pXc
         izDvGcXlyNbVyBVTJSBYews2dSy33v7Nj4xQAkOSHivh8DnL8a/JpGV1g0wXER2+vJ9u
         fD1XMeSmxXG8ObRLtme1Giecv3wimGoO2rxN62qGT6gcXFLFjMMTfoThK+ZjM+xNvTNV
         y9UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985641; x=1797590441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qzq0Ss1fwyMBWRg2tSOvQXp0IdYKAGUCd2A9u0ni49I=;
        b=RmkaK1A7k8/wRJFe9QxagRPXknCLW9KiQa4VOtgrmi8009qdaHzku2dTK2Ijb2l+9N
         O1kYjoMBbPQVw5DoosGzqbRqe9DlLstOjOfcTjktJtkg0QasKkUfFenaMGj/ibBg/y5h
         jfDP3bLWIJLarq3rxTMRnqaTmnyhWik0OA9u/sw/Cmvc+vivHpKccHpUY9ASxaSsXwkU
         pVg4O0wZBMrkYGbylS++oII12ENkoklofE3/xUjzdeNrNPrds417haTejQxl3OuKLiRO
         U3HzjI5vvHVkOyMwvI8HrzkSYIaIp+J9eiZkyiy2rXVK9UkjtSxfZ8XD159W6FccqGyM
         RnHg==
X-Gm-Message-State: APuU4Z9h27cEnCOd0owxPR32DKaZAlIgb0BXrqAuqIsnPBGWKRu4wg0B
	Rt3PfJmBO1j54smXhOH3rqyJxLqtdKt0LY3qbFxeOIpUhVCGIzsHjFMevcq0PifcXrfuaOBGZU/
	5lClbQUX7nYMONC/7vSUhjTeiObMoyAgRoyn3J3z7ej6dEfrS6idIAVs=
X-Gm-Gg: AZFdTZdafcYpou2zTMsI07Wr0vnP1am0WLVWtv0eR0F86p1yVyhJ21n8h9S+f4w8Ugg
	wMLUR/yWZYw+L50lrYS/bcQ2+XyiZOMSE9Mi6m53UvbXDCVs7BsuXjR/HPrrnf5hiIGcDEILzEn
	xgDGfPm7JNFO+I7hB3/y29J4zt/6J+uMvctp8DOVTpZt4QfAOEZJ5KMnqY1oUsEXGrdrZ0hI4yt
	eM8Ry4ispUQ1ClI91SBWf1ozz13+XT25lbxIxw9oNhT+C/MHrPi/N12fK7XjbR4HXmMGhsMUM9Q
	HuJtgJIgrw049Hdli/+u8m926Gsut5IXAvZJ+jteVFFew3g9lClYv+y1+32KQnOFt7+0X+XvN81
	7frW6RjOAILzZNZusgEA+A2KxWvFXIlbtVp8Wt3lEYWoYI+z/k7c0M8s2G9I/q6dppYS2rt943V
	3hso7g2JhsKr43SP4=
X-Received: by 2002:a17:906:630c:b0:c55:a2bc:f868 with SMTP id
 a640c23a62f3a-c55d1412982mr139377066b.48.1796985641137; Fri, 11 Dec 2026
 02:40:41 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
 <20261211-pca953x-level-reenable-v3-3-5faa8dccbddb@flipper.net> <sashiko-outbox-263074@kernel.org>
In-Reply-To: <sashiko-outbox-263074@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 14:40:33 +0400
X-Gm-Features: Aa3M54oJBPyuw1WRwS6dJhSdty3vjlozJJtnWBXzBo3Vbx8TV4oQQkpxCKbB4fs
Message-ID: <CAKTNdwErxz2-CRcszz_otoE42hwWNu4QBvT7=4_hf1epqUSsPw@mail.gmail.com>
Subject: Re: [PATCH v3 3/6] gpio: pca953x: Re-check level-triggered lines
 after their handlers
To: sashiko-reviews@lists.linux.dev
Cc: linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:18=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [High] gpio: pca953x: nested rescan loop deadlocks parent
>   disable_irq()
> - [High] gpio: pca953x: unbounded IRQ loop starves shared peers and
>   stalls free_irq()
> - [Medium] gpio: pca953x: lost deferred level IRQ recheck on IRQF_SHARED
>   parent IRQ

All three are prominently pointed out throughout the series as
deliberate limitations, and no in-tree user gets any worse off.

On the first: the nested expander's own suspend disables its interrupt
before its parent's does, and that stops the rescan, as
handle_nested_irq() makes disable_irq() wait for the handler. A parent
disabled while a consumer keeps its level active is the
uncapped-rescan case: that consumer storms on any level-sensitive
controller.

The second is the same case seen from a sibling sharing the line, as
in the documentation patch.

The third is the shared-parent resume case in the cover, which no
in-tree board hits with a level that stays active.

So, my take: disregard all three.

Best regards,
Alexey
