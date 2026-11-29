Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994283;
	b=q5cPuJWe2pC43gn0aYn/AHBlK4XiBoy03bB2jZQpllsZ/YyEj64X8uJHuCN9wjTZqta6
	 7t7jippYkr+jIm8r4FvqkKRwm4tc1APWy40BY44PSBskon8sgfjZpqpjMW5dmb7GeRQYC
	 bzwDmjlu0onMYGdt1VI8OTIW4rx9PvEdTYe5zGNVBF/eVgIGjPjVTC6p/QzYYYe+mJb10
	 mlhvVH8Y3gCLEmC2bLvjX/AnwS14rLEW9G+ikqejClmtq+19sPUUwZhxqZkgSxqumgMCB
	 +Coco3KqHidW9YLasiNkYHV0LnzNK+djkTyFOUl1KccndQUSe1OFRhpOxMeCVUwsAfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994283;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dlHotJUD1BuxkviXU0GXOQHb9fMG0fGOrEPzZa0uVxw=;
	b=d7T71lBplkVN/Tm2lY2fDvzEwg48Vt8DuQAFIh00NDoHLzmjPFUWbungETUxA3hc82N6
	 N6Im6NH0k3EsIJyRNI3zBdhHyNqYNI7UiiRPsV7waCnFIDT9sRO7JmAJqBjJvjdJSLqda
	 xdl/Ujq74bFWhgTPkcBilqXqOZEK/dvIdhvZV4+0UL4m8/1r0bpI8LiiLpF0lkG4gyCwR
	 lT635FvBs+lkITQ8SkvVTVIwBJiXCR3WCYjTk9EDcLv80WvY6Cp6irF5Vd+ZJ2MWN2rNe
	 i4dV8vs0j/HlYyeHfn6Q+zoMeq8oyhWS2GoK9wS2Dw4awqx/Nt0IXtOnAFiPg2n/gJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPSAz3RT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF2B606A329
	for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 23:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPSAz3RT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B6381F0089C
	for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 23:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795994283;
	bh=dlHotJUD1BuxkviXU0GXOQHb9fMG0fGOrEPzZa0uVxw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fPSAz3RTSaqXbUy1rRJSrey2Gj5+CMRzsUnIrmXuj7xfrBorICXBG4qydO91GZpLn
	 mi75NSHa9h5+qK7Ncw0MtvsTNeVSLxeQVRlry/W9G0mealEmcqOoPHW1L1fCcMYluz
	 8XECSloF2F3euCMEvzzI7VgTnfdA4B+Iyytd479Gen9DK81uGkmAPvCtDGrXn3LI0N
	 X+XgYGsxda318QVRNDtXJNhibOkzK41AwuPOxsunBbZS+NgESrCDY0B6iEGwtlGDlf
	 DlNJ15ieWF8GUcFemMMmjpv29G4EH8Kp1V2AVoNeFaXZHwQPbmOcxro65xSsPLECZK
	 A13yTWeMHKWTg==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so9338314e87.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 29 Nov 2026 15:18:03 -0800 (PST)
X-Gm-Message-State: APuU4Z+j089QGXJgOJKd2NFkb8MIuUp8Mh2g6NzI9aVMzA4pfXflnJJO
	cb7Kkx+Jz2HFxYWJ0E7/dlBn7X++WqiKMg6ahox+l+Z/fVJ4JRFHMxPfJMhfEHPlH/TCkUOAEWV
	h80FEgMv4ty/xBpGivf0Y88hIuRwrtZc=
X-Received: by 2002:a05:6512:b07:b0:5bf:b6e9:7d58 with SMTP id
 2adb3069b0e04-5c1bc8661e7mr9686081e87.46.1795994281944; Sun, 29 Nov 2026
 15:18:01 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261117200423.19561-1-michael.zaidman@gmail.com>
 <20261117200423.19561-4-michael.zaidman@gmail.com> <sashiko-outbox-219595@kernel.org>
In-Reply-To: <sashiko-outbox-219595@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 00:17:47 +0100
X-Gmail-Original-Message-ID: <CAD++jLkYkuCLgA27gQwzv4YW3Js5F4njJwDqCeG=5as1u_=KSQ@mail.gmail.com>
X-Gm-Features: Aa3M54qz1mngra0uNcc-mQYyYBW3kUOMJO6nQG3CwyflppUJI3j8eudRe7F7WDs
Message-ID: <CAD++jLkYkuCLgA27gQwzv4YW3Js5F4njJwDqCeG=5as1u_=KSQ@mail.gmail.com>
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
To: sashiko-reviews@lists.linux.dev
Cc: Michael Zaidman <michael.zaidman@gmail.com>, linux-input@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, 
	dmitry.torokhov@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sashiko,

On Tue, Nov 17, 2026 at 9:24=E2=80=AFPM <sashiko-bot@kernel.org> wrote:

> This commit adds gpiochip support for the FT260 multifunctional pins,
> exposes pin function selection via sysfs, and tracks enabled GPIOs across
> UART modes.

And yet your LLM inference fails to see what kind of architectural
violation this is. And this should be [Severity: Critical]

> [Severity: Low]

Instead point out a nitpick!

I wonder if I can add something to review-prompts to make it
detect things like this better?

Yours,
Linus Walleij
