Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796326627;
	b=QicP6J72XPTWWt+6DuQhsIDDNMKCkclit3GTdzC5SXfIHxAvWmCvlgToedbClsJiOI/H
	 us1jj2yiUvnxrrOYSPxhyFuT15XP1PitRs/HKgJwGxqFo6kM405wOpIX1/KQqtaF/eL18
	 vvt0Vnd22HkIoteSge9FhICezNQ8rF0Ffy3o4FObxLzY3Lzq1CBq/grOoQFjeO5BMlddZ
	 8L0GI6Gl6ze9lJNdDAvCUZyHzJDOZ6AN0/O6Hhb4TS5lWxYi7zrQXzCPsvxTp2OgstRps
	 Q9TFFsDJMEqxEBL98yXLGZIRZbvAhetMR9AnvXC55WSq8SNXa0S7DpsgvoveoVRxsaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=TQRXLUQQ7EDo1aaQxHOsWlUZXfqQ3okUceMpccUTbiQ=;
	b=PbOwERPHA/rLZkhFWLaxv2n4BY6shteahwPuG5OEmLap0c0fDPzibgaHoWB0RD9NuaYA
	 SPPV+aPBwJ/rbAsoHiJ153tutrVhqYGAavoNrbsZt3puzVZbI8v4TN8Q4Z5hoEz8inbc5
	 N+RJCmthCabgsdkMNdBMKsWZc5oayxonRYEVlvFkaikxvTVp8j8nqfqU4HP6w+3BdWnsd
	 lvDUchp7qNBK0lrSPyLIV2IvZz+LMi7IFMVKBNKoASmVHjpRCj+Tf4uX3Ud3WQG/HreNI
	 Emyba4PlIXon+Cf/GjL/zIMFWlK9a6mYUB/i6VoUlX5j3wX88doycCRgEyVJpOD9Nhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zDhhzpcV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6139760A3804
	for <sashiko-reviews@lists.linux.dev>; Thu,  3 Dec 2026 19:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6139760A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zDhhzpcV
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67db35e7953so187109d50.0
        for <sashiko-reviews@lists.linux.dev>; Thu, 03 Dec 2026 11:37:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796326626; cv=none;
        d=google.com; s=arc-20260327;
        b=kg4uU0VykyQmjXwmI1kOXNatiKuXKLIMLi/ZCXFDSE1OyzPDc8TA0lXuJoL3ttBpCW
         5HqsxFC41tzx0NemkvcbPHUoi3Cc1KOg1QI0A2aZ/9vqIWKffF/GhwOh7MVoORPZgppc
         Xs1vlq3zlKOtoDvE92RAUHyVIW++WwbqkWnMpPX/AVNRwtoVB17ne3hnvXLQhvia7M3+
         qXGGsU/VZPlJ9U9dxMPyAdqSBHKGY1SYKN+/QAWDgTd5bY4Q+S0pEGrHk/ObCeP/vD32
         +sNSLUk2O+ydgqr0bprdo+npPRWIMWdSe2WTr6C8Rkqo1jTwwrMHqxuzseixus4CEIpv
         +0Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TQRXLUQQ7EDo1aaQxHOsWlUZXfqQ3okUceMpccUTbiQ=;
        fh=DoXbYTWaOqjaldetiwQACbPe/Go2qgC92kfbDpVbJHc=;
        b=ZBcqR6lQYzXEBOKJHeZ3UuMFEILyUinkgnk1DkNoayLwCayBoSKoA2f7MT00HRmG1L
         ysxypaonv1c72h/lc4+4FHyhfNsKZNMbp2xp5fjPtEbSHbikJGYdHrIzUwumXEOW2bJG
         n2jqw9aBkwu2pPkCc3M9CXvZMpQOclF8sf49YbCFolb8VFBoNG/nhjg43JWMeCDco3A8
         GgZ+g4jy/ZoRhFZogs+EvYToL+WQwoDsmfMOIVLkFEEGLWKSxBCATzbEKa0kFd0x9l59
         q6StLaugWhzFcCgnXAuKfrE3wufunhKK8bPuyAu6ZGSlHpUaTYtt0txyI6uRKefFD7GB
         Ooqw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326626; x=1796931426; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TQRXLUQQ7EDo1aaQxHOsWlUZXfqQ3okUceMpccUTbiQ=;
        b=zDhhzpcVDni+MY2480RvLIs5FLclV3YGfvoP6pcpl0k+QpTUkKdFYO5CMnlK9/Sg0r
         /PvwOgH1G46/ljsjM3Yo0l34BsHjje0gdN89dEnazenfmXH7q0ysZ5HARFM1X7WlPV/1
         /AEvl61tCLJqpSZu5+FPJvRG1n+XPkfYCniq847IlNW2aE4uS4AoVLKO06oo55AhsJ8Z
         xbuepzjMYqEefLCEnIbv21/dpDSZUdOZqx8WIT7QOk4bnWN6YlTBCLIIGB5pbNEgWrr9
         so75IRaqM3d4MkqYzrpkHswnIa6du383nfOwrgQkGgpv7RbuzkPF/FTtZThadyoJqhWl
         2iWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326626; x=1796931426;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TQRXLUQQ7EDo1aaQxHOsWlUZXfqQ3okUceMpccUTbiQ=;
        b=PIcpCRl8FB1a7J5Z7qpBLk74uxr2Iqf+JslhECrVvFGGb4r2gMUe+RMPfvReoGzJtR
         cMi6fkZmWvbDrEFvBEvkbI6ot0vAefghamE4tsH5DCdLcKnp2+PpB1XHWcOspOx0W3cx
         8VuE7u5HxZ8eZu8mPhkvZPk8z/HNzJLEhpWEyM4z7oOwHoTLff31UVXB3OpRezz3MbC8
         PKvOMKO/AaQ2jNinZhPU2EuJGvof2wYnEp3KjWNBbhDg2DcCf8uBBCxfzB1fhPU28dZ5
         0NjMfk7Q9tC7gPnpPM3pbAX+VXYkdOeU2lZ3OaC1Mo97IeoAkcRpTdWWHzOP4uo41v4z
         asXg==
X-Gm-Message-State: APuU4Z/S+9TAbieoVZHAXE0i5ZNJMsTJYqT2jsu/U4YYtm6mtXYVaSwA
	qPYq5KvckXPzZlkKUVD0cLg2PXvoJzYpxuR5fGxuyT405qfaWhVZHj0pNNcLAxx0HHqJBVv4RCc
	HiDnYnA9lPVTQeeBLGhfmwdxrvnrB9CZ3o6EFiWs=
X-Gm-Gg: AZFdTZc6cnlBNe1CMDgJE+4AeFwSHizVI409ptqD0pcjDlRk8w/Jvxwbk8nXHDypKUl
	SSCBZ6eVFwDowLP+P5Mh7ZWyGy5YsYB9NZkSYfVDZErWv9TQ/iUSOloVzIQ8ZE+uQhNkQqw0Uue
	o+bpDo4r95QLu7b40UBgqI72nU9if/WtvvHhjBbfzJFGxKmedS8l52tO/Yfd9c8vj2eyDx3yHmV
	zW3Xl6cEluPyp56BkevlVZ5CpuBdhGxmqPIfxBmNS0N00uxnrl8gWjMjQf9Ce5/OtGen7nRVVTw
	8bbf2gDxQy5ZtUwjGtcVZU5pNmIb+GyAQbLzb/+Lu66etbDlt6SyV/wVreYUY1H0EyrQ/IsNlsC
	kG7AKIQf5NztFJaskoZo5G7pD1DZhwnm/kkeXnUPHSPq3TuCBArb5tpEZF3iWi1FcnVOo
X-Received: by 2002:a05:690e:1905:b0:67b:e67a:da38 with SMTP id
 956f58d0204a3-67df4423620mr19431198d50.21.1796326626475; Thu, 03 Dec 2026
 11:37:06 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202-max17135-v1-0-beae6b70d575@gmail.com>
 <20261202-max17135-v1-2-beae6b70d575@gmail.com> <sashiko-outbox-246267@kernel.org>
In-Reply-To: <sashiko-outbox-246267@kernel.org>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Thu, 3 Dec 2026 20:36:55 +0100
X-Gm-Features: Aa3M54r-Y7QzU7faXA2Vt6gLfdoKfBNtyLjIQd_bJS5YKnTjHEd6dm5TkrnVfaw
Message-ID: <CALcvxfELVjWeUDeCL0mWQCAwb652nYf5GAwSQtsGZCXnubC_=Q@mail.gmail.com>
Subject: Re: [PATCH 2/3] regulator: Add Maxim MAX17135 driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, Mark Brown <broonie@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:54=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
> Can constraint clamping during devm_regulator_register() prematurely mark
> ddata->vcom_programmed true when the device tree defines a voltage range
> (min < max)?

I have a fix ready for this and will include it in v2, together with any
other feedback. The driver then reads DVR once in probe, before the VCOM
regulator is registered, and remembers whether the chip is calibrated. A
voltage that the core applies during registration no longer sets
vcom_programmed, so an uncalibrated chip keeps VCOM off until a consumer
sets a voltage.

Warm regards,

Michiel
