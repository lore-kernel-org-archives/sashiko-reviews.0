Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797369152;
	b=sdHUW5kXrVIS3C1xRKh0Gaz0Gemai0q63xJN3V164Tck4NUgxILXFGa9HEybnL5n/LkD
	 gsFEXzu5nUOqlZ6b/72B4R3mCLBQ83ooYnRizyQ3sYbRK3Qnys5WKqAGlTB4WK010IYus
	 NKy2LQVgvGe4L+K8nfcaEwur5VJVVC4ItVP3fFjjcgweA8vlf3X65AGsXHwfFtqwBIqJy
	 1e4LevgbSxsn4DPXd9ZaQPAw1FMDXRLpyeD68r39FJsDAABwAZ16WOtW9se1n4lI9m4oe
	 OVqx5sMW7FvDx5yvQdQeR3EeLN5NRrbNvrbFfFZtLXfbkfEdOYpKHfVepECU2x4ktwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=hZWmYvnfBSfkA5hoECJDMA43bxHJ3lewXYGZb5rK8Uc=;
	b=WoakXYc4csiuH5CG+w0fEGg0eO+4PNNc1xh6SnYNVoZVzqf6SKOCxeFCYK6kJNtBdgKl
	 44JuJi2c7NavYXtxehofBXPa73d6UO6wApbFl11aJ9CIKERey9LOdiD7mUXBJd2g3V85t
	 WdDCuaraZu6mE/GXAk35WUCnrVVMJUoFp+KrLHDnYooYyRBHcb9gOBZy8GOJGMMy93MAS
	 LTHs6w544nv4uXqQ0/TpT/MGhJoYYNAoSV0D1fN39uwJwJB9Ov3GPnU+tvXJJGRchZ4le
	 AJULCvl0ieyh1D3Y5+e+FuMPjZaPoQ1BEoRnDrRklqpCsxY4N0U3O3x0iRpdF7HWzog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjJptfqx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B8C2606A31F
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 21:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B8C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjJptfqx
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-68095563e82so997436d50.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 13:12:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797369151; cv=none;
        d=google.com; s=arc-20260327;
        b=sHT3we0M+4+Tb4zEJ5kQ+rGgJqoNycRYVYpXkOFVl21va0dh5GSJPs6NFSb6L8LUa5
         XUCdkaPO3C8DtdokFMm8U/ZQ/n7by4+WKmriZ2Qlz6Lxeumda7ehiHzaLQBL3qixQGeY
         NnV/Er6q2CBnZJu7LCpc3H7OPPDsuq2pkde4MhcCYmuts/KFSzP+d3p7tXI9CNunMxwz
         nWUpalXRywoiyfHgrZ+zmoN5hYEtkqmZp+cu+z00tabBCMIOjl+Um1p3u09BaXvDVJ29
         7VA7rT2vMeX4agrJ2fvIkeJgb7fvLZd8XVGoTYVEyeHFKaUoIwZs49r2K0t6UXRcB2S+
         m0Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hZWmYvnfBSfkA5hoECJDMA43bxHJ3lewXYGZb5rK8Uc=;
        fh=Fm3kvrMxtZv5f52hLxmJhSC5MgAxAsVuFkifgnqeXBA=;
        b=og4bpbs4MkfaGwG928R4at5IfA2QBOml+OWoUdQGUPRxdmKKU/FyHx1vofEEWwv3iR
         510ozOzWbK0gUg8KPAUEDg4PrNEhA5zBc7MU/6oh5tEdfu1+9cdfYuGGzyYUfk/bumOA
         j8fT41YzySNqB3Xqry0HOCP6PIjWAtpZg8zDWgGu30vNHLEAD2pUSrW7iv8v5IuaiHLR
         Fgi1M+1sioYUGceNIPTgFshKfkh6IuWU3+TM78AoQ1UUwHOZymMkGt8w//+0ajbOhOzX
         v4kHquPnlUwBD6ewsJw7BKoollKYQn/mEmYLIvk+kDznr4n0xo1N7nW3TwfHWQ7mJc0I
         knMQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797369151; x=1797973951; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hZWmYvnfBSfkA5hoECJDMA43bxHJ3lewXYGZb5rK8Uc=;
        b=sjJptfqxC0IpJM7+KOaZTQbhUBzlQHRMYMky9OSziYxB+el5VmHdvVUL/Db6ya1Je4
         FxYjZOgqLbEQlSGhEgkB2e7m9TrEhPHGMkCw9/GjCjzGy53RrwyhWyF+6+BiX+Go3x4g
         2LgbkauHARjdzsyhZd/eZu/RfCeIPu+r0FIGjPdPmi7xK741msaeZk2mOmA/0lZHKX3N
         8MylmR1RU10MMIS6fu2LgyJ5BQcLRszTH2IvpU2aQGPJxXvpJhJoHLepQDiYZzt/t2ik
         UK7afnUKeS5ArdZKx9aNFHrz1p/wBx6ljMz+8YBI/8UwhnPRNsgS09qrfq78J4MDnH4E
         nvwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369151; x=1797973951;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hZWmYvnfBSfkA5hoECJDMA43bxHJ3lewXYGZb5rK8Uc=;
        b=VVOZXpbo2Y4iZWldnrwyF1sCtLMxqz3V6LVo+zL3ri62hyN8jTXaon5LnDtr5p1qT0
         v6m3w6HKC6Mt/iNXkSf9wrBETdmWF6UHpND4l4cdlPubrhIO4Wic8AL05WKKg/pTcr48
         XTBkmJegV7sk4pi0uScQN+OwQBZVJz6x8Ammj8TWO86PURbzUPr1YAmeFi+OCOX1eDhg
         eH/3xGgk0M3RDB3+W8a8fcQBWY2enDJk8aoHBqjqxOcR2DxT6/aob9ugE0VNkCMCncC9
         8W42r49zTphW0kcUF2zciNtYnp0QZf9Ye8Rblvqht5VukhtxxTtLOzt7J5VVo5WAjX+J
         qCZg==
X-Gm-Message-State: AB4q+uEBOAMkR51NduO3gjKegHLN2niuaCCxzZOZwT2PqP0JhculKQqU
	4W20hmwYi+0vI8dhkZA8sA7X2qraSXATzXF/qmt+jFHOr5HhE5FEHaYSCGR7TtjkfNhZC4q2Zx4
	mW3WknqqxRqRFKu1IitPfP5WqfINstkA0nGYSLG0=
X-Gm-Gg: AZFdTZeD+JF7/+5CcNBuwUhEZN/0pdlsToZFrNCyXT77hnLSrYyuNdeN/FvgUjFqBOc
	Y0wF8MBnSjg/iqXmH2sxeZGo1dadOwVaJcbMosj+bBqzN2Ip8bFZ+MHkqw+I8xEsObnSgWDCg2Y
	lF56z54/Z/0NLXy4lXYhJ0eCfScVdSMSpCIiNg8MODMBCTmbeVzAZmvDV0vQA0kuK3TlzuoRmz1
	+WlycFoh0te7nOMHjByC3fSi+nGc5T8l036I/L55MAiqdK9OREEYQkISG9DtCAeG0Y5sF31A5DI
	ZwRf+O0oFKsunkWqBDxcVxpafXZ6Sb8KfEQ/d65ew9rhg7Xs/FYMd+gVkbd8AW0w4oFAcgseaND
	NHaU1TZrrrcdZW5BMIKuqKX8CjqZigXlrugKGunM2EedRgOACtW+nAx2sls9L3xeVWJ56M+DRJ/
	lbXew5OkKxNMLIBaOtwqsOWgcbZAzYGHVcUiJijtXWUUH9wnvdiWvvw/lJQa10rGDAxJS3yI2tf
	aVc5Iq6ystmYYemJ/o9AVpr6zq1jdy/fcf24g==
X-Received: by 2002:a05:690e:1208:b0:67e:5eb:5ce1 with SMTP id
 956f58d0204a3-680a4521e81mr98404d50.145.1797369151141; Tue, 15 Dec 2026
 13:12:31 -0800 (PST)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215-xonar-u7mk2-output-v1-1-9f399baafb6d@gmail.com> <sashiko-outbox-271071@kernel.org>
In-Reply-To: <sashiko-outbox-271071@kernel.org>
From: =?UTF-8?Q?Martin_Lindel=C3=B6w?= <lindelowmartin@gmail.com>
Date: Tue, 15 Dec 2026 22:12:19 +0100
X-Gm-Features: Aa3M54oAThzwMxDdAWX9SNlMjQsOyLMH91ZMAFWJ0HRWaA2oZj7M0tEvWMfrI0A
Message-ID: <CAETbHo_9aYTfdXk1FoCpB2D1hZ5GTSK0SMxx6f+6sp8sCz9Htw@mail.gmail.com>
Subject: Re: [PATCH] ALSA: usb-audio: Add output mode control for ASUS Xonar
 U7 MKII
To: sashiko-reviews@lists.linux.dev, perex@perex.cz, tiwai@suse.com
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you for the review. Sashiko's AI review of v1 reported the three
issues below; I have looked them over and prepared a v2.

Full review: https://sashiko.dev/#/patchset/20261215-xonar-u7mk2-output-v1-=
1-9f399baafb6d@gmail.com?part=3D1

> - [Medium] ALSA: usb-audio: snd_xonar_u7mk2_output_read() breaks resume
>   cache restore

snd_xonar_u7mk2_output_read() is removed in v2. The cache is no longer
cleared before each read, so the saved value is restored on autoresume,
and a failed read no longer loses it.

> - [Medium] ALSA: usb-audio: Xonar U7 MKII button changes desync with
>   resume restore

The button press arrives as a standard UAC2 status interrupt (alsactl
monitor shows the change), so the cache is dropped and the control is
notified. With PipeWire running, WirePlumber reads the control as soon
as it is notified, so the cache is filled again right away.

I tested it by switching with the button on the device, without reading the
control myself, and suspending to s2idle:

- with the device left plugged in, it kept its setting, and the
  chosen output was still selected after resume;
- with the device unplugged while suspended, it was reset on resume,
  and the output chosen with the button was restored.

So on a normal desktop system this works. The remaining gap is a
system without any user space mixer, e.g. a headless machine without
PipeWire: there, a button press just before suspend would not be
restored if the device loses power.

Should v2 cover that case too, e.g. by reading the control in the
mixer's suspend callback when the cache is not valid? I left it out
to keep the patch simple.

I could not test S3: on this machine deep suspend is aborted by an
unrelated amdgpu error.
> - [Medium] ALSA: usb-audio: missing mixer->lock in
>   snd_xonar_u7mk2_output_get()

get and put take mixer->lock in v2, like the generic mixer controls.

I will wait a few days for other comments before submitting v2.

Best regards
Martin Lindel=C3=B6w
