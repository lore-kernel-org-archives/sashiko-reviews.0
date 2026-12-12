Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797104169;
	b=euUBsa57upQGTZnIG4gddyQ52E6IPYc9YgnZ6BGDrFS20hXVA9ESOqm4gKcr6kKaexmX
	 vkHJszjt2STaUm9ItvlIzMyeuJEH6bFXzwlN1xGlOdDyAQ/Z8zFtUYIAKqM/yFH0NzVHA
	 u0HzVfbzCuB7u4CFNJf5aSX8tY8dmQU23gSIGIDzRINKlb3pC1bjFRHviXCm+Ikg1wCNn
	 1LF0TksB/m98ocn3D67CxvJuHzq2SjKo/3kcDhDJR0AsYV7vwsbYWwoXACxUxzr2mO8pS
	 dCfes37/uLdTTodt69e/Tc+1JE7Le4aphcKMzgBrzAg4Ea7fk84Aq6bUZE579AKacTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zZ6akVeAAM9N6wp1Leh0mfD/HkTIEKI37rjcSGap/LU=;
	b=e6fhpRmNEe9C1hvWZBbdM6fni6mRnOwOdokBjwGGayO+4QS37JGJqa5aJAnrjCgE5xJX
	 uHNmYzzDc4u0r1Rt6LfPt8JH6euFW/66fOwiESsmISIMA5ms3yawG+neFwVcG3302CQBp
	 I5iD09ftwDfidMyuHydUUJBqIsKN0tDf1AFWH+pncAJK1PMLEUy5L4nM+SOi/qortnfGM
	 r2jOoUAb7TcSfdhY4VawZ+pDXuJvC2+FTf2pK/VBckxqH5+dfN2BxyT0VKAAEbuwlNuCi
	 n/3wugXmI8a/AU/APx6DU/jgT6dJ/GVZzIIpCz7aqsu8L0GNg6TTFKAzMz1GoFNowkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtxcZN7z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59341606A325
	for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 19:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59341606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PtxcZN7z
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-847ac7ccd85so1638010a34.3
        for <sashiko-reviews@lists.linux.dev>; Sat, 12 Dec 2026 11:36:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797104168; cv=none;
        d=google.com; s=arc-20260327;
        b=in37M7zu6LPzjtY39//bQxTI7aIgrPOENHEC00r40VID6TBVXPzAyRzrfMRlhauYxn
         w5B2xC0NbO5t5MPpXFPFieZJLXeGAtOTs2m/4yXr5LhMoDrtDC78pBQ8eXoSDWIbjipl
         WqCDvjQ9KX917pk+mRm5xtEQ53Z8YvWiYjZ+IYP6xzUesPLdEy8gIb3J0KGpxzxcwP36
         dlbryEISOu5SIOiF7KnLznu3iFkx/c0aNQ0+qYRvySW8kBA7aLxbB1P1cyeMPIgsSLKP
         g3uV0SKj6fZ6CadUbF57N0/Eg2mQ1oqfdHR52Ere13E85wZb1wt/Z9w0GHUdv5leJOo0
         D7dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zZ6akVeAAM9N6wp1Leh0mfD/HkTIEKI37rjcSGap/LU=;
        fh=Qxzns/dHGPXLXFGGRByh3ufhZuU6PW9ifGrmfhKl+4U=;
        b=J/aHPck+xFRnCfHV9WizSTrj+/mD9IYNK5zi34fsapbYG+WU+cKH8J6EID1DVpgl03
         v65per2IuAetVOhCd6icqwTC2e6AQrQpOqIppDPIGfPv6HYnOSincN0fKIibWZfH5C1Y
         QEkDpQlaLdSxw0PqZQLb/LgMJyGMIev6WOA3+eR7QgUQs3PonjcQ2NB8gjL+lmha5lmw
         0jP0oYDrA1NsliLuQQpBUxhUBw08KR5xxqSN0NMdpSEwlexoIFpzhfPk7QTZclz/oiaH
         Wm3MLuwY1+JsbEFoYfVDxk/c4pYe6XGrihQJfFC1ucETh65Ef3KnQvztXAE2j4KeLFk4
         rsrg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797104168; x=1797708968; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zZ6akVeAAM9N6wp1Leh0mfD/HkTIEKI37rjcSGap/LU=;
        b=PtxcZN7zdgSbp4TuwS8MG4mzS7N2qx8fCZP9o53ljIJS1sX8ih+y9eLSORl5QtulKV
         Ynwp265PXIwXoYzSLzDk/QuKmhUJXr8AhoAhM2w2pQ/RJIJLueZbYqSUeXt9WRL4BXSo
         CdsmkcMWkhDmaqJPDHtxhCAlIasfuJ3hJS7KObZLtVcI0iFYaFhlUnhHvCUPtL6aI+yU
         OPB9ig+bsEQD2Z63JVs/7lpbUcDBClfW4ebaSVC0R5nwjSRznKhaXyHl7xaAr2vXmi7B
         UQd3afIUL+1S2wsSAu3FAdMkiTIMYhLrbOxQkiOHwTih25kWgxkJI7ioAr7OfHIE7HC1
         qefg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797104168; x=1797708968;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zZ6akVeAAM9N6wp1Leh0mfD/HkTIEKI37rjcSGap/LU=;
        b=PPQ+1JBIjUWAxlv6lQpJPnUeKuo6Fzav4tBJRR5hfjGJLP3QC9j4GDpmNLlRr12JXb
         E0bx6xLeKeSoZxaz4Gyrb5o1Xh3bAMAD1tvZpt2WA1OjnwYby8XrcWQ3vQ2ikfmueBx3
         ff0vPpfZOzSJdpNhd8VxWm58Fgs2szM3xf2RUGMj/L9n0ynIdo+vvlMMWz84UiZ+lN3l
         VCs7LAZRGRxHRPmB4O4UAjZPksRJGyDFavA1zfmMJFJ3kcs4wN2nZHHGAYufwV/x7M4K
         e2dctKQi1NuC/ovAOHlEsXBfaKBiEbuoY5zQYz31iyV5GjaSFsFcqCraGNZWEF4M6vfW
         fq+g==
X-Gm-Message-State: APuU4Z/mMJ5h+Rv0ZlmWcd14HNsILL8FWELmUiwmpEssr8BO413sxqSa
	B8XSEwo+vjABMOnNazq8rIAv/pZ7zvP0AkbtCV8nWQcH4o0LG2ppk+0WmYtQseTgzbgWtYN/jaM
	u4y80GMvoskZh0PhCZN8HOnvcnGFrpAs=
X-Gm-Gg: AZFdTZectSdsOYsTuIp4ybPYgQVBESupCLenpfJ3fnVRhDhzvgrtcMo7Ny3DoFezfJN
	JR1hLZGux4KycRgyBDtEC2mM5ZHoesd41DGrdVB1Q8MUm46ywoEkjYpFXF7AGa6hL7XQZxdbLaO
	32drJRWwKEqz3z2VLg6wDw5wY6lmTa/lzzYaF4v+UM2qIibo+mu125yDFOKUZaX3mlIvS+9DXQT
	EYi0mlClWKoVUlCE+B6HHaf/o/KvoEz2HXhQ5k/VAoBVIp5m9d0LMkKz8Ajlqi0+LKx5vBUOZOE
	iWcZMIuOHrVrcAszS8tnwKJAAyJafxKXpsRR8WYfnnk1jzPN9cBt1R+gMWEehEilLRBt+sDXxMe
	6ZeIRoqLRMCORZ29JFyGekU+7wtqbN7yeMJb3BMYA1bsEXLULpKfY62mEfW8/2IO5S1zUB5ttZ2
	U/9HrQOBhCoEU=
X-Received: by 2002:a05:6808:c138:b0:572:5cdf:78d4 with SMTP id
 5614622812f47-57fea235867mr3074284b6e.66.1797104168173; Sat, 12 Dec 2026
 11:36:08 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211223853.1543818-1-mmyangfl@gmail.com> <20261211223853.1543818-3-mmyangfl@gmail.com>
 <sashiko-outbox-264713@kernel.org> <3173f4e1-73b1-4c4f-b061-45bcb29534db@roeck-us.net>
In-Reply-To: <3173f4e1-73b1-4c4f-b061-45bcb29534db@roeck-us.net>
From: David Yang <mmyangfl@gmail.com>
Date: Sun, 13 Dec 2026 03:35:32 +0800
X-Gm-Features: Aa3M54qMb8TYL3cyoHST3eS7mTEgVVu2lMWmGPqapRorDSUiU3G2fpW8uZq7-58
Message-ID: <CAAXyoMOgxv8=kVjs8v0KFT-nDiF3aTWYyjKnR=H1rbzm4Y91fw@mail.gmail.com>
Subject: Re: [PATCH v3 2/4] watchdog: histb: Add HiSilicon STB watchdog driver
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev, linux-watchdog@vger.kernel.org, 
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 2:33=E2=80=AFAM Guenter Roeck <linux@roeck-us.net> =
wrote:
>
> On 12/11/26 15:00, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 5 potential
> > issues to consider:
> > - [Medium] watchdog: histb: rollover race in histb_wdt_get_timeleft()
> > - [Medium] watchdog: histb: clk_enable() in atomic histb_wdt_restart()
> >    risks deadlock
> > - [Medium] watchdog: histb: clk_unprepare() on enabled clock during
> >    nowayout unbind
> > - [Medium] watchdog: histb: double clk_disable() in histb_wdt_stop()
> >    during reboot
> > - [Medium] watchdog: histb: TOCTOU race re-arms watchdog in
> >    histb_wdt_set_timeout()
> > --
> >
>
> Too many issues reported by Sashiko for me to even look at details.
> Please evaluate and fix, or explain as comments in the code why the
> problems don't apply.
>
> Also, please consider using a less generic name for the series.
> "STB" is way too generic, and the devicetree patches suggest that this
> applies to a specific Hisilicon chip, not to all Set-Top-Boxes (assuming
> that is what "STB" is supposed to mean).
>
> Thanks,
> Guenter
>

It actually applies to all Set-Top-Boxes, only the devicetree is
trimmed to one chip per request.
